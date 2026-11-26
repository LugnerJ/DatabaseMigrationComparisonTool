DROP TABLE IF EXISTS audit_logs;
DROP TABLE IF EXISTS order_items;
DROP TABLE IF EXISTS orders;
DROP TABLE IF EXISTS products;
DROP TABLE IF EXISTS customers;
DROP TABLE IF EXISTS inventory;
DROP TABLE IF EXISTS categories;
DROP TABLE IF EXISTS suppliers;
DROP TABLE IF EXISTS ship_details;
DROP TABLE IF EXISTS tax_rates;
DROP TABLE IF EXISTS currency_codes;
DROP ROLE IF EXISTS app_user_role;
DROP USER IF EXISTS app_admin;
DROP USER IF EXISTS app_service;

CREATE USER app_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_service WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE app_user_role;

CREATE TABLE categories (
    category_id INTEGER PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    description TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    priority_level INTEGER DEFAULT 0,
    parent_id INTEGER
);

CREATE TABLE suppliers (
    supplier_id INTEGER PRIMARY KEY,
    company_name VARCHAR(255) NOT NULL,
    contact_email VARCHAR(255),
    region_code VARCHAR(10),
    established_date DATE,
    rating NUMERIC(5, 2)
);

CREATE TABLE products (
    product_id INTEGER PRIMARY KEY,
    category_id INTEGER REFERENCES categories(category_id),
    supplier_id INTEGER REFERENCES suppliers(supplier_id),
    product_name VARCHAR(255) NOT NULL,
    sku VARCHAR(100) UNIQUE NOT NULL,
    base_price NUMERIC(12, 2) NOT NULL,
    wholesale_price NUMERIC(12, 2),
    stock_quantity INTEGER DEFAULT 0,
    min_threshold INTEGER DEFAULT 5,
    max_threshold INTEGER DEFAULT 1000
);

CREATE TABLE customers (
    customer_id INTEGER PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE NOT NULL,
    phone_number VARCHAR(50),
    registration_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    loyalty_points INTEGER DEFAULT 0,
    account_status VARCHAR(50) DEFAULT 'active'
);

CREATE TABLE orders (
    order_id INTEGER PRIMARY KEY,
    customer_id INTEGER REFERENCES customers(customer_id),
    order_date TIMESTAMP NOT NULL,
    total_amount NUMERIC(15, 2) NOT NULL,
    order_status VARCHAR(50) DEFAULT 'pending',
    shipping_address TEXT,
    payment_method VARCHAR(50),
    is_gift BOOLEAN DEFAULT FALSE,
    tracking_number VARCHAR(100)
);

CREATE TABLE order_items (
    item_id INTEGER PRIMARY KEY,
    order_id INTEGER REFERENCES orders(order_id),
    product_id INTEGER REFERENCES products(product_id),
    quantity INTEGER NOT NULL,
    unit_price NUMERIC(12, 2) NOT NULL,
    discount_amount NUMERIC(10, 2) DEFAULT 0.00,
    tax_applied NUMERIC(10, 2) DEFAULT 0.00
);

CREATE TABLE audit_logs (
    log_id INTEGER PRIMARY KEY,
    table_name VARCHAR(100),
    action_type VARCHAR(50),
    user_performed VARCHAR(100),
    timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    affected_row_id INTEGER,
    details TEXT
);

CREATE TABLE inventory (
    inventory_id INTEGER PRIMARY KEY,
    product_id INTEGER REFERENCES products(product_id),
    warehouse_location VARCHAR(100),
    last_restock_date TIMESTAMP,
    batch_number VARCHAR(50)
);

CREATE TABLE ship_details (
    ship_id INTEGER PRIMARY KEY,
    order_id INTEGER REFERENCES orders(order_id),
    carrier_name VARCHAR(100),
    expected_arrival DATE,
    actual_arrival DATE,
    shipping_cost NUMERIC(10, 2)
);

CREATE TABLE tax_rates (
    tax_id INTEGER PRIMARY KEY,
    region VARCHAR(100),
    rate_percent NUMERIC(5, 2),
    effective_from DATE
);

CREATE TABLE currency_codes (
    currency_id INTEGER PRIMARY KEY,
    code CHAR(3) UNIQUE,
    symbol VARCHAR(5),
    exchange_rate_to_usd NUMERIC(10, 4)
);

GRANT SELECT, INSERT, UPDATE ON ALL TABLES IN SCHEMA public TO app_user_role;
GRANT USAGE ON SCHEMA public TO app_user_role;
GRANT app_user_role TO app_service;

ALTER TABLE products ADD COLUMN last_updated_by VARCHAR(100);
ALTER TABLE products ADD COLUMN internal_notes TEXT;
ALTER TABLE customers ADD COLUMN birth_date DATE;
ALTER TABLE orders ADD COLUMN currency_id INTEGER REFERENCES currency_codes(currency_id);
ALTER TABLE suppliers ADD COLUMN country_code CHAR(2);
ALTER TABLE audit_logs ADD COLUMN severity_level VARCHAR(20);
ALTER TABLE inventory ADD COLUMN rack_number VARCHAR(20);
ALTER TABLE categories ADD COLUMN display_order INTEGER;
ALTER TABLE categories ADD COLUMN icon_path VARCHAR(500);
ALTER TABLE order_items ADD COLUMN fulfillment_status VARCHAR(20);
ALTER TABLE tax_rates ADD COLUMN description VARCHAR(255);
ALTER TABLE ship_details ADD COLUMN handling_instructions TEXT;
ALTER TABLE products ADD COLUMN image_url VARCHAR(500);
ALTER TABLE customers ADD COLUMN marketing_opt_in BOOLEAN DEFAULT FALSE;
ALTER TABLE orders ADD COLUMN notes TEXT;
ALTER TABLE suppliers ADD COLUMN website_url VARCHAR(500);
ALTER TABLE categories ADD COLUMN parent_category_name VARCHAR(255);
ALTER TABLE audit_logs ADD COLUMN request_id UUID;
ALTER TABLE inventory ADD COLUMN shelf_number VARCHAR(20);
ALTER TABLE ship_details ADD COLUMN weight_kg NUMERIC(8, 2);
ALTER TABLE tax_rates ADD COLUMN is_default BOOLEAN DEFAULT FALSE;
ALTER TABLE currency_codes ADD COLUMN last_updated_at TIMESTAMP;
ALTER TABLE products ADD COLUMN is_discontinued BOOLEAN DEFAULT FALSE;
ALTER TABLE orders ADD COLUMN priority_flag BOOLEAN DEFAULT FALSE;
ALTER TABLE customers ADD COLUMN alternate_email VARCHAR(255);
ALTER TABLE suppliers ADD COLUMN zip_postal_code VARCHAR(20);
ALTER TABLE categories ADD COLUMN meta_title VARCHAR(255);
ALTER TABLE order_items ADD COLUMN return_eligible BOOLEAN DEFAULT TRUE;
ALTER TABLE ship_details ADD COLUMN dimensions_cm VARCHAR(50);
ALTER TABLE inventory ADD COLUMN condition_report TEXT;