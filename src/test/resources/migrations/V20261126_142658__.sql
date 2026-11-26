DROP TABLE IF EXISTS audit_logs;
DROP TABLE IF EXISTS user_sessions;
DROP TABLE IF EXISTS order_items;
DROP TABLE IF EXISTS orders;
DROP TABLE IF EXISTS products;
DROP TABLE IF EXISTS profiles;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS app_user_read;
DROP USER IF EXISTS app_user_write;

CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(100) UNIQUE NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE profiles (
    profile_id SERIAL PRIMARY KEY,
    user_id INTEGER UNIQUE REFERENCES users(user_id),
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    bio TEXT,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE products (
    product_id SERIAL PRIMARY KEY,
    sku VARCHAR(50) UNIQUE NOT NULL,
    name VARCHAR(255) NOT NULL,
    description TEXT,
    price DECIMAL(12, 2) NOT NULL,
    stock_quantity INTEGER DEFAULT 0,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE orders (
    order_id SERIAL PRIMARY KEY,
    user_id INTEGER REFERENCES users(user_id),
    status VARCHAR(50) NOT NULL,
    total_amount DECIMAL(12, 2) NOT NULL,
    order_date TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE order_items (
    item_id SERIAL PRIMARY KEY,
    order_id INTEGER REFERENCES orders(order_id),
    product_id INTEGER REFERENCES products(product_id),
    quantity INTEGER NOT NULL,
    price_at_purchase DECIMAL(12, 2) NOT NULL
);

CREATE TABLE user_sessions (
    session_id SERIAL PRIMARY KEY,
    user_id INTEGER REFERENCES users(user_id),
    token VARCHAR(512) NOT NULL,
    expires_at TIMESTAMP WITH TIME ZONE NOT NULL
);

CREATE TABLE audit_logs (
    log_id SERIAL PRIMARY KEY,
    table_name VARCHAR(100),
    action_type VARCHAR(50),
    executed_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    details TEXT
);

CREATE USER app_user_read WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_user_write WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT ON users TO app_user_read;
GRANT SELECT ON profiles TO app_user_read;
GRANT SELECT ON products TO app_user_read;
GRANT SELECT ON orders TO app_user_read;
GRANT SELECT ON order_items TO app_user_read;

GRANT SELECT, INSERT, UPDATE ON users TO app_user_write;
GRANT SELECT, INSERT, UPDATE ON profiles TO app_user_write;
GRANT SELECT, INSERT, UPDATE ON products TO app_user_write;
GRANT SELECT, INSERT, UPDATE ON orders TO app_user_write;
GRANT SELECT, INSERT, UPDATE ON order_items TO app_user_write;
GRANT SELECT, INSERT ON user_sessions TO app_user_write;
GRANT SELECT, INSERT ON audit_logs TO app_user_write;

INSERT INTO users (username, email) VALUES ('admin', 'admin@system.local');
INSERT INTO products (sku, name, price, stock_quantity) VALUES ('PROD-001', 'Widget A', 19.99, 100);
INSERT INTO products (sku, name, price, stock_quantity) VALUES ('PROD-002', 'Widget B', 29.99, 50);
INSERT INTO products (sku, name, price, stock_quantity) VALUES ('PROD-003', 'Widget C', 39.99, 25);
INSERT INTO products (sku, name, price, stock_quantity) VALUES ('PROD-004', 'Widget D', 49.99, 10);
INSERT INTO products (sku, name, price, stock_quantity) VALUES ('PROD-005', 'Widget E', 59.99, 5);

INSERT INTO audit_logs (table_name, action_type, details) VALUES ('users', 'INSERT', 'Created initial admin user');
INSERT INTO audit_logs (table_name, action_type, details) VALUES ('products', 'INSERT', 'Bulk load initial products');

ALTER TABLE users ADD COLUMN last_login TIMESTAMP WITH TIME ZONE;
ALTER TABLE products ADD COLUMN category VARCHAR(100);
ALTER TABLE orders ADD COLUMN shipping_address TEXT;
ALTER TABLE profiles ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE audit_logs ADD COLUMN ip_address VARCHAR(45);

UPDATE products SET category = 'General' WHERE sku LIKE 'PROD%';
UPDATE profiles SET phone_number = '000-000-0000';

INSERT INTO audit_logs (table_name, action_type, details, ip_address) VALUES ('system', 'UPDATE', 'Updated schema for metadata', '127.0.0.1');
INSERT INTO audit_logs (table_name, action_type, details, ip_address) VALUES ('system', 'UPDATE', 'Normalized product categories', '127.0.0.1');
INSERT INTO audit_logs (table_name, action_type, details, ip_address) VALUES ('system', 'UPDATE', 'Added contact fields', '127.0.0.1');

CREATE INDEX idx_users_email ON users(email);
CREATE INDEX idx_products_sku ON products(sku);
CREATE INDEX idx_orders_user ON orders(user_id);
CREATE INDEX idx_sessions_token ON user_sessions(token);
CREATE INDEX idx_logs_timestamp ON audit_logs(executed_at);

ANALYZE users;
ANALYZE products;
ANALYZE orders;

INSERT INTO audit_logs (table_name, action_type, details) VALUES ('maintenance', 'ANALYZE', 'Performed table analysis');

SELECT count(*) FROM users;
SELECT count(*) FROM products;
SELECT count(*) FROM orders;
SELECT count(*) FROM audit_logs;