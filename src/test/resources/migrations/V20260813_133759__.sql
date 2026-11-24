DROP TABLE IF EXISTS analytics_logs;
DROP TABLE IF EXISTS system_metrics;
DROP TABLE IF EXISTS audit_trails;
DROP TABLE IF EXISTS user_sessions;
DROP TABLE IF EXISTS product_inventory;
DROP TABLE IF EXISTS category_metadata;
DROP TABLE IF EXISTS application_settings;
DROP TABLE IF EXISTS order_details;
DROP TABLE IF EXISTS customer_profiles;
DROP USER IF EXISTS migration_svc;
DROP USER IF EXISTS reporting_svc;
CREATE USER migration_svc WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER reporting_svc WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE customer_profiles (
    id SERIAL PRIMARY KEY,
    username VARCHAR(100) NOT NULL,
    email VARCHAR(255) NOT NULL,
    status VARCHAR(50),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE order_details (
    order_id SERIAL PRIMARY KEY,
    customer_id INT NOT NULL,
    total_amount DECIMAL(12,2),
    order_date TIMESTAMP,
    is_processed BOOLEAN DEFAULT FALSE
);
CREATE TABLE application_settings (
    key_name VARCHAR(100) PRIMARY KEY,
    key_value TEXT,
    updated_at TIMESTAMP
);
CREATE TABLE category_metadata (
    category_id INT PRIMARY KEY,
    display_name VARCHAR(200),
    description TEXT,
    parent_id INT
);
CREATE TABLE product_inventory (
    sku VARCHAR(50) PRIMARY KEY,
    product_name TEXT,
    stock_count INT,
    price DECIMAL(10,2),
    warehouse_loc VARCHAR(50)
);
CREATE TABLE user_sessions (
    session_id UUID PRIMARY KEY,
    user_id INT,
    login_time TIMESTAMP,
    ip_address VARCHAR(45)
);
CREATE TABLE audit_trails (
    entry_id BIGSERIAL PRIMARY KEY,
    event_type VARCHAR(100),
    actor VARCHAR(100),
    timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    details TEXT
);
CREATE TABLE system_metrics (
    metric_id BIGSERIAL PRIMARY KEY,
    cpu_usage FLOAT,
    mem_usage FLOAT,
    disk_io FLOAT,
    sample_time TIMESTAMP
);
CREATE TABLE analytics_logs (
    log_id BIGSERIAL PRIMARY KEY,
    page_url VARCHAR(500),
    referrer VARCHAR(500),
    duration_ms INT,
    browser_info TEXT
);
GRANT SELECT, INSERT, UPDATE ON ALL TABLES IN SCHEMA public TO migration_svc;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO reporting_svc;
ALTER TABLE customer_profiles ADD COLUMN IF NOT EXISTS phone_number VARCHAR(20);
ALTER TABLE customer_profiles ADD COLUMN IF NOT EXISTS region_code VARCHAR(10);
ALTER TABLE order_details ADD COLUMN IF NOT EXISTS currency_code CHAR(3);
ALTER TABLE product_inventory ADD COLUMN IF NOT EXISTS supplier_id INT;
ALTER TABLE audit_trails ADD COLUMN IF NOT EXISTS severity_level VARCHAR(20);
INSERT INTO application_settings (key_name, key_value, updated_at) VALUES ('maintenance_mode', 'false', CURRENT_TIMESTAMP);
INSERT INTO application_settings (key_name, key_value, updated_at) VALUES ('version', '1.0.0', CURRENT_TIMESTAMP);
INSERT INTO application_settings (key_name, key_value, updated_at) VALUES ('max_connections', '100', CURRENT_TIMESTAMP);
INSERT INTO application_settings (key_name, key_value, updated_at) VALUES ('timeout_seconds', '30', CURRENT_TIMESTAMP);
INSERT INTO category_metadata (category_id, display_name, description) VALUES (1, 'Electronics', 'Gadgets and hardware');
INSERT INTO category_metadata (category_id, display_name, description) VALUES (2, 'Books', 'Physical and digital media');
INSERT INTO category_metadata (category_id, display_name, description) VALUES (3, 'Clothing', 'Apparel and accessories');
INSERT INTO category_metadata (category_id, display_name, description) VALUES (4, 'Home', 'Decor and furniture');
INSERT INTO product_inventory (sku, product_name, stock_count, price) VALUES ('A001', 'Widget A', 100, 19.99);
INSERT INTO product_inventory (sku, product_name, stock_count, price) VALUES ('A002', 'Widget B', 50, 29.99);
INSERT INTO product_inventory (sku, product_name, stock_count, price) VALUES ('A003', 'Widget C', 200, 9.99);
INSERT INTO product_inventory (sku, product_name, stock_count, price) VALUES ('A004', 'Widget D', 10, 99.99);
INSERT INTO audit_trails (event_type, actor, details) VALUES ('LOGIN', 'admin', 'System initialization');
INSERT INTO audit_trails (event_type, actor, details) VALUES ('CONFIG_CHANGE', 'admin', 'Updated max_connections');
INSERT INTO audit_trails (event_type, actor, details) VALUES ('USER_CREATE', 'system', 'Created migration_svc');
INSERT INTO audit_trails (event_type, actor, details) VALUES ('TABLE_CREATE', 'admin', 'Created inventory schema');
INSERT INTO system_metrics (cpu_usage, mem_usage, disk_io, sample_time) VALUES (10.5, 45.2, 2.1, CURRENT_TIMESTAMP);
INSERT INTO system_metrics (cpu_usage, mem_usage, disk_io, sample_time) VALUES (12.1, 46.0, 1.9, CURRENT_TIMESTAMP);
INSERT INTO analytics_logs (page_url, referrer, duration_ms) VALUES ('/home', 'google', 200);
INSERT INTO analytics_logs (page_url, referrer, duration_ms) VALUES ('/products', 'internal', 150);
ALTER TABLE customer_profiles ALTER COLUMN username SET NOT NULL;
ALTER TABLE order_details ALTER COLUMN total_amount SET DEFAULT 0.00;
ALTER TABLE product_inventory ALTER COLUMN price SET DEFAULT 0.00;
ALTER TABLE category_metadata ALTER COLUMN display_name SET NOT NULL;
ALTER TABLE application_settings ALTER COLUMN key_value SET NOT NULL;
ALTER TABLE audit_trails ALTER COLUMN event_type SET NOT NULL;
ALTER TABLE system_metrics ALTER COLUMN cpu_usage SET DEFAULT 0.0;
ALTER TABLE analytics_logs ALTER COLUMN duration_ms SET DEFAULT 0;
CREATE INDEX idx_user_username ON customer_profiles(username);
CREATE INDEX idx_order_customer ON order_details(customer_id);
CREATE INDEX idx_product_price ON product_inventory(price);
CREATE INDEX idx_audit_timestamp ON audit_trails(timestamp);
CREATE INDEX idx_metrics_sample ON system_metrics(sample_time);
CREATE INDEX idx_logs_url ON analytics_logs(page_url);
CREATE INDEX idx_category_name ON category_metadata(display_name);
CREATE INDEX idx_session_user ON user_sessions(user_id);
INSERT INTO application_settings (key_name, key_value, updated_at) VALUES ('api_enabled', 'true', CURRENT_TIMESTAMP);
INSERT INTO application_settings (key_name, key_value, updated_at) VALUES ('retry_attempts', '3', CURRENT_TIMESTAMP);
INSERT INTO application_settings (key_name, key_value, updated_at) VALUES ('log_level', 'info', CURRENT_TIMESTAMP);
INSERT INTO application_settings (key_name, key_value, updated_at) VALUES ('region', 'us-east-1', CURRENT_TIMESTAMP);
INSERT INTO category_metadata (category_id, display_name, description) VALUES (5, 'Garden', 'Tools and seeds');
INSERT INTO category_metadata (category_id, display_name, description) VALUES (6, 'Toys', 'Kids entertainment');
INSERT INTO category_metadata (category_id, display_name, description) VALUES (7, 'Automotive', 'Parts and accessories');
INSERT INTO product_inventory (sku, product_name, stock_count, price) VALUES ('B001', 'Tool A', 15, 45.00);
INSERT INTO product_inventory (sku, product_name, stock_count, price) VALUES ('B002', 'Toy A', 100, 15.00);
INSERT INTO product_inventory (sku, product_name, stock_count, price) VALUES ('B003', 'Part A', 5, 250.00);
INSERT INTO audit_trails (event_type, actor, details) VALUES ('MAINTENANCE', 'system', 'Full backup');
INSERT INTO audit_trails (event_type, actor, details) VALUES ('AUTH_FAILURE', 'unknown', 'Invalid login attempt');
INSERT INTO system_metrics (cpu_usage, mem_usage, disk_io, sample_time) VALUES (8.2, 42.1, 1.2, CURRENT_TIMESTAMP);
INSERT INTO analytics_logs (page_url, referrer, duration_ms) VALUES ('/login', 'direct', 80);
ALTER TABLE customer_profiles ALTER COLUMN email SET NOT NULL;
ALTER TABLE product_inventory ALTER COLUMN product_name SET NOT NULL;
ALTER TABLE audit_trails ALTER COLUMN actor SET NOT NULL;
ALTER TABLE system_metrics ALTER COLUMN mem_usage SET DEFAULT 0.0;
ALTER TABLE analytics_logs ALTER COLUMN log_id SET DEFAULT nextval('analytics_logs_log_id_seq');
ALTER TABLE audit_trails ALTER COLUMN entry_id SET DEFAULT nextval('audit_trails_entry_id_seq');
ALTER TABLE system_metrics ALTER COLUMN metric_id SET DEFAULT nextval('system_metrics_metric_id_seq');
ALTER TABLE order_details ALTER COLUMN is_processed SET DEFAULT FALSE;
ALTER TABLE customer_profiles ALTER COLUMN created_at SET DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE audit_trails ALTER COLUMN timestamp SET DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE system_metrics ALTER COLUMN sample_time SET DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE application_settings ALTER COLUMN updated_at SET DEFAULT CURRENT_TIMESTAMP;
UPDATE application_settings SET key_value = 'prod' WHERE key_name = 'region';
UPDATE product_inventory SET stock_count = stock_count + 1 WHERE sku = 'A001';
UPDATE category_metadata SET description = 'All home items' WHERE category_id = 4;
UPDATE customer_profiles SET status = 'active' WHERE id = 1;
UPDATE audit_trails SET severity_level = 'INFO' WHERE event_type = 'LOGIN';
UPDATE analytics_logs SET referrer = 'internal' WHERE page_url = '/home';
UPDATE order_details SET is_processed = TRUE WHERE order_id = 1;
UPDATE system_metrics SET cpu_usage = 5.0 WHERE cpu_usage > 15.0;
UPDATE application_settings SET key_value = '4' WHERE key_name = 'retry_attempts';
UPDATE category_metadata SET parent_id = 1 WHERE category_id = 1;
UPDATE product_inventory SET price = 100.00 WHERE sku = 'B003';
UPDATE customer_profiles SET status = 'pending' WHERE email LIKE '%@example.com';
UPDATE audit_trails SET severity_level = 'WARNING' WHERE event_type = 'AUTH_FAILURE';
UPDATE analytics_logs SET duration_ms = 100 WHERE duration_ms < 50;
UPDATE order_details SET total_amount = total_amount * 1.1 WHERE order_date < CURRENT_TIMESTAMP;
UPDATE system_metrics SET mem_usage = 40.0 WHERE mem_usage > 50.0;