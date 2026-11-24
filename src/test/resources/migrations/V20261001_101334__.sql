DROP TABLE IF EXISTS order_items;
DROP TABLE IF EXISTS orders;
DROP TABLE IF EXISTS inventories;
DROP TABLE IF EXISTS products;
DROP TABLE IF EXISTS warehouses;
DROP TABLE IF EXISTS customers;
DROP TABLE IF EXISTS categories;
DROP TABLE IF EXISTS audit_logs;

DROP ROLE IF EXISTS app_reporter;
DROP ROLE IF EXISTS app_editor;

CREATE ROLE app_reporter WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE app_editor WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE categories (
    category_id SERIAL PRIMARY KEY,
    category_name VARCHAR(150) NOT NULL UNIQUE,
    description TEXT,
    created_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    meta_data JSONB
);

CREATE TABLE customers (
    customer_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) NOT NULL UNIQUE,
    phone_number VARCHAR(50),
    date_of_birth DATE,
    loyalty_points INTEGER DEFAULT 0,
    created_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    profile_settings JSONB,
    is_premium BOOLEAN DEFAULT FALSE
);

CREATE TABLE warehouses (
    warehouse_id SERIAL PRIMARY KEY,
    warehouse_name VARCHAR(150) NOT NULL,
    location_address TEXT NOT NULL,
    contact_email VARCHAR(255),
    capacity_cubic_meters NUMERIC(10, 2),
    is_operating BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE products (
    product_id SERIAL PRIMARY KEY,
    category_id INTEGER REFERENCES categories(category_id) ON DELETE CASCADE,
    sku VARCHAR(100) NOT NULL UNIQUE,
    product_name VARCHAR(255) NOT NULL,
    short_description VARCHAR(500),
    long_description TEXT,
    price_usd NUMERIC(12, 2) NOT NULL,
    cost_usd NUMERIC(12, 2) NOT NULL,
    weight_kg NUMERIC(8, 3),
    is_available BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE inventories (
    inventory_id SERIAL PRIMARY KEY,
    product_id INTEGER REFERENCES products(product_id) ON DELETE CASCADE,
    warehouse_id INTEGER REFERENCES warehouses(warehouse_id) ON DELETE CASCADE,
    quantity_on_hand INTEGER NOT NULL DEFAULT 0,
    quantity_reserved INTEGER NOT NULL DEFAULT 0,
    reorder_threshold INTEGER NOT NULL DEFAULT 10,
    last_stock_take TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE orders (
    order_id SERIAL PRIMARY KEY,
    customer_id INTEGER REFERENCES customers(customer_id) ON DELETE CASCADE,
    order_date TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    order_status VARCHAR(50) DEFAULT 'Pending',
    shipping_address TEXT NOT NULL,
    billing_address TEXT NOT NULL,
    subtotal_amount NUMERIC(15, 2) NOT NULL DEFAULT 0.00,
    tax_amount NUMERIC(15, 2) NOT NULL DEFAULT 0.00,
    shipping_cost NUMERIC(15, 2) NOT NULL DEFAULT 0.00,
    total_amount NUMERIC(15, 2) NOT NULL DEFAULT 0.00,
    payment_method VARCHAR(50),
    estimated_delivery_date DATE
);

CREATE TABLE order_items (
    order_item_id SERIAL PRIMARY KEY,
    order_id INTEGER REFERENCES orders(order_id) ON DELETE CASCADE,
    product_id INTEGER REFERENCES products(product_id) ON DELETE CASCADE,
    quantity INTEGER NOT NULL,
    unit_price NUMERIC(12, 2) NOT NULL,
    discount_amount NUMERIC(12, 2) DEFAULT 0.00,
    total_price NUMERIC(12, 2) NOT NULL,
    is_returned BOOLEAN DEFAULT FALSE
);

CREATE TABLE audit_logs (
    audit_log_id SERIAL PRIMARY KEY,
    table_name VARCHAR(100) NOT NULL,
    action_type VARCHAR(50) NOT NULL,
    old_row_data JSONB,
    new_row_data JSONB,
    performed_by VARCHAR(100),
    logged_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

INSERT INTO categories (category_name, description, meta_data) VALUES
('Electronics', 'Gadgets, devices, and computing hardware', '{"vat_rate": 0.20, "requires_serial_number": true}'),
('Apparel', 'Clothing, footwear, and accessories', '{"vat_rate": 0.08, "requires_serial_number": false}'),
('Home & Kitchen', 'Furniture, cookware, and domestic appliances', '{"vat_rate": 0.15, "requires_serial_number": false}'),
('Automotive', 'Car parts, accessories, and maintenance tools', '{"vat_rate": 0.19, "requires_serial_number": true}'),
('Books', 'Physical and electronic books', '{"vat_rate": 0.05, "requires_serial_number": false}');

INSERT INTO customers (first_name, last_name, email, phone_number, date_of_birth, loyalty_points, profile_settings, is_premium) VALUES
('John', 'Doe', 'john.doe@example.com', '+15550101', '1985-05-15', 120, '{"theme": "dark", "notifications": {"email": true, "sms": false}}', true),
('Jane', 'Smith', 'jane.smith@example.com', '+15550102', '1990-09-20', 45, '{"theme": "light", "notifications": {"email": true, "sms": true}}', false),
('Robert', 'Johnson', 'robert.j@example.com', '+15550103', '1978-12-01', 500, '{"theme": "dark", "notifications": {"email": false, "sms": false}}', true),
('Emily', 'Davis', 'emily.davis@example.com', '+15550104', '1995-03-10', 10, '{"theme": "light", "notifications": {"email": true, "sms": false}}', false),
('Michael', 'Wilson', 'michael.w@example.com', '+15550105', '1982-07-25', 250, '{"theme": "dark", "notifications": {"email": true, "sms": true}}', true);

INSERT INTO warehouses (warehouse_name, location_address, contact_email, capacity_cubic_meters, is_operating) VALUES
('East Coast Logistics Hub', '100 Shipping Way, Newark, NJ 07101', 'east_hub@logistics.example.com', 15000.00, true),
('West Coast Fulfillment', '500 Port Blvd, Oakland, CA 94601', 'west_fulfillment@logistics.example.com', 25000.00, true),
('Central Midwest Depot', '300 Railway St, Chicago, IL 60601', 'midwest_depot@logistics.example.com', 18000.00, true);

INSERT INTO products (category_id, sku, product_name, short_description, long_description, price_usd, cost_usd, weight_kg, is_available) VALUES
(1, 'ELEC-SMRT-001', 'Smartphone Alpha', 'Next-gen smartphone with 128GB storage', 'This smartphone features a 6.5 inch OLED display, high performance processor, and triple lens camera system.', 799.99, 450.00, 0.189, true),
(1, 'ELEC-CHRG-002', 'Wireless Charger Pad', 'Fast wireless charger 15W', 'Sleek, non-slip design wireless charging pad compatible with all Qi-enabled devices.', 29.99, 10.00, 0.085, true),
(2, 'APPR-SHRT-003', 'Premium Cotton T-Shirt', '100% organic cotton t-shirt', 'Breathable and highly durable t-shirt made with ethically sourced organic cotton.', 24.99, 6.50, 0.150, true),
(3, 'HOME-KNFE-004', 'Chef Knife 8-inch', 'Professional grade high-carbon steel knife', 'Hand-forged German steel chef knife, perfectly balanced with ergonomic handle.', 89.99, 35.00, 0.220, true),
(5, 'BOOK-DBMS-005', 'Database Systems Textbook', 'Comprehensive guide to modern database concepts', 'A complete academic resource covering relational databases, SQL syntax, index construction, and distributed query engines.', 120.00, 45.00, 1.100, true);

INSERT INTO inventories (product_id, warehouse_id, quantity_on_hand, quantity_reserved, reorder_threshold) VALUES
(1, 1, 150, 12, 20),
(1, 2, 200, 5, 20),
(2, 1, 500, 45, 50),
(3, 2, 350, 0, 30),
(4, 1, 80, 8, 15),
(5, 3, 120, 15, 10);

INSERT INTO orders (customer_id, order_status, shipping_address, billing_address, subtotal_amount, tax_amount, shipping_cost, total_amount, payment_method, estimated_delivery_date) VALUES
(1, 'Shipped', '123 Maple St, Boston, MA 02108', '123 Maple St, Boston, MA 02108', 829.98, 165.99, 15.00, 1010.97, 'Credit Card', '2023-11-05'),
(2, 'Pending', '456 Oak Ave, Seattle, WA 98101', '456 Oak Ave, Seattle, WA 98101', 24.99, 2.00, 5.99, 32.98, 'PayPal', '2023-11-10'),
(3, 'Completed', '789 Pine Rd, Austin, TX 78701', '789 Pine Rd, Austin, TX 78701', 209.99, 31.50, 0.00, 241.49, 'Bank Transfer', '2023-10-28');

INSERT INTO order_items (order_id, product_id, quantity, unit_price, discount_amount, total_price) VALUES
(1, 1, 1, 799.99, 0.00, 799.99),
(1, 2, 1, 29.99, 0.00, 29.99),
(2, 3, 1, 24.99, 0.00, 24.99),
(3, 4, 1, 89.99, 0.00, 89.99),
(3, 5, 1, 120.00, 0.00, 120.00);

INSERT INTO audit_logs (table_name, action_type, old_row_data, new_row_data, performed_by) VALUES
('products', 'INSERT', NULL, '{"product_id": 1, "sku": "ELEC-SMRT-001", "price_usd": 799.99}', 'migration_system'),
('products', 'INSERT', NULL, '{"product_id": 2, "sku": "ELEC-CHRG-002", "price_usd": 29.99}', 'migration_system'),
('products', 'INSERT', NULL, '{"product_id": 3, "sku": "APPR-SHRT-003", "price_usd": 24.99}', 'migration_system'),
('products', 'INSERT', NULL, '{"product_id": 4, "sku": "HOME-KNFE-004", "price_usd": 89.99}', 'migration_system'),
('products', 'INSERT', NULL, '{"product_id": 5, "sku": "BOOK-DBMS-005", "price_usd": 120.00}', 'migration_system');

UPDATE products SET short_description = 'PROMOTION - ' || short_description WHERE price_usd > 100.00;
UPDATE inventories SET quantity_reserved = quantity_reserved + 1 WHERE quantity_on_hand > 100;

REVOKE ALL ON ALL TABLES IN SCHEMA public FROM app_reporter;
REVOKE ALL ON ALL TABLES IN SCHEMA public FROM app_editor;

GRANT SELECT ON categories TO app_reporter;
GRANT SELECT ON customers TO app_reporter;
GRANT SELECT ON warehouses TO app_reporter;
GRANT SELECT ON products TO app_reporter;
GRANT SELECT ON inventories TO app_reporter;
GRANT SELECT ON orders TO app_reporter;
GRANT SELECT ON order_items TO app_reporter;
GRANT SELECT ON audit_logs TO app_reporter;

GRANT SELECT, INSERT, UPDATE, DELETE ON categories TO app_editor;
GRANT SELECT, INSERT, UPDATE, DELETE ON customers TO app_editor;
GRANT SELECT, INSERT, UPDATE, DELETE ON warehouses TO app_editor;
GRANT SELECT, INSERT, UPDATE, DELETE ON products TO app_editor;
GRANT SELECT, INSERT, UPDATE, DELETE ON inventories TO app_editor;
GRANT SELECT, INSERT, UPDATE, DELETE ON orders TO app_editor;
GRANT SELECT, INSERT, UPDATE, DELETE ON order_items TO app_editor;
GRANT SELECT, INSERT, UPDATE, DELETE ON audit_logs TO app_editor;

GRANT USAGE, SELECT, UPDATE ON ALL SEQUENCES IN SCHEMA public TO app_editor;
GRANT SELECT ON ALL SEQUENCES IN SCHEMA public TO app_reporter;