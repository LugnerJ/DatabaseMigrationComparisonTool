DROP TABLE IF EXISTS shipments;
DROP TABLE IF EXISTS inventory_transactions;
DROP TABLE IF EXISTS order_items;
DROP TABLE IF EXISTS orders;
DROP TABLE IF EXISTS customers;
DROP TABLE IF EXISTS products;
DROP TABLE IF EXISTS categories;
DROP TABLE IF EXISTS suppliers;
DROP TABLE IF EXISTS warehouses;
DROP TABLE IF EXISTS regions;

DROP USER IF EXISTS erp_admin;
DROP USER IF EXISTS erp_analyst;
DROP USER IF EXISTS erp_app;

CREATE USER erp_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER erp_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER erp_app WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE regions (
    region_id SERIAL PRIMARY KEY,
    region_name VARCHAR(100) NOT NULL UNIQUE,
    region_code VARCHAR(10) NOT NULL UNIQUE,
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE warehouses (
    warehouse_id SERIAL PRIMARY KEY,
    region_id INTEGER NOT NULL,
    warehouse_name VARCHAR(150) NOT NULL,
    warehouse_address TEXT NOT NULL,
    max_capacity_cubic_meters NUMERIC(12, 2) NOT NULL,
    current_occupancy_percentage NUMERIC(5, 2) DEFAULT 0.00,
    created_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE suppliers (
    supplier_id SERIAL PRIMARY KEY,
    supplier_name VARCHAR(150) NOT NULL,
    contact_name VARCHAR(100),
    contact_email VARCHAR(150) NOT NULL UNIQUE,
    contact_phone VARCHAR(50),
    supplier_status VARCHAR(20) DEFAULT 'ACTIVE',
    created_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE categories (
    category_id SERIAL PRIMARY KEY,
    category_name VARCHAR(100) NOT NULL UNIQUE,
    category_description TEXT,
    created_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE products (
    product_id SERIAL PRIMARY KEY,
    category_id INTEGER NOT NULL,
    supplier_id INTEGER NOT NULL,
    product_name VARCHAR(200) NOT NULL,
    sku_code VARCHAR(50) NOT NULL UNIQUE,
    unit_price NUMERIC(10, 2) NOT NULL,
    discount_rate NUMERIC(4, 2) DEFAULT 0.00,
    current_stock_quantity INTEGER DEFAULT 0,
    minimum_required_stock INTEGER DEFAULT 10,
    is_discontinued BOOLEAN DEFAULT FALSE,
    created_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE customers (
    customer_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email_address VARCHAR(150) NOT NULL UNIQUE,
    phone_number VARCHAR(50),
    loyalty_points INTEGER DEFAULT 0,
    account_status VARCHAR(20) DEFAULT 'ACTIVE',
    registered_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE orders (
    order_id SERIAL PRIMARY KEY,
    customer_id INTEGER NOT NULL,
    order_date TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    order_status VARCHAR(30) DEFAULT 'PENDING',
    shipping_address TEXT NOT NULL,
    billing_address TEXT NOT NULL,
    total_tax_amount NUMERIC(10, 2) DEFAULT 0.00,
    total_discount_amount NUMERIC(10, 2) DEFAULT 0.00,
    net_amount NUMERIC(10, 2) DEFAULT 0.00,
    gross_amount NUMERIC(10, 2) DEFAULT 0.00
);

CREATE TABLE order_items (
    order_item_id SERIAL PRIMARY KEY,
    order_id INTEGER NOT NULL,
    product_id INTEGER NOT NULL,
    quantity_ordered INTEGER NOT NULL,
    unit_price_at_sale NUMERIC(10, 2) NOT NULL,
    discount_applied NUMERIC(4, 2) DEFAULT 0.00,
    line_total_amount NUMERIC(10, 2) NOT NULL
);

CREATE TABLE inventory_transactions (
    transaction_id SERIAL PRIMARY KEY,
    warehouse_id INTEGER NOT NULL,
    product_id INTEGER NOT NULL,
    transaction_type VARCHAR(20) NOT NULL,
    quantity_changed INTEGER NOT NULL,
    transaction_timestamp TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    authorized_by VARCHAR(100)
);

CREATE TABLE shipments (
    shipment_id SERIAL PRIMARY KEY,
    order_id INTEGER NOT NULL,
    warehouse_id INTEGER NOT NULL,
    shipment_date TIMESTAMP WITHOUT TIME ZONE,
    estimated_delivery TIMESTAMP WITHOUT TIME ZONE,
    carrier_name VARCHAR(100),
    tracking_number VARCHAR(100) UNIQUE,
    shipment_status VARCHAR(30) DEFAULT 'PREPARING'
);

ALTER TABLE warehouses ADD CONSTRAINT fk_warehouses_regions FOREIGN KEY (region_id) REFERENCES regions (region_id) ON DELETE CASCADE;
ALTER TABLE products ADD CONSTRAINT fk_products_categories FOREIGN KEY (category_id) REFERENCES categories (category_id) ON DELETE CASCADE;
ALTER TABLE products ADD CONSTRAINT fk_products_suppliers FOREIGN KEY (supplier_id) REFERENCES suppliers (supplier_id) ON DELETE CASCADE;
ALTER TABLE orders ADD CONSTRAINT fk_orders_customers FOREIGN KEY (customer_id) REFERENCES customers (customer_id) ON DELETE CASCADE;
ALTER TABLE order_items ADD CONSTRAINT fk_order_items_orders FOREIGN KEY (order_id) REFERENCES orders (order_id) ON DELETE CASCADE;
ALTER TABLE order_items ADD CONSTRAINT fk_order_items_products FOREIGN KEY (product_id) REFERENCES products (product_id) ON DELETE CASCADE;
ALTER TABLE inventory_transactions ADD CONSTRAINT fk_inv_trans_warehouses FOREIGN KEY (warehouse_id) REFERENCES warehouses (warehouse_id) ON DELETE CASCADE;
ALTER TABLE inventory_transactions ADD CONSTRAINT fk_inv_trans_products FOREIGN KEY (product_id) REFERENCES products (product_id) ON DELETE CASCADE;
ALTER TABLE shipments ADD CONSTRAINT fk_shipments_orders FOREIGN KEY (order_id) REFERENCES orders (order_id) ON DELETE CASCADE;
ALTER TABLE shipments ADD CONSTRAINT fk_shipments_warehouses FOREIGN KEY (warehouse_id) REFERENCES warehouses (warehouse_id) ON DELETE CASCADE;

CREATE INDEX IF NOT EXISTS idx_products_sku ON products (sku_code);
CREATE INDEX IF NOT EXISTS idx_orders_customer_id ON orders (customer_id);
CREATE INDEX IF NOT EXISTS idx_order_items_order_id ON order_items (order_id);
CREATE INDEX IF NOT EXISTS idx_inventory_trans_product_id ON inventory_transactions (product_id);

INSERT INTO regions (region_name, region_code, is_active) VALUES
('North America', 'NA', TRUE),
('Europe, Middle East, Africa', 'EMEA', TRUE),
('Asia Pacific', 'APAC', TRUE),
('Latin America', 'LATAM', FALSE);

INSERT INTO warehouses (region_id, warehouse_name, warehouse_address, max_capacity_cubic_meters, current_occupancy_percentage) VALUES
(1, 'Chicago Logistics Hub', '100 Windy City Blvd, Chicago, IL, USA', 50000.00, 0.00),
(1, 'Silicon Valley Depot', '500 Innovation Way, San Jose, CA, USA', 35000.00, 0.00),
(2, 'Frankfurt Distribution Center', 'Industriestrasse 12, Frankfurt, Germany', 60000.00, 0.00),
(3, 'Singapore Gateway', '88 Changi Cargo Road, Singapore', 45000.00, 0.00);

INSERT INTO suppliers (supplier_name, contact_name, contact_email, contact_phone, supplier_status) VALUES
('Global Tech Parts Inc.', 'John Doe', 'john.doe@globaltechparts.com', '+1-555-0199', 'ACTIVE'),
('EuroLogistics Materials', 'Hans Müller', 'hans.mueller@eurologmaterials.de', '+49-69-123456', 'ACTIVE'),
('Pacific Semiconductor Corp', 'Akira Tanaka', 'a.tanaka@pacificsemi.co.jp', '+81-3-1234-5678', 'ACTIVE'),
('Legacy Supply Co.', 'Robert Smith', 'r.smith@legacysupply.com', '+1-555-0244', 'SUSPENDED');

INSERT INTO categories (category_name, category_description) VALUES
('Microcontrollers', 'Programmable chips for automation and control systems'),
('Sensors', 'Environmental, motion, and optical sensor modules'),
('Power Supplies', 'AC/DC converters, batteries, and power regulators'),
('Optoelectronics', 'LEDs, displays, and fiber optic transceivers'),
('Cables and Connectors', 'Industrial grade wiring and interface connectors');

INSERT INTO products (category_id, supplier_id, product_name, sku_code, unit_price, discount_rate, current_stock_quantity, minimum_required_stock, is_discontinued) VALUES
(1, 1, 'STM32F4 Discovery Board', 'MCU-STM32-001', 25.50, 0.05, 0, 100, FALSE),
(1, 3, 'Arduino Uno R3 Clone', 'MCU-ARD-003', 12.00, 0.00, 0, 200, FALSE),
(2, 1, 'DHT22 Temp & Humidity Sensor', 'SEN-DHT-022', 4.50, 0.10, 0, 500, FALSE),
(2, 2, 'HC-SR04 Ultrasonic Distance Sensor', 'SEN-USR-004', 2.20, 0.00, 0, 400, FALSE),
(3, 2, 'Mean Well 12V 5A Power Supply', 'PWR-MW-12V5A', 18.75, 0.00, 0, 50, FALSE),
(4, 3, '0.96 inch OLED I2C Display', 'OPT-OLED-096', 3.80, 0.08, 0, 150, FALSE),
(5, 4, 'USB-C to USB-A Cable 1m', 'CAB-USBC-1M', 1.50, 0.00, 0, 100, TRUE);

INSERT INTO customers (first_name, last_name, email_address, phone_number, loyalty_points, account_status) VALUES
('Alice', 'Johnson', 'alice.johnson@example.com', '+1-555-1001', 120, 'ACTIVE'),
('Bob', 'Smith', 'bob.smith@example.com', '+1-555-1002', 45, 'ACTIVE'),
('Charlie', 'Brown', 'charlie.brown@example.com', '+1-555-1003', 310, 'ACTIVE'),
('Diana', 'Prince', 'diana.prince@example.com', '+1-555-1004', 0, 'SUSPENDED');

INSERT INTO orders (customer_id, order_date, order_status, shipping_address, billing_address, total_tax_amount, total_discount_amount, net_amount, gross_amount) VALUES
(1, '2023-10-01 10:30:00', 'DELIVERED', '123 Maple St, Seattle, WA, USA', '123 Maple St, Seattle, WA, USA', 0.00, 0.00, 0.00, 0.00),
(2, '2023-10-02 14:15:00', 'SHIPPED', '456 Oak Rd, Austin, TX, USA', '456 Oak Rd, Austin, TX, USA', 0.00, 0.00, 0.00, 0.00),
(3, '2023-10-03 09:00:00', 'PROCESSING', '789 Pine Ln, Denver, CO, USA', '789 Pine Ln, Denver, CO, USA', 0.00, 0.00, 0.00, 0.00);

INSERT INTO order_items (order_id, product_id, quantity_ordered, unit_price_at_sale, discount_applied, line_total_amount) VALUES
(1, 1, 4, 25.50, 0.05, 96.90),
(1, 3, 10, 4.50, 0.10, 40.50),
(2, 5, 2, 18.75, 0.00, 37.50),
(3, 1, 10, 25.50, 0.05, 242.25),
(3, 6, 20, 3.80, 0.08, 69.92);

INSERT INTO inventory_transactions (warehouse_id, product_id, transaction_type, quantity_changed, authorized_by) VALUES
(1, 1, 'INCOMING', 1500, 'Warehouse Mgr Steve'),
(1, 1, 'OUTGOING', -14, 'System Auto-Deduction'),
(2, 3, 'INCOMING', 5000, 'Warehouse Mgr Helen'),
(2, 3, 'OUTGOING', -10, 'System Auto-Deduction'),
(3, 5, 'INCOMING', 500, 'Warehouse Mgr Klaus');

INSERT INTO shipments (order_id, warehouse_id, shipment_date, estimated_delivery, carrier_name, tracking_number, shipment_status) VALUES
(1, 1, '2023-10-01 14:00:00', '2023-10-04 18:00:00', 'FedEx', 'TRK-FEDEX-99812', 'DELIVERED'),
(2, 1, '2023-10-02 16:30:00', '2023-10-05 18:00:00', 'UPS', 'TRK-UPS-77215', 'SHIPPED');

WITH order_totals AS (
    SELECT 
        order_id,
        SUM(line_total_amount) AS calculated_net,
        SUM(line_total_amount) * 0.10 AS calculated_tax,
        SUM(quantity_ordered * unit_price_at_sale * discount_applied) AS calculated_discount
    FROM order_items
    GROUP BY order_id
)
UPDATE orders o
SET 
    net_amount = ot.calculated_net,
    total_discount_amount = ot.calculated_discount,
    total_tax_amount = ot.calculated_tax,
    gross_amount = ot.calculated_net + ot.calculated_tax
FROM order_totals ot
WHERE o.order_id = ot.order_id;

WITH warehouse_occupancy AS (
    SELECT 
        it.warehouse_id,
        SUM(ABS(it.quantity_changed) * 0.05) AS total_volume_used
    FROM inventory_transactions it
    GROUP BY it.warehouse_id
)
UPDATE warehouses w
SET current_occupancy_percentage = LEAST(
    (wo.total_volume_used / w.max_capacity_cubic_meters) * 100.0,
    100.00
)
FROM warehouse_occupancy wo
WHERE w.warehouse_id = wo.warehouse_id;

WITH stock_sync AS (
    SELECT 
        product_id,
        SUM(quantity_changed) AS net_stock
    FROM inventory_transactions
    GROUP BY product_id
)
UPDATE products p
SET current_stock_quantity = COALESCE(ss.net_stock, 0)
FROM stock_sync ss
WHERE p.product_id = ss.product_id;

REVOKE CREATE ON SCHEMA public FROM PUBLIC;

GRANT USAGE ON SCHEMA public TO erp_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO erp_admin;
GRANT USAGE, SELECT, UPDATE ON ALL SEQUENCES IN SCHEMA public TO erp_admin;

GRANT USAGE ON SCHEMA public TO erp_analyst;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO erp_analyst;
GRANT SELECT ON ALL SEQUENCES IN SCHEMA public TO erp_analyst;

GRANT USAGE ON SCHEMA public TO erp_app;
GRANT SELECT, INSERT, UPDATE ON TABLE orders, order_items, customers, products, inventory_transactions, shipments TO erp_app;
GRANT SELECT ON TABLE categories, suppliers, warehouses, regions TO erp_app;
GRANT USAGE, SELECT, UPDATE ON ALL SEQUENCES IN SCHEMA public TO erp_app;