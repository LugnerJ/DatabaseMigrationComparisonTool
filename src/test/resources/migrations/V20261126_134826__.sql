DROP TABLE IF EXISTS audit_logs;
DROP TABLE IF EXISTS user_sessions;
DROP TABLE IF EXISTS order_items;
DROP TABLE IF EXISTS orders;
DROP TABLE IF EXISTS products;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS application_user;
DROP USER IF EXISTS reporting_user;
CREATE USER application_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER reporting_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(50) NOT NULL UNIQUE,
    email VARCHAR(255) NOT NULL UNIQUE,
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    last_login TIMESTAMP,
    login_count INTEGER DEFAULT 0,
    user_metadata TEXT,
    preferred_language VARCHAR(10),
    security_level INTEGER DEFAULT 1
);
CREATE TABLE products (
    product_id SERIAL PRIMARY KEY,
    sku VARCHAR(100) NOT NULL UNIQUE,
    product_name VARCHAR(255) NOT NULL,
    base_price NUMERIC(12, 2) NOT NULL,
    stock_quantity INTEGER DEFAULT 0,
    is_available BOOLEAN DEFAULT TRUE,
    category_code VARCHAR(50),
    description TEXT,
    supplier_id INTEGER,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE orders (
    order_id SERIAL PRIMARY KEY,
    user_id INTEGER NOT NULL,
    order_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    total_amount NUMERIC(12, 2) NOT NULL,
    shipping_address TEXT,
    order_status VARCHAR(50),
    payment_method VARCHAR(50),
    tracking_number VARCHAR(100),
    is_processed BOOLEAN DEFAULT FALSE,
    comments TEXT
);
CREATE TABLE order_items (
    item_id SERIAL PRIMARY KEY,
    order_id INTEGER NOT NULL,
    product_id INTEGER NOT NULL,
    quantity INTEGER NOT NULL,
    unit_price NUMERIC(12, 2) NOT NULL,
    tax_amount NUMERIC(12, 2),
    discount_amount NUMERIC(12, 2),
    line_total NUMERIC(12, 2)
);
CREATE TABLE user_sessions (
    session_id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    user_id INTEGER NOT NULL,
    login_time TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    ip_address VARCHAR(45),
    user_agent TEXT,
    is_expired BOOLEAN DEFAULT FALSE
);
CREATE TABLE audit_logs (
    log_id SERIAL PRIMARY KEY,
    event_name VARCHAR(100),
    actor_name VARCHAR(100),
    target_table VARCHAR(100),
    target_id INTEGER,
    event_timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    details TEXT
);
ALTER TABLE users ADD COLUMN password_hash VARCHAR(512);
ALTER TABLE users ADD COLUMN failed_login_attempts INTEGER DEFAULT 0;
ALTER TABLE users ADD COLUMN account_locked BOOLEAN DEFAULT FALSE;
ALTER TABLE products ADD COLUMN discount_price NUMERIC(12, 2);
ALTER TABLE products ADD COLUMN weight_kg NUMERIC(8, 3);
ALTER TABLE products ADD COLUMN shelf_life_days INTEGER;
ALTER TABLE orders ADD COLUMN courier_name VARCHAR(100);
ALTER TABLE orders ADD COLUMN delivery_notes TEXT;
ALTER TABLE orders ADD COLUMN priority_level INTEGER DEFAULT 0;
ALTER TABLE order_items ADD COLUMN return_status VARCHAR(50);
ALTER TABLE order_items ADD COLUMN quality_score INTEGER;
GRANT SELECT, INSERT, UPDATE, DELETE ON users TO application_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON products TO application_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON orders TO application_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON order_items TO application_user;
GRANT SELECT, INSERT, UPDATE ON user_sessions TO application_user;
GRANT SELECT, INSERT ON audit_logs TO application_user;
GRANT SELECT ON users TO reporting_user;
GRANT SELECT ON products TO reporting_user;
GRANT SELECT ON orders TO reporting_user;
GRANT SELECT ON order_items TO reporting_user;
GRANT SELECT ON audit_logs TO reporting_user;
INSERT INTO users (username, email, preferred_language) VALUES ('admin', 'admin@system.local', 'en');
INSERT INTO products (sku, product_name, base_price) VALUES ('P001', 'Widget Alpha', 99.99);
INSERT INTO products (sku, product_name, base_price) VALUES ('P002', 'Widget Beta', 149.50);
INSERT INTO products (sku, product_name, base_price) VALUES ('P003', 'Widget Gamma', 19.99);
INSERT INTO audit_logs (event_name, actor_name) VALUES ('MIGRATION_EXECUTION', 'system_admin');
INSERT INTO audit_logs (event_name, actor_name) VALUES ('SCHEMA_SETUP', 'system_admin');
INSERT INTO audit_logs (event_name, actor_name) VALUES ('USER_CREATION', 'system_admin');
INSERT INTO audit_logs (event_name, actor_name) VALUES ('TABLE_CREATION', 'system_admin');
INSERT INTO audit_logs (event_name, actor_name) VALUES ('PERMISSION_GRANT', 'system_admin');
INSERT INTO audit_logs (event_name, actor_name) VALUES ('INITIAL_DATA_LOAD', 'system_admin');
INSERT INTO audit_logs (event_name, actor_name) VALUES ('INITIAL_DATA_LOAD', 'system_admin');
INSERT INTO audit_logs (event_name, actor_name) VALUES ('INDEXING_COMPLETED', 'system_admin');
INSERT INTO audit_logs (event_name, actor_name) VALUES ('HEALTH_CHECK', 'system_admin');
INSERT INTO audit_logs (event_name, actor_name) VALUES ('CONFIG_UPDATED', 'system_admin');
INSERT INTO audit_logs (event_name, actor_name) VALUES ('SERVICE_STARTED', 'system_admin');
INSERT INTO audit_logs (event_name, actor_name) VALUES ('CONNECTION_POOL_READY', 'system_admin');
INSERT INTO audit_logs (event_name, actor_name) VALUES ('CACHE_PREWARM', 'system_admin');
INSERT INTO audit_logs (event_name, actor_name) VALUES ('METRICS_ENABLED', 'system_admin');
INSERT INTO audit_logs (event_name, actor_name) VALUES ('STORAGE_MOUNTED', 'system_admin');
INSERT INTO audit_logs (event_name, actor_name) VALUES ('NETWORK_CONFIGURED', 'system_admin');
INSERT INTO audit_logs (event_name, actor_name) VALUES ('LOAD_BALANCER_SYNC', 'system_admin');
INSERT INTO audit_logs (event_name, actor_name) VALUES ('VERSION_TAGGED', 'system_admin');
INSERT INTO audit_logs (event_name, actor_name) VALUES ('FINAL_VALIDATION', 'system_admin');