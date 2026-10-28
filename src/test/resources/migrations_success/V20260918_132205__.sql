DROP USER IF EXISTS migration_app_user;
CREATE USER migration_app_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

DROP TABLE IF EXISTS audit_logs CASCADE;
DROP TABLE IF EXISTS order_items CASCADE;
DROP TABLE IF EXISTS orders CASCADE;
DROP TABLE IF EXISTS products CASCADE;
DROP TABLE IF EXISTS categories CASCADE;
DROP TABLE IF EXISTS customers CASCADE;

CREATE TABLE customers (
    customer_id SERIAL PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    phone_number VARCHAR(20),
    registration_date TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    loyalty_points INTEGER DEFAULT 0,
    metadata JSON DEFAULT '{}'::json
);

CREATE TABLE categories (
    category_id SERIAL PRIMARY KEY,
    parent_category_id INTEGER REFERENCES categories(category_id),
    category_name VARCHAR(100) NOT NULL,
    description TEXT,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE products (
    product_id SERIAL PRIMARY KEY,
    category_id INTEGER REFERENCES categories(category_id),
    sku VARCHAR(50) UNIQUE NOT NULL,
    product_name VARCHAR(150) NOT NULL,
    unit_price NUMERIC(12, 2) NOT NULL,
    stock_quantity INTEGER DEFAULT 0,
    dimensions JSON DEFAULT '{}'::json,
    is_discontinued BOOLEAN DEFAULT FALSE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE orders (
    order_id SERIAL PRIMARY KEY,
    customer_id INTEGER REFERENCES customers(customer_id),
    order_date TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    status VARCHAR(30) NOT NULL,
    total_amount NUMERIC(14, 2) NOT NULL,
    shipping_address TEXT NOT NULL,
    billing_address TEXT NOT NULL,
    tracking_number VARCHAR(100),
    delivery_notes TEXT,
    is_priority BOOLEAN DEFAULT FALSE
);

CREATE TABLE order_items (
    order_item_id SERIAL PRIMARY KEY,
    order_id INTEGER REFERENCES orders(order_id),
    product_id INTEGER REFERENCES products(product_id),
    quantity INTEGER NOT NULL,
    unit_price NUMERIC(12, 2) NOT NULL,
    discount_amount NUMERIC(10, 2) DEFAULT 0.00,
    tax_amount NUMERIC(10, 2) DEFAULT 0.00,
    line_total NUMERIC(14, 2) NOT NULL
);

CREATE TABLE audit_logs (
    log_id SERIAL PRIMARY KEY,
    table_name VARCHAR(50) NOT NULL,
    record_id INTEGER NOT NULL,
    action_type VARCHAR(20) NOT NULL,
    old_data JSON DEFAULT '{}'::json,
    new_data JSON DEFAULT '{}'::json,
    performed_by VARCHAR(100) DEFAULT CURRENT_USER,
    performed_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

ALTER TABLE customers ADD COLUMN internal_notes TEXT;
ALTER TABLE customers ADD COLUMN preferred_language VARCHAR(10) DEFAULT 'en';
ALTER TABLE customers ADD COLUMN marketing_opt_in BOOLEAN DEFAULT FALSE;
ALTER TABLE customers ADD COLUMN account_tier VARCHAR(20) DEFAULT 'Standard';
ALTER TABLE customers ADD COLUMN last_login_timestamp TIMESTAMP WITH TIME ZONE;
ALTER TABLE customers ADD COLUMN password_hash VARCHAR(255);
ALTER TABLE customers ADD COLUMN failed_login_attempts INTEGER DEFAULT 0;
ALTER TABLE customers ADD COLUMN account_locked_until TIMESTAMP WITH TIME ZONE;
ALTER TABLE customers ADD COLUMN profile_picture_url TEXT;
ALTER TABLE customers ADD COLUMN referral_source VARCHAR(100);

ALTER TABLE categories ADD COLUMN display_order INTEGER DEFAULT 0;
ALTER TABLE categories ADD COLUMN icon_url TEXT;
ALTER TABLE categories ADD COLUMN is_visible BOOLEAN DEFAULT TRUE;
ALTER TABLE categories ADD COLUMN seo_title VARCHAR(150);
ALTER TABLE categories ADD COLUMN seo_description TEXT;
ALTER TABLE categories ADD COLUMN meta_keywords TEXT;
ALTER TABLE categories ADD COLUMN commission_rate NUMERIC(5, 2) DEFAULT 0.00;
ALTER TABLE categories ADD COLUMN min_order_value NUMERIC(10, 2) DEFAULT 0.00;
ALTER TABLE categories ADD COLUMN tax_code VARCHAR(50);
ALTER TABLE categories ADD COLUMN internal_category_code VARCHAR(50);

ALTER TABLE products ADD COLUMN weight_grams NUMERIC(10, 2) DEFAULT 0.00;
ALTER TABLE products ADD COLUMN manufacturer VARCHAR(100);
ALTER TABLE products ADD COLUMN brand_name VARCHAR(100);
ALTER TABLE products ADD COLUMN warranty_period_months INTEGER DEFAULT 12;
ALTER TABLE products ADD COLUMN average_rating NUMERIC(3, 2) DEFAULT 0.00;
ALTER TABLE products ADD COLUMN review_count INTEGER DEFAULT 0;
ALTER TABLE products ADD COLUMN supplier_id INTEGER;
ALTER TABLE products ADD COLUMN cost_price NUMERIC(12, 2) DEFAULT 0.00;
ALTER TABLE products ADD COLUMN warehouse_location VARCHAR(50);
ALTER TABLE products ADD COLUMN barcode VARCHAR(100);

ALTER TABLE orders ADD COLUMN payment_method VARCHAR(50);
ALTER TABLE orders ADD COLUMN payment_status VARCHAR(30) DEFAULT 'Pending';
ALTER TABLE orders ADD COLUMN shipping_method VARCHAR(50);
ALTER TABLE orders ADD COLUMN shipping_cost NUMERIC(10, 2) DEFAULT 0.00;
ALTER TABLE orders ADD COLUMN coupon_code VARCHAR(50);
ALTER TABLE orders ADD COLUMN discount_total NUMERIC(10, 2) DEFAULT 0.00;
ALTER TABLE orders ADD COLUMN tax_total NUMERIC(12, 2) DEFAULT 0.00;
ALTER TABLE orders ADD COLUMN currency_code VARCHAR(3) DEFAULT 'USD';
ALTER TABLE orders ADD COLUMN exchange_rate NUMERIC(10, 4) DEFAULT 1.0000;
ALTER TABLE orders ADD COLUMN customer_ip_address VARCHAR(45);

ALTER TABLE order_items ADD COLUMN fulfillment_status VARCHAR(30) DEFAULT 'Unfulfilled';
ALTER TABLE order_items ADD COLUMN return_reason TEXT;
ALTER TABLE order_items ADD COLUMN is_gift BOOLEAN DEFAULT FALSE;
ALTER TABLE order_items ADD COLUMN gift_message TEXT;
ALTER TABLE order_items ADD COLUMN warehouse_id INTEGER;
ALTER TABLE order_items ADD COLUMN batch_number VARCHAR(50);
ALTER TABLE order_items ADD COLUMN expiration_date DATE;
ALTER TABLE order_items ADD COLUMN restocking_fee NUMERIC(10, 2) DEFAULT 0.00;
ALTER TABLE order_items ADD COLUMN promotion_id INTEGER;
ALTER TABLE order_items ADD COLUMN custom_attributes JSON DEFAULT '{}'::json;

ALTER TABLE audit_logs ADD COLUMN session_id VARCHAR(100);
ALTER TABLE audit_logs ADD COLUMN client_application VARCHAR(100);
ALTER TABLE audit_logs ADD COLUMN server_hostname VARCHAR(100);
ALTER TABLE audit_logs ADD COLUMN execution_duration_ms INTEGER;
ALTER TABLE audit_logs ADD COLUMN error_message TEXT;
ALTER TABLE audit_logs ADD COLUMN severity_level VARCHAR(20) DEFAULT 'INFO';
ALTER TABLE audit_logs ADD COLUMN correlation_id VARCHAR(100);
ALTER TABLE audit_logs ADD COLUMN transaction_id VARCHAR(100);
ALTER TABLE audit_logs ADD COLUMN affected_rows_count INTEGER;
ALTER TABLE audit_logs ADD COLUMN environment_name VARCHAR(50) DEFAULT 'production';

GRANT SELECT, INSERT, UPDATE, DELETE ON customers TO migration_app_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON categories TO migration_app_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON products TO migration_app_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON orders TO migration_app_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON order_items TO migration_app_user;
GRANT SELECT, INSERT ON audit_logs TO migration_app_user;

GRANT USAGE, SELECT ON SEQUENCE customers_customer_id_seq TO migration_app_user;
GRANT USAGE, SELECT ON SEQUENCE categories_category_id_seq TO migration_app_user;
GRANT USAGE, SELECT ON SEQUENCE products_product_id_seq TO migration_app_user;
GRANT USAGE, SELECT ON SEQUENCE orders_order_id_seq TO migration_app_user;
GRANT USAGE, SELECT ON SEQUENCE order_items_order_item_id_seq TO migration_app_user;
GRANT USAGE, SELECT ON SEQUENCE audit_logs_log_id_seq TO migration_app_user