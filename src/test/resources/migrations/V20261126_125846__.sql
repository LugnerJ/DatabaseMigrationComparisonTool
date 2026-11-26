DROP TABLE IF EXISTS audit_logs;
DROP TABLE IF EXISTS order_items;
DROP TABLE IF EXISTS orders;
DROP TABLE IF EXISTS products;
DROP TABLE IF EXISTS customers;
DROP ROLE IF EXISTS app_user;
CREATE ROLE app_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE customers (
    customer_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    active BOOLEAN DEFAULT TRUE,
    membership_level INT DEFAULT 1,
    preferences TEXT,
    last_login TIMESTAMP,
    region VARCHAR(50),
    marketing_opt_in BOOLEAN DEFAULT FALSE,
    phone_number VARCHAR(20),
    address_line1 TEXT,
    address_line2 TEXT,
    city VARCHAR(100),
    postal_code VARCHAR(20),
    country VARCHAR(100)
);
CREATE TABLE products (
    product_id SERIAL PRIMARY KEY,
    product_name VARCHAR(255),
    sku VARCHAR(50) UNIQUE,
    price DECIMAL(12, 2),
    stock_quantity INT DEFAULT 0,
    category VARCHAR(100),
    description TEXT,
    is_discontinued BOOLEAN DEFAULT FALSE,
    reorder_level INT,
    weight_kg DECIMAL(10, 3),
    dimensions VARCHAR(50),
    supplier_id INT,
    batch_number VARCHAR(50),
    warranty_months INT,
    tax_code VARCHAR(20),
    is_digital BOOLEAN DEFAULT FALSE
);
CREATE TABLE orders (
    order_id SERIAL PRIMARY KEY,
    customer_id INT REFERENCES customers(customer_id),
    order_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    total_amount DECIMAL(15, 2),
    status VARCHAR(50),
    shipping_address TEXT,
    payment_method VARCHAR(50),
    tracking_number VARCHAR(100),
    estimated_delivery DATE,
    actual_delivery DATE,
    discount_applied DECIMAL(10, 2),
    tax_amount DECIMAL(10, 2),
    currency VARCHAR(3),
    notes TEXT,
    is_priority BOOLEAN DEFAULT FALSE,
    origin_channel VARCHAR(50)
);
CREATE TABLE order_items (
    item_id SERIAL PRIMARY KEY,
    order_id INT REFERENCES orders(order_id),
    product_id INT REFERENCES products(product_id),
    quantity INT,
    unit_price DECIMAL(12, 2),
    line_total DECIMAL(15, 2),
    discount DECIMAL(10, 2),
    tax_rate DECIMAL(5, 2),
    return_status VARCHAR(50),
    warehouse_location VARCHAR(50),
    is_gift BOOLEAN DEFAULT FALSE,
    customization_details TEXT,
    batch_reference VARCHAR(50),
    shipping_group INT,
    is_backordered BOOLEAN DEFAULT FALSE,
    estimated_ship_date DATE
);
CREATE TABLE audit_logs (
    log_id SERIAL PRIMARY KEY,
    user_name VARCHAR(100),
    action_type VARCHAR(50),
    table_name VARCHAR(100),
    record_id INT,
    change_details TEXT,
    ip_address VARCHAR(45),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    session_id VARCHAR(100),
    application_name VARCHAR(100),
    severity_level INT,
    error_message TEXT,
    is_resolved BOOLEAN DEFAULT FALSE,
    previous_value TEXT,
    new_value TEXT,
    request_id UUID
);
GRANT SELECT, INSERT, UPDATE ON customers TO app_user;
GRANT SELECT, INSERT, UPDATE ON products TO app_user;
GRANT SELECT, INSERT, UPDATE ON orders TO app_user;
GRANT SELECT, INSERT, UPDATE ON order_items TO app_user;
GRANT SELECT, INSERT ON audit_logs TO app_user;
ALTER TABLE customers ADD COLUMN IF NOT EXISTS internal_notes TEXT;
ALTER TABLE customers ADD COLUMN IF NOT EXISTS loyalty_points INT DEFAULT 0;
ALTER TABLE products ADD COLUMN IF NOT EXISTS manufacturer VARCHAR(255);
ALTER TABLE products ADD COLUMN IF NOT EXISTS shelf_life_days INT;
ALTER TABLE orders ADD COLUMN IF NOT EXISTS gift_wrap BOOLEAN DEFAULT FALSE;
ALTER TABLE orders ADD COLUMN IF NOT EXISTS promotional_code VARCHAR(50);
ALTER TABLE order_items ADD COLUMN IF NOT EXISTS tax_id VARCHAR(50);
ALTER TABLE order_items ADD COLUMN IF NOT EXISTS vendor_id VARCHAR(50);
ALTER TABLE audit_logs ADD COLUMN IF NOT EXISTS request_duration_ms INT;
ALTER TABLE audit_logs ADD COLUMN IF NOT EXISTS user_agent TEXT;