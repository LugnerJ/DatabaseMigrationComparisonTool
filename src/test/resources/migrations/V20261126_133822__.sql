DROP TABLE IF EXISTS audit_logs;
DROP TABLE IF EXISTS order_items;
DROP TABLE IF EXISTS orders;
DROP TABLE IF EXISTS products;
DROP TABLE IF EXISTS customers;
DROP USER IF EXISTS migration_admin;
DROP USER IF EXISTS app_user;

CREATE USER migration_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE customers (
    customer_id INTEGER PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    account_balance DECIMAL(12, 2) DEFAULT 0.00,
    loyalty_points INTEGER DEFAULT 0,
    preferred_language VARCHAR(10),
    last_login TIMESTAMP
);

CREATE TABLE products (
    product_id INTEGER PRIMARY KEY,
    product_name VARCHAR(200),
    sku VARCHAR(50) UNIQUE,
    price DECIMAL(12, 2),
    stock_quantity INTEGER,
    category_id INTEGER,
    is_discontinued BOOLEAN DEFAULT FALSE,
    description TEXT,
    manufacturer VARCHAR(100),
    weight_grams INTEGER
);

CREATE TABLE orders (
    order_id INTEGER PRIMARY KEY,
    customer_id INTEGER REFERENCES customers(customer_id),
    order_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    total_amount DECIMAL(12, 2),
    status VARCHAR(50),
    shipping_address TEXT,
    billing_address TEXT,
    payment_method VARCHAR(50),
    is_shipped BOOLEAN DEFAULT FALSE,
    tracking_number VARCHAR(100)
);

CREATE TABLE order_items (
    order_item_id INTEGER PRIMARY KEY,
    order_id INTEGER REFERENCES orders(order_id),
    product_id INTEGER REFERENCES products(product_id),
    quantity INTEGER,
    unit_price DECIMAL(12, 2),
    discount_amount DECIMAL(12, 2),
    tax_amount DECIMAL(12, 2),
    subtotal DECIMAL(12, 2),
    return_status VARCHAR(50),
    notes TEXT
);

CREATE TABLE audit_logs (
    log_id INTEGER PRIMARY KEY,
    table_name VARCHAR(100),
    record_id INTEGER,
    action_type VARCHAR(50),
    performed_by VARCHAR(100),
    log_timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    details TEXT,
    ip_address VARCHAR(45),
    session_id VARCHAR(100),
    impact_level INTEGER
);

GRANT SELECT, INSERT, UPDATE ON customers TO app_user;
GRANT SELECT, INSERT, UPDATE ON products TO app_user;
GRANT SELECT, INSERT, UPDATE ON orders TO app_user;
GRANT SELECT, INSERT, UPDATE ON order_items TO app_user;
GRANT SELECT, INSERT ON audit_logs TO app_user;

ALTER TABLE customers ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE customers ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE customers ADD COLUMN date_of_birth DATE;
ALTER TABLE customers ADD COLUMN membership_level VARCHAR(50);
ALTER TABLE customers ADD COLUMN newsletter_opt_in BOOLEAN;
ALTER TABLE customers ADD COLUMN country_code VARCHAR(5);
ALTER TABLE customers ADD COLUMN secondary_email VARCHAR(255);
ALTER TABLE customers ADD COLUMN tax_id VARCHAR(50);
ALTER TABLE customers ADD COLUMN referral_source VARCHAR(100);
ALTER TABLE customers ADD COLUMN preferred_shipping_method VARCHAR(50);

ALTER TABLE products ADD COLUMN brand_name VARCHAR(100);
ALTER TABLE products ADD COLUMN supplier_id INTEGER;
ALTER TABLE products ADD COLUMN reorder_level INTEGER;
ALTER TABLE products ADD COLUMN warehouse_location VARCHAR(50);
ALTER TABLE products ADD COLUMN shelf_life_days INTEGER;
ALTER TABLE products ADD COLUMN is_taxable BOOLEAN;
ALTER TABLE products ADD COLUMN dimensions_cm VARCHAR(50);
ALTER TABLE products ADD COLUMN origin_country VARCHAR(50);
ALTER TABLE products ADD COLUMN color VARCHAR(50);
ALTER TABLE products ADD COLUMN material_composition VARCHAR(200);

ALTER TABLE orders ADD COLUMN promo_code VARCHAR(50);
ALTER TABLE orders ADD COLUMN gift_message TEXT;
ALTER TABLE orders ADD COLUMN priority_shipping BOOLEAN;
ALTER TABLE orders ADD COLUMN currency_code VARCHAR(3);
ALTER TABLE orders ADD COLUMN exchange_rate DECIMAL(10, 6);
ALTER TABLE orders ADD COLUMN payment_gateway_id VARCHAR(100);
ALTER TABLE orders ADD COLUMN insurance_fee DECIMAL(12, 2);
ALTER TABLE orders ADD COLUMN handling_fee DECIMAL(12, 2);
ALTER TABLE orders ADD COLUMN estimated_delivery_date DATE;
ALTER TABLE orders ADD COLUMN customer_ip_address VARCHAR(45);

ALTER TABLE order_items ADD COLUMN gift_wrap BOOLEAN;
ALTER TABLE order_items ADD COLUMN warranty_months INTEGER;
ALTER TABLE order_items ADD COLUMN serial_number VARCHAR(100);
ALTER TABLE order_items ADD COLUMN batch_number VARCHAR(100);
ALTER TABLE order_items ADD COLUMN is_on_sale BOOLEAN;
ALTER TABLE order_items ADD COLUMN item_condition VARCHAR(50);
ALTER TABLE order_items ADD COLUMN bundle_id INTEGER;
ALTER TABLE order_items ADD COLUMN custom_engraving TEXT;
ALTER TABLE order_items ADD COLUMN loyalty_points_earned INTEGER;
ALTER TABLE order_items ADD COLUMN commission_rate DECIMAL(5, 2);

ALTER TABLE audit_logs ADD COLUMN request_id VARCHAR(100);
ALTER TABLE audit_logs ADD COLUMN user_agent TEXT;
ALTER TABLE audit_logs ADD COLUMN transaction_id VARCHAR(100);
ALTER TABLE audit_logs ADD COLUMN status_code INTEGER;
ALTER TABLE audit_logs ADD COLUMN execution_time_ms INTEGER;
ALTER TABLE audit_logs ADD COLUMN error_message TEXT;
ALTER TABLE audit_logs ADD COLUMN severity_score DECIMAL(3, 1);
ALTER TABLE audit_logs ADD COLUMN environment VARCHAR(20);
ALTER TABLE audit_logs ADD COLUMN version_tag VARCHAR(50);
ALTER TABLE audit_logs ADD COLUMN correlation_id VARCHAR(100);