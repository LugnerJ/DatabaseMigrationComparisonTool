DROP TABLE IF EXISTS audit_logs;
DROP TABLE IF EXISTS order_items;
DROP TABLE IF EXISTS orders;
DROP TABLE IF EXISTS products;
DROP TABLE IF EXISTS customers;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS app_user;
DROP ROLE IF EXISTS read_only_user;

CREATE ROLE app_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE read_only_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    dept_name VARCHAR(255) NOT NULL,
    manager_name VARCHAR(255),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE customers (
    customer_id INTEGER PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    phone VARCHAR(50),
    address TEXT,
    city VARCHAR(100),
    postal_code VARCHAR(20),
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE products (
    product_id INTEGER PRIMARY KEY,
    product_name VARCHAR(255) NOT NULL,
    sku VARCHAR(50) UNIQUE NOT NULL,
    description TEXT,
    unit_price NUMERIC(12, 2) NOT NULL,
    stock_quantity INTEGER DEFAULT 0,
    category VARCHAR(100),
    supplier_info TEXT,
    is_discontinued BOOLEAN DEFAULT FALSE,
    last_restock_date TIMESTAMP WITH TIME ZONE
);

CREATE TABLE orders (
    order_id INTEGER PRIMARY KEY,
    customer_id INTEGER NOT NULL,
    order_date TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    total_amount NUMERIC(15, 2) NOT NULL,
    status VARCHAR(50),
    shipping_address TEXT,
    tracking_number VARCHAR(100),
    payment_method VARCHAR(50),
    discount_applied NUMERIC(10, 2) DEFAULT 0.00,
    tax_amount NUMERIC(10, 2) DEFAULT 0.00,
    CONSTRAINT fk_customer FOREIGN KEY (customer_id) REFERENCES customers(customer_id)
);

CREATE TABLE order_items (
    order_item_id INTEGER PRIMARY KEY,
    order_id INTEGER NOT NULL,
    product_id INTEGER NOT NULL,
    quantity INTEGER NOT NULL,
    price_at_time NUMERIC(12, 2) NOT NULL,
    line_total NUMERIC(15, 2) NOT NULL,
    discount_percentage NUMERIC(5, 2),
    shipment_date DATE,
    return_status VARCHAR(50),
    CONSTRAINT fk_order FOREIGN KEY (order_id) REFERENCES orders(order_id),
    CONSTRAINT fk_product FOREIGN KEY (product_id) REFERENCES products(product_id)
);

CREATE TABLE audit_logs (
    log_id INTEGER PRIMARY KEY,
    table_name VARCHAR(100),
    operation_type VARCHAR(50),
    user_performed VARCHAR(100),
    timestamp TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    old_value TEXT,
    new_value TEXT,
    ip_address VARCHAR(45),
    session_id VARCHAR(100),
    request_id VARCHAR(100),
    error_message TEXT,
    severity_level VARCHAR(20),
    is_processed BOOLEAN DEFAULT FALSE
);

GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO app_user;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO read_only_user;

ALTER TABLE customers ADD COLUMN IF NOT EXISTS loyalty_points INTEGER DEFAULT 0;
ALTER TABLE customers ADD COLUMN IF NOT EXISTS date_of_birth DATE;
ALTER TABLE customers ADD COLUMN IF NOT EXISTS newsletter_opt_in BOOLEAN DEFAULT FALSE;
ALTER TABLE customers ADD COLUMN IF NOT EXISTS preferred_language VARCHAR(10);
ALTER TABLE customers ADD COLUMN IF NOT EXISTS last_login TIMESTAMP WITH TIME ZONE;
ALTER TABLE customers ADD COLUMN IF NOT EXISTS secondary_email VARCHAR(255);
ALTER TABLE customers ADD COLUMN IF NOT EXISTS referral_source VARCHAR(100);
ALTER TABLE customers ADD COLUMN IF NOT EXISTS account_tier VARCHAR(50);
ALTER TABLE customers ADD COLUMN IF NOT EXISTS credit_limit NUMERIC(15, 2);
ALTER TABLE customers ADD COLUMN IF NOT EXISTS notes TEXT;

ALTER TABLE products ADD COLUMN IF NOT EXISTS weight_grams INTEGER;
ALTER TABLE products ADD COLUMN IF NOT EXISTS dimensions_cm VARCHAR(50);
ALTER TABLE products ADD COLUMN IF NOT EXISTS material_composition TEXT;
ALTER TABLE products ADD COLUMN IF NOT EXISTS manufacturing_country VARCHAR(100);
ALTER TABLE products ADD COLUMN IF NOT EXISTS warranty_period_months INTEGER;
ALTER TABLE products ADD COLUMN IF NOT EXISTS min_order_quantity INTEGER DEFAULT 1;
ALTER TABLE products ADD COLUMN IF NOT EXISTS reorder_threshold INTEGER;
ALTER TABLE products ADD COLUMN IF NOT EXISTS is_taxable BOOLEAN DEFAULT TRUE;
ALTER TABLE products ADD COLUMN IF NOT EXISTS shelf_life_days INTEGER;
ALTER TABLE products ADD COLUMN IF NOT EXISTS barcode_ean VARCHAR(20);

ALTER TABLE orders ADD COLUMN IF NOT EXISTS shipment_method VARCHAR(50);
ALTER TABLE orders ADD COLUMN IF NOT EXISTS delivery_notes TEXT;
ALTER TABLE orders ADD COLUMN IF NOT EXISTS gift_wrap BOOLEAN DEFAULT FALSE;
ALTER TABLE orders ADD COLUMN IF NOT EXISTS currency_code VARCHAR(3);
ALTER TABLE orders ADD COLUMN IF NOT EXISTS exchange_rate NUMERIC(10, 6);
ALTER TABLE orders ADD COLUMN IF NOT EXISTS promo_code VARCHAR(50);
ALTER TABLE orders ADD COLUMN IF NOT EXISTS internal_notes TEXT;
ALTER TABLE orders ADD COLUMN IF NOT EXISTS estimated_delivery_date DATE;
ALTER TABLE orders ADD COLUMN IF NOT EXISTS verified_by VARCHAR(100);
ALTER TABLE orders ADD COLUMN IF NOT EXISTS is_urgent BOOLEAN DEFAULT FALSE;

ALTER TABLE audit_logs ADD COLUMN IF NOT EXISTS application_name VARCHAR(100);
ALTER TABLE audit_logs ADD COLUMN IF NOT EXISTS hardware_id VARCHAR(100);
ALTER TABLE audit_logs ADD COLUMN IF NOT EXISTS os_info VARCHAR(100);
ALTER TABLE audit_logs ADD COLUMN IF NOT EXISTS browser_info VARCHAR(255);
ALTER TABLE audit_logs ADD COLUMN IF NOT EXISTS cpu_usage_percent NUMERIC(5, 2);
ALTER TABLE audit_logs ADD COLUMN IF NOT EXISTS memory_usage_percent NUMERIC(5, 2);
ALTER TABLE audit_logs ADD COLUMN IF NOT EXISTS disk_usage_percent NUMERIC(5, 2);
ALTER TABLE audit_logs ADD COLUMN IF NOT EXISTS request_duration_ms INTEGER;
ALTER TABLE audit_logs ADD COLUMN IF NOT EXISTS retry_count INTEGER DEFAULT 0;
ALTER TABLE audit_logs ADD COLUMN IF NOT EXISTS environment_name VARCHAR(50);