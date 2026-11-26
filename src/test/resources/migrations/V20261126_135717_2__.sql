DROP TABLE IF EXISTS audit_logs;
DROP TABLE IF EXISTS product_images;
DROP TABLE IF EXISTS product_reviews;
DROP TABLE IF EXISTS orders;
DROP TABLE IF EXISTS products;
DROP TABLE IF EXISTS users_app;
DROP USER IF EXISTS app_user_read;
DROP USER IF EXISTS app_user_write;

CREATE USER app_user_read WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_user_write WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE users_app (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(255) NOT NULL UNIQUE,
    email VARCHAR(255) NOT NULL UNIQUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    last_login TIMESTAMP,
    preferences_data TEXT,
    account_status VARCHAR(50),
    registration_ip VARCHAR(45)
);

CREATE TABLE products (
    product_id SERIAL PRIMARY KEY,
    sku VARCHAR(100) NOT NULL UNIQUE,
    product_name VARCHAR(500) NOT NULL,
    description TEXT,
    price NUMERIC(15, 2) NOT NULL,
    stock_quantity INTEGER DEFAULT 0,
    category_id INTEGER,
    manufacturer VARCHAR(255),
    is_discontinued BOOLEAN DEFAULT FALSE,
    updated_at TIMESTAMP
);

CREATE TABLE orders (
    order_id SERIAL PRIMARY KEY,
    user_id INTEGER REFERENCES users_app(user_id),
    order_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    total_amount NUMERIC(15, 2) NOT NULL,
    shipping_address TEXT,
    billing_address TEXT,
    status VARCHAR(50),
    tracking_number VARCHAR(100),
    payment_method VARCHAR(50)
);

CREATE TABLE product_reviews (
    review_id SERIAL PRIMARY KEY,
    product_id INTEGER REFERENCES products(product_id),
    user_id INTEGER REFERENCES users_app(user_id),
    rating INTEGER NOT NULL,
    review_text TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE product_images (
    image_id SERIAL PRIMARY KEY,
    product_id INTEGER REFERENCES products(product_id),
    image_url TEXT NOT NULL,
    alt_text VARCHAR(255),
    is_primary BOOLEAN DEFAULT FALSE
);

CREATE TABLE audit_logs (
    log_id SERIAL PRIMARY KEY,
    table_name VARCHAR(100),
    action_type VARCHAR(50),
    performed_by VARCHAR(255),
    log_timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    details TEXT
);

GRANT SELECT ON ALL TABLES IN SCHEMA public TO app_user_read;
GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO app_user_write;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO app_user_write;

ALTER TABLE users_app ADD COLUMN bio TEXT;
ALTER TABLE users_app ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE users_app ADD COLUMN display_name VARCHAR(255);
ALTER TABLE users_app ADD COLUMN avatar_url TEXT;
ALTER TABLE users_app ADD COLUMN birth_date DATE;
ALTER TABLE users_app ADD COLUMN loyalty_points INTEGER DEFAULT 0;
ALTER TABLE users_app ADD COLUMN last_updated_by VARCHAR(255);
ALTER TABLE products ADD COLUMN weight NUMERIC(10, 2);
ALTER TABLE products ADD COLUMN dimensions VARCHAR(100);
ALTER TABLE products ADD COLUMN warranty_period VARCHAR(100);
ALTER TABLE products ADD COLUMN supplier_contact VARCHAR(255);
ALTER TABLE products ADD COLUMN internal_notes TEXT;
ALTER TABLE products ADD COLUMN tax_rate NUMERIC(5, 2);
ALTER TABLE orders ADD COLUMN shipping_carrier VARCHAR(100);
ALTER TABLE orders ADD COLUMN estimated_delivery DATE;
ALTER TABLE orders ADD COLUMN discount_code VARCHAR(50);
ALTER TABLE orders ADD COLUMN gift_message TEXT;
ALTER TABLE orders ADD COLUMN order_notes TEXT;
ALTER TABLE orders ADD COLUMN processed_by VARCHAR(255);
ALTER TABLE audit_logs ADD COLUMN ip_address VARCHAR(45);
ALTER TABLE audit_logs ADD COLUMN session_id VARCHAR(255);
ALTER TABLE audit_logs ADD COLUMN request_method VARCHAR(10);
ALTER TABLE audit_logs ADD COLUMN response_status INTEGER;
ALTER TABLE audit_logs ADD COLUMN latency_ms INTEGER;
ALTER TABLE audit_logs ADD COLUMN user_agent TEXT;
ALTER TABLE product_reviews ADD COLUMN is_verified_purchase BOOLEAN DEFAULT FALSE;
ALTER TABLE product_reviews ADD COLUMN helpful_votes INTEGER DEFAULT 0;
ALTER TABLE product_reviews ADD COLUMN not_helpful_votes INTEGER DEFAULT 0;
ALTER TABLE product_reviews ADD COLUMN report_status VARCHAR(50);
ALTER TABLE product_reviews ADD COLUMN language_code VARCHAR(10);
ALTER TABLE product_reviews ADD COLUMN source_platform VARCHAR(50);
ALTER TABLE product_images ADD COLUMN file_size_bytes BIGINT;
ALTER TABLE product_images ADD COLUMN upload_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE product_images ADD COLUMN mime_type VARCHAR(100);
ALTER TABLE product_images ADD COLUMN resolution_width INTEGER;
ALTER TABLE product_images ADD COLUMN resolution_height INTEGER;
ALTER TABLE product_images ADD COLUMN uploaded_by VARCHAR(255);