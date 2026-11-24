DROP TABLE IF EXISTS audit_logs;
DROP TABLE IF EXISTS order_items;
DROP TABLE IF EXISTS orders;
DROP TABLE IF EXISTS products;
DROP TABLE IF EXISTS customers;
DROP TABLE IF EXISTS categories;
DROP USER IF EXISTS service_user_alpha;
DROP USER IF EXISTS service_user_beta;

CREATE TABLE categories (
    category_id INTEGER PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    description TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    active BOOLEAN DEFAULT TRUE
);

CREATE TABLE products (
    product_id INTEGER PRIMARY KEY,
    category_id INTEGER REFERENCES categories(category_id),
    name VARCHAR(255) NOT NULL,
    sku VARCHAR(100) UNIQUE NOT NULL,
    price NUMERIC(12, 2) NOT NULL,
    stock_count INTEGER DEFAULT 0,
    manufacturer VARCHAR(255),
    weight_kg NUMERIC(8, 3),
    is_discontinued BOOLEAN DEFAULT FALSE
);

CREATE TABLE customers (
    customer_id INTEGER PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    phone_number VARCHAR(50),
    registration_date DATE DEFAULT CURRENT_DATE,
    loyalty_points INTEGER DEFAULT 0,
    preferred_language VARCHAR(10) DEFAULT 'en'
);

CREATE TABLE orders (
    order_id INTEGER PRIMARY KEY,
    customer_id INTEGER REFERENCES customers(customer_id),
    order_date TIMESTAMP NOT NULL,
    total_amount NUMERIC(12, 2) NOT NULL,
    status VARCHAR(50) DEFAULT 'pending',
    shipping_address TEXT,
    billing_address TEXT,
    tracking_number VARCHAR(100),
    payment_method VARCHAR(50)
);

CREATE TABLE order_items (
    item_id INTEGER PRIMARY KEY,
    order_id INTEGER REFERENCES orders(order_id),
    product_id INTEGER REFERENCES products(product_id),
    quantity INTEGER NOT NULL,
    unit_price NUMERIC(12, 2) NOT NULL,
    discount_amount NUMERIC(10, 2) DEFAULT 0.00
);

CREATE TABLE audit_logs (
    log_id SERIAL PRIMARY KEY,
    table_name VARCHAR(100),
    operation_type VARCHAR(20),
    performed_by VARCHAR(100),
    event_timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    details TEXT
);

CREATE USER service_user_alpha WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER service_user_beta WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON TABLE categories TO service_user_alpha;
GRANT SELECT, INSERT, UPDATE ON TABLE products TO service_user_alpha;
GRANT SELECT ON TABLE customers TO service_user_alpha;
GRANT SELECT, INSERT ON TABLE orders TO service_user_alpha;
GRANT SELECT, INSERT ON TABLE order_items TO service_user_alpha;
GRANT INSERT ON TABLE audit_logs TO service_user_alpha;

GRANT SELECT ON TABLE categories TO service_user_beta;
GRANT SELECT ON TABLE products TO service_user_beta;
GRANT SELECT, UPDATE ON TABLE customers TO service_user_beta;
GRANT SELECT ON TABLE orders TO service_user_beta;
GRANT SELECT ON TABLE order_items TO service_user_beta;
GRANT SELECT, INSERT ON TABLE audit_logs TO service_user_beta;

ALTER TABLE categories ADD COLUMN metadata TEXT;
ALTER TABLE categories ADD COLUMN last_updated_by VARCHAR(100);
ALTER TABLE categories ADD COLUMN version_number INTEGER;
ALTER TABLE products ADD COLUMN last_stock_audit_date DATE;
ALTER TABLE products ADD COLUMN warehouse_location VARCHAR(50);
ALTER TABLE products ADD COLUMN internal_notes TEXT;
ALTER TABLE customers ADD COLUMN birth_date DATE;
ALTER TABLE customers ADD COLUMN account_status VARCHAR(20);
ALTER TABLE customers ADD COLUMN marketing_opt_in BOOLEAN;
ALTER TABLE orders ADD COLUMN internal_reference_id UUID;
ALTER TABLE orders ADD COLUMN fulfillment_center_id INTEGER;
ALTER TABLE orders ADD COLUMN notes_from_customer TEXT;
ALTER TABLE order_items ADD COLUMN tax_rate_applied NUMERIC(5, 4);
ALTER TABLE order_items ADD COLUMN shipping_group_id INTEGER;
ALTER TABLE order_items ADD COLUMN warranty_id INTEGER;
ALTER TABLE audit_logs ADD COLUMN transaction_id VARCHAR(100);
ALTER TABLE audit_logs ADD COLUMN application_version VARCHAR(20);
ALTER TABLE audit_logs ADD COLUMN request_source_ip VARCHAR(45);

INSERT INTO categories (category_id, name, description) VALUES (1, 'Electronics', 'Gadgets and devices');
INSERT INTO categories (category_id, name, description) VALUES (2, 'Books', 'Physical and digital media');
INSERT INTO categories (category_id, name, description) VALUES (3, 'Home Office', 'Furniture and stationary');

INSERT INTO products (product_id, category_id, name, sku, price, stock_count) VALUES (101, 1, 'Laptop', 'LAP-001', 999.99, 50);
INSERT INTO products (product_id, category_id, name, sku, price, stock_count) VALUES (102, 1, 'Mouse', 'MOU-001', 25.50, 200);
INSERT INTO products (product_id, category_id, name, sku, price, stock_count) VALUES (103, 2, 'History Book', 'BOK-001', 15.00, 100);

INSERT INTO customers (customer_id, first_name, last_name, email) VALUES (501, 'Jane', 'Doe', 'jane.doe@example.com');
INSERT INTO customers (customer_id, first_name, last_name, email) VALUES (502, 'John', 'Smith', 'john.smith@example.com');

INSERT INTO orders (order_id, customer_id, order_date, total_amount) VALUES (9001, 501, CURRENT_TIMESTAMP, 1025.49);
INSERT INTO order_items (item_id, order_id, product_id, quantity, unit_price) VALUES (7001, 9001, 101, 1, 999.99);
INSERT INTO order_items (item_id, order_id, product_id, quantity, unit_price) VALUES (7002, 9001, 102, 1, 25.50);

INSERT INTO audit_logs (table_name, operation_type, performed_by, details) VALUES ('orders', 'INSERT', 'admin', 'Created initial test order');
INSERT INTO audit_logs (table_name, operation_type, performed_by, details) VALUES ('products', 'INSERT', 'admin', 'Initial product population');

ALTER TABLE categories ALTER COLUMN name SET DATA TYPE VARCHAR(512);
ALTER TABLE products ALTER COLUMN sku SET DATA TYPE VARCHAR(255);
ALTER TABLE customers ALTER COLUMN phone_number SET DATA TYPE VARCHAR(100);
ALTER TABLE orders ALTER COLUMN status SET DATA TYPE VARCHAR(100);
ALTER TABLE audit_logs ALTER COLUMN operation_type SET DATA TYPE VARCHAR(50);

REVOKE ALL PRIVILEGES ON ALL TABLES IN SCHEMA public FROM service_user_beta;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO service_user_beta;
REVOKE ALL PRIVILEGES ON TABLE audit_logs FROM service_user_beta;
GRANT INSERT ON TABLE audit_logs TO service_user_beta;

CREATE INDEX idx_products_category ON products(category_id);
CREATE INDEX idx_orders_customer ON orders(customer_id);
CREATE INDEX idx_order_items_order ON order_items(order_id);
CREATE INDEX idx_order_items_product ON order_items(product_id);
CREATE INDEX idx_customers_email ON customers(email);

ALTER TABLE categories RENAME COLUMN name TO category_title;
ALTER TABLE products RENAME COLUMN name TO product_label;
ALTER TABLE customers RENAME COLUMN first_name TO given_name;
ALTER TABLE customers RENAME COLUMN last_name TO family_name;
ALTER TABLE orders RENAME COLUMN status TO order_status_code;
ALTER TABLE order_items RENAME COLUMN quantity TO item_count;
ALTER TABLE audit_logs RENAME COLUMN details TO change_description;

CREATE INDEX idx_categories_title ON categories(category_title);
CREATE INDEX idx_products_label ON products(product_label);
CREATE INDEX idx_customers_names ON customers(given_name, family_name);
CREATE INDEX idx_orders_status ON orders(order_status_code);
CREATE INDEX idx_audit_logs_time ON audit_logs(event_timestamp);

ANALYZE categories;
ANALYZE products;
ANALYZE customers;
ANALYZE orders;
ANALYZE order_items;
ANALYZE audit_logs;