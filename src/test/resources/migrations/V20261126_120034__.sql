DROP TABLE IF EXISTS users_profiles;
DROP TABLE IF EXISTS order_items;
DROP TABLE IF EXISTS orders;
DROP TABLE IF EXISTS products;
DROP TABLE IF EXISTS categories;
DROP TABLE IF EXISTS application_users;
DROP USER IF EXISTS app_service_user;

CREATE USER app_service_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE categories (
    category_id INTEGER PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    description TEXT,
    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    internal_code VARCHAR(50)
);

CREATE TABLE products (
    product_id INTEGER PRIMARY KEY,
    category_id INTEGER REFERENCES categories(category_id),
    name VARCHAR(255) NOT NULL,
    sku VARCHAR(100) UNIQUE NOT NULL,
    price NUMERIC(12, 2) NOT NULL DEFAULT 0.00,
    stock_quantity INTEGER DEFAULT 0,
    last_restock_date TIMESTAMP,
    manufacturer VARCHAR(255),
    weight_kg NUMERIC(8, 3),
    is_discontinued BOOLEAN DEFAULT FALSE
);

CREATE TABLE application_users (
    user_id INTEGER PRIMARY KEY,
    username VARCHAR(100) UNIQUE NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    account_created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    last_login_at TIMESTAMP,
    is_verified BOOLEAN DEFAULT FALSE,
    failed_login_attempts INTEGER DEFAULT 0
);

CREATE TABLE orders (
    order_id INTEGER PRIMARY KEY,
    user_id INTEGER REFERENCES application_users(user_id),
    order_date TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    total_amount NUMERIC(15, 2) DEFAULT 0.00,
    status VARCHAR(50),
    shipping_address TEXT,
    billing_address TEXT,
    tracking_number VARCHAR(100),
    is_international BOOLEAN DEFAULT FALSE
);

CREATE TABLE order_items (
    order_item_id INTEGER PRIMARY KEY,
    order_id INTEGER REFERENCES orders(order_id),
    product_id INTEGER REFERENCES products(product_id),
    quantity INTEGER NOT NULL,
    unit_price NUMERIC(12, 2) NOT NULL,
    discount_amount NUMERIC(10, 2) DEFAULT 0.00,
    tax_rate NUMERIC(5, 4) DEFAULT 0.0000
);

CREATE TABLE users_profiles (
    profile_id INTEGER PRIMARY KEY,
    user_id INTEGER REFERENCES application_users(user_id),
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    date_of_birth DATE,
    phone_number VARCHAR(20),
    preferences_theme VARCHAR(20),
    marketing_opt_in BOOLEAN DEFAULT FALSE
);

GRANT SELECT, INSERT, UPDATE ON categories TO app_service_user;
GRANT SELECT, INSERT, UPDATE ON products TO app_service_user;
GRANT SELECT, INSERT, UPDATE ON application_users TO app_service_user;
GRANT SELECT, INSERT, UPDATE ON orders TO app_service_user;
GRANT SELECT, INSERT, UPDATE ON order_items TO app_service_user;
GRANT SELECT, INSERT, UPDATE ON users_profiles TO app_service_user;

ALTER TABLE products ADD COLUMN brand_name VARCHAR(255);
ALTER TABLE products ADD COLUMN seasonal_flag BOOLEAN DEFAULT FALSE;
ALTER TABLE products ADD COLUMN warranty_period_months INTEGER;
ALTER TABLE products ADD COLUMN storage_temp_celsius NUMERIC(5, 2);
ALTER TABLE products ADD COLUMN supplier_id INTEGER;

ALTER TABLE orders ADD COLUMN currency_code CHAR(3);
ALTER TABLE orders ADD COLUMN payment_method VARCHAR(50);
ALTER TABLE orders ADD COLUMN priority_level INTEGER DEFAULT 1;
ALTER TABLE orders ADD COLUMN discount_code VARCHAR(50);
ALTER TABLE orders ADD COLUMN gift_wrap_requested BOOLEAN DEFAULT FALSE;

ALTER TABLE application_users ADD COLUMN mfa_enabled BOOLEAN DEFAULT FALSE;
ALTER TABLE application_users ADD COLUMN profile_picture_url TEXT;
ALTER TABLE application_users ADD COLUMN ip_address_last_login VARCHAR(45);
ALTER TABLE application_users ADD COLUMN account_status VARCHAR(20);
ALTER TABLE application_users ADD COLUMN bio_text TEXT;

ALTER TABLE order_items ADD COLUMN return_reason TEXT;
ALTER TABLE order_items ADD COLUMN is_returned BOOLEAN DEFAULT FALSE;
ALTER TABLE order_items ADD COLUMN batch_number VARCHAR(100);
ALTER TABLE order_items ADD COLUMN customs_declared_value NUMERIC(12, 2);
ALTER TABLE order_items ADD COLUMN inspection_status VARCHAR(50);

ALTER TABLE users_profiles ADD COLUMN secondary_email VARCHAR(255);
ALTER TABLE users_profiles ADD COLUMN job_title VARCHAR(100);
ALTER TABLE users_profiles ADD COLUMN company_name VARCHAR(255);
ALTER TABLE users_profiles ADD COLUMN profile_visibility VARCHAR(20);
ALTER TABLE users_profiles ADD COLUMN bio_summary TEXT;

INSERT INTO categories (category_id, name) VALUES (1, 'Electronics');
INSERT INTO categories (category_id, name) VALUES (2, 'Furniture');
INSERT INTO categories (category_id, name) VALUES (3, 'Books');
INSERT INTO categories (category_id, name) VALUES (4, 'Clothing');
INSERT INTO categories (category_id, name) VALUES (5, 'Appliances');

INSERT INTO products (product_id, name, sku, price) VALUES (1, 'Laptop', 'LAP-001', 999.99);
INSERT INTO products (product_id, name, sku, price) VALUES (2, 'Office Chair', 'CHR-002', 150.00);
INSERT INTO products (product_id, name, sku, price) VALUES (3, 'Novel', 'BOK-003', 19.99);
INSERT INTO products (product_id, name, sku, price) VALUES (4, 'T-Shirt', 'CLO-004', 25.50);
INSERT INTO products (product_id, name, sku, price) VALUES (5, 'Toaster', 'APP-005', 45.00);