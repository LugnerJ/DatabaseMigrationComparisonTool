DROP USER IF EXISTS migration_admin;
DROP USER IF EXISTS app_user;
DROP TABLE IF EXISTS audit_logs CASCADE;
DROP TABLE IF EXISTS order_items CASCADE;
DROP TABLE IF EXISTS orders CASCADE;
DROP TABLE IF EXISTS products CASCADE;
DROP TABLE IF EXISTS categories CASCADE;
DROP TABLE IF EXISTS customers CASCADE;
DROP TABLE IF EXISTS regions CASCADE;

CREATE USER migration_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE regions (
    region_id SERIAL PRIMARY KEY,
    region_code VARCHAR(10) NOT NULL UNIQUE,
    region_name VARCHAR(100) NOT NULL,
    tax_rate NUMERIC(5, 4) DEFAULT 0.0000,
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE customers (
    customer_id SERIAL PRIMARY KEY,
    uuid UUID DEFAULT gen_random_uuid() UNIQUE,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(255) NOT NULL UNIQUE,
    phone_number VARCHAR(30),
    region_id INT REFERENCES regions(region_id),
    credit_limit NUMERIC(12, 2) CHECK (credit_limit >= 0.00),
    metadata JSON DEFAULT '{}',
    is_verified BOOLEAN DEFAULT FALSE,
    registration_date TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE categories (
    category_id SERIAL PRIMARY KEY,
    parent_category_id INT REFERENCES categories(category_id),
    category_name VARCHAR(100) NOT NULL,
    category_slug VARCHAR(120) NOT NULL UNIQUE,
    description TEXT,
    display_order INT DEFAULT 0
);

CREATE TABLE products (
    product_id SERIAL PRIMARY KEY,
    category_id INT REFERENCES categories(category_id),
    sku VARCHAR(64) NOT NULL UNIQUE,
    product_name VARCHAR(150) NOT NULL,
    unit_price NUMERIC(10, 2) NOT NULL CHECK (unit_price >= 0.00),
    stock_quantity INT NOT NULL DEFAULT 0 CHECK (stock_quantity >= 0),
    weight_grams INT,
    dimensions VARCHAR(50),
    specifications JSON DEFAULT '{}',
    discontinued BOOLEAN DEFAULT FALSE,
    created_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE orders (
    order_id SERIAL PRIMARY KEY,
    customer_id INT REFERENCES customers(customer_id),
    order_status VARCHAR(30) NOT NULL DEFAULT 'PENDING',
    order_total NUMERIC(12, 2) NOT NULL DEFAULT 0.00,
    shipping_cost NUMERIC(8, 2) NOT NULL DEFAULT 0.00,
    discount_amount NUMERIC(8, 2) NOT NULL DEFAULT 0.00,
    shipping_address TEXT NOT NULL,
    billing_address TEXT NOT NULL,
    placed_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    fulfilled_at TIMESTAMP WITHOUT TIME ZONE
);

CREATE TABLE order_items (
    order_item_id SERIAL PRIMARY KEY,
    order_id INT REFERENCES orders(order_id),
    product_id INT REFERENCES products(product_id),
    quantity INT NOT NULL CHECK (quantity > 0),
    unit_price NUMERIC(10, 2) NOT NULL,
    line_total NUMERIC(12, 2) NOT NULL
);

CREATE TABLE audit_logs (
    log_id BIGSERIAL PRIMARY KEY,
    actor_name VARCHAR(100) NOT NULL,
    action_type VARCHAR(50) NOT NULL,
    target_table VARCHAR(50) NOT NULL,
    target_record_id INT,
    old_data JSON,
    new_data JSON,
    performed_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

GRANT CONNECT ON DATABASE postgres TO app_user;
GRANT USAGE ON SCHEMA public TO app_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO app_user;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO app_user;

INSERT INTO regions (region_code, region_name, tax_rate, is_active) VALUES
('NA-US', 'North America United States', 0.0825, TRUE),
('NA-CA', 'North America Canada', 0.1300, TRUE),
('EU-DE', 'Europe Germany', 0.1900, TRUE),
('EU-FR', 'Europe France', 0.2000, TRUE),
('AP-JP', 'Asia Pacific Japan', 0.1000, TRUE);

INSERT INTO customers (first_name, last_name, email, phone_number, region_id, credit_limit, metadata, is_verified) VALUES
('John', 'Doe', 'john.doe@example.com', '555-0100', 1, 5000.00, '{"tier": "gold"}', TRUE),
('Jane', 'Smith', 'jane.smith@example.com', '555-0101', 2, 2500.00, '{"tier": "silver"}', TRUE),
('Hans', 'Gruber', 'hans.gruber@example.com', '555-0102', 3, 10000.00, '{"tier": "platinum"}', FALSE),
('Marie', 'Curie', 'marie.curie@example.com', '555-0103', 4, 7500.00, '{"tier": "gold"}', TRUE),
('Taro', 'Yamada', 'taro.yamada@example.com', '555-0104', 5, 3000.00, '{"tier": "bronze"}', TRUE);

INSERT INTO categories (parent_category_id, category_name, category_slug, description, display_order) VALUES
(NULL, 'Electronics', 'electronics', 'Devices and gadgets', 1),
(NULL, 'Apparel', 'apparel', 'Clothing and garments', 2),
(1, 'Computers', 'computers', 'Laptops and desktops', 1),
(1, 'Smartphones', 'smartphones', 'Mobile phones and accessories', 2),
(2, 'Footwear', 'footwear', 'Shoes and boots', 1);

INSERT INTO products (category_id, sku, product_name, unit_price, stock_quantity, weight_grams, dimensions, specifications) VALUES
(3, 'COMP-LAP-001', 'Enterprise Laptop 15', 1200.00, 45, 2000, '35x25x2 cm', '{"cpu": "i7", "ram": "16GB"}'),
(3, 'COMP-DES-002', 'Gaming Desktop X', 1800.00, 15, 12000, '50x20x45 cm', '{"cpu": "i9", "gpu": "RTX 4080"}'),
(4, 'PHONE-SM-003', 'Flagship Phone 5G', 999.99, 120, 180, '15x7x0.8 cm', '{"storage": "256GB"}'),
(5, 'SHOE-RUN-004', 'Running Shoes Pro', 129.99, 85, 600, '30x20x10 cm', '{"material": "mesh"}'),
(2, 'APPA-JAC-005', 'Winter Jacket', 249.99, 50, 1500, '40x30x15 cm', '{"waterproof": true}');

INSERT INTO orders (customer_id, order_status, order_total, shipping_cost, discount_amount, shipping_address, billing_address) VALUES
(1, 'COMPLETED', 1282.25, 15.00, 0.00, '123 Main St, NY', '123 Main St, NY'),
(2, 'PROCESSING', 1129.98, 20.00, 10.00, '456 Maple Rd, Toronto', '456 Maple Rd, Toronto'),
(3, 'SHIPPED', 249.99, 10.00, 0.00, '789 Berlin Blvd, Berlin', '789 Berlin Blvd, Berlin'),
(4, 'PENDING', 1800.00, 25.00, 25.00, '321 Paris Ave, Paris', '321 Paris Ave, Paris'),
(5, 'CANCELLED', 129.99, 10.00, 0.00, '654 Tokyo Way, Tokyo', '654 Tokyo Way, Tokyo');

INSERT INTO order_items (order_id, product_id, quantity, unit_price, line_total) VALUES
(1, 1, 1, 1200.00, 1200.00),
(1, 4, 1, 67.25, 67.25),
(2, 3, 1, 999.99, 999.99),
(2, 4, 1, 129.99, 129.99),
(3, 5, 1, 249.99, 249.99),
(4, 2, 1, 1800.00, 1800.00),
(5, 4, 1, 129.99, 129.99);

INSERT INTO audit_logs (actor_name, action_type, target_table, target_record_id, old_data, new_data) VALUES
('migration_admin', 'INSERT', 'regions', 1, NULL, '{"region_code": "NA-US"}'),
('migration_admin', 'INSERT', 'customers', 1, NULL, '{"email": "john.doe@example.com"}'),
('migration_admin', 'INSERT', 'products', 1, NULL, '{"sku": "COMP-LAP-001"}'),
('migration_admin', 'INSERT', 'orders', 1, NULL, '{"order_id": 1}');

ALTER TABLE customers ADD COLUMN loyalty_points INT DEFAULT 0;
ALTER TABLE products ADD COLUMN barcode VARCHAR(64);
ALTER TABLE orders ADD COLUMN tracking_number VARCHAR(100);
ALTER TABLE categories ADD COLUMN is_visible BOOLEAN DEFAULT TRUE;
ALTER TABLE regions ADD COLUMN currency_code VARCHAR(3) DEFAULT 'USD';

UPDATE customers SET loyalty_points = 150 WHERE customer_id = 1;
UPDATE customers SET loyalty_points = 200 WHERE customer_id = 2;
UPDATE products SET barcode = '123456789012' WHERE product_id = 1;
UPDATE products SET barcode = '123456789013' WHERE product_id = 2;
UPDATE orders SET tracking_number = 'TRK987654321' WHERE order_id = 1;

ALTER TABLE customers DROP COLUMN loyalty_points;
ALTER TABLE products DROP COLUMN barcode;
ALTER TABLE orders DROP COLUMN tracking_number;
ALTER TABLE categories DROP COLUMN is_visible;
ALTER TABLE regions DROP COLUMN currency_code;