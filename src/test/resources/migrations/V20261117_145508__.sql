DROP TABLE IF EXISTS audit_logs;
DROP TABLE IF EXISTS user_sessions;
DROP TABLE IF EXISTS user_profiles;
DROP TABLE IF EXISTS users;
DROP TABLE IF EXISTS inventory_items;
DROP TABLE IF EXISTS categories;
DROP TABLE IF EXISTS product_metadata;
DROP TABLE IF EXISTS supply_chain_events;
DROP ROLE IF EXISTS app_user_role;
DROP ROLE IF EXISTS report_viewer;
DROP USER IF EXISTS application_svc;
DROP USER IF EXISTS reporting_svc;

CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(255) NOT NULL UNIQUE,
    email VARCHAR(255) NOT NULL UNIQUE,
    password_hash TEXT NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    last_login TIMESTAMP WITH TIME ZONE,
    failed_attempts INTEGER DEFAULT 0,
    locked_until TIMESTAMP WITH TIME ZONE
);

CREATE TABLE user_profiles (
    profile_id SERIAL PRIMARY KEY,
    user_id INTEGER NOT NULL REFERENCES users(user_id),
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    bio TEXT,
    date_of_birth DATE,
    address_line1 VARCHAR(255),
    city VARCHAR(100),
    postal_code VARCHAR(20),
    country_code CHAR(2)
);

CREATE TABLE categories (
    category_id SERIAL PRIMARY KEY,
    category_name VARCHAR(100) NOT NULL,
    parent_category_id INTEGER REFERENCES categories(category_id),
    depth_level INTEGER DEFAULT 0,
    is_internal BOOLEAN DEFAULT FALSE
);

CREATE TABLE inventory_items (
    item_id SERIAL PRIMARY KEY,
    sku VARCHAR(50) NOT NULL UNIQUE,
    name VARCHAR(255) NOT NULL,
    description TEXT,
    category_id INTEGER REFERENCES categories(category_id),
    base_price DECIMAL(12, 2) NOT NULL,
    quantity_on_hand INTEGER DEFAULT 0,
    reorder_level INTEGER DEFAULT 10,
    supplier_name VARCHAR(255),
    is_discontinued BOOLEAN DEFAULT FALSE
);

CREATE TABLE product_metadata (
    meta_id SERIAL PRIMARY KEY,
    item_id INTEGER NOT NULL REFERENCES inventory_items(item_id),
    weight_kg DECIMAL(8, 3),
    dimensions_cm VARCHAR(50),
    manufacturer_country VARCHAR(100),
    warranty_period_months INTEGER,
    storage_temp_celsius INTEGER
);

CREATE TABLE supply_chain_events (
    event_id SERIAL PRIMARY KEY,
    item_id INTEGER NOT NULL REFERENCES inventory_items(item_id),
    event_type VARCHAR(50),
    location_id VARCHAR(50),
    event_timestamp TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    notes TEXT
);

CREATE TABLE user_sessions (
    session_id SERIAL PRIMARY KEY,
    user_id INTEGER NOT NULL REFERENCES users(user_id),
    session_token TEXT NOT NULL,
    ip_address VARCHAR(45),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    expires_at TIMESTAMP WITH TIME ZONE
);

CREATE TABLE audit_logs (
    log_id SERIAL PRIMARY KEY,
    event_name VARCHAR(100),
    performed_by VARCHAR(255),
    table_affected VARCHAR(100),
    record_id INTEGER,
    change_details TEXT,
    occured_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE ROLE app_user_role;
CREATE ROLE report_viewer;

CREATE USER application_svc WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER reporting_svc WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT app_user_role TO application_svc;
GRANT report_viewer TO reporting_svc;

GRANT SELECT, INSERT, UPDATE ON users TO app_user_role;
GRANT SELECT, INSERT, UPDATE ON user_profiles TO app_user_role;
GRANT SELECT, INSERT, UPDATE ON inventory_items TO app_user_role;
GRANT SELECT, INSERT, UPDATE ON supply_chain_events TO app_user_role;
GRANT SELECT, INSERT, UPDATE ON user_sessions TO app_user_role;

GRANT SELECT ON users TO report_viewer;
GRANT SELECT ON inventory_items TO report_viewer;
GRANT SELECT ON categories TO report_viewer;
GRANT SELECT ON product_metadata TO report_viewer;
GRANT SELECT ON audit_logs TO report_viewer;

ALTER TABLE users ADD COLUMN department_id INTEGER;
ALTER TABLE users ADD COLUMN internal_notes TEXT;
ALTER TABLE inventory_items ADD COLUMN last_updated_by INTEGER;
ALTER TABLE inventory_items ADD COLUMN created_by INTEGER;
ALTER TABLE supply_chain_events ADD COLUMN transaction_ref VARCHAR(100);
ALTER TABLE categories ADD COLUMN slug VARCHAR(150);
ALTER TABLE user_profiles ADD COLUMN emergency_contact_name VARCHAR(100);
ALTER TABLE user_profiles ADD COLUMN emergency_contact_phone VARCHAR(50);
ALTER TABLE audit_logs ADD COLUMN request_id UUID;
ALTER TABLE user_sessions ADD COLUMN user_agent TEXT;