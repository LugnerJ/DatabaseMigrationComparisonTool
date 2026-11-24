DROP USER IF EXISTS migration_admin_user;
DROP USER IF EXISTS migration_app_user;
DROP TABLE IF EXISTS audit_logs CASCADE;
DROP TABLE IF EXISTS order_items CASCADE;
DROP TABLE IF EXISTS orders CASCADE;
DROP TABLE IF EXISTS products CASCADE;
DROP TABLE IF EXISTS categories CASCADE;
DROP TABLE IF EXISTS customers CASCADE;
DROP TABLE IF EXISTS regions CASCADE;

CREATE USER migration_admin_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER migration_app_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE regions (
    region_id SERIAL PRIMARY KEY,
    region_code VARCHAR(10) NOT NULL UNIQUE,
    region_name VARCHAR(100) NOT NULL,
    country_name VARCHAR(100) NOT NULL,
    tax_rate NUMERIC(5, 4) NOT NULL DEFAULT 0.0000,
    is_active BOOLEAN NOT NULL DEFAULT TRUE,
    created_at TIMESTAMP WITH TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE customers (
    customer_id SERIAL PRIMARY KEY,
    region_id INT NOT NULL,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(255) NOT NULL UNIQUE,
    phone_number VARCHAR(30),
    date_of_birth DATE,
    loyalty_points INT NOT NULL DEFAULT 0,
    account_status VARCHAR(20) NOT NULL DEFAULT 'PENDING',
    metadata TEXT,
    created_at TIMESTAMP WITH TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT fk_customer_region FOREIGN KEY (region_id) REFERENCES regions(region_id)
);

CREATE TABLE categories (
    category_id SERIAL PRIMARY KEY,
    parent_category_id INT,
    category_name VARCHAR(100) NOT NULL,
    category_slug VARCHAR(120) NOT NULL UNIQUE,
    description TEXT,
    is_visible BOOLEAN NOT NULL DEFAULT TRUE,
    created_at TIMESTAMP WITH TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT fk_parent_category FOREIGN KEY (parent_category_id) REFERENCES categories(category_id)
);

CREATE TABLE products (
    product_id SERIAL PRIMARY KEY,
    category_id INT NOT NULL,
    sku VARCHAR(64) NOT NULL UNIQUE,
    product_name VARCHAR(200) NOT NULL,
    unit_price NUMERIC(12, 2) NOT NULL,
    stock_quantity INT NOT NULL DEFAULT 0,
    weight_grams NUMERIC(10, 2),
    dimensions VARCHAR(50),
    is_discontinued BOOLEAN NOT NULL DEFAULT FALSE,
    created_at TIMESTAMP WITH TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT fk_product_category FOREIGN KEY (category_id) REFERENCES categories(category_id)
);

CREATE TABLE orders (
    order_id SERIAL PRIMARY KEY,
    customer_id INT NOT NULL,
    order_status VARCHAR(30) NOT NULL DEFAULT 'CREATED',
    subtotal_amount NUMERIC(14, 2) NOT NULL,
    discount_amount NUMERIC(14, 2) NOT NULL DEFAULT 0.00,
    tax_amount NUMERIC(14, 2) NOT NULL DEFAULT 0.00,
    total_amount NUMERIC(14, 2) NOT NULL,
    shipping_address TEXT NOT NULL,
    billing_address TEXT NOT NULL,
    placed_at TIMESTAMP WITH TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
    fulfilled_at TIMESTAMP WITH TIME ZONE,
    CONSTRAINT fk_order_customer FOREIGN KEY (customer_id) REFERENCES customers(customer_id)
);

CREATE TABLE order_items (
    order_item_id SERIAL PRIMARY KEY,
    order_id INT NOT NULL,
    product_id INT NOT NULL,
    quantity INT NOT NULL,
    unit_price NUMERIC(12, 2) NOT NULL,
    line_total NUMERIC(14, 2) NOT NULL,
    discount_applied NUMERIC(12, 2) NOT NULL DEFAULT 0.00,
    created_at TIMESTAMP WITH TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT fk_item_order FOREIGN KEY (order_id) REFERENCES orders(order_id),
    CONSTRAINT fk_item_product FOREIGN KEY (product_id) REFERENCES products(product_id)
);

CREATE TABLE audit_logs (
    log_id SERIAL PRIMARY KEY,
    actor_name VARCHAR(100) NOT NULL,
    action_type VARCHAR(50) NOT NULL,
    target_table VARCHAR(100) NOT NULL,
    target_record_id INT,
    payload TEXT,
    occurred_at TIMESTAMP WITH TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP
);

INSERT INTO regions (region_code, region_name, country_name, tax_rate, is_active) 
VALUES 
('NA-US', 'North America East', 'United States', 0.0825, TRUE),
('EU-DE', 'Central Europe', 'Germany', 0.1900, TRUE),
('AP-JP', 'East Asia', 'Japan', 0.1000, TRUE);

INSERT INTO categories (parent_category_id, category_name, category_slug, description, is_visible)
VALUES
(NULL, 'Electronics', 'electronics', 'Devices and gadgets', TRUE),
(1, 'Computers', 'computers', 'Laptops and desktops', TRUE),
(1, 'Smartphones', 'smartphones', 'Mobile phones and accessories', TRUE),
(NULL, 'Books', 'books', 'Paperbacks and hardcovers', TRUE);

INSERT INTO products (category_id, sku, product_name, unit_price, stock_quantity, weight_grams, dimensions, is_discontinued)
VALUES
(2, 'COMP-LAP-001', 'Ultra Performance Laptop 15 inch', 1299.99, 45, 1850.00, '35x24x2 cm', FALSE),
(2, 'COMP-DES-002', 'Gaming Desktop Tower', 1899.50, 15, 12000.00, '45x20x45 cm', FALSE),
(3, 'PHONE-SM-003', 'Flagship Smartphone 5G', 899.00, 120, 175.00, '15x7x0.8 cm', FALSE),
(4, 'BOOK-SQL-004', 'Advanced Database Architecture', 59.99, 300, 650.00, '24x19x3 cm', FALSE);

INSERT INTO customers (region_id, first_name, last_name, email, phone_number, date_of_birth, loyalty_points, account_status, metadata)
VALUES
(1, 'John', 'Doe', 'john.doe.sample@example.com', '+1-555-019-2834', '1985-04-12', 150, 'ACTIVE', '{"tier": "gold", "notes": "VIP Customer"}'),
(2, 'Jane', 'Smith', 'jane.smith.sample@example.com', '+49-30-123456', '1990-09-23', 75, 'ACTIVE', '{"tier": "silver", "notes": "Regular"}'),
(3, 'Taro', 'Tanaka', 'taro.tanaka.sample@example.com', '+81-3-5555-0143', '1982-12-05', 300, 'ACTIVE', '{"tier": "platinum", "notes": "Frequent buyer"}');

INSERT INTO orders (customer_id, order_status, subtotal_amount, discount_amount, tax_amount, total_amount, shipping_address, billing_address, placed_at, fulfilled_at)
VALUES
(1, 'COMPLETED', 1359.98, 50.00, 108.24, 1418.22, '123 Main St, New York, NY 10001', '123 Main St, New York, NY 10001', CURRENT_TIMESTAMP - INTERVAL '5 days', CURRENT_TIMESTAMP - INTERVAL '4 days'),
(2, 'PROCESSING', 899.00, 0.00, 170.81, 1069.81, 'Berlin Strasse 42, Berlin, 10115', 'Berlin Strasse 42, Berlin, 10115', CURRENT_TIMESTAMP - INTERVAL '1 day', NULL),
(3, 'COMPLETED', 59.99, 5.00, 5.50, 60.49, 'Tokyo Chiyoda 1-1, Tokyo, 100-0001', 'Tokyo Chiyoda 1-1, Tokyo, 100-0001', CURRENT_TIMESTAMP - INTERVAL '10 days', CURRENT_TIMESTAMP - INTERVAL '9 days');

INSERT INTO order_items (order_id, product_id, quantity, unit_price, line_total, discount_applied)
VALUES
(1, 1, 1, 1299.99, 1299.99, 45.00),
(1, 4, 1, 59.99, 59.99, 5.00),
(2, 3, 1, 899.00, 899.00, 0.00),
(3, 4, 1, 59.99, 59.99, 5.00);

INSERT INTO audit_logs (actor_name, action_type, target_table, target_record_id, payload)
VALUES
('migration_admin_user', 'BULK_INSERT', 'regions', 1, 'Initial seeding of regions data complete.'),
('migration_admin_user', 'BULK_INSERT', 'products', 1, 'Initial seeding of catalog items complete.'),
('migration_admin_user', 'BULK_INSERT', 'customers', 1, 'Initial seeding of initial customers complete.');

ALTER TABLE customers ADD COLUMN preferred_language VARCHAR(10) DEFAULT 'en';

ALTER TABLE products ADD COLUMN promotional_tag VARCHAR(50);

ALTER TABLE orders ADD COLUMN tracking_code VARCHAR(100);

ALTER TABLE regions ADD COLUMN currency_code VARCHAR(3) DEFAULT 'USD';

ALTER TABLE categories ADD COLUMN icon_url VARCHAR(255);

GRANT CONNECT ON DATABASE postgres TO migration_app_user;

GRANT USAGE ON SCHEMA public TO migration_app_user;

GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO migration_app_user;

GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO migration_app_user;

REVOKE CREATE ON SCHEMA public FROM migration_app_user;

GRANT SELECT ON ALL TABLES IN SCHEMA public TO migration_admin_user;

GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA public TO migration_admin_user;

GRANT ALL PRIVILEGES ON ALL SEQUENCES IN SCHEMA public TO migration_admin_user;

SELECT setval('regions_region_id_seq', (SELECT MAX(region_id) FROM regions));
SELECT setval('customers_customer_id_seq', (SELECT MAX(customer_id) FROM customers));
SELECT setval('categories_category_id_seq', (SELECT MAX(category_id) FROM categories));
SELECT setval('products_product_id_seq', (SELECT MAX(product_id) FROM products));
SELECT setval('orders_order_id_seq', (SELECT MAX(order_id) FROM orders));
SELECT setval('order_items_order_item_id_seq', (SELECT MAX(order_item_id) FROM order_items));
SELECT setval('audit_logs_log_id_seq', (SELECT MAX(log_id) FROM audit_logs))