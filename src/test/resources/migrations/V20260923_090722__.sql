DROP VIEW IF EXISTS view_order_summaries;
DROP VIEW IF EXISTS view_inventory_alerts;
DROP TABLE IF EXISTS shipment_details;
DROP TABLE IF EXISTS order_items;
DROP TABLE IF EXISTS orders;
DROP TABLE IF EXISTS inventory;
DROP TABLE IF EXISTS products;
DROP TABLE IF EXISTS suppliers;
DROP TABLE IF EXISTS customers;
DROP TABLE IF EXISTS audit_logs;

DROP USER IF EXISTS app_user;
DROP USER IF EXISTS reporting_user;

CREATE USER app_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER reporting_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE customers (
    customer_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    phone VARCHAR(50),
    created_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    metadata JSONB,
    CONSTRAINT chk_email_format CHECK (email LIKE '%@%.%')
);

CREATE TABLE suppliers (
    supplier_id SERIAL PRIMARY KEY,
    company_name VARCHAR(200) NOT NULL,
    contact_name VARCHAR(150),
    contact_email VARCHAR(255) UNIQUE,
    contact_phone VARCHAR(50),
    address_street VARCHAR(255),
    address_city VARCHAR(100),
    address_state VARCHAR(100),
    address_zip VARCHAR(20),
    address_country VARCHAR(100) DEFAULT 'USA',
    is_preferred BOOLEAN DEFAULT FALSE,
    contract_start_date DATE,
    contract_end_date DATE,
    performance_rating NUMERIC(3, 2) DEFAULT 5.00,
    CONSTRAINT chk_performance CHECK (performance_rating >= 0.00 AND performance_rating <= 5.00),
    CONSTRAINT chk_contract_dates CHECK (contract_end_date IS NULL OR contract_start_date IS NULL OR contract_end_date >= contract_start_date)
);

CREATE TABLE products (
    product_id SERIAL PRIMARY KEY,
    supplier_id INT REFERENCES suppliers(supplier_id),
    product_name VARCHAR(250) NOT NULL,
    sku VARCHAR(100) UNIQUE NOT NULL,
    barcode VARCHAR(100),
    description TEXT,
    unit_price NUMERIC(12, 2) NOT NULL,
    cost_price NUMERIC(12, 2) NOT NULL,
    is_discontinued BOOLEAN DEFAULT FALSE,
    weight_kg NUMERIC(8, 3),
    dimensions_cm VARCHAR(50),
    created_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT chk_prices CHECK (unit_price >= cost_price AND unit_price > 0.00 AND cost_price > 0.00),
    CONSTRAINT chk_sku_format CHECK (LENGTH(sku) >= 5 AND sku = UPPER(sku))
);

CREATE TABLE inventory (
    inventory_id SERIAL PRIMARY KEY,
    product_id INT REFERENCES products(product_id),
    warehouse_location VARCHAR(100) NOT NULL,
    quantity_on_hand INT NOT NULL DEFAULT 0,
    quantity_reserved INT NOT NULL DEFAULT 0,
    reorder_point INT NOT NULL DEFAULT 10,
    reorder_quantity INT NOT NULL DEFAULT 50,
    last_counted_at TIMESTAMP WITHOUT TIME ZONE,
    CONSTRAINT chk_quantity CHECK (quantity_on_hand >= 0),
    CONSTRAINT chk_reserved CHECK (quantity_reserved >= 0),
    CONSTRAINT chk_quantity_valid CHECK (quantity_on_hand >= quantity_reserved)
);

CREATE TABLE orders (
    order_id SERIAL PRIMARY KEY,
    customer_id INT REFERENCES customers(customer_id),
    order_date TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    order_status VARCHAR(50) DEFAULT 'Pending',
    shipping_address_street VARCHAR(255) NOT NULL,
    shipping_address_city VARCHAR(100) NOT NULL,
    shipping_address_state VARCHAR(100) NOT NULL,
    shipping_address_zip VARCHAR(20) NOT NULL,
    shipping_address_country VARCHAR(100) NOT NULL,
    total_amount NUMERIC(15, 2) DEFAULT 0.00,
    tax_amount NUMERIC(15, 2) DEFAULT 0.00,
    shipping_cost NUMERIC(15, 2) DEFAULT 0.00,
    discount_amount NUMERIC(15, 2) DEFAULT 0.00,
    payment_method VARCHAR(50),
    CONSTRAINT chk_amounts CHECK (total_amount >= 0.00 AND tax_amount >= 0.00 AND shipping_cost >= 0.00 AND discount_amount >= 0.00)
);

CREATE TABLE order_items (
    order_item_id SERIAL PRIMARY KEY,
    order_id INT REFERENCES orders(order_id),
    product_id INT REFERENCES products(product_id),
    quantity INT NOT NULL,
    unit_price NUMERIC(12, 2) NOT NULL,
    discount_applied NUMERIC(12, 2) DEFAULT 0.00,
    CONSTRAINT chk_item_quantity CHECK (quantity > 0),
    CONSTRAINT chk_item_discount CHECK (discount_applied >= 0.00 AND discount_applied <= unit_price)
);

CREATE TABLE shipment_details (
    shipment_id SERIAL PRIMARY KEY,
    order_id INT REFERENCES orders(order_id),
    carrier_name VARCHAR(100) NOT NULL,
    tracking_number VARCHAR(150) UNIQUE,
    shipment_status VARCHAR(50) DEFAULT 'Processing',
    estimated_delivery TIMESTAMP WITHOUT TIME ZONE,
    actual_delivery TIMESTAMP WITHOUT TIME ZONE,
    shipping_weight_kg NUMERIC(8, 3),
    last_updated TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT chk_shipment_dates CHECK (actual_delivery IS NULL OR estimated_delivery IS NULL OR actual_delivery >= estimated_delivery - INTERVAL '10 days')
);

CREATE TABLE audit_logs (
    audit_id SERIAL PRIMARY KEY,
    table_name VARCHAR(100) NOT NULL,
    action_type VARCHAR(50) NOT NULL,
    changed_by VARCHAR(100) DEFAULT CURRENT_USER,
    changed_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    old_value JSONB,
    new_value JSONB
);

CREATE VIEW view_order_summaries AS
SELECT 
    o.order_id,
    o.order_date,
    o.order_status,
    c.customer_id,
    CONCAT(c.last_name, ', ', c.first_name) AS customer_name,
    c.email AS customer_email,
    COUNT(oi.order_item_id) AS total_unique_items,
    SUM(oi.quantity) AS total_items_quantity,
    o.total_amount AS reported_total,
    SUM((oi.unit_price - oi.discount_applied) * oi.quantity) AS calculated_items_subtotal,
    (SUM((oi.unit_price - oi.discount_applied) * oi.quantity) + o.tax_amount + o.shipping_cost - o.discount_amount) AS calculated_grand_total,
    CASE 
        WHEN ABS(o.total_amount - (SUM((oi.unit_price - oi.discount_applied) * oi.quantity) + o.tax_amount + o.shipping_cost - o.discount_amount)) > 0.01 
        THEN 'Discrepancy' 
        ELSE 'Balanced' 
    END AS audit_status
FROM orders o
JOIN customers c ON o.customer_id = c.customer_id
JOIN order_items oi ON o.order_id = oi.order_id
GROUP BY o.order_id, o.order_date, o.order_status, c.customer_id, c.last_name, c.first_name, c.email, o.total_amount, o.tax_amount, o.shipping_cost, o.discount_amount;

CREATE VIEW view_inventory_alerts AS
SELECT 
    i.inventory_id,
    p.product_id,
    p.product_name,
    p.sku,
    s.company_name AS supplier_name,
    s.contact_email AS supplier_email,
    i.warehouse_location,
    i.quantity_on_hand,
    i.quantity_reserved,
    (i.quantity_on_hand - i.quantity_reserved) AS quantity_available,
    i.reorder_point,
    i.reorder_quantity,
    CASE 
        WHEN (i.quantity_on_hand - i.quantity_reserved) <= 0 THEN 'OUT OF STOCK'
        WHEN (i.quantity_on_hand - i.quantity_reserved) <= i.reorder_point THEN 'REORDER REQUIRED'
        ELSE 'SATISFACTORY'
    END AS replenishment_status,
    ROUND(((i.quantity_on_hand - i.quantity_reserved)::numeric / NULLIF(i.reorder_point, 0)::numeric) * 100, 2) AS stock_safety_percentage
FROM inventory i
JOIN products p ON i.product_id = p.product_id
JOIN suppliers s ON p.supplier_id = s.supplier_id;

GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE customers TO app_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE suppliers TO app_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE products TO app_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE inventory TO app_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE orders TO app_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE order_items TO app_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE shipment_details TO app_user;
GRANT SELECT, INSERT ON TABLE audit_logs TO app_user;
GRANT USAGE, SELECT, UPDATE ON ALL SEQUENCES IN SCHEMA public TO app_user;

GRANT SELECT ON TABLE customers TO reporting_user;
GRANT SELECT ON TABLE products TO reporting_user;
GRANT SELECT ON TABLE suppliers TO reporting_user;
GRANT SELECT ON TABLE inventory TO reporting_user;
GRANT SELECT ON TABLE orders TO reporting_user;
GRANT SELECT ON TABLE order_items TO reporting_user;
GRANT SELECT ON TABLE view_order_summaries TO reporting_user;
GRANT SELECT ON TABLE view_inventory_alerts TO reporting_user;

INSERT INTO customers (first_name, last_name, email, phone, metadata) VALUES
('John', 'Doe', 'john.doe@example.com', '123-456-7890', '{"tags": ["VIP", "Early Adopter"], "preferences": {"newsletter": true, "theme": "dark"}}'),
('Jane', 'Smith', 'jane.smith@example.com', '987-654-3210', '{"tags": ["Regular"], "preferences": {"newsletter": false, "theme": "light"}}'),
('Alice', 'Johnson', 'alice.j@example.com', '555-019-2834', '{"tags": ["B2B"], "preferences": {"invoice_terms": "NET30"}}'),
('Bob', 'Miller', 'bob.miller@example.com', '555-982-1122', '{"tags": ["Inconsistent"], "preferences": {}}');

INSERT INTO suppliers (company_name, contact_name, contact_email, contact_phone, address_street, address_city, address_state, address_zip, address_country, is_preferred, contract_start_date, contract_end_date, performance_rating) VALUES
('Global Tech Solutions', 'Sarah Connor', 'sconnor@globaltech.com', '800-555-0199', '100 Innovation Way', 'Boston', 'MA', '02110', 'USA', TRUE, '2022-01-15', '2025-12-31', 4.85),
('Apex Logistics & Parts', 'Marcus Wright', 'mwright@apexparts.com', '800-555-0244', '45 Industrial Pkwy', 'Detroit', 'MI', '48201', 'USA', FALSE, '2023-06-01', '2024-06-01', 3.90),
('Euro Imports Corp', 'Helena Vance', 'hvance@euroimports.de', '+49-89-123456', 'Kaiserstrasse 12', 'Munich', 'Bavaria', '80331', 'Germany', TRUE, '2021-11-10', '2026-11-10', 4.92);

INSERT INTO products (supplier_id, product_name, sku, barcode, description, unit_price, cost_price, is_discontinued, weight_kg, dimensions_cm) VALUES
(1, 'SuperNode Controller V2', 'CTRL-SN-V2', '987654321001', 'Advanced micro-controller unit with built-in telemetry sensors.', 299.99, 145.50, FALSE, 0.450, '12x8x3'),
(1, 'SuperNode Expansion Board', 'EXP-SN-01', '987654321002', 'I/O expansion module supporting up to 16 additional sensor lanes.', 79.99, 32.00, FALSE, 0.150, '10x5x1'),
(2, 'Heavy Duty Mounting Bracket', 'BRKT-HD-M', '987654321003', 'Steel bracket for secure hardware deployment in rugged industrial areas.', 24.50, 10.00, FALSE, 1.250, '15x15x20'),
(3, 'High Precision Temp Sensor', 'SENS-HP-T', '987654321004', 'German-engineered thermometer with 0.01C accuracy and calibration cert.', 115.00, 60.00, FALSE, 0.080, '5x2x2');

INSERT INTO inventory (product_id, warehouse_location, quantity_on_hand, quantity_reserved, reorder_point, reorder_quantity, last_counted_at) VALUES
(1, 'WH-A-ROW3-BIN12', 150, 15, 30, 100, CURRENT_TIMESTAMP),
(2, 'WH-A-ROW3-BIN13', 300, 45, 50, 200, CURRENT_TIMESTAMP),
(3, 'WH-B-ROW1-BIN05', 45, 5, 20, 50, CURRENT_TIMESTAMP),
(4, 'WH-C-ROW2-BIN01', 8, 4, 15, 30, CURRENT_TIMESTAMP);

INSERT INTO orders (customer_id, order_date, order_status, shipping_address_street, shipping_address_city, shipping_address_state, shipping_address_zip, shipping_address_country, total_amount, tax_amount, shipping_cost, discount_amount, payment_method) VALUES
(1, CURRENT_TIMESTAMP - INTERVAL '5 days', 'Shipped', '123 Pine Road', 'Seattle', 'WA', '98101', 'USA', 679.97, 45.00, 15.00, 10.00, 'Credit Card'),
(2, CURRENT_TIMESTAMP - INTERVAL '3 days', 'Processing', '456 Oak Avenue', 'Denver', 'CO', '80202', 'USA', 104.49, 8.00, 5.00, 0.00, 'PayPal'),
(3, CURRENT_TIMESTAMP - INTERVAL '1 day', 'Pending', '789 Business Blvd', 'Austin', 'TX', '78701', 'USA', 2340.00, 150.00, 40.00, 100.00, 'Bank Transfer');

INSERT INTO order_items (order_id, product_id, quantity, unit_price, discount_applied) VALUES
(1, 1, 2, 299.99, 5.00),
(1, 2, 1, 79.99, 0.00),
(2, 2, 1, 79.99, 0.00),
(2, 3, 1, 24.50, 0.00),
(3, 4, 20, 115.00, 5.00);

INSERT INTO shipment_details (order_id, carrier_name, tracking_number, shipment_status, estimated_delivery, actual_delivery, shipping_weight_kg) VALUES
(1, 'FedEx', 'TRACK-123456789-US', 'Delivered', CURRENT_TIMESTAMP - INTERVAL '2 days', CURRENT_TIMESTAMP - INTERVAL '2 days', 1.050),
(2, 'UPS', 'TRACK-987654321-US', 'In Transit', CURRENT_TIMESTAMP + INTERVAL '1 day', NULL, 1.400);

INSERT INTO audit_logs (table_name, action_type, old_value, new_value) VALUES
('products', 'INSERT', NULL, '{"product_id": 1, "product_name": "SuperNode Controller V2", "sku": "CTRL-SN-V2"}'),
('inventory', 'UPDATE', '{"quantity_on_hand": 12}', '{"quantity_on_hand": 8}');