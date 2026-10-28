DROP TABLE IF EXISTS audit_logs;
DROP TABLE IF EXISTS user_sessions;
DROP TABLE IF EXISTS permissions;
DROP TABLE IF EXISTS user_profiles;
DROP TABLE IF EXISTS users;
DROP TABLE IF EXISTS organization_metadata;
DROP TABLE IF EXISTS system_parameters;
DROP TABLE IF EXISTS regional_tax_settings;
DROP TABLE IF EXISTS inventory_stock;
DROP TABLE IF EXISTS product_catalog;
DROP USER IF EXISTS application_svc;

CREATE USER application_svc WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(255) NOT NULL UNIQUE,
    email VARCHAR(255) NOT NULL UNIQUE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    last_login TIMESTAMP WITH TIME ZONE,
    failed_login_attempts INTEGER DEFAULT 0,
    password_hash VARCHAR(512) NOT NULL
);

CREATE TABLE user_profiles (
    profile_id SERIAL PRIMARY KEY,
    user_id INTEGER REFERENCES users(user_id),
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    bio TEXT,
    date_of_birth DATE,
    preferred_language VARCHAR(10),
    timezone VARCHAR(50)
);

CREATE TABLE permissions (
    permission_id SERIAL PRIMARY KEY,
    role_name VARCHAR(50) NOT NULL,
    access_level INTEGER NOT NULL,
    description TEXT
);

CREATE TABLE user_sessions (
    session_id UUID PRIMARY KEY,
    user_id INTEGER REFERENCES users(user_id),
    session_token VARCHAR(1024) NOT NULL,
    expires_at TIMESTAMP WITH TIME ZONE NOT NULL,
    ip_address VARCHAR(45)
);

CREATE TABLE audit_logs (
    log_id BIGSERIAL PRIMARY KEY,
    user_id INTEGER,
    action_type VARCHAR(50),
    target_table VARCHAR(50),
    timestamp TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    details TEXT
);

CREATE TABLE organization_metadata (
    org_id SERIAL PRIMARY KEY,
    org_name VARCHAR(255) NOT NULL,
    tax_id VARCHAR(50),
    registration_date DATE,
    contact_email VARCHAR(255),
    is_verified BOOLEAN DEFAULT FALSE
);

CREATE TABLE system_parameters (
    param_key VARCHAR(100) PRIMARY KEY,
    param_value TEXT,
    updated_by VARCHAR(100),
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE regional_tax_settings (
    region_code VARCHAR(10) PRIMARY KEY,
    tax_rate NUMERIC(5, 4),
    currency_code VARCHAR(3),
    is_vat_applicable BOOLEAN DEFAULT TRUE
);

CREATE TABLE product_catalog (
    product_id SERIAL PRIMARY KEY,
    sku VARCHAR(100) NOT NULL UNIQUE,
    product_name VARCHAR(255),
    unit_price NUMERIC(15, 2),
    stock_count INTEGER DEFAULT 0,
    category_id INTEGER,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE inventory_stock (
    stock_id SERIAL PRIMARY KEY,
    product_id INTEGER REFERENCES product_catalog(product_id),
    warehouse_location VARCHAR(100),
    quantity_on_hand INTEGER,
    min_threshold INTEGER,
    last_restock_date DATE
);

ALTER TABLE users ADD COLUMN security_level INTEGER DEFAULT 1;
ALTER TABLE users ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE users ADD COLUMN verification_token VARCHAR(255);
ALTER TABLE product_catalog ADD COLUMN weight_kg NUMERIC(10, 3);
ALTER TABLE product_catalog ADD COLUMN dimensions VARCHAR(50);
ALTER TABLE product_catalog ADD COLUMN manufacturer VARCHAR(255);

GRANT SELECT, INSERT, UPDATE ON users TO application_svc;
GRANT SELECT, INSERT ON audit_logs TO application_svc;
GRANT SELECT ON product_catalog TO application_svc;
GRANT SELECT, INSERT, UPDATE ON inventory_stock TO application_svc;

INSERT INTO permissions (role_name, access_level, description) VALUES ('admin', 10, 'Full system access');
INSERT INTO system_parameters (param_key, param_value) VALUES ('MAX_LOGIN_ATTEMPTS', '5');
INSERT INTO regional_tax_settings (region_code, tax_rate, currency_code) VALUES ('US_NY', 0.0887, 'USD');
INSERT INTO organization_metadata (org_name, tax_id) VALUES ('Global Tech Solutions', 'TX-998877');
INSERT INTO users (username, email, password_hash) VALUES ('admin_user', 'admin@sys.local', 'dummy_hash_1');
INSERT INTO product_catalog (sku, product_name, unit_price) VALUES ('PROD-001', 'Test Widget', 19.99);
INSERT INTO inventory_stock (product_id, warehouse_location, quantity_on_hand) VALUES (1, 'NORTH_WH', 500);
INSERT INTO audit_logs (user_id, action_type, target_table) VALUES (1, 'CREATE', 'users')