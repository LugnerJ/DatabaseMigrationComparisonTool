DROP TABLE IF EXISTS audit_logs;
DROP TABLE IF EXISTS user_sessions;
DROP TABLE IF EXISTS order_items;
DROP TABLE IF EXISTS orders;
DROP TABLE IF EXISTS products;
DROP TABLE IF EXISTS customers;
DROP USER IF EXISTS app_user_role;
CREATE USER app_user_role WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE customers (
    customer_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) NOT NULL,
    phone_number VARCHAR(20),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    total_lifetime_spend DECIMAL(12, 2) DEFAULT 0.00,
    loyalty_level VARCHAR(50),
    last_login TIMESTAMP,
    preferred_language VARCHAR(10) DEFAULT 'en',
    billing_address_line1 VARCHAR(255),
    billing_city VARCHAR(100),
    billing_zip_code VARCHAR(20),
    billing_country VARCHAR(50)
);
CREATE TABLE products (
    product_id SERIAL PRIMARY KEY,
    sku VARCHAR(50) NOT NULL,
    product_name VARCHAR(200) NOT NULL,
    description TEXT,
    base_price DECIMAL(12, 2) NOT NULL,
    stock_quantity INTEGER DEFAULT 0,
    weight_grams INTEGER,
    category_id INTEGER,
    supplier_id INTEGER,
    is_discontinued BOOLEAN DEFAULT FALSE,
    release_date DATE,
    tax_rate DECIMAL(5, 4),
    warehouse_location VARCHAR(50),
    reorder_point INTEGER,
    min_order_quantity INTEGER
);
CREATE TABLE orders (
    order_id SERIAL PRIMARY KEY,
    customer_id INTEGER REFERENCES customers(customer_id),
    order_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    shipping_status VARCHAR(50),
    total_amount DECIMAL(12, 2),
    payment_method VARCHAR(50),
    tracking_number VARCHAR(100),
    shipping_method VARCHAR(50),
    estimated_delivery DATE,
    currency_code VARCHAR(3) DEFAULT 'USD',
    is_cancelled BOOLEAN DEFAULT FALSE,
    promotion_code VARCHAR(50),
    handling_fee DECIMAL(10, 2),
    notes TEXT,
    authorized_by VARCHAR(100)
);
CREATE TABLE order_items (
    item_id SERIAL PRIMARY KEY,
    order_id INTEGER REFERENCES orders(order_id),
    product_id INTEGER REFERENCES products(product_id),
    quantity INTEGER NOT NULL,
    unit_price DECIMAL(12, 2) NOT NULL,
    discount_amount DECIMAL(10, 2),
    tax_amount DECIMAL(10, 2),
    subtotal DECIMAL(12, 2),
    return_status VARCHAR(50),
    warehouse_id INTEGER,
    shipment_batch_id VARCHAR(50),
    line_number INTEGER,
    is_gift BOOLEAN DEFAULT FALSE,
    gift_message TEXT,
    warranty_period_months INTEGER
);
CREATE TABLE user_sessions (
    session_id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    customer_id INTEGER REFERENCES customers(customer_id),
    ip_address VARCHAR(45),
    user_agent TEXT,
    started_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    expires_at TIMESTAMP,
    is_expired BOOLEAN DEFAULT FALSE,
    last_activity TIMESTAMP,
    device_type VARCHAR(50),
    browser_family VARCHAR(50),
    os_family VARCHAR(50),
    is_mobile BOOLEAN,
    session_token VARCHAR(512),
    referring_url TEXT,
    login_attempt_count INTEGER
);
CREATE TABLE audit_logs (
    log_id SERIAL PRIMARY KEY,
    table_name VARCHAR(100),
    record_id INTEGER,
    operation_type VARCHAR(20),
    performed_by VARCHAR(100),
    performed_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    old_value TEXT,
    new_value TEXT,
    ip_address VARCHAR(45),
    application_name VARCHAR(100),
    error_code VARCHAR(50),
    is_critical BOOLEAN,
    module_name VARCHAR(100),
    session_id UUID,
    transaction_id VARCHAR(100)
);
GRANT SELECT, INSERT, UPDATE ON customers TO app_user_role;
GRANT SELECT, INSERT, UPDATE ON products TO app_user_role;
GRANT SELECT, INSERT, UPDATE ON orders TO app_user_role;
GRANT SELECT, INSERT, UPDATE ON order_items TO app_user_role;
GRANT SELECT, INSERT ON user_sessions TO app_user_role;
GRANT SELECT ON audit_logs TO app_user_role;
ALTER TABLE customers ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE customers ADD COLUMN phone_country_code VARCHAR(5);
ALTER TABLE products ADD COLUMN brand_name VARCHAR(100);
ALTER TABLE products ADD COLUMN is_taxable BOOLEAN DEFAULT TRUE;
ALTER TABLE orders ADD COLUMN fulfillment_center_id INTEGER;
ALTER TABLE orders ADD COLUMN gift_wrap_requested BOOLEAN DEFAULT FALSE;
ALTER TABLE order_items ADD COLUMN processing_priority INTEGER DEFAULT 1;
ALTER TABLE user_sessions ADD COLUMN auth_method VARCHAR(50);
ALTER TABLE audit_logs ADD COLUMN severity_level VARCHAR(20);