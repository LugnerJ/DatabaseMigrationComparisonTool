DROP TABLE IF EXISTS audit_logs;
DROP TABLE IF EXISTS shipments;
DROP TABLE IF EXISTS order_items;
DROP TABLE IF EXISTS orders;
DROP TABLE IF EXISTS inventory;
DROP TABLE IF EXISTS warehouses;
DROP TABLE IF EXISTS products;
DROP TABLE IF EXISTS categories;
DROP TABLE IF EXISTS customers;

DROP USER IF EXISTS app_admin;
DROP USER IF EXISTS app_writer;
DROP USER IF EXISTS app_reader;

CREATE USER app_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_writer WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_reader WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE customers (
    customer_id BIGSERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    phone VARCHAR(50),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    status VARCHAR(20) DEFAULT 'active',
    loyalty_points INTEGER DEFAULT 0,
    metadata JSONB DEFAULT '{}'::jsonb,
    CONSTRAINT chk_email CHECK (email ~* '^[A-Za-z0-9._%-]+@[A-Za-z0-9.-]+\.[A-Za-z]{2,4}$'),
    CONSTRAINT chk_loyalty_points CHECK (loyalty_points >= 0),
    CONSTRAINT chk_status CHECK (status IN ('active', 'inactive', 'suspended', 'pending'))
);

CREATE TABLE categories (
    category_id SERIAL PRIMARY KEY,
    category_name VARCHAR(150) NOT NULL UNIQUE,
    description TEXT,
    parent_category_id INTEGER REFERENCES categories(category_id) ON DELETE CASCADE,
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT chk_category_name CHECK (length(category_name) >= 3)
);

CREATE TABLE products (
    product_id BIGSERIAL PRIMARY KEY,
    sku VARCHAR(100) UNIQUE NOT NULL,
    product_name VARCHAR(255) NOT NULL,
    category_id INTEGER REFERENCES categories(category_id) ON DELETE CASCADE,
    price NUMERIC(12, 2) NOT NULL,
    cost NUMERIC(12, 2) NOT NULL,
    weight_kg NUMERIC(8, 3) DEFAULT 0.000,
    dimensions VARCHAR(100),
    tags VARCHAR(50)[],
    attributes JSONB DEFAULT '{}'::jsonb,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT chk_price CHECK (price >= 0.00),
    CONSTRAINT chk_cost CHECK (cost >= 0.00),
    CONSTRAINT chk_margin CHECK (price >= cost),
    CONSTRAINT chk_sku CHECK (length(sku) >= 5)
);

CREATE TABLE warehouses (
    warehouse_id SERIAL PRIMARY KEY,
    warehouse_code VARCHAR(50) UNIQUE NOT NULL,
    warehouse_name VARCHAR(150) NOT NULL,
    address_street VARCHAR(255) NOT NULL,
    address_city VARCHAR(100) NOT NULL,
    address_state VARCHAR(100) NOT NULL,
    address_postal_code VARCHAR(20) NOT NULL,
    address_country VARCHAR(100) NOT NULL,
    capacity_cubic_meters NUMERIC(10, 2) NOT NULL,
    is_operational BOOLEAN DEFAULT TRUE,
    CONSTRAINT chk_capacity CHECK (capacity_cubic_meters > 0)
);

CREATE TABLE inventory (
    inventory_id BIGSERIAL PRIMARY KEY,
    product_id BIGINT REFERENCES products(product_id) ON DELETE CASCADE,
    warehouse_id INTEGER REFERENCES warehouses(warehouse_id) ON DELETE CASCADE,
    quantity_on_hand INT NOT NULL DEFAULT 0,
    quantity_reserved INT NOT NULL DEFAULT 0,
    reorder_level INT NOT NULL DEFAULT 10,
    last_stock_take TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT chk_qty_on_hand CHECK (quantity_on_hand >= 0),
    CONSTRAINT chk_qty_reserved CHECK (quantity_reserved >= 0),
    CONSTRAINT chk_qty_available CHECK (quantity_on_hand >= quantity_reserved),
    CONSTRAINT unique_product_warehouse UNIQUE (product_id, warehouse_id)
);

CREATE TABLE orders (
    order_id BIGSERIAL PRIMARY KEY,
    customer_id BIGINT REFERENCES customers(customer_id) ON DELETE CASCADE,
    order_date TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    status VARCHAR(50) NOT NULL DEFAULT 'pending',
    total_amount NUMERIC(15, 2) NOT NULL DEFAULT 0.00,
    tax_amount NUMERIC(15, 2) NOT NULL DEFAULT 0.00,
    shipping_amount NUMERIC(15, 2) NOT NULL DEFAULT 0.00,
    promo_code VARCHAR(50),
    discount_amount NUMERIC(15, 2) NOT NULL DEFAULT 0.00,
    shipping_address_street VARCHAR(255),
    shipping_address_city VARCHAR(100),
    shipping_address_state VARCHAR(100),
    shipping_address_postal_code VARCHAR(20),
    shipping_address_country VARCHAR(100),
    CONSTRAINT chk_order_status CHECK (status IN ('pending', 'processing', 'shipped', 'delivered', 'cancelled', 'refunded')),
    CONSTRAINT chk_amounts CHECK (total_amount >= 0.00 AND tax_amount >= 0.00 AND shipping_amount >= 0.00 AND discount_amount >= 0.00)
);

CREATE TABLE order_items (
    order_item_id BIGSERIAL PRIMARY KEY,
    order_id BIGINT REFERENCES orders(order_id) ON DELETE CASCADE,
    product_id BIGINT REFERENCES products(product_id) ON DELETE CASCADE,
    quantity INT NOT NULL,
    unit_price NUMERIC(12, 2) NOT NULL,
    discount_amount NUMERIC(12, 2) NOT NULL DEFAULT 0.00,
    tax_rate NUMERIC(5, 2) NOT NULL DEFAULT 0.00,
    total_item_amount NUMERIC(15, 2) NOT NULL,
    CONSTRAINT chk_item_qty CHECK (quantity > 0),
    CONSTRAINT chk_item_unit_price CHECK (unit_price >= 0.00),
    CONSTRAINT chk_item_discount CHECK (discount_amount >= 0.00 AND discount_amount <= (unit_price * quantity)),
    CONSTRAINT chk_item_total CHECK (total_item_amount >= 0.00)
);

CREATE TABLE shipments (
    shipment_id BIGSERIAL PRIMARY KEY,
    order_id BIGINT REFERENCES orders(order_id) ON DELETE CASCADE,
    carrier VARCHAR(100) NOT NULL,
    tracking_number VARCHAR(150),
    shipped_date TIMESTAMP WITH TIME ZONE,
    estimated_delivery TIMESTAMP WITH TIME ZONE,
    actual_delivery TIMESTAMP WITH TIME ZONE,
    shipping_status VARCHAR(50) NOT NULL DEFAULT 'manifested',
    weight_kg NUMERIC(8, 3),
    shipping_cost NUMERIC(12, 2),
    CONSTRAINT chk_ship_dates CHECK (shipped_date IS NULL OR estimated_delivery IS NULL OR estimated_delivery >= shipped_date),
    CONSTRAINT chk_delivery_dates CHECK (shipped_date IS NULL OR actual_delivery IS NULL OR actual_delivery >= shipped_date),
    CONSTRAINT chk_shipping_status CHECK (shipping_status IN ('manifested', 'in_transit', 'out_for_delivery', 'delivered', 'failed_attempt', 'returned'))
);

CREATE TABLE audit_logs (
    log_id BIGSERIAL PRIMARY KEY,
    table_name VARCHAR(100) NOT NULL,
    action_type VARCHAR(20) NOT NULL,
    record_id BIGINT NOT NULL,
    old_values JSONB,
    new_values JSONB,
    performed_by VARCHAR(100) DEFAULT CURRENT_USER,
    performed_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    ip_address VARCHAR(45),
    CONSTRAINT chk_action_type CHECK (action_type IN ('INSERT', 'UPDATE', 'DELETE'))
);

REVOKE ALL ON ALL TABLES IN SCHEMA public FROM app_admin, app_writer, app_reader;
REVOKE ALL ON ALL SEQUENCES IN SCHEMA public FROM app_admin, app_writer, app_reader;

GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA public TO app_admin;
GRANT ALL PRIVILEGES ON ALL SEQUENCES IN SCHEMA public TO app_admin;

GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE customers TO app_writer;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE categories TO app_writer;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE products TO app_writer;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE warehouses TO app_writer;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE inventory TO app_writer;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE orders TO app_writer;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE order_items TO app_writer;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE shipments TO app_writer;
GRANT SELECT, INSERT ON TABLE audit_logs TO app_writer;

GRANT USAGE, SELECT, UPDATE ON ALL SEQUENCES IN SCHEMA public TO app_writer;

GRANT SELECT ON TABLE customers TO app_reader;
GRANT SELECT ON TABLE categories TO app_reader;
GRANT SELECT ON TABLE products TO app_reader;
GRANT SELECT ON TABLE warehouses TO app_reader;
GRANT SELECT ON TABLE inventory TO app_reader;
GRANT SELECT ON TABLE orders TO app_reader;
GRANT SELECT ON TABLE order_items TO app_reader;
GRANT SELECT ON TABLE shipments TO app_reader;
GRANT SELECT ON TABLE audit_logs TO app_reader;

INSERT INTO categories (category_name, description, parent_category_id, is_active)
VALUES
('Electronics', 'Devices and gadgets powered by electricity', NULL, TRUE),
('Computers', 'Desktop PCs, Laptops and Servers', 1, TRUE),
('Components', 'Computer parts like CPUs, GPUs, RAM, and Motherboards', 2, TRUE),
('Peripherals', 'Keyboards, Mice, Monitors and Printers', 2, TRUE),
('Smartphones', 'Mobile devices with advanced features', 1, TRUE);

INSERT INTO warehouses (warehouse_code, warehouse_name, address_street, address_city, address_state, address_postal_code, address_country, capacity_cubic_meters, is_operational)
VALUES
('WH-US-EAST-01', 'East Coast Distribution Center', '100 Logistics Blvd Suite A', 'Newark', 'New Jersey', '07114', 'United States', 15000.50, TRUE),
('WH-US-WEST-01', 'West Coast Fulfillment Hub', '500 Pacific Coast Hwy', 'Oakland', 'California', '94607', 'United States', 25000.75, TRUE),
('WH-EU-CENT-01', 'Central Europe Warehouse', 'Industriestrasse 12', 'Frankfurt', 'Hesse', '60311', 'Germany', 18500.00, TRUE);

INSERT INTO products (sku, product_name, category_id, price, cost, weight_kg, dimensions, tags, attributes)
VALUES
('PROD-CPU-001', 'NextGen Octa-Core Processor 4.2GHz', 3, 299.99, 150.00, 0.045, '3.75x3.75x0.5', ARRAY['cpu', 'octa-core', 'gaming', 'nextgen'], '{"socket": "LGA1700", "tdp_watts": 125, "architecture": "x86_64"}'::jsonb),
('PROD-GPU-002', 'UltraRealism RTX 16GB Graphics Card', 3, 799.99, 450.00, 1.250, '30x12x5.5', ARRAY['gpu', 'rtx', 'gaming', '16gb'], '{"interface": "PCIe 4.0", "memory_type": "GDDR6", "hdmi_ports": 2}'::jsonb),
('PROD-RAM-003', 'SpeedDaemon DDR5 32GB RAM Kit', 3, 129.99, 65.00, 0.080, '13.3x3.4x0.7', ARRAY['ram', 'ddr5', '32gb', 'desktop'], '{"speed_mhz": 6000, "latency": "CL30", "voltage": 1.35}'::jsonb),
('PROD-KBD-004', 'ClickyKeys Mechanical Gaming Keyboard', 4, 89.99, 35.00, 0.950, '44x13x3.8', ARRAY['keyboard', 'mechanical', 'rgb', 'gaming'], '{"switches": "Cherry MX Blue", "backlight": "RGB", "connection": "USB-C"}'::jsonb),
('PROD-PHN-005', 'ApexPhone Pro 256GB Carbon Gray', 5, 1099.99, 620.00, 0.204, '16.0x7.7x0.8', ARRAY['smartphone', '5g', 'oled', 'apex'], '{"screen_size": "6.7 inch", "storage_gb": 256, "battery_mah": 4500}'::jsonb);

INSERT INTO customers (first_name, last_name, email, phone, status, loyalty_points, metadata)
VALUES
('John', 'Doe', 'john.doe@example.com', '+1-555-019-2834', 'active', 250, '{"age": 34, "gender": "male", "signup_channel": "web"}'::jsonb),
('Jane', 'Smith', 'jane.smith@example.net', '+1-555-014-9821', 'active', 780, '{"age": 29, "gender": "female", "signup_channel": "app"}'::jsonb),
('Robert', 'Johnson', 'rjohnson@example.org', '+49-172-555-9012', 'active', 15, '{"age": 45, "gender": "male", "signup_channel": "referral"}'::jsonb),
('Emily', 'Davis', 'emily.davis@example.co.uk', NULL, 'suspended', 0, '{"reason": "policy_violation", "suspended_at": "2023-11-15"}'::jsonb),
('Michael', 'Wilson', 'mwilson@example.com', '+1-555-018-7261', 'pending', 50, '{"temp_approval": true}'::jsonb);

INSERT INTO inventory (product_id, warehouse_id, quantity_on_hand, quantity_reserved, reorder_level)
SELECT
    p.product_id,
    w.warehouse_id,
    (CASE WHEN w.warehouse_code LIKE '%US%' THEN 150 ELSE 80 END) AS quantity_on_hand,
    (CASE WHEN w.warehouse_code LIKE '%US%' THEN 15 ELSE 5 END) AS quantity_reserved,
    25 AS reorder_level
FROM products p
CROSS JOIN warehouses w;

INSERT INTO orders (customer_id, order_date, status, total_amount, tax_amount, shipping_amount, promo_code, discount_amount, shipping_address_street, shipping_address_city, shipping_address_state, shipping_address_postal_code, shipping_address_country)
VALUES
(
    1,
    CURRENT_TIMESTAMP - INTERVAL '10 days',
    'delivered',
    ((299.99 * 2 + 89.99) - 30.00) * 1.08 + 15.00,
    ((299.99 * 2 + 89.99) - 30.00) * 0.08,
    15.00,
    'WELCOME30',
    30.00,
    '123 Maple Ave',
    'Springfield',
    'Illinois',
    '62701',
    'United States'
),
(
    2,
    CURRENT_TIMESTAMP - INTERVAL '5 days',
    'shipped',
    ((1099.99 * 1 + 129.99 * 2) - 0.00) * 1.00 + 0.00,
    ((1099.99 * 1 + 129.99 * 2) - 0.00) * 0.00,
    0.00,
    NULL,
    0.00,
    '456 Pine Rd',
    'Oakland',
    'California',
    '94607',
    'United States'
),
(
    3,
    CURRENT_TIMESTAMP - INTERVAL '2 days',
    'processing',
    ((799.99 * 1) - 50.00) * 1.19 + 25.00,
    ((799.99 * 1) - 50.00) * 0.19,
    25.00,
    'EUR50',
    50.00,
    'Kaiserstrasse 45',
    'Frankfurt',
    'Hesse',
    '60311',
    'Germany'
);

INSERT INTO order_items (order_id, product_id, quantity, unit_price, discount_amount, tax_rate, total_item_amount)
VALUES
(1, 1, 2, 299.99, 20.00, 8.00, ((2 * 299.99) - 20.00) * 1.08),
(1, 4, 1, 89.99, 10.00, 8.00, ((1 * 89.99) - 10.00) * 1.08),
(2, 5, 1, 1099.99, 0.00, 0.00, ((1 * 1099.99) - 0.00) * 1.00),
(2, 3, 2, 129.99, 0.00, 0.00, ((2 * 129.99) - 0.00) * 1.00),
(3, 2, 1, 799.99, 50.00, 19.00, ((1 * 799.99) - 50.00) * 1.19);

INSERT INTO shipments (order_id, carrier, tracking_number, shipped_date, estimated_delivery, actual_delivery, shipping_status, weight_kg, shipping_cost)
VALUES
(
    1,
    'FedEx',
    'TRK-FEDEX-9981726354',
    CURRENT_TIMESTAMP - INTERVAL '9 days',
    CURRENT_TIMESTAMP - INTERVAL '6 days',
    CURRENT_TIMESTAMP - INTERVAL '6 days' + INTERVAL '4 hours',
    'delivered',
    1.040,
    12.50
),
(
    2,
    'UPS',
    'TRK-UPS-1102938475',
    CURRENT_TIMESTAMP - INTERVAL '4 days',
    CURRENT_TIMESTAMP - INTERVAL '1 day',
    NULL,
    'in_transit',
    0.368,
    8.75
);

INSERT INTO audit_logs (table_name, action_type, record_id, old_values, new_values, ip_address)
VALUES
(
    'customers',
    'INSERT',
    1,
    NULL,
    '{"customer_id": 1, "email": "john.doe@example.com", "first_name": "John", "last_name": "Doe"}'::jsonb,
    '192.168.1.10'
),
(
    'customers',
    'INSERT',
    2,
    NULL,
    '{"customer_id": 2, "email": "jane.smith@example.net", "first_name": "Jane", "last_name": "Smith"}'::jsonb,
    '192.168.1.11'
),
(
    'products',
    'UPDATE',
    3,
    '{"product_id": 3, "sku": "PROD-RAM-003", "price": 119.99}'::jsonb,
    '{"product_id": 3, "sku": "PROD-RAM-003", "price": 129.99}'::jsonb,
    '10.0.0.5'
);