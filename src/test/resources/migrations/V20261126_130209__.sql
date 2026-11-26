DROP TABLE IF EXISTS audit_logs;
DROP TABLE IF EXISTS order_items;
DROP TABLE IF EXISTS orders;
DROP TABLE IF EXISTS products;
DROP TABLE IF EXISTS categories;
DROP TABLE IF EXISTS customers;
DROP USER IF EXISTS application_user;
DROP USER IF EXISTS reporting_user;

CREATE TABLE customers (
    id SERIAL PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE categories (
    id SERIAL PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    slug VARCHAR(100) UNIQUE NOT NULL,
    parent_id INTEGER
);

CREATE TABLE products (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    category_id INTEGER REFERENCES categories(id),
    price NUMERIC(12, 2),
    sku VARCHAR(50) UNIQUE,
    stock_count INTEGER DEFAULT 0
);

CREATE TABLE orders (
    id SERIAL PRIMARY KEY,
    customer_id INTEGER REFERENCES customers(id),
    order_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    total_amount NUMERIC(12, 2) DEFAULT 0,
    status VARCHAR(20)
);

CREATE TABLE order_items (
    id SERIAL PRIMARY KEY,
    order_id INTEGER REFERENCES orders(id),
    product_id INTEGER REFERENCES products(id),
    quantity INTEGER,
    unit_price NUMERIC(12, 2)
);

CREATE TABLE audit_logs (
    id SERIAL PRIMARY KEY,
    action_type VARCHAR(50),
    table_name VARCHAR(50),
    record_id INTEGER,
    changed_by VARCHAR(50),
    changed_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE USER application_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER reporting_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON customers TO application_user;
GRANT SELECT, INSERT, UPDATE ON orders TO application_user;
GRANT SELECT, INSERT, UPDATE ON order_items TO application_user;
GRANT SELECT, INSERT, UPDATE ON products TO application_user;
GRANT SELECT ON categories TO application_user;
GRANT INSERT ON audit_logs TO application_user;

GRANT SELECT ON customers TO reporting_user;
GRANT SELECT ON orders TO reporting_user;
GRANT SELECT ON order_items TO reporting_user;
GRANT SELECT ON products TO reporting_user;
GRANT SELECT ON categories TO reporting_user;
GRANT SELECT ON audit_logs TO reporting_user;

INSERT INTO categories (name, slug) VALUES ('Electronics', 'electronics');
INSERT INTO categories (name, slug) VALUES ('Books', 'books');
INSERT INTO categories (name, slug) VALUES ('Clothing', 'clothing');

INSERT INTO products (name, category_id, price, sku, stock_count) VALUES ('Laptop', 1, 999.99, 'LAP-001', 50);
INSERT INTO products (name, category_id, price, sku, stock_count) VALUES ('Smartphone', 1, 499.99, 'PHN-001', 100);
INSERT INTO products (name, category_id, price, sku, stock_count) VALUES ('Novel', 2, 19.99, 'BOK-001', 500);

INSERT INTO customers (first_name, last_name, email) VALUES ('John', 'Doe', 'john.doe@example.com');
INSERT INTO customers (first_name, last_name, email) VALUES ('Jane', 'Smith', 'jane.smith@example.com');

INSERT INTO orders (customer_id, total_amount, status) VALUES (1, 1499.98, 'COMPLETED');
INSERT INTO order_items (order_id, product_id, quantity, unit_price) VALUES (1, 1, 1, 999.99);
INSERT INTO order_items (order_id, product_id, quantity, unit_price) VALUES (1, 2, 1, 499.99);

INSERT INTO audit_logs (action_type, table_name, record_id, changed_by) VALUES ('INSERT', 'customers', 1, 'admin');
INSERT INTO audit_logs (action_type, table_name, record_id, changed_by) VALUES ('INSERT', 'customers', 2, 'admin');
INSERT INTO audit_logs (action_type, table_name, record_id, changed_by) VALUES ('INSERT', 'orders', 1, 'admin');

ALTER TABLE customers ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE customers ADD COLUMN address_line1 VARCHAR(255);
ALTER TABLE customers ADD COLUMN address_line2 VARCHAR(255);
ALTER TABLE customers ADD COLUMN city VARCHAR(100);
ALTER TABLE customers ADD COLUMN state VARCHAR(100);
ALTER TABLE customers ADD COLUMN zip_code VARCHAR(20);
ALTER TABLE customers ADD COLUMN country VARCHAR(100);
ALTER TABLE products ADD COLUMN description TEXT;
ALTER TABLE products ADD COLUMN weight NUMERIC(10, 2);
ALTER TABLE products ADD COLUMN dimensions VARCHAR(50);
ALTER TABLE products ADD COLUMN manufacturer VARCHAR(255);
ALTER TABLE products ADD COLUMN warranty_months INTEGER;
ALTER TABLE orders ADD COLUMN shipping_address VARCHAR(255);
ALTER TABLE orders ADD COLUMN billing_address VARCHAR(255);
ALTER TABLE orders ADD COLUMN payment_method VARCHAR(50);
ALTER TABLE orders ADD COLUMN tracking_number VARCHAR(100);
ALTER TABLE orders ADD COLUMN carrier VARCHAR(50);
ALTER TABLE categories ADD COLUMN description TEXT;
ALTER TABLE categories ADD COLUMN icon_url VARCHAR(255);
ALTER TABLE categories ADD COLUMN display_order INTEGER;
ALTER TABLE audit_logs ADD COLUMN ip_address VARCHAR(45);
ALTER TABLE audit_logs ADD COLUMN user_agent VARCHAR(255);
ALTER TABLE audit_logs ADD COLUMN session_id VARCHAR(100);
ALTER TABLE audit_logs ADD COLUMN request_id VARCHAR(100);
ALTER TABLE audit_logs ADD COLUMN transaction_id VARCHAR(100);
ALTER TABLE audit_logs ADD COLUMN severity_level VARCHAR(20);
ALTER TABLE order_items ADD COLUMN discount_amount NUMERIC(12, 2);
ALTER TABLE order_items ADD COLUMN tax_amount NUMERIC(12, 2);
ALTER TABLE order_items ADD COLUMN shipping_cost NUMERIC(12, 2);
ALTER TABLE order_items ADD COLUMN expected_delivery_date DATE;
ALTER TABLE order_items ADD COLUMN return_policy VARCHAR(255);
ALTER TABLE order_items ADD COLUMN return_status VARCHAR(50);
ALTER TABLE order_items ADD COLUMN gift_wrap BOOLEAN DEFAULT FALSE;
ALTER TABLE order_items ADD COLUMN gift_message TEXT;
ALTER TABLE order_items ADD COLUMN is_digital BOOLEAN DEFAULT FALSE;
ALTER TABLE order_items ADD COLUMN download_link VARCHAR(255);
ALTER TABLE order_items ADD COLUMN file_size_mb INTEGER;
ALTER TABLE order_items ADD COLUMN max_downloads INTEGER;
ALTER TABLE order_items ADD COLUMN current_downloads INTEGER;
ALTER TABLE products ADD COLUMN is_taxable BOOLEAN DEFAULT TRUE;
ALTER TABLE products ADD COLUMN supplier_id INTEGER;
ALTER TABLE products ADD COLUMN reorder_level INTEGER;
ALTER TABLE products ADD COLUMN safety_stock INTEGER;
ALTER TABLE products ADD COLUMN lead_time_days INTEGER;
ALTER TABLE products ADD COLUMN is_active BOOLEAN DEFAULT TRUE;
ALTER TABLE products ADD COLUMN created_by VARCHAR(50);
ALTER TABLE products ADD COLUMN updated_by VARCHAR(50);
ALTER TABLE customers ADD COLUMN registration_source VARCHAR(50);
ALTER TABLE customers ADD COLUMN marketing_opt_in BOOLEAN DEFAULT FALSE;
ALTER TABLE customers ADD COLUMN preferred_language VARCHAR(10);
ALTER TABLE customers ADD COLUMN last_login_at TIMESTAMP;
ALTER TABLE customers ADD COLUMN password_reset_at TIMESTAMP;
ALTER TABLE customers ADD COLUMN account_locked BOOLEAN DEFAULT FALSE;
ALTER TABLE customers ADD COLUMN loyalty_points INTEGER DEFAULT 0;
ALTER TABLE orders ADD COLUMN promo_code VARCHAR(50);
ALTER TABLE orders ADD COLUMN notes TEXT;
ALTER TABLE orders ADD COLUMN internal_memo TEXT;
ALTER TABLE orders ADD COLUMN processed_by_user_id INTEGER;
ALTER TABLE orders ADD COLUMN warehouse_id INTEGER;
ALTER TABLE orders ADD COLUMN is_gift BOOLEAN DEFAULT FALSE;
ALTER TABLE orders ADD COLUMN tax_id VARCHAR(50);
ALTER TABLE orders ADD COLUMN currency VARCHAR(10) DEFAULT 'USD';
ALTER TABLE categories ADD COLUMN is_active BOOLEAN DEFAULT TRUE;
ALTER TABLE categories ADD COLUMN created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE categories ADD COLUMN updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE categories ADD COLUMN created_by VARCHAR(50);
ALTER TABLE categories ADD COLUMN updated_by VARCHAR(50)