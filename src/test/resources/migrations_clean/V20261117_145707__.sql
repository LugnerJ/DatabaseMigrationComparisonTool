DROP TABLE IF EXISTS audit_logs;
DROP TABLE IF EXISTS invoice_items;
DROP TABLE IF EXISTS invoices;
DROP TABLE IF EXISTS orders;
DROP TABLE IF EXISTS customers;
DROP TABLE IF EXISTS products;
DROP TABLE IF EXISTS categories;
DROP ROLE IF EXISTS app_user;
CREATE ROLE app_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE categories (
    category_id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    description TEXT,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE
);
CREATE TABLE products (
    product_id SERIAL PRIMARY KEY,
    category_id INT REFERENCES categories(category_id),
    sku VARCHAR(100) UNIQUE NOT NULL,
    name VARCHAR(255) NOT NULL,
    unit_price NUMERIC(15, 2) DEFAULT 0.00,
    stock_quantity INT DEFAULT 0,
    manufacturer VARCHAR(255),
    weight_kg NUMERIC(10, 3),
    dimensions VARCHAR(50),
    is_taxable BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE customers (
    customer_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    phone VARCHAR(50),
    address_line1 VARCHAR(255),
    address_line2 VARCHAR(255),
    city VARCHAR(100),
    state VARCHAR(100),
    postal_code VARCHAR(20),
    country VARCHAR(100),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    status VARCHAR(50) DEFAULT 'active'
);
CREATE TABLE orders (
    order_id SERIAL PRIMARY KEY,
    customer_id INT REFERENCES customers(customer_id),
    order_date TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    total_amount NUMERIC(15, 2) DEFAULT 0.00,
    order_status VARCHAR(50) DEFAULT 'pending',
    shipping_method VARCHAR(100),
    tracking_number VARCHAR(100),
    internal_notes TEXT,
    processed_by VARCHAR(100),
    is_gift BOOLEAN DEFAULT FALSE
);
CREATE TABLE invoices (
    invoice_id SERIAL PRIMARY KEY,
    order_id INT REFERENCES orders(order_id),
    invoice_date DATE NOT NULL,
    due_date DATE NOT NULL,
    subtotal NUMERIC(15, 2) NOT NULL,
    tax_amount NUMERIC(15, 2) DEFAULT 0.00,
    total_due NUMERIC(15, 2) NOT NULL,
    payment_status VARCHAR(50) DEFAULT 'unpaid',
    issued_by VARCHAR(255)
);
CREATE TABLE invoice_items (
    item_id SERIAL PRIMARY KEY,
    invoice_id INT REFERENCES invoices(invoice_id),
    product_id INT REFERENCES products(product_id),
    quantity INT NOT NULL,
    unit_price NUMERIC(15, 2) NOT NULL,
    total_price NUMERIC(15, 2) NOT NULL,
    discount_applied NUMERIC(15, 2) DEFAULT 0.00
);
CREATE TABLE audit_logs (
    log_id SERIAL PRIMARY KEY,
    table_name VARCHAR(100),
    record_id INT,
    action_type VARCHAR(50),
    changed_by VARCHAR(100),
    timestamp TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    previous_value TEXT,
    new_value TEXT
);
GRANT SELECT, INSERT, UPDATE, DELETE ON categories TO app_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON products TO app_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON customers TO app_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON orders TO app_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON invoices TO app_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON invoice_items TO app_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON audit_logs TO app_user;
ALTER TABLE products ADD COLUMN last_audit_id INT;
ALTER TABLE products ADD COLUMN internal_code VARCHAR(20);
ALTER TABLE products ADD COLUMN visibility_mode VARCHAR(20) DEFAULT 'public';
ALTER TABLE products ADD COLUMN warehouse_location VARCHAR(50);
ALTER TABLE customers ADD COLUMN loyalty_points INT DEFAULT 0;
ALTER TABLE customers ADD COLUMN birth_date DATE;
ALTER TABLE customers ADD COLUMN newsletter_opt_in BOOLEAN DEFAULT FALSE;
ALTER TABLE customers ADD COLUMN referral_source VARCHAR(100);
ALTER TABLE orders ADD COLUMN payment_gateway_ref VARCHAR(255);
ALTER TABLE orders ADD COLUMN applied_coupon_code VARCHAR(50);
ALTER TABLE orders ADD COLUMN currency_code VARCHAR(3) DEFAULT 'USD';
ALTER TABLE invoices ADD COLUMN payment_method VARCHAR(50);
ALTER TABLE invoices ADD COLUMN bank_reference_number VARCHAR(100);
ALTER TABLE invoices ADD COLUMN late_fee_applied NUMERIC(10, 2) DEFAULT 0.00;
ALTER TABLE audit_logs ADD COLUMN request_ip VARCHAR(45);
ALTER TABLE audit_logs ADD COLUMN session_id VARCHAR(255);
ALTER TABLE audit_logs ADD COLUMN user_agent TEXT;
ALTER TABLE audit_logs ADD COLUMN execution_time_ms INT;
ALTER TABLE audit_logs ADD COLUMN severity_level VARCHAR(20) DEFAULT 'info';
ALTER TABLE audit_logs ADD COLUMN module_name VARCHAR(100);
ALTER TABLE categories ADD COLUMN parent_category_id INT;
ALTER TABLE categories ADD COLUMN display_order INT;
ALTER TABLE categories ADD COLUMN seo_slug VARCHAR(255);
ALTER TABLE categories ADD COLUMN meta_title VARCHAR(255);
ALTER TABLE categories ADD COLUMN meta_description TEXT;