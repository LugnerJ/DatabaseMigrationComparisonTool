DROP TABLE IF EXISTS audit_logs;
DROP TABLE IF EXISTS product_inventory;
DROP TABLE IF EXISTS orders;
DROP TABLE IF EXISTS customers;
DROP TABLE IF EXISTS categories;
DROP TABLE IF EXISTS suppliers;
DROP USER IF EXISTS web_app_user;
DROP USER IF EXISTS report_viewer;

CREATE TABLE suppliers (
    supplier_id INTEGER PRIMARY KEY,
    supplier_name VARCHAR(255) NOT NULL,
    contact_email VARCHAR(255),
    active_status BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE categories (
    category_id INTEGER PRIMARY KEY,
    category_name VARCHAR(100) NOT NULL,
    parent_category_id INTEGER REFERENCES categories(category_id),
    hierarchy_level INTEGER DEFAULT 1,
    description TEXT
);

CREATE TABLE customers (
    customer_id INTEGER PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    registration_date DATE DEFAULT CURRENT_DATE,
    membership_tier VARCHAR(50) DEFAULT 'BRONZE',
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE orders (
    order_id INTEGER PRIMARY KEY,
    customer_id INTEGER REFERENCES customers(customer_id),
    order_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    total_amount NUMERIC(15, 2) DEFAULT 0.00,
    shipping_address TEXT,
    order_status VARCHAR(50) DEFAULT 'PENDING',
    payment_method VARCHAR(50),
    is_fulfilled BOOLEAN DEFAULT FALSE
);

CREATE TABLE product_inventory (
    product_id INTEGER PRIMARY KEY,
    sku VARCHAR(50) UNIQUE NOT NULL,
    product_name VARCHAR(255),
    supplier_id INTEGER REFERENCES suppliers(supplier_id),
    category_id INTEGER REFERENCES categories(category_id),
    unit_price NUMERIC(12, 2),
    stock_quantity INTEGER DEFAULT 0,
    min_stock_level INTEGER DEFAULT 10,
    last_restock_date DATE,
    shelf_life_days INTEGER
);

CREATE TABLE audit_logs (
    log_id SERIAL PRIMARY KEY,
    user_context VARCHAR(100),
    action_type VARCHAR(50),
    table_affected VARCHAR(100),
    record_id INTEGER,
    change_timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    details TEXT
);

CREATE TABLE order_items (
    item_id SERIAL PRIMARY KEY,
    order_id INTEGER REFERENCES orders(order_id),
    product_id INTEGER REFERENCES product_inventory(product_id),
    quantity INTEGER,
    discount_rate NUMERIC(5, 4),
    line_total NUMERIC(12, 2)
);

CREATE TABLE regional_settings (
    region_code CHAR(2) PRIMARY KEY,
    currency_symbol VARCHAR(5),
    tax_rate NUMERIC(4, 3),
    is_tax_inclusive BOOLEAN DEFAULT FALSE,
    time_zone VARCHAR(100)
);

CREATE TABLE shipment_tracking (
    tracking_id SERIAL PRIMARY KEY,
    order_id INTEGER REFERENCES orders(order_id),
    carrier_name VARCHAR(100),
    tracking_number VARCHAR(100),
    estimated_delivery DATE,
    actual_delivery DATE,
    status VARCHAR(50)
);

CREATE TABLE discount_codes (
    code_id SERIAL PRIMARY KEY,
    code_string VARCHAR(20) UNIQUE,
    percentage_off NUMERIC(4, 2),
    expiry_date DATE,
    max_uses INTEGER,
    current_uses INTEGER DEFAULT 0
);

CREATE TABLE support_tickets (
    ticket_id SERIAL PRIMARY KEY,
    customer_id INTEGER REFERENCES customers(customer_id),
    subject VARCHAR(255),
    priority VARCHAR(20),
    status VARCHAR(20),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE USER web_app_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER report_viewer WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON suppliers TO web_app_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON categories TO web_app_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON customers TO web_app_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON orders TO web_app_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON product_inventory TO web_app_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON order_items TO web_app_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON shipment_tracking TO web_app_user;

GRANT SELECT ON suppliers TO report_viewer;
GRANT SELECT ON categories TO report_viewer;
GRANT SELECT ON customers TO report_viewer;
GRANT SELECT ON orders TO report_viewer;
GRANT SELECT ON product_inventory TO report_viewer;
GRANT SELECT ON order_items TO report_viewer;
GRANT SELECT ON audit_logs TO report_viewer;

ALTER TABLE suppliers ADD COLUMN internal_notes TEXT;
ALTER TABLE orders ADD COLUMN modified_by VARCHAR(100);
ALTER TABLE customers ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE product_inventory ADD COLUMN weight_grams NUMERIC(10, 2);
ALTER TABLE audit_logs ADD COLUMN ip_address VARCHAR(45);
ALTER TABLE shipment_tracking ADD COLUMN logistics_provider_id INTEGER;
ALTER TABLE discount_codes ADD COLUMN min_order_value NUMERIC(10, 2);
ALTER TABLE support_tickets ADD COLUMN assigned_staff_id INTEGER;
ALTER TABLE regional_settings ADD COLUMN format_locale VARCHAR(10);
ALTER TABLE order_items ADD COLUMN tax_amount NUMERIC(10, 2);
ALTER TABLE suppliers ADD COLUMN country_origin VARCHAR(100);
ALTER TABLE orders ADD COLUMN priority_level INTEGER;
ALTER TABLE customers ADD COLUMN last_login TIMESTAMP;
ALTER TABLE product_inventory ADD COLUMN warehouse_aisle CHAR(5);
ALTER TABLE audit_logs ADD COLUMN session_id VARCHAR(100);
ALTER TABLE shipment_tracking ADD COLUMN signed_by VARCHAR(100);
ALTER TABLE discount_codes ADD COLUMN active_flag BOOLEAN DEFAULT TRUE;
ALTER TABLE support_tickets ADD COLUMN resolution_notes TEXT;
ALTER TABLE regional_settings ADD COLUMN language_code VARCHAR(5);
ALTER TABLE order_items ADD COLUMN warehouse_bin_location VARCHAR(20);
ALTER TABLE suppliers ADD COLUMN rating_score NUMERIC(3, 2);
ALTER TABLE orders ADD COLUMN cancellation_reason TEXT;
ALTER TABLE customers ADD COLUMN marketing_opt_in BOOLEAN DEFAULT FALSE;
ALTER TABLE product_inventory ADD COLUMN dimensions_cm VARCHAR(50);
ALTER TABLE audit_logs ADD COLUMN user_agent TEXT;
ALTER TABLE shipment_tracking ADD COLUMN insurance_value NUMERIC(12, 2);
ALTER TABLE discount_codes ADD COLUMN usage_limit_per_user INTEGER;
ALTER TABLE support_tickets ADD COLUMN feedback_score INTEGER;
ALTER TABLE regional_settings ADD COLUMN metric_system_flag BOOLEAN;
ALTER TABLE order_items ADD COLUMN supplier_batch_id VARCHAR(50)