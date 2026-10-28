DROP TABLE IF EXISTS audit_logs;
DROP TABLE IF EXISTS user_sessions;
DROP TABLE IF EXISTS orders;
DROP TABLE IF EXISTS products;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS app_user;
DROP USER IF EXISTS audit_admin;
CREATE USER app_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER audit_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE users (
    id SERIAL PRIMARY KEY,
    username VARCHAR(50) NOT NULL UNIQUE,
    email VARCHAR(255) NOT NULL UNIQUE,
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE products (
    product_id SERIAL PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    sku VARCHAR(50) UNIQUE,
    price NUMERIC(12, 2) NOT NULL,
    stock_count INTEGER DEFAULT 0
);
CREATE TABLE orders (
    order_id SERIAL PRIMARY KEY,
    user_id INTEGER REFERENCES users(id),
    total_amount NUMERIC(12, 2),
    order_status VARCHAR(20),
    placed_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE user_sessions (
    session_id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    user_id INTEGER REFERENCES users(id),
    login_time TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    ip_address VARCHAR(45)
);
CREATE TABLE audit_logs (
    log_id SERIAL PRIMARY KEY,
    event_name VARCHAR(100),
    affected_table VARCHAR(50),
    executed_by VARCHAR(50),
    recorded_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
GRANT SELECT, INSERT, UPDATE ON users TO app_user;
GRANT SELECT, INSERT ON orders TO app_user;
GRANT SELECT ON products TO app_user;
GRANT ALL PRIVILEGES ON audit_logs TO audit_admin;
INSERT INTO users (username, email) VALUES ('admin', 'admin@system.local');
INSERT INTO products (name, sku, price, stock_count) VALUES ('Laptop', 'LAP-001', 999.99, 10);
INSERT INTO products (name, sku, price, stock_count) VALUES ('Mouse', 'MOU-001', 25.50, 100);
INSERT INTO products (name, sku, price, stock_count) VALUES ('Keyboard', 'KEY-001', 45.00, 50);
INSERT INTO products (name, sku, price, stock_count) VALUES ('Monitor', 'MON-001', 200.00, 20);
INSERT INTO products (name, sku, price, stock_count) VALUES ('USB Cable', 'USB-001', 5.00, 500);
ALTER TABLE users ADD COLUMN last_login TIMESTAMP;
ALTER TABLE products ADD COLUMN description TEXT;
ALTER TABLE orders ADD COLUMN shipping_address VARCHAR(500);
INSERT INTO audit_logs (event_name, affected_table, executed_by) VALUES ('SYSTEM_INIT', 'ALL', 'SYSTEM');
INSERT INTO audit_logs (event_name, affected_table, executed_by) VALUES ('USER_ADD', 'users', 'SYSTEM');
INSERT INTO audit_logs (event_name, affected_table, executed_by) VALUES ('PRODUCT_ADD', 'products', 'SYSTEM');
INSERT INTO audit_logs (event_name, affected_table, executed_by) VALUES ('SCHEMA_UPGRADE', 'products', 'SYSTEM');
INSERT INTO audit_logs (event_name, affected_table, executed_by) VALUES ('SCHEMA_UPGRADE', 'users', 'SYSTEM');
INSERT INTO audit_logs (event_name, affected_table, executed_by) VALUES ('SCHEMA_UPGRADE', 'orders', 'SYSTEM');
INSERT INTO audit_logs (event_name, affected_table, executed_by) VALUES ('USER_GRANT', 'users', 'SYSTEM');
INSERT INTO audit_logs (event_name, affected_table, executed_by) VALUES ('USER_GRANT', 'orders', 'SYSTEM');
INSERT INTO audit_logs (event_name, affected_table, executed_by) VALUES ('USER_GRANT', 'products', 'SYSTEM');
INSERT INTO audit_logs (event_name, affected_table, executed_by) VALUES ('AUDIT_GRANT', 'audit_logs', 'SYSTEM');
INSERT INTO audit_logs (event_name, affected_table, executed_by) VALUES ('CONFIG_SET', 'users', 'SYSTEM');
INSERT INTO audit_logs (event_name, affected_table, executed_by) VALUES ('CONFIG_SET', 'products', 'SYSTEM');
INSERT INTO audit_logs (event_name, affected_table, executed_by) VALUES ('MAINTENANCE', 'orders', 'SYSTEM');
INSERT INTO audit_logs (event_name, affected_table, executed_by) VALUES ('MAINTENANCE', 'user_sessions', 'SYSTEM');
INSERT INTO audit_logs (event_name, affected_table, executed_by) VALUES ('TEST_RUN', 'users', 'SYSTEM');
INSERT INTO audit_logs (event_name, affected_table, executed_by) VALUES ('TEST_RUN', 'products', 'SYSTEM');
INSERT INTO audit_logs (event_name, affected_table, executed_by) VALUES ('TEST_RUN', 'orders', 'SYSTEM');
INSERT INTO audit_logs (event_name, affected_table, executed_by) VALUES ('INDEX_OPTIMIZE', 'users', 'SYSTEM');
INSERT INTO audit_logs (event_name, affected_table, executed_by) VALUES ('INDEX_OPTIMIZE', 'products', 'SYSTEM');
INSERT INTO audit_logs (event_name, affected_table, executed_by) VALUES ('TABLE_VACUUM', 'orders', 'SYSTEM');
INSERT INTO audit_logs (event_name, affected_table, executed_by) VALUES ('TABLE_VACUUM', 'user_sessions', 'SYSTEM');
INSERT INTO audit_logs (event_name, affected_table, executed_by) VALUES ('TABLE_VACUUM', 'audit_logs', 'SYSTEM');
INSERT INTO audit_logs (event_name, affected_table, executed_by) VALUES ('CLEANUP', 'user_sessions', 'SYSTEM');
INSERT INTO audit_logs (event_name, affected_table, executed_by) VALUES ('CLEANUP', 'orders', 'SYSTEM');
INSERT INTO audit_logs (event_name, affected_table, executed_by) VALUES ('SECURITY_AUDIT', 'users', 'SYSTEM');
INSERT INTO audit_logs (event_name, affected_table, executed_by) VALUES ('SECURITY_AUDIT', 'orders', 'SYSTEM');
INSERT INTO audit_logs (event_name, affected_table, executed_by) VALUES ('SECURITY_AUDIT', 'products', 'SYSTEM');
INSERT INTO audit_logs (event_name, affected_table, executed_by) VALUES ('SECURITY_AUDIT', 'audit_logs', 'SYSTEM');
INSERT INTO audit_logs (event_name, affected_table, executed_by) VALUES ('USER_ADD', 'users', 'SYSTEM');
INSERT INTO audit_logs (event_name, affected_table, executed_by) VALUES ('PRODUCT_ADD', 'products', 'SYSTEM');
INSERT INTO audit_logs (event_name, affected_table, executed_by) VALUES ('SCHEMA_UPGRADE', 'products', 'SYSTEM');
INSERT INTO audit_logs (event_name, affected_table, executed_by) VALUES ('SCHEMA_UPGRADE', 'users', 'SYSTEM');
INSERT INTO audit_logs (event_name, affected_table, executed_by) VALUES ('SCHEMA_UPGRADE', 'orders', 'SYSTEM');
INSERT INTO audit_logs (event_name, affected_table, executed_by) VALUES ('USER_GRANT', 'users', 'SYSTEM');
INSERT INTO audit_logs (event_name, affected_table, executed_by) VALUES ('USER_GRANT', 'orders', 'SYSTEM');
INSERT INTO audit_logs (event_name, affected_table, executed_by) VALUES ('USER_GRANT', 'products', 'SYSTEM');
INSERT INTO audit_logs (event_name, affected_table, executed_by) VALUES ('AUDIT_GRANT', 'audit_logs', 'SYSTEM');
INSERT INTO audit_logs (event_name, affected_table, executed_by) VALUES ('CONFIG_SET', 'users', 'SYSTEM');
INSERT INTO audit_logs (event_name, affected_table, executed_by) VALUES ('CONFIG_SET', 'products', 'SYSTEM');
INSERT INTO audit_logs (event_name, affected_table, executed_by) VALUES ('MAINTENANCE', 'orders', 'SYSTEM');
INSERT INTO audit_logs (event_name, affected_table, executed_by) VALUES ('MAINTENANCE', 'user_sessions', 'SYSTEM');
INSERT INTO audit_logs (event_name, affected_table, executed_by) VALUES ('TEST_RUN', 'users', 'SYSTEM');
INSERT INTO audit_logs (event_name, affected_table, executed_by) VALUES ('TEST_RUN', 'products', 'SYSTEM');
INSERT INTO audit_logs (event_name, affected_table, executed_by) VALUES ('TEST_RUN', 'orders', 'SYSTEM');
INSERT INTO audit_logs (event_name, affected_table, executed_by) VALUES ('INDEX_OPTIMIZE', 'users', 'SYSTEM');
INSERT INTO audit_logs (event_name, affected_table, executed_by) VALUES ('INDEX_OPTIMIZE', 'products', 'SYSTEM');
INSERT INTO audit_logs (event_name, affected_table, executed_by) VALUES ('TABLE_VACUUM', 'orders', 'SYSTEM');
INSERT INTO audit_logs (event_name, affected_table, executed_by) VALUES ('TABLE_VACUUM', 'user_sessions', 'SYSTEM');
INSERT INTO audit_logs (event_name, affected_table, executed_by) VALUES ('TABLE_VACUUM', 'audit_logs', 'SYSTEM');
INSERT INTO audit_logs (event_name, affected_table, executed_by) VALUES ('CLEANUP', 'user_sessions', 'SYSTEM');
INSERT INTO audit_logs (event_name, affected_table, executed_by) VALUES ('CLEANUP', 'orders', 'SYSTEM');
INSERT INTO audit_logs (event_name, affected_table, executed_by) VALUES ('SECURITY_AUDIT', 'users', 'SYSTEM');
INSERT INTO audit_logs (event_name, affected_table, executed_by) VALUES ('SECURITY_AUDIT', 'orders', 'SYSTEM');
INSERT INTO audit_logs (event_name, affected_table, executed_by) VALUES ('SECURITY_AUDIT', 'products', 'SYSTEM');
INSERT INTO audit_logs (event_name, affected_table, executed_by) VALUES ('SECURITY_AUDIT', 'audit_logs', 'SYSTEM');
INSERT INTO audit_logs (event_name, affected_table, executed_by) VALUES ('USER_ADD', 'users', 'SYSTEM');
INSERT INTO audit_logs (event_name, affected_table, executed_by) VALUES ('PRODUCT_ADD', 'products', 'SYSTEM');
INSERT INTO audit_logs (event_name, affected_table, executed_by) VALUES ('SCHEMA_UPGRADE', 'products', 'SYSTEM');
INSERT INTO audit_logs (event_name, affected_table, executed_by) VALUES ('SCHEMA_UPGRADE', 'users', 'SYSTEM');
INSERT INTO audit_logs (event_name, affected_table, executed_by) VALUES ('SCHEMA_UPGRADE', 'orders', 'SYSTEM');
INSERT INTO audit_logs (event_name, affected_table, executed_by) VALUES ('USER_GRANT', 'users', 'SYSTEM');
INSERT INTO audit_logs (event_name, affected_table, executed_by) VALUES ('USER_GRANT', 'orders', 'SYSTEM');
INSERT INTO audit_logs (event_name, affected_table, executed_by) VALUES ('USER_GRANT', 'products', 'SYSTEM');
INSERT INTO audit_logs (event_name, affected_table, executed_by) VALUES ('AUDIT_GRANT', 'audit_logs', 'SYSTEM');
INSERT INTO audit_logs (event_name, affected_table, executed_by) VALUES ('CONFIG_SET', 'users', 'SYSTEM');
INSERT INTO audit_logs (event_name, affected_table, executed_by) VALUES ('CONFIG_SET', 'products', 'SYSTEM');
INSERT INTO audit_logs (event_name, affected_table, executed_by) VALUES ('MAINTENANCE', 'orders', 'SYSTEM');
INSERT INTO audit_logs (event_name, affected_table, executed_by) VALUES ('MAINTENANCE', 'user_sessions', 'SYSTEM');
INSERT INTO audit_logs (event_name, affected_table, executed_by) VALUES ('TEST_RUN', 'users', 'SYSTEM');
INSERT INTO audit_logs (event_name, affected_table, executed_by) VALUES ('TEST_RUN', 'products', 'SYSTEM');
INSERT INTO audit_logs (event_name, affected_table, executed_by) VALUES ('TEST_RUN', 'orders', 'SYSTEM');
INSERT INTO audit_logs (event_name, affected_table, executed_by) VALUES ('INDEX_OPTIMIZE', 'users', 'SYSTEM');
INSERT INTO audit_logs (event_name, affected_table, executed_by) VALUES ('INDEX_OPTIMIZE', 'products', 'SYSTEM');
INSERT INTO audit_logs (event_name, affected_table, executed_by) VALUES ('TABLE_VACUUM', 'orders', 'SYSTEM');
INSERT INTO audit_logs (event_name, affected_table, executed_by) VALUES ('TABLE_VACUUM', 'user_sessions', 'SYSTEM');
INSERT INTO audit_logs (event_name, affected_table, executed_by) VALUES ('TABLE_VACUUM', 'audit_logs', 'SYSTEM');
INSERT INTO audit_logs (event_name, affected_table, executed_by) VALUES ('CLEANUP', 'user_sessions', 'SYSTEM');
INSERT INTO audit_logs (event_name, affected_table, executed_by) VALUES ('CLEANUP', 'orders', 'SYSTEM');
INSERT INTO audit_logs (event_name, affected_table, executed_by) VALUES ('SECURITY_AUDIT', 'users', 'SYSTEM');
INSERT INTO audit_logs (event_name, affected_table, executed_by) VALUES ('SECURITY_AUDIT', 'orders', 'SYSTEM');
INSERT INTO audit_logs (event_name, affected_table, executed_by) VALUES ('SECURITY_AUDIT', 'products', 'SYSTEM');
INSERT INTO audit_logs (event_name, affected_table, executed_by) VALUES ('SECURITY_AUDIT', 'audit_logs', 'SYSTEM')