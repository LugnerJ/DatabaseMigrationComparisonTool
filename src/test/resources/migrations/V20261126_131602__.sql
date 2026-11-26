DROP TABLE IF EXISTS audit_logs;
DROP TABLE IF EXISTS order_items;
DROP TABLE IF EXISTS orders;
DROP TABLE IF EXISTS products;
DROP TABLE IF EXISTS customers;
DROP USER IF EXISTS service_user;

CREATE TABLE customers (
    customer_id SERIAL PRIMARY KEY,
    first_name VARCHAR(255) NOT NULL,
    last_name VARCHAR(255) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    account_balance NUMERIC(15, 2) DEFAULT 0.00,
    loyalty_points INTEGER DEFAULT 0,
    last_login TIMESTAMP,
    preferences TEXT
);

CREATE TABLE products (
    product_id SERIAL PRIMARY KEY,
    sku VARCHAR(50) UNIQUE NOT NULL,
    product_name VARCHAR(255) NOT NULL,
    price NUMERIC(15, 2) NOT NULL,
    stock_quantity INTEGER DEFAULT 0,
    category VARCHAR(100),
    description TEXT,
    is_discontinued BOOLEAN DEFAULT FALSE,
    min_stock_level INTEGER DEFAULT 5,
    supplier_info TEXT
);

CREATE TABLE orders (
    order_id SERIAL PRIMARY KEY,
    customer_id INTEGER REFERENCES customers(customer_id),
    order_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    total_amount NUMERIC(15, 2),
    status VARCHAR(50),
    shipping_address TEXT,
    tracking_number VARCHAR(100),
    payment_method VARCHAR(50),
    is_gift BOOLEAN DEFAULT FALSE,
    notes TEXT
);

CREATE TABLE order_items (
    item_id SERIAL PRIMARY KEY,
    order_id INTEGER REFERENCES orders(order_id),
    product_id INTEGER REFERENCES products(product_id),
    quantity INTEGER NOT NULL,
    unit_price NUMERIC(15, 2) NOT NULL,
    discount NUMERIC(5, 2) DEFAULT 0.00,
    tax_rate NUMERIC(5, 2) DEFAULT 0.00,
    line_total NUMERIC(15, 2)
);

CREATE TABLE audit_logs (
    log_id SERIAL PRIMARY KEY,
    entity_name VARCHAR(100),
    entity_id INTEGER,
    action_type VARCHAR(50),
    changed_by VARCHAR(100),
    change_timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    old_value TEXT,
    new_value TEXT,
    ip_address VARCHAR(45),
    user_agent TEXT
);

CREATE USER service_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON customers TO service_user;
GRANT SELECT, INSERT, UPDATE ON products TO service_user;
GRANT SELECT, INSERT, UPDATE ON orders TO service_user;
GRANT SELECT, INSERT, UPDATE ON order_items TO service_user;
GRANT SELECT, INSERT ON audit_logs TO service_user;

ALTER TABLE customers ADD COLUMN IF NOT EXISTS phone_number VARCHAR(20);
ALTER TABLE customers ADD COLUMN IF NOT EXISTS secondary_email VARCHAR(255);
ALTER TABLE customers ADD COLUMN IF NOT EXISTS region VARCHAR(100);
ALTER TABLE customers ADD COLUMN IF NOT EXISTS tax_id VARCHAR(50);
ALTER TABLE customers ADD COLUMN IF NOT EXISTS credit_limit NUMERIC(15, 2);
ALTER TABLE customers ADD COLUMN IF NOT EXISTS referral_code VARCHAR(20);
ALTER TABLE customers ADD COLUMN IF NOT EXISTS language_code VARCHAR(10);
ALTER TABLE customers ADD COLUMN IF NOT EXISTS billing_cycle VARCHAR(20);
ALTER TABLE customers ADD COLUMN IF NOT EXISTS membership_level VARCHAR(50);
ALTER TABLE customers ADD COLUMN IF NOT EXISTS profile_image_url TEXT;

ALTER TABLE products ADD COLUMN IF NOT EXISTS weight_kg NUMERIC(8, 3);
ALTER TABLE products ADD COLUMN IF NOT EXISTS dimensions TEXT;
ALTER TABLE products ADD COLUMN IF NOT EXISTS manufacturer VARCHAR(255);
ALTER TABLE products ADD COLUMN IF NOT EXISTS warranty_period_months INTEGER;
ALTER TABLE products ADD COLUMN IF NOT EXISTS requires_shipping BOOLEAN DEFAULT TRUE;
ALTER TABLE products ADD COLUMN IF NOT EXISTS hazardous_material BOOLEAN DEFAULT FALSE;
ALTER TABLE products ADD COLUMN IF NOT EXISTS customs_code VARCHAR(20);
ALTER TABLE products ADD COLUMN IF NOT EXISTS origin_country VARCHAR(100);
ALTER TABLE products ADD COLUMN IF NOT EXISTS shelf_life_days INTEGER;
ALTER TABLE products ADD COLUMN IF NOT EXISTS reorder_point INTEGER;

ALTER TABLE orders ADD COLUMN IF NOT EXISTS estimated_delivery TIMESTAMP;
ALTER TABLE orders ADD COLUMN IF NOT EXISTS actual_delivery TIMESTAMP;
ALTER TABLE orders ADD COLUMN IF NOT EXISTS currency VARCHAR(3) DEFAULT 'USD';
ALTER TABLE orders ADD COLUMN IF NOT EXISTS discount_code VARCHAR(50);
ALTER TABLE orders ADD COLUMN IF NOT EXISTS fulfillment_center_id INTEGER;
ALTER TABLE orders ADD COLUMN IF NOT EXISTS carrier_name VARCHAR(100);
ALTER TABLE orders ADD COLUMN IF NOT EXISTS signature_required BOOLEAN DEFAULT FALSE;
ALTER TABLE orders ADD COLUMN IF NOT EXISTS order_source VARCHAR(50);
ALTER TABLE orders ADD COLUMN IF NOT EXISTS priority_flag BOOLEAN DEFAULT FALSE;
ALTER TABLE orders ADD COLUMN IF NOT EXISTS approval_required BOOLEAN DEFAULT FALSE;

ALTER TABLE order_items ADD COLUMN IF NOT EXISTS return_status VARCHAR(50);
ALTER TABLE order_items ADD COLUMN IF NOT EXISTS restock_date TIMESTAMP;
ALTER TABLE order_items ADD COLUMN IF NOT EXISTS serial_number VARCHAR(100);
ALTER TABLE order_items ADD COLUMN IF NOT EXISTS batch_number VARCHAR(100);
ALTER TABLE order_items ADD COLUMN IF NOT EXISTS warehouse_location VARCHAR(50);
ALTER TABLE order_items ADD COLUMN IF NOT EXISTS inspection_required BOOLEAN DEFAULT FALSE;
ALTER TABLE order_items ADD COLUMN IF NOT EXISTS replacement_item_id INTEGER;
ALTER TABLE order_items ADD COLUMN IF NOT EXISTS customer_rating INTEGER;
ALTER TABLE order_items ADD COLUMN IF NOT EXISTS review_text TEXT;
ALTER TABLE order_items ADD COLUMN IF NOT EXISTS return_reason TEXT;

ALTER TABLE audit_logs ADD COLUMN IF NOT EXISTS application_version VARCHAR(20);
ALTER TABLE audit_logs ADD COLUMN IF NOT EXISTS session_id VARCHAR(100);
ALTER TABLE audit_logs ADD COLUMN IF NOT EXISTS request_id VARCHAR(100);
ALTER TABLE audit_logs ADD COLUMN IF NOT EXISTS severity_level INTEGER;
ALTER TABLE audit_logs ADD COLUMN IF NOT EXISTS error_code VARCHAR(50);
ALTER TABLE audit_logs ADD COLUMN IF NOT EXISTS debug_info TEXT;
ALTER TABLE audit_logs ADD COLUMN IF NOT EXISTS component_name VARCHAR(100);
ALTER TABLE audit_logs ADD COLUMN IF NOT EXISTS trace_id VARCHAR(100);
ALTER TABLE audit_logs ADD COLUMN IF NOT EXISTS environment_name VARCHAR(50);
ALTER TABLE audit_logs ADD COLUMN IF NOT EXISTS host_name VARCHAR(255);

ALTER TABLE customers ALTER COLUMN first_name SET DATA TYPE VARCHAR(500);
ALTER TABLE customers ALTER COLUMN last_name SET DATA TYPE VARCHAR(500);
ALTER TABLE products ALTER COLUMN product_name SET DATA TYPE VARCHAR(500);
ALTER TABLE orders ALTER COLUMN status SET DATA TYPE VARCHAR(100);
ALTER TABLE order_items ALTER COLUMN serial_number SET DATA TYPE VARCHAR(255);
ALTER TABLE audit_logs ALTER COLUMN action_type SET DATA TYPE VARCHAR(100);
ALTER TABLE products ALTER COLUMN sku SET DATA TYPE VARCHAR(100);
ALTER TABLE customers ALTER COLUMN email SET DATA TYPE VARCHAR(500);
ALTER TABLE orders ALTER COLUMN tracking_number SET DATA TYPE VARCHAR(255);
ALTER TABLE audit_logs ALTER COLUMN entity_name SET DATA TYPE VARCHAR(255)