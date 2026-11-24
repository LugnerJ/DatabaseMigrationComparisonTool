DROP VIEW IF EXISTS active_user_stats;
DROP TABLE IF EXISTS audit_trail;
DROP TABLE IF EXISTS product_history;
DROP TABLE IF EXISTS analytics_logs;
DROP TABLE IF EXISTS user_sessions;
DROP TABLE IF EXISTS orders;
DROP TABLE IF EXISTS products;
DROP TABLE IF EXISTS category_mapping;
DROP TABLE IF EXISTS supplier_info;
DROP TABLE IF EXISTS customers;
DROP USER IF EXISTS report_user;
DROP USER IF EXISTS web_app_user;

CREATE USER web_app_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER report_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE customers (id SERIAL PRIMARY KEY, username VARCHAR(150) NOT NULL UNIQUE, email VARCHAR(255) NOT NULL, created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP, is_active BOOLEAN DEFAULT TRUE, membership_level INTEGER DEFAULT 1, last_login TIMESTAMP, phone_number VARCHAR(20), last_updated_by VARCHAR(100));

CREATE TABLE category_mapping (id SERIAL PRIMARY KEY, name VARCHAR(100) NOT NULL, parent_id INTEGER);

CREATE TABLE supplier_info (id SERIAL PRIMARY KEY, supplier_name VARCHAR(200), contact_email VARCHAR(200));

CREATE TABLE products (id SERIAL PRIMARY KEY, sku VARCHAR(50) NOT NULL UNIQUE, product_name VARCHAR(255) NOT NULL, price NUMERIC(12, 2) NOT NULL, stock_count INTEGER DEFAULT 0, category VARCHAR(100), updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP, description TEXT, category_id INTEGER REFERENCES category_mapping(id), supplier_id INTEGER REFERENCES supplier_info(id));

CREATE TABLE orders (id SERIAL PRIMARY KEY, customer_id INTEGER NOT NULL REFERENCES customers(id), order_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP, total_amount NUMERIC(12, 2) DEFAULT 0.00, status VARCHAR(50) DEFAULT 'pending', shipping_address TEXT, billing_address TEXT, discount_code VARCHAR(20), priority_flag BOOLEAN DEFAULT FALSE, internal_notes TEXT);

CREATE TABLE user_sessions (id SERIAL PRIMARY KEY, customer_id INTEGER NOT NULL REFERENCES customers(id), session_token VARCHAR(256) NOT NULL, ip_address VARCHAR(45), expires_at TIMESTAMP NOT NULL, user_agent TEXT, device_type VARCHAR(50));

CREATE TABLE analytics_logs (id SERIAL PRIMARY KEY, event_type VARCHAR(100), payload TEXT, created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP, processed BOOLEAN DEFAULT FALSE);

CREATE TABLE product_history (id SERIAL PRIMARY KEY, product_id INTEGER REFERENCES products(id), old_price NUMERIC(12, 2), change_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP);

CREATE TABLE audit_trail (id SERIAL PRIMARY KEY, table_name VARCHAR(100), action_type VARCHAR(50), performed_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP);

INSERT INTO customers (username, email) VALUES ('alice_dev', 'alice@example.com');
INSERT INTO customers (username, email) VALUES ('bob_data', 'bob@example.com');
INSERT INTO category_mapping (name) VALUES ('Electronics');
INSERT INTO supplier_info (supplier_name, contact_email) VALUES ('Global Tech', 'contact@global.com');
INSERT INTO products (sku, product_name, price, stock_count, category_id, supplier_id) VALUES ('PROD-001', 'Widget A', 19.99, 100, 1, 1);
INSERT INTO products (sku, product_name, price, stock_count, category_id, supplier_id) VALUES ('PROD-002', 'Widget B', 25.50, 50, 1, 1);
INSERT INTO product_history (product_id, old_price) VALUES (1, 15.00);
INSERT INTO audit_trail (table_name, action_type) VALUES ('customers', 'INSERT');
INSERT INTO analytics_logs (event_type, payload) VALUES ('system_init', 'database initialized');

GRANT SELECT, INSERT, UPDATE, DELETE ON customers TO web_app_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON orders TO web_app_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON products TO web_app_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON user_sessions TO web_app_user;
GRANT SELECT ON analytics_logs TO report_user;
GRANT SELECT ON customers TO report_user;
GRANT SELECT ON orders TO report_user;

CREATE VIEW active_user_stats AS SELECT c.username, COUNT(o.id) as order_count FROM customers c LEFT JOIN orders o ON c.id = o.customer_id WHERE c.is_active = TRUE GROUP BY c.username;