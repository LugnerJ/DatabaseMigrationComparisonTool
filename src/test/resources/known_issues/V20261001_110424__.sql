-- PostgreSQL 16 Database Migration
-- Target: Complex Inventory, E-commerce, and Logistics System Schema

-- Cleanup existing relations in strict order of dependencies (avoiding DROP CASCADE)
DROP TABLE IF EXISTS shipment_items;
DROP TABLE IF EXISTS shipping_manifests;
DROP TABLE IF EXISTS order_items;
DROP TABLE IF EXISTS orders;
DROP TABLE IF EXISTS product_inventory;
DROP TABLE IF EXISTS products;
DROP TABLE IF EXISTS customers;
DROP TABLE IF EXISTS warehouses;
DROP TABLE IF EXISTS system_logs;

-- Clean up existing users
DROP USER IF EXISTS migration_app_user;
DROP USER IF EXISTS migration_reporting_user;

-- Create users with required secure password
CREATE USER migration_app_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER migration_reporting_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

-- Create Warehouses Table
CREATE TABLE warehouses (
    warehouse_id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    code VARCHAR(50) UNIQUE NOT NULL,
    address TEXT NOT NULL,
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

-- Create Customers Table
CREATE TABLE customers (
    customer_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    phone VARCHAR(50),
    metadata JSONB DEFAULT '{}'::jsonb,
    reward_points INTEGER DEFAULT 0,
    status VARCHAR(50) DEFAULT 'ACTIVE' CHECK (status IN ('ACTIVE', 'SUSPENDED', 'INACTIVE')),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

-- Create Products Table
CREATE TABLE products (
    product_id SERIAL PRIMARY KEY,
    sku VARCHAR(100) UNIQUE NOT NULL,
    name VARCHAR(255) NOT NULL,
    description TEXT,
    price NUMERIC(12, 2) NOT NULL CHECK (price >= 0),
    cost NUMERIC(12, 2) NOT NULL CHECK (cost >= 0),
    weight_kg NUMERIC(8, 3) DEFAULT 0.000 CHECK (weight_kg >= 0),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

-- Create Product Inventory Table (Bridge Table with stock counts)
CREATE TABLE product_inventory (
    inventory_id SERIAL PRIMARY KEY,
    product_id INTEGER REFERENCES products(product_id) ON DELETE CASCADE,
    warehouse_id INTEGER REFERENCES warehouses(warehouse_id) ON DELETE CASCADE,
    quantity INTEGER NOT NULL DEFAULT 0 CHECK (quantity >= 0),
    reserved_quantity INTEGER NOT NULL DEFAULT 0 CHECK (reserved_quantity >= 0),
    last_restocked TIMESTAMP WITH TIME ZONE,
    CONSTRAINT unique_product_warehouse UNIQUE(product_id, warehouse_id)
);

-- Create Orders Table
CREATE TABLE orders (
    order_id SERIAL PRIMARY KEY,
    customer_id INTEGER REFERENCES customers(customer_id) ON DELETE CASCADE,
    order_number VARCHAR(100) UNIQUE NOT NULL,
    total_amount NUMERIC(12, 2) NOT NULL DEFAULT 0.00 CHECK (total_amount >= 0),
    tax_amount NUMERIC(12, 2) NOT NULL DEFAULT 0.00 CHECK (tax_amount >= 0),
    status VARCHAR(50) DEFAULT 'PENDING' CHECK (status IN ('PENDING', 'PROCESSING', 'SHIPPED', 'DELIVERED', 'CANCELLED')),
    shipping_address TEXT NOT NULL,
    order_date TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

-- Create Order Items Table
CREATE TABLE order_items (
    order_item_id SERIAL PRIMARY KEY,
    order_id INTEGER REFERENCES orders(order_id) ON DELETE CASCADE,
    product_id INTEGER REFERENCES products(product_id) ON DELETE CASCADE,
    quantity INTEGER NOT NULL CHECK (quantity > 0),
    unit_price NUMERIC(12, 2) NOT NULL CHECK (unit_price >= 0),
    discount_amount NUMERIC(12, 2) DEFAULT 0.00 CHECK (discount_amount >= 0)
);

-- Create Shipping Manifests Table
CREATE TABLE shipping_manifests (
    manifest_id SERIAL PRIMARY KEY,
    carrier_name VARCHAR(150) NOT NULL,
    tracking_number VARCHAR(150) UNIQUE NOT NULL,
    shipped_at TIMESTAMP WITH TIME ZONE,
    estimated_delivery TIMESTAMP WITH TIME ZONE,
    actual_delivery TIMESTAMP WITH TIME ZONE,
    status VARCHAR(50) DEFAULT 'MANIFESTED' CHECK (status IN ('MANIFESTED', 'IN_TRANSIT', 'OUT_FOR_DELIVERY', 'DELIVERED', 'EXCEPTION'))
);

-- Create Shipment Items Table (Bridge linking order items to manifests)
CREATE TABLE shipment_items (
    shipment_item_id SERIAL PRIMARY KEY,
    order_item_id INTEGER REFERENCES order_items(order_item_id) ON DELETE CASCADE,
    manifest_id INTEGER REFERENCES shipping_manifests(manifest_id) ON DELETE CASCADE,
    shipped_quantity INTEGER NOT NULL CHECK (shipped_quantity > 0)
);

-- Create System Logs Table
CREATE TABLE system_logs (
    log_id BIGSERIAL PRIMARY KEY,
    log_level VARCHAR(20) NOT NULL CHECK (log_level IN ('DEBUG', 'INFO', 'WARNING', 'ERROR', 'FATAL')),
    message TEXT NOT NULL,
    context JSONB DEFAULT '{}'::jsonb,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

-- Perform safe schema alterations using AUTO COMMIT (adding audit columns)
ALTER TABLE customers ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE products ADD COLUMN internal_notes TEXT;
ALTER TABLE orders ADD COLUMN promo_code VARCHAR(50);
ALTER TABLE shipping_manifests ADD COLUMN return_label_status VARCHAR(50) DEFAULT 'NOT_REQUESTED';

-- Seed initial warehouses
INSERT INTO warehouses (name, code, address, is_active) VALUES
('Central Distribution Center', 'CDC-01', '100 Logistics Blvd, Chicago, IL 60601', TRUE),
('West Coast Fulfillment', 'WCF-02', '500 Pacific Coast Hwy, Los Angeles, CA 90001', TRUE),
('East Coast Hub', 'ECH-03', '250 Atlantic Ave, Boston, MA 02110', TRUE),
('Southern Regional Depot', 'SRD-04', '750 Peachtree St NE, Atlanta, GA 30308', FALSE);

-- Seed initial customer database with rich metadata expressions
INSERT INTO customers (first_name, last_name, email, phone, metadata, reward_points, status) VALUES
('John', 'Doe', 'john.doe@example.com', '555-0199', '{"tier": "gold", "preferences": {"newsletter": true}}'::jsonb, 1500, 'ACTIVE'),
('Jane', 'Smith', 'jane.smith@example.com', '555-0145', '{"tier": "silver", "preferences": {"newsletter": false}}'::jsonb, 450, 'ACTIVE'),
('Robert', 'Johnson', 'robert.johnson@example.com', '555-0172', '{"tier": "platinum", "preferences": {"newsletter": true}}'::jsonb, 8200, 'ACTIVE'),
('Emily', 'Davis', 'emily.davis@example.com', NULL, '{"tier": "none", "preferences": {}}'::jsonb, 0, 'INACTIVE'),
('Michael', 'Wilson', 'michael.wilson@example.com', '555-0133', '{"tier": "gold", "preferences": {"newsletter": true}}'::jsonb, 1200, 'SUSPENDED');

-- Seed initial product catalog
INSERT INTO products (sku, name, description, price, cost, weight_kg) VALUES
('TECH-LAP-001', 'High-Performance Laptop', '15-inch development workstation with 32GB RAM', 1499.99, 950.00, 1.850),
('TECH-MOU-002', 'Ergonomic Wireless Mouse', 'Rechargeable multi-device optical mouse', 79.99, 25.50, 0.120),
('TECH-MON-003', '34-inch Curved UltraWide Monitor', '4K resolution IPS workstation display', 549.99, 320.00, 6.400),
('OFF-CHR-004', 'Premium Ergonomic Office Chair', 'Fully adjustable lumbar support with mesh back', 349.99, 180.00, 15.200),
('OFF-DSK-005', 'Electric Standing Desk', 'Dual motor height adjustable smart desk', 499.99, 290.00, 24.500);

-- Dynamically map initial stock distributions
INSERT INTO product_inventory (product_id, warehouse_id, quantity, reserved_quantity, last_restocked)
SELECT p.product_id, w.warehouse_id, 150, 5, CURRENT_TIMESTAMP
FROM products p, warehouses w
WHERE w.code IN ('CDC-01', 'WCF-02');

INSERT INTO product_inventory (product_id, warehouse_id, quantity, reserved_quantity, last_restocked)
SELECT p.product_id, w.warehouse_id, 50, 0, CURRENT_TIMESTAMP
FROM products p, warehouses w
WHERE w.code = 'ECH-03';

-- Seed initial order transactions using subqueries
INSERT INTO orders (customer_id, order_number, total_amount, tax_amount, status, shipping_address) VALUES
((SELECT customer_id FROM customers WHERE email = 'john.doe@example.com'), 'ORD-2023-0001', 1579.98, 80.00, 'PROCESSING', '100 Main St, Apt 4B, New York, NY 10001'),
((SELECT customer_id FROM customers WHERE email = 'jane.smith@example.com'), 'ORD-2023-0002', 429.98, 22.50, 'SHIPPED', '456 Oak Ave, San Francisco, CA 94102'),
((SELECT customer_id FROM customers WHERE email = 'robert.johnson@example.com'), 'ORD-2023-0003', 1049.98, 55.00, 'PENDING', '789 Pine Rd, Seattle, WA 98101');

-- Seed associated order line items
INSERT INTO order_items (order_id, product_id, quantity, unit_price, discount_amount) VALUES
((SELECT order_id FROM orders WHERE order_number = 'ORD-2023-0001'), (SELECT product_id FROM products WHERE sku = 'TECH-LAP-001'), 1, 1499.99, 0.00),
((SELECT order_id FROM orders WHERE order_number = 'ORD-2023-0001'), (SELECT product_id FROM products WHERE sku = 'TECH-MOU-002'), 1, 79.99, 0.00),
((SELECT order_id FROM orders WHERE order_number = 'ORD-2023-0002'), (SELECT product_id FROM products WHERE sku = 'OFF-CHR-004'), 1, 349.99, 0.00),
((SELECT order_id FROM orders WHERE order_number = 'ORD-2023-0002'), (SELECT product_id FROM products WHERE sku = 'TECH-MOU-002'), 1, 79.99, 0.00),
((SELECT order_id FROM orders WHERE order_number = 'ORD-2023-0003'), (SELECT product_id FROM products WHERE sku = 'TECH-MON-003'), 1, 549.99, 50.00),
((SELECT order_id FROM orders WHERE order_number = 'ORD-2023-0003'), (SELECT product_id FROM products WHERE sku = 'OFF-DSK-005'), 1, 499.99, 0.00);

-- Seed shipping manifest records
INSERT INTO shipping_manifests (carrier_name, tracking_number, shipped_at, estimated_delivery, actual_delivery, status) VALUES
('FedEx', '123456789012', CURRENT_TIMESTAMP - INTERVAL '2 days', CURRENT_TIMESTAMP + INTERVAL '2 days', NULL, 'IN_TRANSIT'),
('DHL Express', '987654321098', CURRENT_TIMESTAMP - INTERVAL '4 days', CURRENT_TIMESTAMP - INTERVAL '1 day', CURRENT_TIMESTAMP - INTERVAL '1 day', 'DELIVERED');

-- Link shipment items to manifests
INSERT INTO shipment_items (order_item_id, manifest_id, shipped_quantity) VALUES
((SELECT order_item_id FROM order_items WHERE order_id = (SELECT order_id FROM orders WHERE order_number = 'ORD-2023-0002') AND product_id = (SELECT product_id FROM products WHERE sku = 'OFF-CHR-004')), (SELECT manifest_id FROM shipping_manifests WHERE tracking_number = '987654321098'), 1),
((SELECT order_item_id FROM order_items WHERE order_id = (SELECT order_id FROM orders WHERE order_number = 'ORD-2023-0002') AND product_id = (SELECT product_id FROM products WHERE sku = 'TECH-MOU-002')), (SELECT manifest_id FROM shipping_manifests WHERE tracking_number = '987654321098'), 1);

-- Record system initialization log trace
INSERT INTO system_logs (log_level, message, context) VALUES
('INFO', 'Migration successfully completed. Core tables initialized.', '{"scope": "schema_migration", "status": "success"}'::jsonb),
('WARNING', 'Warehouse Southern Regional Depot (SRD-04) was initialized with inactive state.', '{"scope": "warehouse_init", "warehouse_code": "SRD-04"}'::jsonb);

-- Grant privileges to application user
GRANT USAGE ON SCHEMA public TO migration_app_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO migration_app_user;
GRANT USAGE, SELECT, UPDATE ON ALL SEQUENCES IN SCHEMA public TO migration_app_user;

-- Grant privileges to reporting user
GRANT USAGE ON SCHEMA public TO migration_reporting_user;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO migration_reporting_user;