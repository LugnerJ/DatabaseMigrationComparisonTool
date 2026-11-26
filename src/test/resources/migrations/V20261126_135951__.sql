DROP TABLE IF EXISTS audit_logs;
DROP TABLE IF EXISTS order_items;
DROP TABLE IF EXISTS orders;
DROP TABLE IF EXISTS products;
DROP TABLE IF EXISTS customers;
DROP TABLE IF EXISTS categories;
DROP TABLE IF EXISTS staff;
DROP ROLE IF EXISTS app_user;
DROP ROLE IF EXISTS report_reader;
CREATE TABLE categories (
    category_id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    description VARCHAR(1024),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE
);
CREATE TABLE products (
    product_id SERIAL PRIMARY KEY,
    category_id INTEGER REFERENCES categories(category_id),
    name VARCHAR(255) NOT NULL,
    sku VARCHAR(50) UNIQUE NOT NULL,
    price DECIMAL(12, 2) NOT NULL,
    stock_count INTEGER DEFAULT 0,
    manufacturer VARCHAR(255),
    weight_grams INTEGER,
    dimensions_cm VARCHAR(50),
    is_discontinued BOOLEAN DEFAULT FALSE,
    last_updated TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE customers (
    customer_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    phone_number VARCHAR(20),
    address_line1 VARCHAR(255),
    address_line2 VARCHAR(255),
    city VARCHAR(100),
    state VARCHAR(100),
    postal_code VARCHAR(20),
    country VARCHAR(100),
    registration_date DATE DEFAULT CURRENT_DATE
);
CREATE TABLE orders (
    order_id SERIAL PRIMARY KEY,
    customer_id INTEGER REFERENCES customers(customer_id),
    order_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    status VARCHAR(50) DEFAULT 'PENDING',
    total_amount DECIMAL(12, 2) DEFAULT 0.00,
    shipping_address VARCHAR(512),
    tracking_number VARCHAR(100),
    tax_amount DECIMAL(10, 2),
    discount_code VARCHAR(50)
);
CREATE TABLE order_items (
    order_item_id SERIAL PRIMARY KEY,
    order_id INTEGER REFERENCES orders(order_id),
    product_id INTEGER REFERENCES products(product_id),
    quantity INTEGER NOT NULL,
    unit_price DECIMAL(12, 2) NOT NULL,
    subtotal DECIMAL(12, 2) GENERATED ALWAYS AS (quantity * unit_price) STORED,
    tax_rate DECIMAL(5, 2)
);
CREATE TABLE staff (
    staff_id SERIAL PRIMARY KEY,
    username VARCHAR(50) UNIQUE NOT NULL,
    full_name VARCHAR(255),
    role VARCHAR(50),
    department VARCHAR(100),
    hired_date DATE,
    salary_grade INTEGER
);
CREATE TABLE audit_logs (
    log_id SERIAL PRIMARY KEY,
    table_name VARCHAR(100),
    action_type VARCHAR(20),
    changed_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    changed_by VARCHAR(100),
    old_value TEXT,
    new_value TEXT
);
CREATE USER app_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER report_reader WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE ON categories TO app_user;
GRANT SELECT, INSERT, UPDATE ON products TO app_user;
GRANT SELECT, INSERT, UPDATE ON customers TO app_user;
GRANT SELECT, INSERT, UPDATE ON orders TO app_user;
GRANT SELECT, INSERT, UPDATE ON order_items TO app_user;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO report_reader;
ALTER TABLE products ADD COLUMN discount_price DECIMAL(12, 2);
ALTER TABLE products ADD COLUMN promo_start_date TIMESTAMP;
ALTER TABLE products ADD COLUMN promo_end_date TIMESTAMP;
ALTER TABLE products ADD COLUMN supplier_id INTEGER;
ALTER TABLE products ADD COLUMN internal_notes TEXT;
ALTER TABLE products ADD COLUMN batch_number VARCHAR(100);
ALTER TABLE products ADD COLUMN expiration_date DATE;
ALTER TABLE products ADD COLUMN safety_rating INTEGER;
ALTER TABLE products ADD COLUMN is_fragile BOOLEAN DEFAULT FALSE;
ALTER TABLE products ADD COLUMN country_of_origin VARCHAR(100);
ALTER TABLE customers ADD COLUMN birth_date DATE;
ALTER TABLE customers ADD COLUMN loyalty_points INTEGER DEFAULT 0;
ALTER TABLE customers ADD COLUMN preferred_language VARCHAR(10);
ALTER TABLE customers ADD COLUMN marketing_consent BOOLEAN DEFAULT FALSE;
ALTER TABLE customers ADD COLUMN last_login TIMESTAMP;
ALTER TABLE customers ADD COLUMN account_status VARCHAR(50);
ALTER TABLE customers ADD COLUMN credit_limit DECIMAL(15, 2);
ALTER TABLE customers ADD COLUMN secondary_email VARCHAR(255);
ALTER TABLE customers ADD COLUMN avatar_url TEXT;
ALTER TABLE customers ADD COLUMN referral_source VARCHAR(100);
ALTER TABLE orders ADD COLUMN payment_method VARCHAR(50);
ALTER TABLE orders ADD COLUMN payment_status VARCHAR(50);
ALTER TABLE orders ADD COLUMN currency VARCHAR(3);
ALTER TABLE orders ADD COLUMN gift_message TEXT;
ALTER TABLE orders ADD COLUMN express_shipping BOOLEAN DEFAULT FALSE;
ALTER TABLE orders ADD COLUMN delivery_date DATE;
ALTER TABLE orders ADD COLUMN return_authorization_number VARCHAR(50);
ALTER TABLE orders ADD COLUMN refund_amount DECIMAL(12, 2);
ALTER TABLE orders ADD COLUMN invoice_id VARCHAR(100);
ALTER TABLE orders ADD COLUMN notes TEXT;
ALTER TABLE audit_logs ADD COLUMN ip_address VARCHAR(45);
ALTER TABLE audit_logs ADD COLUMN session_id VARCHAR(255);
ALTER TABLE audit_logs ADD COLUMN application_version VARCHAR(20);
ALTER TABLE audit_logs ADD COLUMN user_agent TEXT;
ALTER TABLE audit_logs ADD COLUMN request_id VARCHAR(100);
ALTER TABLE audit_logs ADD COLUMN severity_level VARCHAR(20);
ALTER TABLE audit_logs ADD COLUMN module_name VARCHAR(100);
ALTER TABLE audit_logs ADD COLUMN transaction_id VARCHAR(100);
ALTER TABLE audit_logs ADD COLUMN affected_row_id INTEGER;
ALTER TABLE audit_logs ADD COLUMN checksum TEXT;