DROP TABLE IF EXISTS audit_logs;
DROP TABLE IF EXISTS order_items;
DROP TABLE IF EXISTS orders;
DROP TABLE IF EXISTS products;
DROP TABLE IF EXISTS users_profiles;
DROP TABLE IF EXISTS app_users;
DROP USER IF EXISTS service_app;
DROP USER IF EXISTS reporting_user;

CREATE USER service_app WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER reporting_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE app_users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(255) NOT NULL UNIQUE,
    email VARCHAR(255) NOT NULL UNIQUE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    active BOOLEAN DEFAULT TRUE,
    account_balance DECIMAL(15, 2) DEFAULT 0.00
);

CREATE TABLE users_profiles (
    profile_id SERIAL PRIMARY KEY,
    user_id INTEGER REFERENCES app_users(user_id),
    bio TEXT,
    phone_number VARCHAR(50),
    preferred_language VARCHAR(10),
    last_login TIMESTAMP WITH TIME ZONE
);

CREATE TABLE products (
    product_id SERIAL PRIMARY KEY,
    product_name VARCHAR(255) NOT NULL,
    sku VARCHAR(100) UNIQUE NOT NULL,
    price DECIMAL(12, 2) NOT NULL,
    stock_quantity INTEGER DEFAULT 0,
    is_discontinued BOOLEAN DEFAULT FALSE,
    category VARCHAR(100),
    manufacturer VARCHAR(255)
);

CREATE TABLE orders (
    order_id SERIAL PRIMARY KEY,
    user_id INTEGER REFERENCES app_users(user_id),
    order_date TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    status VARCHAR(50) DEFAULT 'PENDING',
    total_amount DECIMAL(15, 2) DEFAULT 0.00,
    shipping_address TEXT,
    tracking_number VARCHAR(100)
);

CREATE TABLE order_items (
    item_id SERIAL PRIMARY KEY,
    order_id INTEGER REFERENCES orders(order_id),
    product_id INTEGER REFERENCES products(product_id),
    quantity INTEGER NOT NULL,
    unit_price DECIMAL(12, 2) NOT NULL,
    discount_amount DECIMAL(10, 2) DEFAULT 0.00
);

CREATE TABLE audit_logs (
    log_id SERIAL PRIMARY KEY,
    log_time TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    action_type VARCHAR(100),
    table_name VARCHAR(100),
    row_id INTEGER,
    performed_by VARCHAR(255),
    details TEXT
);

CREATE INDEX idx_user_username ON app_users(username);
CREATE INDEX idx_products_sku ON products(sku);
CREATE INDEX idx_orders_user_id ON orders(user_id);
CREATE INDEX idx_order_items_order_id ON order_items(order_id);
CREATE INDEX idx_audit_log_time ON audit_logs(log_time);

GRANT SELECT, INSERT, UPDATE, DELETE ON app_users TO service_app;
GRANT SELECT, INSERT, UPDATE, DELETE ON users_profiles TO service_app;
GRANT SELECT, INSERT, UPDATE, DELETE ON products TO service_app;
GRANT SELECT, INSERT, UPDATE, DELETE ON orders TO service_app;
GRANT SELECT, INSERT, UPDATE, DELETE ON order_items TO service_app;
GRANT SELECT, INSERT ON audit_logs TO service_app;

GRANT SELECT ON app_users TO reporting_user;
GRANT SELECT ON users_profiles TO reporting_user;
GRANT SELECT ON products TO reporting_user;
GRANT SELECT ON orders TO reporting_user;
GRANT SELECT ON order_items TO reporting_user;
GRANT SELECT ON audit_logs TO reporting_user;

ALTER TABLE app_users ADD COLUMN middle_name VARCHAR(255);
ALTER TABLE products ADD COLUMN weight_kg DECIMAL(10, 3);
ALTER TABLE orders ADD COLUMN payment_method VARCHAR(50);
ALTER TABLE users_profiles ADD COLUMN secondary_email VARCHAR(255);
ALTER TABLE audit_logs ADD COLUMN ip_address VARCHAR(45);
ALTER TABLE app_users ADD COLUMN loyalty_points INTEGER DEFAULT 0;
ALTER TABLE products ADD COLUMN warranty_months INTEGER;
ALTER TABLE orders ADD COLUMN estimated_delivery TIMESTAMP WITH TIME ZONE;
ALTER TABLE order_items ADD COLUMN tax_rate DECIMAL(5, 2);
ALTER TABLE audit_logs ADD COLUMN session_id VARCHAR(255);
ALTER TABLE app_users ADD COLUMN failed_login_attempts INTEGER DEFAULT 0;
ALTER TABLE products ADD COLUMN shelf_location VARCHAR(50);
ALTER TABLE orders ADD COLUMN tax_amount DECIMAL(15, 2);
ALTER TABLE users_profiles ADD COLUMN notification_preferences TEXT;
ALTER TABLE audit_logs ADD COLUMN request_id VARCHAR(255);
ALTER TABLE app_users ADD COLUMN signup_ip VARCHAR(45);
ALTER TABLE products ADD COLUMN min_stock_level INTEGER;
ALTER TABLE orders ADD COLUMN currency_code VARCHAR(3);
ALTER TABLE order_items ADD COLUMN packaging_type VARCHAR(50);
ALTER TABLE audit_logs ADD COLUMN user_agent TEXT;
ALTER TABLE app_users ADD COLUMN last_password_change TIMESTAMP WITH TIME ZONE;
ALTER TABLE products ADD COLUMN supplier_id INTEGER;
ALTER TABLE orders ADD COLUMN internal_notes TEXT;
ALTER TABLE users_profiles ADD COLUMN avatar_url TEXT;
ALTER TABLE audit_logs ADD COLUMN server_node_id VARCHAR(50);
ALTER TABLE app_users ADD COLUMN newsletter_opt_in BOOLEAN DEFAULT FALSE;
ALTER TABLE products ADD COLUMN description TEXT;
ALTER TABLE orders ADD COLUMN shipping_method VARCHAR(100);
ALTER TABLE order_items ADD COLUMN return_status VARCHAR(50);
ALTER TABLE audit_logs ADD COLUMN response_time_ms INTEGER;
ALTER TABLE app_users ADD COLUMN account_tier VARCHAR(20) DEFAULT 'BRONZE';
ALTER TABLE products ADD COLUMN color VARCHAR(50);
ALTER TABLE orders ADD COLUMN billing_address TEXT;
ALTER TABLE users_profiles ADD COLUMN timezone VARCHAR(100);
ALTER TABLE audit_logs ADD COLUMN error_code VARCHAR(20);
ALTER TABLE app_users ADD COLUMN marketing_consent BOOLEAN DEFAULT FALSE;
ALTER TABLE products ADD COLUMN dimensions VARCHAR(100);
ALTER TABLE orders ADD COLUMN payment_status VARCHAR(50);
ALTER TABLE order_items ADD COLUMN tracking_code VARCHAR(100);
ALTER TABLE audit_logs ADD COLUMN client_version VARCHAR(50);