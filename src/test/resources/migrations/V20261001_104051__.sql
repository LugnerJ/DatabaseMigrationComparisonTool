DROP TABLE IF EXISTS shipment_tracking;
DROP TABLE IF EXISTS shipments;
DROP TABLE IF EXISTS inventory;
DROP TABLE IF EXISTS order_items;
DROP TABLE IF EXISTS orders;
DROP TABLE IF EXISTS products;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS warehouses;
DROP TABLE IF EXISTS customers;

DROP FUNCTION IF EXISTS public.clean_up_logistics_roles();

CREATE OR REPLACE FUNCTION public.clean_up_logistics_roles() RETURNS void AS $$
BEGIN
    IF EXISTS (SELECT 1 FROM pg_roles WHERE rolname = 'logistics_admin') THEN
        EXECUTE 'REVOKE ALL PRIVILEGES ON SCHEMA public FROM logistics_admin';
    END IF;
    IF EXISTS (SELECT 1 FROM pg_roles WHERE rolname = 'logistics_reporter') THEN
        EXECUTE 'REVOKE ALL PRIVILEGES ON SCHEMA public FROM logistics_reporter';
    END IF;
    EXECUTE 'DROP USER IF EXISTS logistics_admin';
    EXECUTE 'DROP USER IF EXISTS logistics_reporter';
END;
$$ LANGUAGE plpgsql;

SELECT public.clean_up_logistics_roles();
DROP FUNCTION IF EXISTS public.clean_up_logistics_roles();

CREATE USER logistics_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER logistics_reporter WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE customers (
    customer_id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    company_name VARCHAR(255) NOT NULL,
    contact_name VARCHAR(150) NOT NULL,
    contact_email VARCHAR(255) NOT NULL UNIQUE,
    contact_phone VARCHAR(50),
    billing_address TEXT NOT NULL,
    shipping_address TEXT NOT NULL,
    credit_limit NUMERIC(12, 2) DEFAULT 50000.00,
    is_active BOOLEAN DEFAULT TRUE NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP NOT NULL,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP NOT NULL,
    CONSTRAINT chk_customer_credit CHECK (credit_limit >= 0.00)
);

CREATE TABLE warehouses (
    warehouse_id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    warehouse_name VARCHAR(150) NOT NULL UNIQUE,
    street_address TEXT NOT NULL,
    city VARCHAR(100) NOT NULL,
    state_province VARCHAR(100) NOT NULL,
    postal_code VARCHAR(20) NOT NULL,
    country VARCHAR(100) NOT NULL,
    total_capacity_cubic_meters NUMERIC(12, 4) NOT NULL,
    is_refrigerated BOOLEAN DEFAULT FALSE NOT NULL,
    last_inspected_date DATE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP NOT NULL,
    CONSTRAINT chk_warehouse_capacity CHECK (total_capacity_cubic_meters > 0.0000)
);

CREATE TABLE employees (
    employee_id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    corporate_email VARCHAR(255) NOT NULL UNIQUE,
    mobile_phone VARCHAR(50),
    job_title VARCHAR(100) NOT NULL,
    department VARCHAR(100) NOT NULL,
    hire_date DATE DEFAULT CURRENT_DATE NOT NULL,
    monthly_base_salary NUMERIC(12, 2) NOT NULL,
    commission_rate NUMERIC(4, 3) DEFAULT 0.000,
    is_active BOOLEAN DEFAULT TRUE NOT NULL,
    CONSTRAINT chk_employee_salary CHECK (monthly_base_salary > 0.00),
    CONSTRAINT chk_employee_commission CHECK (commission_rate >= 0.000 AND commission_rate <= 1.000)
);

CREATE TABLE products (
    product_id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    sku VARCHAR(100) NOT NULL UNIQUE,
    product_name VARCHAR(255) NOT NULL,
    product_description TEXT,
    category VARCHAR(100) NOT NULL,
    unit_cost NUMERIC(12, 4) NOT NULL,
    list_price NUMERIC(12, 4) NOT NULL,
    package_weight_kg NUMERIC(10, 3) NOT NULL,
    package_volume_cubic_meters NUMERIC(10, 6) NOT NULL,
    is_discontinued BOOLEAN DEFAULT FALSE NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP NOT NULL,
    CONSTRAINT chk_product_cost CHECK (unit_cost >= 0.0000),
    CONSTRAINT chk_product_price CHECK (list_price >= unit_cost),
    CONSTRAINT chk_product_weight CHECK (package_weight_kg > 0.000),
    CONSTRAINT chk_product_volume CHECK (package_volume_cubic_meters > 0.000000)
);

CREATE TABLE orders (
    order_id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    customer_id UUID NOT NULL REFERENCES customers(customer_id),
    sales_representative_id UUID REFERENCES employees(employee_id),
    order_date TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP NOT NULL,
    promised_delivery_date TIMESTAMP WITH TIME ZONE NOT NULL,
    shipping_status VARCHAR(50) DEFAULT 'ORDERED' NOT NULL,
    payment_status VARCHAR(50) DEFAULT 'UNPAID' NOT NULL,
    shipping_cost NUMERIC(10, 2) DEFAULT 0.00 NOT NULL,
    total_tax_rate NUMERIC(4, 3) DEFAULT 0.000 NOT NULL,
    delivery_instructions TEXT,
    CONSTRAINT chk_order_dates CHECK (promised_delivery_date >= order_date),
    CONSTRAINT chk_shipping_cost CHECK (shipping_cost >= 0.00),
    CONSTRAINT chk_tax_rate CHECK (total_tax_rate >= 0.000 AND total_tax_rate <= 1.000),
    CONSTRAINT chk_shipping_status CHECK (shipping_status IN ('ORDERED', 'ALLOCATED', 'PACKED', 'SHIPPED', 'DELIVERED', 'RETURNED', 'CANCELLED')),
    CONSTRAINT chk_payment_status CHECK (payment_status IN ('UNPAID', 'PARTIALLY_PAID', 'PAID', 'REFUNDED'))
);

CREATE TABLE order_items (
    order_id UUID NOT NULL REFERENCES orders(order_id),
    product_id UUID NOT NULL REFERENCES products(product_id),
    quantity_ordered INT NOT NULL,
    negotiated_unit_price NUMERIC(12, 4) NOT NULL,
    discount_percentage NUMERIC(5, 4) DEFAULT 0.0000 NOT NULL,
    PRIMARY KEY (order_id, product_id),
    CONSTRAINT chk_item_quantity CHECK (quantity_ordered > 0),
    CONSTRAINT chk_item_price CHECK (negotiated_unit_price >= 0.0000),
    CONSTRAINT chk_item_discount CHECK (discount_percentage >= 0.0000 AND discount_percentage <= 1.0000)
);

CREATE TABLE inventory (
    warehouse_id UUID NOT NULL REFERENCES warehouses(warehouse_id),
    product_id UUID NOT NULL REFERENCES products(product_id),
    quantity_on_hand INT DEFAULT 0 NOT NULL,
    quantity_allocated INT DEFAULT 0 NOT NULL,
    reorder_threshold INT DEFAULT 15 NOT NULL,
    optimal_stock_level INT DEFAULT 100 NOT NULL,
    PRIMARY KEY (warehouse_id, product_id),
    CONSTRAINT chk_inventory_qty CHECK (quantity_on_hand >= 0),
    CONSTRAINT chk_inventory_allocated CHECK (quantity_allocated >= 0),
    CONSTRAINT chk_inventory_bounds CHECK (quantity_on_hand >= quantity_allocated),
    CONSTRAINT chk_inventory_threshold CHECK (reorder_threshold >= 0),
    CONSTRAINT chk_inventory_optimal CHECK (optimal_stock_level >= reorder_threshold)
);

CREATE TABLE shipments (
    shipment_id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    order_id UUID NOT NULL REFERENCES orders(order_id),
    origin_warehouse_id UUID NOT NULL REFERENCES warehouses(warehouse_id),
    carrier_name VARCHAR(150) NOT NULL,
    consignment_note_number VARCHAR(100) UNIQUE NOT NULL,
    dispatched_timestamp TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP NOT NULL,
    estimated_delivery_timestamp TIMESTAMP WITH TIME ZONE NOT NULL,
    actual_delivery_timestamp TIMESTAMP WITH TIME ZONE,
    shipment_charge NUMERIC(10, 2) NOT NULL,
    gross_weight_kg NUMERIC(10, 2),
    CONSTRAINT chk_shipment_dates CHECK (estimated_delivery_timestamp >= dispatched_timestamp),
    CONSTRAINT chk_actual_delivery CHECK (actual_delivery_timestamp IS NULL OR actual_delivery_timestamp >= dispatched_timestamp),
    CONSTRAINT chk_shipment_charge CHECK (shipment_charge >= 0.00)
);

CREATE TABLE shipment_tracking (
    tracking_id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    shipment_id UUID NOT NULL REFERENCES shipments(shipment_id),
    checkpoint_timestamp TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP NOT NULL,
    checkpoint_location VARCHAR(255) NOT NULL,
    geographical_latitude NUMERIC(9, 6),
    geographical_longitude NUMERIC(9, 6),
    status_description TEXT NOT NULL,
    recorded_by_operator VARCHAR(150) NOT NULL,
    CONSTRAINT chk_latitude CHECK (geographical_latitude >= -90.000000 AND geographical_latitude <= 90.000000),
    CONSTRAINT chk_longitude CHECK (geographical_longitude >= -180.000000 AND geographical_longitude <= 180.000000)
);

CREATE INDEX idx_customers_search ON customers (company_name, is_active);
CREATE INDEX idx_warehouses_location ON warehouses (country, state_province, city);
CREATE INDEX idx_employees_lookup ON employees (last_name, department, is_active);
CREATE INDEX idx_products_sku ON products (sku, is_discontinued);
CREATE INDEX idx_orders_customer_status ON orders (customer_id, shipping_status);
CREATE INDEX idx_order_items_product ON order_items (product_id);
CREATE INDEX idx_inventory_product_warehouse ON inventory (product_id, warehouse_id);
CREATE INDEX idx_shipments_order ON shipments (order_id);
CREATE INDEX idx_shipment_tracking_history ON shipment_tracking (shipment_id, checkpoint_timestamp);

INSERT INTO customers (company_name, contact_name, contact_email, contact_phone, billing_address, shipping_address, credit_limit)
VALUES 
('Hyperion Logistics', 'Marcus Vance', 'marcus.vance@hyperionlog.com', '+1-800-555-0143', '100 Astro Way, Spaceport, FL 32920', '100 Astro Way, Spaceport, FL 32920', 250000.00),
('Nebula Retail Corp', 'Elena Rostova', 'elena.r@nebularetail.co.uk', '+44-20-7946-0958', '55 Greenwich High Rd, London SE10 8JA, UK', 'Unit 14, Riverside Industrial Estate, London SE10 8JA, UK', 120000.00),
('Aether BioTech', 'Dr. Kenji Tanaka', 'k.tanaka@aetherbiotech.jp', '+81-3-5555-0190', '1-2-1 Otemachi, Chiyoda-ku, Tokyo 100-0004, Japan', '3-4-5 Shinsuna, Koto-ku, Tokyo 136-0075, Japan', 500000.00),
('Zenth Manufacturing', 'Sarah Jenkins', 'sjenkins@zenithmfg.com', '+1-312-555-0182', '808 Steelmill Lane, Gary, IN 46401', '808 Steelmill Lane, Gary, IN 46401', 85000.00),
('Pinnacle Foods Inc', 'Jean-Luc Dubois', 'jldubois@pinnaclefoods.fr', '+33-1-4227-7890', '42 Rue de l''Alambic, 75018 Paris, France', 'Warehouse B, Port de Gennevilliers, 92230 Gennevilliers, France', 180000.00);

INSERT INTO warehouses (warehouse_name, street_address, city, state_province, postal_code, country, total_capacity_cubic_meters, is_refrigerated, last_inspected_date)
VALUES 
('North America East Hub', '1500 Logistics Parkway', 'Newark', 'New Jersey', '07101', 'United States', 125000.4500, FALSE, '2023-11-15'),
('Europe Central Hub', 'Industriestrasse 99', 'Frankfurt', 'Hesse', '60311', 'Germany', 98000.1200, TRUE, '2024-02-10'),
('Asia Pacific East Hub', '12 Harbour Road', 'Tsing Yi', 'New Territories', '999077', 'Hong Kong', 150000.9900, FALSE, '2023-09-01'),
('South America South Hub', 'Avenida de la Cruz 450', 'Buenos Aires', 'CABA', 'C1001', 'Argentina', 45000.5000, TRUE, '2024-05-20');

INSERT INTO employees (first_name, last_name, corporate_email, mobile_phone, job_title, department, hire_date, monthly_base_salary, commission_rate)
VALUES 
('Alexander', 'Wright', 'alexander.wright@corporate.com', '+1-555-9001', 'VP of Logistics', 'Operations', '2018-03-01', 12500.00, 0.050),
('Beatrice', 'Vance', 'beatrice.vance@corporate.com', '+1-555-9002', 'Senior Account Executive', 'Sales', '2020-07-15', 6200.00, 0.120),
('Chen', 'Wei', 'chen.wei@corporate.com', '+852-555-9003', 'APAC Logistics Director', 'Operations', '2019-11-01', 9500.00, 0.040),
('Dieter', 'Müller', 'dieter.mueller@corporate.com', '+49-555-9004', 'EMEA Inventory Controller', 'Operations', '2021-01-20', 5800.00, 0.000),
('Gabriela', 'Silva', 'gabriela.silva@corporate.com', '+1-555-9005', 'Enterprise Sales Specialist', 'Sales', '2022-04-10', 5500.00, 0.150);

INSERT INTO products (sku, product_name, product_description, category, unit_cost, list_price, package_weight_kg, package_volume_cubic_meters)
VALUES 
('HW-SRV-01', 'Enterprise Rack Server v4', 'High-density 1U rack server with 64 cores and 512GB RAM.', 'Hardware', 1200.0000, 2499.9900, 18.500, 0.125000),
('HW-SWT-48', 'Managed 48-Port Switch', 'Layer 3 enterprise switch with 48x 10GbE ports and 4x 100GbE uplinks.', 'Hardware', 450.0000, 999.0000, 7.200, 0.045000),
('MED-ULT-02', 'Portable Ultrasound Scanner', 'High-resolution handheld ultrasound scanner with wireless probe.', 'Medical', 4500.0000, 8900.0000, 3.800, 0.015000),
('MED-MON-05', 'Patient Vital Signs Monitor', 'Multi-parameter bedside vital signs monitor with 12-inch touchscreen.', 'Medical', 800.0000, 1750.0000, 5.500, 0.035000),
('IND-ROB-09', '6-Axis Industrial Robotic Arm', 'Precision robotic arm with 10kg payload and 1100mm reach.', 'Industrial', 15000.0000, 29500.0000, 45.000, 1.850000),
('CON-LAP-10', 'Ruggedized Tactical Laptop', 'Military-grade laptop with IP65 rating and sunlight-readable display.', 'Consumer Goods', 750.0000, 1599.9900, 4.200, 0.022000);

INSERT INTO orders (customer_id, sales_representative_id, order_date, promised_delivery_date, shipping_status, payment_status, shipping_cost, total_tax_rate, delivery_instructions)
VALUES 
(
    (SELECT customer_id FROM customers WHERE contact_email = 'marcus.vance@hyperionlog.com'),
    (SELECT employee_id FROM employees WHERE corporate_email = 'beatrice.vance@corporate.com'),
    CURRENT_TIMESTAMP - INTERVAL '10 days',
    CURRENT_TIMESTAMP + INTERVAL '4 days',
    'SHIPPED',
    'PAID',
    1500.00,
    0.085,
    'Deliver to Dock D. Direct signature of Marcus Vance required upon delivery.'
),
(
    (SELECT customer_id FROM customers WHERE contact_email = 'k.tanaka@aetherbiotech.jp'),
    (SELECT employee_id FROM employees WHERE corporate_email = 'chen.wei@corporate.com'),
    CURRENT_TIMESTAMP - INTERVAL '5 days',
    CURRENT_TIMESTAMP + INTERVAL '10 days',
    'ALLOCATED',
    'PARTIALLY_PAID',
    4200.00,
    0.100,
    'Maintain strictly between 2 and 8 degrees Celsius. Direct delivery to Cleanroom Annex 3.'
),
(
    (SELECT customer_id FROM customers WHERE contact_email = 'elena.r@nebularetail.co.uk'),
    (SELECT employee_id FROM employees WHERE corporate_email = 'gabriela.silva@corporate.com'),
    CURRENT_TIMESTAMP - INTERVAL '2 days',
    CURRENT_TIMESTAMP + INTERVAL '8 days',
    'ORDERED',
    'UNPAID',
    750.00,
    0.200,
    'Standard continental logistics delivery. Forklift required at unloading bay.'
);

INSERT INTO order_items (order_id, product_id, quantity_ordered, negotiated_unit_price, discount_percentage)
VALUES 
(
    (SELECT order_id FROM orders o JOIN customers c ON o.customer_id = c.customer_id WHERE c.contact_email = 'marcus.vance@hyperionlog.com' LIMIT 1),
    (SELECT product_id FROM products WHERE sku = 'HW-SRV-01'),
    15,
    (SELECT list_price * 0.90 FROM products WHERE sku = 'HW-SRV-01'),
    0.1000
),
(
    (SELECT order_id FROM orders o JOIN customers c ON o.customer_id = c.customer_id WHERE c.contact_email = 'marcus.vance@hyperionlog.com' LIMIT 1),
    (SELECT product_id FROM products WHERE sku = 'HW-SWT-48'),
    5,
    (SELECT list_price FROM products WHERE sku = 'HW-SWT-48'),
    0.0000
),
(
    (SELECT order_id FROM orders o JOIN customers c ON o.customer_id = c.customer_id WHERE c.contact_email = 'k.tanaka@aetherbiotech.jp' LIMIT 1),
    (SELECT product_id FROM products WHERE sku = 'MED-ULT-02'),
    8,
    (SELECT list_price * 0.85 FROM products WHERE sku = 'MED-ULT-02'),
    0.1500
),
(
    (SELECT order_id FROM orders o JOIN customers c ON o.customer_id = c.customer_id WHERE c.contact_email = 'k.tanaka@aetherbiotech.jp' LIMIT 1),
    (SELECT product_id FROM products WHERE sku = 'MED-MON-05'),
    20,
    (SELECT list_price * 0.95 FROM products WHERE sku = 'MED-MON-05'),
    0.0500
),
(
    (SELECT order_id FROM orders o JOIN customers c ON o.customer_id = c.customer_id WHERE c.contact_email = 'elena.r@nebularetail.co.uk' LIMIT 1),
    (SELECT product_id FROM products WHERE sku = 'CON-LAP-10'),
    50,
    (SELECT list_price * 0.88 FROM products WHERE sku = 'CON-LAP-10'),
    0.1200
);

INSERT INTO inventory (warehouse_id, product_id, quantity_on_hand, quantity_allocated, reorder_threshold, optimal_stock_level)
VALUES 
(
    (SELECT warehouse_id FROM warehouses WHERE warehouse_name = 'North America East Hub'),
    (SELECT product_id FROM products WHERE sku = 'HW-SRV-01'),
    100,
    15,
    15,
    120
),
(
    (SELECT warehouse_id FROM warehouses WHERE warehouse_name = 'North America East Hub'),
    (SELECT product_id FROM products WHERE sku = 'HW-SWT-48'),
    50,
    5,
    10,
    60
),
(
    (SELECT warehouse_id FROM warehouses WHERE warehouse_name = 'Europe Central Hub'),
    (SELECT product_id FROM products WHERE sku = 'CON-LAP-10'),
    200,
    50,
    30,
    250
),
(
    (SELECT warehouse_id FROM warehouses WHERE warehouse_name = 'Europe Central Hub'),
    (SELECT product_id FROM products WHERE sku = 'MED-ULT-02'),
    10,
    0,
    2,
    15
),
(
    (SELECT warehouse_id FROM warehouses WHERE warehouse_name = 'Asia Pacific East Hub'),
    (SELECT product_id FROM products WHERE sku = 'MED-ULT-02'),
    25,
    8,
    5,
    30
),
(
    (SELECT warehouse_id FROM warehouses WHERE warehouse_name = 'Asia Pacific East Hub'),
    (SELECT product_id FROM products WHERE sku = 'MED-MON-05'),
    60,
    20,
    15,
    80
),
(
    (SELECT warehouse_id FROM warehouses WHERE warehouse_name = 'North America East Hub'),
    (SELECT product_id FROM products WHERE sku = 'IND-ROB-09'),
    5,
    0,
    1,
    8
);

INSERT INTO shipments (order_id, origin_warehouse_id, carrier_name, consignment_note_number, dispatched_timestamp, estimated_delivery_timestamp, shipment_charge)
VALUES 
(
    (SELECT order_id FROM orders o JOIN customers c ON o.customer_id = c.customer_id WHERE c.contact_email = 'marcus.vance@hyperionlog.com' LIMIT 1),
    (SELECT warehouse_id FROM warehouses WHERE warehouse_name = 'North America East Hub'),
    'FedEx Freight Services',
    'CON-902381-US',
    CURRENT_TIMESTAMP - INTERVAL '6 days',
    CURRENT_TIMESTAMP - INTERVAL '2 days',
    1450.00
);

INSERT INTO shipment_tracking (shipment_id, checkpoint_timestamp, checkpoint_location, geographical_latitude, geographical_longitude, status_description, recorded_by_operator)
VALUES 
(
    (SELECT shipment_id FROM shipments WHERE consignment_note_number = 'CON-902381-US'),
    CURRENT_TIMESTAMP - INTERVAL '5 days' - INTERVAL '18 hours',
    'Newark Hub Outbound Gate',
    40.689500,
    -74.174500,
    'Shipment consolidated, customs documentation verified, and dispatched on line-haul.',
    'Supervisor J. Miller'
),
(
    (SELECT shipment_id FROM shipments WHERE consignment_note_number = 'CON-902381-US'),
    CURRENT_TIMESTAMP - INTERVAL '4 days' - INTERVAL '10 hours',
    'Atlanta Distribution Center',
    33.749000,
    -84.388000,
    'In transit. Arrival scan recorded at regional consolidation center.',
    'Automated Scanner ATL4'
),
(
    (SELECT shipment_id FROM shipments WHERE consignment_note_number = 'CON-902381-US'),
    CURRENT_TIMESTAMP - INTERVAL '3 days' - INTERVAL '4 hours',
    'Jacksonville Sorting Facility',
    30.332200,
    -81.655700,
    'Out for local delivery. Dispatched on final-mile delivery vehicle.',
    'Driver M. Rodriguez'
);

UPDATE shipments s
SET gross_weight_kg = (
    SELECT SUM(p.package_weight_kg * oi.quantity_ordered)
    FROM order_items oi
    JOIN products p ON oi.product_id = p.product_id
    WHERE oi.order_id = s.order_id
)
WHERE s.gross_weight_kg IS NULL;

UPDATE customers c
SET credit_limit = credit_limit - COALESCE((
    SELECT SUM(oi.quantity_ordered * oi.negotiated_unit_price * (1.0000 - oi.discount_percentage))
    FROM orders o
    JOIN order_items oi ON o.order_id = oi.order_id
    WHERE o.customer_id = c.customer_id AND o.payment_status = 'UNPAID'
), 0.00)
WHERE c.is_active = TRUE;

REVOKE ALL ON SCHEMA public FROM PUBLIC;
GRANT USAGE ON SCHEMA public TO logistics_admin;
GRANT USAGE ON SCHEMA public TO logistics_reporter;

GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE customers TO logistics_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE warehouses TO logistics_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE employees TO logistics_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE products TO logistics_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE orders TO logistics_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE order_items TO logistics_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE inventory TO logistics_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE shipments TO logistics_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE shipment_tracking TO logistics_admin;

GRANT SELECT ON TABLE customers TO logistics_reporter;
GRANT SELECT ON TABLE warehouses TO logistics_reporter;
GRANT SELECT ON TABLE employees TO logistics_reporter;
GRANT SELECT ON TABLE products TO logistics_reporter;
GRANT SELECT ON TABLE orders TO logistics_reporter;
GRANT SELECT ON TABLE order_items TO logistics_reporter;
GRANT SELECT ON TABLE inventory TO logistics_reporter;
GRANT SELECT ON TABLE shipments TO logistics_reporter;
GRANT SELECT ON TABLE shipment_tracking TO logistics_reporter;