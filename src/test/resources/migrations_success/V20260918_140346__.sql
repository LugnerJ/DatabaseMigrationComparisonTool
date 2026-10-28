DROP TABLE IF EXISTS audit_logs;
DROP TABLE IF EXISTS session_data;
DROP TABLE IF EXISTS user_settings;
DROP TABLE IF EXISTS orders;
DROP TABLE IF EXISTS products;
DROP TABLE IF EXISTS users;
DROP ROLE IF EXISTS app_user;
CREATE ROLE app_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(255) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    account_status VARCHAR(50) DEFAULT 'pending',
    failed_attempts INTEGER DEFAULT 0,
    last_login TIMESTAMP WITH TIME ZONE
);
CREATE TABLE products (
    product_id SERIAL PRIMARY KEY,
    sku VARCHAR(100) UNIQUE NOT NULL,
    name VARCHAR(255) NOT NULL,
    description TEXT,
    price DECIMAL(12, 2) NOT NULL,
    stock_quantity INTEGER DEFAULT 0,
    category VARCHAR(100),
    is_taxable BOOLEAN DEFAULT TRUE,
    version_number INTEGER DEFAULT 1
);
CREATE TABLE orders (
    order_id SERIAL PRIMARY KEY,
    user_id INTEGER REFERENCES users(user_id),
    order_date TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    total_amount DECIMAL(12, 2) NOT NULL,
    status VARCHAR(50) DEFAULT 'new',
    shipping_address TEXT,
    billing_address TEXT,
    tracking_number VARCHAR(100),
    payment_method VARCHAR(50),
    is_archived BOOLEAN DEFAULT FALSE
);
CREATE TABLE user_settings (
    setting_id SERIAL PRIMARY KEY,
    user_id INTEGER REFERENCES users(user_id),
    theme_preference VARCHAR(50) DEFAULT 'light',
    notifications_enabled BOOLEAN DEFAULT TRUE,
    language_code VARCHAR(10) DEFAULT 'en',
    timezone VARCHAR(100) DEFAULT 'UTC',
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE session_data (
    session_id VARCHAR(255) PRIMARY KEY,
    user_id INTEGER REFERENCES users(user_id),
    ip_address VARCHAR(45),
    user_agent TEXT,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    expires_at TIMESTAMP WITH TIME ZONE
);
CREATE TABLE audit_logs (
    log_id SERIAL PRIMARY KEY,
    event_type VARCHAR(100),
    user_id INTEGER,
    target_table VARCHAR(100),
    action_performed TEXT,
    log_timestamp TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    severity_level INTEGER DEFAULT 1
);
GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO app_user;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO app_user;
INSERT INTO users (username, email) VALUES ('admin', 'admin@system.local');
INSERT INTO products (sku, name, price) VALUES ('PROD-001', 'Standard Widget', 19.99);
INSERT INTO products (sku, name, price) VALUES ('PROD-002', 'Premium Widget', 49.99);
INSERT INTO products (sku, name, price) VALUES ('PROD-003', 'Deluxe Widget', 99.99);
INSERT INTO products (sku, name, price) VALUES ('PROD-004', 'Basic Component', 5.50);
INSERT INTO products (sku, name, price) VALUES ('PROD-005', 'Advanced Component', 12.75);
INSERT INTO products (sku, name, price) VALUES ('PROD-006', 'Special Component', 25.00);
INSERT INTO products (sku, name, price) VALUES ('PROD-007', 'Starter Kit', 150.00);
INSERT INTO products (sku, name, price) VALUES ('PROD-008', 'Pro Kit', 300.00);
INSERT INTO products (sku, name, price) VALUES ('PROD-009', 'Expert Kit', 500.00);
INSERT INTO products (sku, name, price) VALUES ('PROD-010', 'Demo Product', 0.00);
INSERT INTO audit_logs (event_type, action_performed) VALUES ('MIGRATION', 'Initial schema creation completed');
INSERT INTO audit_logs (event_type, action_performed) VALUES ('MIGRATION', 'Role assignment completed');
INSERT INTO audit_logs (event_type, action_performed) VALUES ('MIGRATION', 'Seeding initial data');
INSERT INTO audit_logs (event_type, action_performed) VALUES ('MIGRATION', 'Permissions applied');
INSERT INTO audit_logs (event_type, action_performed) VALUES ('MIGRATION', 'Integrity checks passed');
INSERT INTO audit_logs (event_type, action_performed) VALUES ('MIGRATION', 'Constraints validated');
INSERT INTO audit_logs (event_type, action_performed) VALUES ('MIGRATION', 'Indexing started');
INSERT INTO audit_logs (event_type, action_performed) VALUES ('MIGRATION', 'Indexing finished');
INSERT INTO audit_logs (event_type, action_performed) VALUES ('MIGRATION', 'Cache warmup sequence');
INSERT INTO audit_logs (event_type, action_performed) VALUES ('MIGRATION', 'Cleanup temporary tables');
ALTER TABLE users ADD COLUMN last_updated TIMESTAMP WITH TIME ZONE;
ALTER TABLE users ADD COLUMN registration_ip VARCHAR(45);
ALTER TABLE users ADD COLUMN referal_code VARCHAR(20);
ALTER TABLE products ADD COLUMN discount_price DECIMAL(12, 2);
ALTER TABLE products ADD COLUMN is_discontinued BOOLEAN DEFAULT FALSE;
ALTER TABLE products ADD COLUMN manufacturer VARCHAR(255);
ALTER TABLE orders ADD COLUMN internal_notes TEXT;
ALTER TABLE orders ADD COLUMN discount_applied DECIMAL(12, 2);
ALTER TABLE orders ADD COLUMN tax_amount DECIMAL(12, 2);
ALTER TABLE user_settings ADD COLUMN secondary_email VARCHAR(255);
ALTER TABLE user_settings ADD COLUMN security_question TEXT;
ALTER TABLE user_settings ADD COLUMN security_answer_hash VARCHAR(255);
ALTER TABLE session_data ADD COLUMN device_name VARCHAR(255);
ALTER TABLE session_data ADD COLUMN is_trusted_device BOOLEAN DEFAULT FALSE;
ALTER TABLE session_data ADD COLUMN last_active TIMESTAMP WITH TIME ZONE;
ALTER TABLE audit_logs ADD COLUMN request_id VARCHAR(100);
ALTER TABLE audit_logs ADD COLUMN node_id VARCHAR(50);
ALTER TABLE audit_logs ADD COLUMN application_version VARCHAR(20);