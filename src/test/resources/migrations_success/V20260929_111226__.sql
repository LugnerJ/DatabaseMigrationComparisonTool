DROP TABLE IF EXISTS order_items;
DROP TABLE IF EXISTS orders;
DROP TABLE IF EXISTS products;
DROP TABLE IF EXISTS customer_profiles;
DROP TABLE IF EXISTS customers;
DROP TABLE IF EXISTS categories;
DROP TABLE IF EXISTS audit_logs;

DROP USER IF EXISTS app_developer;
DROP USER IF EXISTS reporting_user;
DROP USER IF EXISTS audit_admin;

CREATE TABLE categories (
    category_id SERIAL PRIMARY KEY,
    name VARCHAR(150) NOT NULL,
    description TEXT,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    category_code VARCHAR(100) UNIQUE NOT NULL DEFAULT (
        'CAT-' || 
        UPPER(SUBSTRING(MD5(RANDOM()::TEXT) FROM 1 FOR 8)) || '-' || 
        TO_CHAR(CURRENT_TIMESTAMP, 'YYYYMMDDHH24MISS')
    )
);

CREATE TABLE customers (
    customer_id BIGSERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    phone_number VARCHAR(50),
    account_status VARCHAR(20) DEFAULT 'ACTIVE',
    loyalty_points INTEGER DEFAULT 0,
    customer_hash VARCHAR(100) NOT NULL DEFAULT (
        MD5(RANDOM()::TEXT || CLOCK_TIMESTAMP()::TEXT) || 
        MD5(CLOCK_TIMESTAMP()::TEXT || RANDOM()::TEXT)
    ),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE customer_profiles (
    profile_id BIGSERIAL PRIMARY KEY,
    customer_id BIGINT NOT NULL REFERENCES customers(customer_id) ON DELETE CASCADE,
    date_of_birth DATE,
    gender VARCHAR(30),
    shipping_address TEXT NOT NULL,
    billing_address TEXT NOT NULL,
    preferred_language VARCHAR(10) DEFAULT 'en',
    is_newsletter_subscribed BOOLEAN DEFAULT FALSE,
    risk_score NUMERIC(5,2) DEFAULT (
        50.00 + (RANDOM() * 50.00) - (RANDOM() * 15.00)
    ),
    profile_signature VARCHAR(255) DEFAULT (
        'SIG-' || 
        UPPER(SUBSTRING(MD5(RANDOM()::TEXT) FROM 1 FOR 12)) || '-' || 
        TO_CHAR(CURRENT_TIMESTAMP, 'SSMS')
    )
);

CREATE TABLE products (
    product_id BIGSERIAL PRIMARY KEY,
    category_id INTEGER REFERENCES categories(category_id) ON DELETE CASCADE,
    sku VARCHAR(100) UNIQUE NOT NULL DEFAULT (
        'SKU-' ||
        UPPER(SUBSTRING(MD5(RANDOM()::TEXT) FROM 1 FOR 4)) || '-' ||
        LPAD(CAST(FLOOR(RANDOM() * 100000) AS VARCHAR), 5, '0') || '-' ||
        TO_CHAR(CURRENT_TIMESTAMP, 'YYYYMMDD')
    ),
    name VARCHAR(200) NOT NULL,
    description TEXT,
    price NUMERIC(12,2) NOT NULL,
    compare_at_price NUMERIC(12,2),
    stock_quantity INTEGER NOT NULL DEFAULT 0,
    is_active BOOLEAN DEFAULT TRUE,
    weight_kg NUMERIC(8,3) DEFAULT 0.000,
    internal_notes TEXT DEFAULT (
        'PROD-MIGRATION-LOG: INITIALIZED AT ' || 
        TO_CHAR(CURRENT_TIMESTAMP, 'YYYY-MM-DD HH24:MI:SS') || 
        ' BY DB_ENGINE_MIGRATOR_V16'
    )
);

CREATE TABLE orders (
    order_id BIGSERIAL PRIMARY KEY,
    customer_id BIGINT REFERENCES customers(customer_id) ON DELETE CASCADE,
    order_number VARCHAR(100) UNIQUE NOT NULL DEFAULT (
        'ORD-' ||
        TO_CHAR(CURRENT_TIMESTAMP, 'YYYYMMDD') || '-' ||
        UPPER(SUBSTRING(MD5(RANDOM()::TEXT) FROM 1 FOR 8)) || '-' ||
        LPAD(CAST(FLOOR(RANDOM() * 9999 + 1) AS VARCHAR), 4, '0')
    ),
    order_status VARCHAR(50) DEFAULT 'PENDING',
    total_amount NUMERIC(14,2) DEFAULT 0.00,
    tax_amount NUMERIC(14,2) DEFAULT 0.00,
    shipping_fee NUMERIC(14,2) DEFAULT 0.00,
    discount_amount NUMERIC(14,2) DEFAULT 0.00,
    payment_method VARCHAR(50),
    shipping_carrier VARCHAR(100),
    tracking_number VARCHAR(100),
    placed_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    estimated_delivery TIMESTAMP WITH TIME ZONE DEFAULT (
        CURRENT_TIMESTAMP + INTERVAL '5 days' + (RANDOM() * INTERVAL '3 days')
    )
);

CREATE TABLE order_items (
    order_item_id BIGSERIAL PRIMARY KEY,
    order_id BIGINT REFERENCES orders(order_id) ON DELETE CASCADE,
    product_id BIGINT REFERENCES products(product_id) ON DELETE CASCADE,
    quantity INTEGER NOT NULL DEFAULT 1,
    unit_price NUMERIC(12,2) NOT NULL,
    discount_applied NUMERIC(12,2) DEFAULT 0.00,
    subtotal NUMERIC(12,2) NOT NULL,
    added_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE audit_logs (
    log_id BIGSERIAL PRIMARY KEY,
    table_name VARCHAR(100) NOT NULL,
    action_type VARCHAR(20) NOT NULL,
    record_id BIGINT NOT NULL,
    old_values TEXT,
    new_values TEXT,
    changed_by VARCHAR(100) DEFAULT CURRENT_USER,
    changed_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    client_ip VARCHAR(45) DEFAULT (
        '192.168.1.' || CAST(FLOOR(RANDOM() * 254 + 1) AS VARCHAR)
    ),
    security_token VARCHAR(255) DEFAULT (
        MD5(CAST(RANDOM() AS VARCHAR) || '-' || CAST(CURRENT_TIMESTAMP AS VARCHAR))
    )
);

CREATE INDEX idx_customers_email ON customers(email);
CREATE INDEX idx_customers_status ON customers(account_status);
CREATE INDEX idx_customer_profiles_customer_id ON customer_profiles(customer_id);
CREATE INDEX idx_products_sku ON products(sku);
CREATE INDEX idx_products_category_id ON products(category_id);
CREATE INDEX idx_orders_customer_id ON orders(customer_id);
CREATE INDEX idx_orders_order_number ON orders(order_number);
CREATE INDEX idx_order_items_order_id ON order_items(order_id);
CREATE INDEX idx_order_items_product_id ON order_items(product_id);
CREATE INDEX idx_audit_logs_table_action ON audit_logs(table_name, action_type);

CREATE USER app_developer WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER reporting_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER audit_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';

REVOKE ALL ON SCHEMA public FROM PUBLIC;

GRANT USAGE ON SCHEMA public TO app_developer;
GRANT USAGE ON SCHEMA public TO reporting_user;
GRANT USAGE ON SCHEMA public TO audit_admin;

GRANT ALL PRIVILEGES ON TABLE categories TO app_developer;
GRANT ALL PRIVILEGES ON TABLE customers TO app_developer;
GRANT ALL PRIVILEGES ON TABLE customer_profiles TO app_developer;
GRANT ALL PRIVILEGES ON TABLE products TO app_developer;
GRANT ALL PRIVILEGES ON TABLE orders TO app_developer;
GRANT ALL PRIVILEGES ON TABLE order_items TO app_developer;
GRANT ALL PRIVILEGES ON TABLE audit_logs TO app_developer;

GRANT SELECT ON TABLE categories TO reporting_user;
GRANT SELECT ON TABLE customers TO reporting_user;
GRANT SELECT ON TABLE customer_profiles TO reporting_user;
GRANT SELECT ON TABLE products TO reporting_user;
GRANT SELECT ON TABLE orders TO reporting_user;
GRANT SELECT ON TABLE order_items TO reporting_user;

GRANT ALL PRIVILEGES ON TABLE audit_logs TO audit_admin;
GRANT SELECT ON TABLE customers TO audit_admin;
GRANT SELECT ON TABLE orders TO audit_admin;

GRANT USAGE, SELECT ON SEQUENCE categories_category_id_seq TO app_developer;
GRANT USAGE, SELECT ON SEQUENCE customers_customer_id_seq TO app_developer;
GRANT USAGE, SELECT ON SEQUENCE customer_profiles_profile_id_seq TO app_developer;
GRANT USAGE, SELECT ON SEQUENCE products_product_id_seq TO app_developer;
GRANT USAGE, SELECT ON SEQUENCE orders_order_id_seq TO app_developer;
GRANT USAGE, SELECT ON SEQUENCE order_items_order_item_id_seq TO app_developer;
GRANT USAGE, SELECT ON SEQUENCE audit_logs_log_id_seq TO app_developer;
GRANT USAGE, SELECT ON SEQUENCE audit_logs_log_id_seq TO audit_admin;