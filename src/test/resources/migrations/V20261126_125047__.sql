DROP TABLE IF EXISTS order_items;
DROP TABLE IF EXISTS orders;
DROP TABLE IF EXISTS products;
DROP TABLE IF EXISTS customers;
DROP TABLE IF EXISTS audit_logs;
DROP ROLE IF EXISTS app_user_role;
DROP ROLE IF EXISTS reporting_user_role;
DROP USER IF EXISTS app_service_user;
DROP USER IF EXISTS report_admin_user;

CREATE TABLE customers (
    customer_id INTEGER PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    account_balance DECIMAL(15, 2) DEFAULT 0.00,
    phone_number VARCHAR(20),
    address_line_1 VARCHAR(255),
    address_line_2 VARCHAR(255),
    city VARCHAR(100),
    postal_code VARCHAR(20),
    country_code VARCHAR(2)
);

CREATE TABLE products (
    product_id INTEGER PRIMARY KEY,
    product_name VARCHAR(255) NOT NULL,
    sku VARCHAR(50) UNIQUE NOT NULL,
    unit_price DECIMAL(12, 2) NOT NULL,
    stock_quantity INTEGER DEFAULT 0,
    category_id INTEGER,
    supplier_id INTEGER,
    min_stock_level INTEGER,
    is_discontinued BOOLEAN DEFAULT FALSE,
    description TEXT,
    last_restock_date TIMESTAMP
);

CREATE TABLE orders (
    order_id INTEGER PRIMARY KEY,
    customer_id INTEGER REFERENCES customers(customer_id),
    order_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    status VARCHAR(50),
    total_amount DECIMAL(15, 2),
    shipping_address_id INTEGER,
    tracking_number VARCHAR(100),
    payment_method VARCHAR(50),
    tax_amount DECIMAL(10, 2),
    discount_amount DECIMAL(10, 2),
    currency_code VARCHAR(3)
);

CREATE TABLE order_items (
    item_id INTEGER PRIMARY KEY,
    order_id INTEGER REFERENCES orders(order_id),
    product_id INTEGER REFERENCES products(product_id),
    quantity INTEGER NOT NULL,
    unit_price_at_time DECIMAL(12, 2) NOT NULL,
    tax_rate DECIMAL(5, 4),
    discount_applied DECIMAL(10, 2),
    row_total DECIMAL(15, 2)
);

CREATE TABLE audit_logs (
    log_id INTEGER PRIMARY KEY,
    table_name VARCHAR(100),
    record_id INTEGER,
    operation_type VARCHAR(10),
    changed_by VARCHAR(100),
    change_timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    old_value TEXT,
    new_value TEXT,
    client_ip VARCHAR(45),
    session_id UUID
);

CREATE ROLE app_user_role;
CREATE ROLE reporting_user_role;

CREATE USER app_service_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER report_admin_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT app_user_role TO app_service_user;
GRANT reporting_user_role TO report_admin_user;

GRANT SELECT, INSERT, UPDATE ON customers TO app_user_role;
GRANT SELECT, INSERT, UPDATE ON orders TO app_user_role;
GRANT SELECT, INSERT, UPDATE ON order_items TO app_user_role;
GRANT SELECT, INSERT ON products TO app_user_role;
GRANT INSERT ON audit_logs TO app_user_role;

GRANT SELECT ON customers TO reporting_user_role;
GRANT SELECT ON orders TO reporting_user_role;
GRANT SELECT ON order_items TO reporting_user_role;
GRANT SELECT ON products TO reporting_user_role;
GRANT SELECT ON audit_logs TO reporting_user_role;

ALTER TABLE customers ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE customers ADD COLUMN date_of_birth DATE;
ALTER TABLE customers ADD COLUMN marketing_consent BOOLEAN DEFAULT FALSE;
ALTER TABLE products ADD COLUMN weight_kg DECIMAL(8, 3);
ALTER TABLE products ADD COLUMN dimensions_cm VARCHAR(50);
ALTER TABLE orders ADD COLUMN internal_notes TEXT;
ALTER TABLE orders ADD COLUMN priority_level INTEGER;
ALTER TABLE audit_logs ADD COLUMN transaction_id VARCHAR(50);
ALTER TABLE customers ADD COLUMN loyalty_points INTEGER DEFAULT 0;
ALTER TABLE products ADD COLUMN vendor_contact_email VARCHAR(255);
ALTER TABLE orders ADD COLUMN fulfillment_center_id INTEGER;
ALTER TABLE customers ADD COLUMN alternate_email VARCHAR(255);
ALTER TABLE products ADD COLUMN shelf_life_days INTEGER;
ALTER TABLE orders ADD COLUMN warehouse_id INTEGER;
ALTER TABLE audit_logs ADD COLUMN request_id VARCHAR(100);
ALTER TABLE customers ADD COLUMN signup_source VARCHAR(50);
ALTER TABLE products ADD COLUMN packaging_type VARCHAR(50);
ALTER TABLE orders ADD COLUMN delivery_instructions TEXT;
ALTER TABLE audit_logs ADD COLUMN application_version VARCHAR(20);
ALTER TABLE customers ADD COLUMN residency_status VARCHAR(50);
ALTER TABLE products ADD COLUMN tax_category_code VARCHAR(10);
ALTER TABLE orders ADD COLUMN expected_delivery_date DATE;
ALTER TABLE audit_logs ADD COLUMN severity_level VARCHAR(20);
ALTER TABLE customers ADD COLUMN preferred_language VARCHAR(5);
ALTER TABLE products ADD COLUMN manufacturing_country VARCHAR(50);
ALTER TABLE orders ADD COLUMN invoice_number VARCHAR(100);
ALTER TABLE audit_logs ADD COLUMN source_module VARCHAR(50);
ALTER TABLE customers ADD COLUMN verification_status VARCHAR(20);
ALTER TABLE products ADD COLUMN warranty_period_months INTEGER;
ALTER TABLE orders ADD COLUMN handling_fees DECIMAL(10, 2)