DROP TABLE IF EXISTS users_inventory;
DROP TABLE IF EXISTS audit_logs;
DROP TABLE IF EXISTS products;
DROP TABLE IF EXISTS categories;
DROP TABLE IF EXISTS inventory_locations;
DROP TABLE IF EXISTS users;
DROP ROLE IF EXISTS app_user;
DROP ROLE IF EXISTS auditor;

CREATE TABLE categories (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    description TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    sort_order INTEGER DEFAULT 0,
    parent_id INTEGER
);

CREATE TABLE products (
    id SERIAL PRIMARY KEY,
    category_id INTEGER REFERENCES categories(id),
    sku VARCHAR(100) UNIQUE NOT NULL,
    name VARCHAR(255) NOT NULL,
    price DECIMAL(12, 2) DEFAULT 0.00,
    quantity_on_hand INTEGER DEFAULT 0,
    min_stock_level INTEGER DEFAULT 5,
    max_stock_level INTEGER DEFAULT 100,
    is_discontinued BOOLEAN DEFAULT FALSE,
    supplier_name VARCHAR(255),
    warehouse_code VARCHAR(50),
    version_number INTEGER DEFAULT 1,
    last_restock_date TIMESTAMP,
    notes TEXT
);

CREATE TABLE inventory_locations (
    id SERIAL PRIMARY KEY,
    code VARCHAR(50) UNIQUE NOT NULL,
    name VARCHAR(255),
    address VARCHAR(500),
    capacity INTEGER,
    manager_name VARCHAR(255),
    region VARCHAR(100),
    is_cold_storage BOOLEAN DEFAULT FALSE,
    latitude DECIMAL(10, 8),
    longitude DECIMAL(11, 8)
);

CREATE TABLE users (
    id SERIAL PRIMARY KEY,
    username VARCHAR(100) UNIQUE NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    hashed_password VARCHAR(512) NOT NULL,
    role VARCHAR(50) DEFAULT 'viewer',
    last_login TIMESTAMP,
    failed_login_attempts INTEGER DEFAULT 0,
    is_locked BOOLEAN DEFAULT FALSE,
    account_created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    phone_number VARCHAR(20)
);

CREATE TABLE users_inventory (
    id SERIAL PRIMARY KEY,
    user_id INTEGER REFERENCES users(id),
    product_id INTEGER REFERENCES products(id),
    assigned_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    status VARCHAR(50),
    priority_level VARCHAR(20),
    internal_reference VARCHAR(100),
    comments TEXT
);

CREATE TABLE audit_logs (
    id SERIAL PRIMARY KEY,
    log_time TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    user_id INTEGER,
    action_type VARCHAR(50),
    target_table VARCHAR(100),
    target_id INTEGER,
    ip_address VARCHAR(45),
    details TEXT,
    severity_level VARCHAR(20)
);

CREATE ROLE app_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE auditor WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON TABLE products TO app_user;
GRANT SELECT, INSERT, UPDATE ON TABLE categories TO app_user;
GRANT SELECT, INSERT, UPDATE ON TABLE inventory_locations TO app_user;
GRANT SELECT, INSERT, UPDATE ON TABLE users_inventory TO app_user;
GRANT SELECT, INSERT ON TABLE audit_logs TO app_user;

GRANT SELECT ON TABLE products TO auditor;
GRANT SELECT ON TABLE categories TO auditor;
GRANT SELECT ON TABLE inventory_locations TO auditor;
GRANT SELECT ON TABLE users_inventory TO auditor;
GRANT SELECT ON TABLE audit_logs TO auditor;

ALTER TABLE products ADD COLUMN IF NOT EXISTS shelf_life_days INTEGER;
ALTER TABLE products ADD COLUMN IF NOT EXISTS tax_code VARCHAR(20);
ALTER TABLE products ADD COLUMN IF NOT EXISTS weight_grams DECIMAL(10, 2);
ALTER TABLE products ADD COLUMN IF NOT EXISTS country_of_origin VARCHAR(100);
ALTER TABLE products ADD COLUMN IF NOT EXISTS material_composition TEXT;

ALTER TABLE users ADD COLUMN IF NOT EXISTS preferred_language VARCHAR(10);
ALTER TABLE users ADD COLUMN IF NOT EXISTS theme_preference VARCHAR(20);
ALTER TABLE users ADD COLUMN IF NOT EXISTS mfa_enabled BOOLEAN DEFAULT FALSE;
ALTER TABLE users ADD COLUMN IF NOT EXISTS last_password_change TIMESTAMP;
ALTER TABLE users ADD COLUMN IF NOT EXISTS lockout_expiry TIMESTAMP;

ALTER TABLE categories ADD COLUMN IF NOT EXISTS display_color VARCHAR(7);
ALTER TABLE categories ADD COLUMN IF NOT EXISTS icon_path VARCHAR(255);
ALTER TABLE categories ADD COLUMN IF NOT EXISTS meta_title VARCHAR(255);
ALTER TABLE categories ADD COLUMN IF NOT EXISTS meta_description VARCHAR(500);
ALTER TABLE categories ADD COLUMN IF NOT EXISTS canonical_url VARCHAR(255);

ALTER TABLE audit_logs ADD COLUMN IF NOT EXISTS session_id VARCHAR(100);
ALTER TABLE audit_logs ADD COLUMN IF NOT EXISTS request_id VARCHAR(100);
ALTER TABLE audit_logs ADD COLUMN IF NOT EXISTS app_version VARCHAR(20);
ALTER TABLE audit_logs ADD COLUMN IF NOT EXISTS user_agent VARCHAR(500);
ALTER TABLE audit_logs ADD COLUMN IF NOT EXISTS duration_ms INTEGER;

ALTER TABLE inventory_locations ADD COLUMN IF NOT EXISTS timezone VARCHAR(100);
ALTER TABLE inventory_locations ADD COLUMN IF NOT EXISTS business_hours VARCHAR(100);
ALTER TABLE inventory_locations ADD COLUMN IF NOT EXISTS is_public BOOLEAN DEFAULT TRUE;
ALTER TABLE inventory_locations ADD COLUMN IF NOT EXISTS floor_count INTEGER;
ALTER TABLE inventory_locations ADD COLUMN IF NOT EXISTS square_footage DECIMAL(12, 2);