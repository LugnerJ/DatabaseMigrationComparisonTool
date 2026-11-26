DROP TABLE IF EXISTS audit_logs;
DROP TABLE IF EXISTS product_inventory;
DROP TABLE IF EXISTS customer_orders;
DROP TABLE IF EXISTS customer_profiles;
DROP TABLE IF EXISTS system_settings;
DROP USER IF EXISTS application_svc;
DROP USER IF EXISTS readonly_user;

CREATE TABLE system_settings (
    setting_id SERIAL PRIMARY KEY,
    setting_key VARCHAR(255) UNIQUE NOT NULL,
    setting_value TEXT,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE customer_profiles (
    profile_id SERIAL PRIMARY KEY,
    username VARCHAR(100) UNIQUE NOT NULL,
    email_address VARCHAR(255) UNIQUE NOT NULL,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    account_status VARCHAR(50) DEFAULT 'active',
    last_login_date TIMESTAMP WITH TIME ZONE,
    registration_ip VARCHAR(45)
);

CREATE TABLE customer_orders (
    order_id SERIAL PRIMARY KEY,
    profile_id INTEGER REFERENCES customer_profiles(profile_id),
    order_date TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    total_amount NUMERIC(15, 2),
    currency_code VARCHAR(3),
    shipping_address_line1 TEXT,
    shipping_city VARCHAR(100),
    shipping_zip_code VARCHAR(20),
    order_status VARCHAR(50)
);

CREATE TABLE product_inventory (
    product_id SERIAL PRIMARY KEY,
    sku VARCHAR(50) UNIQUE NOT NULL,
    product_name VARCHAR(255) NOT NULL,
    base_price NUMERIC(15, 2),
    stock_quantity INTEGER DEFAULT 0,
    category_name VARCHAR(100),
    warehouse_location VARCHAR(100),
    is_discontinued BOOLEAN DEFAULT FALSE
);

CREATE TABLE audit_logs (
    log_id SERIAL PRIMARY KEY,
    event_type VARCHAR(100),
    table_name VARCHAR(100),
    record_id INTEGER,
    performed_by VARCHAR(100),
    log_timestamp TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    raw_payload TEXT
);

CREATE USER application_svc WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER readonly_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE system_settings TO application_svc;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE customer_profiles TO application_svc;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE customer_orders TO application_svc;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE product_inventory TO application_svc;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE audit_logs TO application_svc;

GRANT SELECT ON TABLE system_settings TO readonly_user;
GRANT SELECT ON TABLE customer_profiles TO readonly_user;
GRANT SELECT ON TABLE customer_orders TO readonly_user;
GRANT SELECT ON TABLE product_inventory TO readonly_user;
GRANT SELECT ON TABLE audit_logs TO readonly_user;

ALTER TABLE customer_profiles ADD COLUMN internal_notes TEXT;
ALTER TABLE customer_profiles ADD COLUMN subscription_level INTEGER DEFAULT 1;
ALTER TABLE customer_profiles ADD COLUMN preferred_language VARCHAR(10);
ALTER TABLE customer_profiles ADD COLUMN mfa_enabled BOOLEAN DEFAULT FALSE;
ALTER TABLE customer_profiles ADD COLUMN phone_number VARCHAR(30);

ALTER TABLE customer_orders ADD COLUMN payment_method VARCHAR(50);
ALTER TABLE customer_orders ADD COLUMN tracking_number VARCHAR(100);
ALTER TABLE customer_orders ADD COLUMN estimated_delivery DATE;
ALTER TABLE customer_orders ADD COLUMN discount_code VARCHAR(50);
ALTER TABLE customer_orders ADD COLUMN tax_amount NUMERIC(15, 2);

ALTER TABLE product_inventory ADD COLUMN weight_kg NUMERIC(10, 3);
ALTER TABLE product_inventory ADD COLUMN dimensions_cm VARCHAR(50);
ALTER TABLE product_inventory ADD COLUMN manufacturer VARCHAR(255);
ALTER TABLE product_inventory ADD COLUMN warranty_months INTEGER;
ALTER TABLE product_inventory ADD COLUMN supplier_contact_email VARCHAR(255);

ALTER TABLE audit_logs ADD COLUMN request_id UUID;
ALTER TABLE audit_logs ADD COLUMN session_id VARCHAR(100);
ALTER TABLE audit_logs ADD COLUMN user_agent TEXT;
ALTER TABLE audit_logs ADD COLUMN latency_ms INTEGER;
ALTER TABLE audit_logs ADD COLUMN status_code INTEGER;

INSERT INTO system_settings (setting_key, setting_value) VALUES ('site_name', 'Global Commerce Platform');
INSERT INTO system_settings (setting_key, setting_value) VALUES ('maintenance_mode', 'false');
INSERT INTO system_settings (setting_key, setting_value) VALUES ('max_upload_size_mb', '50');
INSERT INTO system_settings (setting_key, setting_value) VALUES ('default_currency', 'USD');
INSERT INTO system_settings (setting_key, setting_value) VALUES ('session_timeout_minutes', '30');

INSERT INTO product_inventory (sku, product_name, base_price, stock_quantity, category_name) VALUES ('LAP-001', 'High End Laptop', 1200.00, 50, 'Electronics');
INSERT INTO product_inventory (sku, product_name, base_price, stock_quantity, category_name) VALUES ('MOU-002', 'Wireless Mouse', 25.50, 200, 'Accessories');
INSERT INTO product_inventory (sku, product_name, base_price, stock_quantity, category_name) VALUES ('KEY-003', 'Mechanical Keyboard', 85.00, 75, 'Accessories');
INSERT INTO product_inventory (sku, product_name, base_price, stock_quantity, category_name) VALUES ('MON-004', '4K Monitor', 350.00, 30, 'Electronics');
INSERT INTO product_inventory (sku, product_name, base_price, stock_quantity, category_name) VALUES ('CAB-005', 'USB-C Cable', 10.00, 500, 'Accessories');