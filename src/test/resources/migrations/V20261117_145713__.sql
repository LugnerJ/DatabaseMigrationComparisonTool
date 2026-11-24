DROP TABLE IF EXISTS order_items;
DROP TABLE IF EXISTS orders;
DROP TABLE IF EXISTS products;
DROP TABLE IF EXISTS customers;
DROP TABLE IF EXISTS audit_logs;
DROP TABLE IF EXISTS inventory;
DROP TABLE IF EXISTS suppliers;
DROP TABLE IF EXISTS categories;
DROP TABLE IF EXISTS shipping_methods;
DROP TABLE IF EXISTS payments;
DROP TABLE IF EXISTS region_codes;
DROP ROLE IF EXISTS app_user;
DROP ROLE IF EXISTS auditor_user;

CREATE ROLE app_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE auditor_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE categories (
    category_id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    description TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE suppliers (
    supplier_id SERIAL PRIMARY KEY,
    company_name VARCHAR(255) NOT NULL,
    contact_name VARCHAR(255),
    phone VARCHAR(50),
    email VARCHAR(255)
);

CREATE TABLE products (
    product_id SERIAL PRIMARY KEY,
    category_id INTEGER REFERENCES categories(category_id),
    supplier_id INTEGER REFERENCES suppliers(supplier_id),
    name VARCHAR(255) NOT NULL,
    sku VARCHAR(100) UNIQUE,
    price NUMERIC(12, 2) DEFAULT 0.00,
    active BOOLEAN DEFAULT TRUE
);

CREATE TABLE customers (
    customer_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE NOT NULL,
    registration_date DATE DEFAULT CURRENT_DATE
);

CREATE TABLE orders (
    order_id SERIAL PRIMARY KEY,
    customer_id INTEGER REFERENCES customers(customer_id),
    order_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    status VARCHAR(50),
    total_amount NUMERIC(12, 2)
);

CREATE TABLE order_items (
    item_id SERIAL PRIMARY KEY,
    order_id INTEGER REFERENCES orders(order_id),
    product_id INTEGER REFERENCES products(product_id),
    quantity INTEGER DEFAULT 1,
    unit_price NUMERIC(12, 2)
);

CREATE TABLE inventory (
    inventory_id SERIAL PRIMARY KEY,
    product_id INTEGER REFERENCES products(product_id),
    stock_count INTEGER DEFAULT 0,
    warehouse_location VARCHAR(100)
);

CREATE TABLE audit_logs (
    log_id SERIAL PRIMARY KEY,
    action_type VARCHAR(50),
    table_name VARCHAR(50),
    affected_id INTEGER,
    performed_by VARCHAR(100),
    log_timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE shipping_methods (
    method_id SERIAL PRIMARY KEY,
    carrier_name VARCHAR(100),
    estimated_days INTEGER
);

CREATE TABLE payments (
    payment_id SERIAL PRIMARY KEY,
    order_id INTEGER REFERENCES orders(order_id),
    payment_method VARCHAR(50),
    payment_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE region_codes (
    region_id SERIAL PRIMARY KEY,
    code VARCHAR(10),
    region_name VARCHAR(100)
);

GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO app_user;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO auditor_user;

ALTER TABLE products ADD COLUMN last_updated TIMESTAMP DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE customers ADD COLUMN address_line_1 VARCHAR(255);
ALTER TABLE customers ADD COLUMN address_line_2 VARCHAR(255);
ALTER TABLE customers ADD COLUMN city VARCHAR(100);
ALTER TABLE customers ADD COLUMN zip_code VARCHAR(20);
ALTER TABLE orders ADD COLUMN shipping_method_id INTEGER;
ALTER TABLE orders ADD COLUMN internal_notes TEXT;
ALTER TABLE inventory ADD COLUMN min_threshold INTEGER;
ALTER TABLE inventory ADD COLUMN max_threshold INTEGER;
ALTER TABLE suppliers ADD COLUMN country VARCHAR(50);
ALTER TABLE suppliers ADD COLUMN tax_id VARCHAR(50);
ALTER TABLE categories ADD COLUMN parent_id INTEGER;
ALTER TABLE shipping_methods ADD COLUMN is_active BOOLEAN DEFAULT TRUE;
ALTER TABLE order_items ADD COLUMN discount_applied NUMERIC(5, 2);
ALTER TABLE audit_logs ADD COLUMN session_id VARCHAR(100);
ALTER TABLE payments ADD COLUMN transaction_ref VARCHAR(255);
ALTER TABLE payments ADD COLUMN is_verified BOOLEAN DEFAULT FALSE;
ALTER TABLE products ADD COLUMN weight_grams INTEGER;
ALTER TABLE products ADD COLUMN dimensions_mm VARCHAR(50);
ALTER TABLE orders ADD COLUMN priority_level INTEGER DEFAULT 1;
ALTER TABLE customers ADD COLUMN loyalty_points INTEGER DEFAULT 0;
ALTER TABLE suppliers ADD COLUMN reliability_score NUMERIC(3, 2);
ALTER TABLE categories ADD COLUMN display_order INTEGER;
ALTER TABLE region_codes ADD COLUMN timezone VARCHAR(50);
ALTER TABLE inventory ADD COLUMN shelf_number VARCHAR(10);
ALTER TABLE inventory ADD COLUMN bin_number VARCHAR(10);
ALTER TABLE audit_logs ADD COLUMN old_value TEXT;
ALTER TABLE audit_logs ADD COLUMN new_value TEXT;
ALTER TABLE shipping_methods ADD COLUMN flat_rate_fee NUMERIC(10, 2);
ALTER TABLE payments ADD COLUMN processed_by VARCHAR(100);
ALTER TABLE products ADD COLUMN hazardous_material BOOLEAN DEFAULT FALSE;
ALTER TABLE orders ADD COLUMN ip_address VARCHAR(45);
ALTER TABLE customers ADD COLUMN birth_date DATE;
ALTER TABLE suppliers ADD COLUMN website_url TEXT;
ALTER TABLE categories ADD COLUMN icon_path TEXT;
ALTER TABLE shipping_methods ADD COLUMN tracking_prefix VARCHAR(10);
ALTER TABLE order_items ADD COLUMN return_reason TEXT;
ALTER TABLE inventory ADD COLUMN restock_date DATE;
ALTER TABLE audit_logs ADD COLUMN ip_address VARCHAR(45);
ALTER TABLE payments ADD COLUMN payment_gateway VARCHAR(100);
ALTER TABLE products ADD COLUMN manufacturer VARCHAR(255);
ALTER TABLE orders ADD COLUMN promo_code VARCHAR(20);
ALTER TABLE customers ADD COLUMN gender CHAR(1);
ALTER TABLE suppliers ADD COLUMN alternate_phone VARCHAR(50);
ALTER TABLE categories ADD COLUMN is_searchable BOOLEAN DEFAULT TRUE;
ALTER TABLE shipping_methods ADD COLUMN service_level VARCHAR(50);
ALTER TABLE order_items ADD COLUMN line_total NUMERIC(12, 2);
ALTER TABLE inventory ADD COLUMN last_audit_date DATE;
ALTER TABLE audit_logs ADD COLUMN browser_info TEXT;
ALTER TABLE payments ADD COLUMN currency_code VARCHAR(3);
ALTER TABLE products ADD COLUMN warranty_months INTEGER;
ALTER TABLE orders ADD COLUMN gift_message TEXT;
ALTER TABLE customers ADD COLUMN marketing_opt_in BOOLEAN DEFAULT FALSE;
ALTER TABLE suppliers ADD COLUMN notes TEXT;
ALTER TABLE categories ADD COLUMN meta_title VARCHAR(255);
ALTER TABLE shipping_methods ADD COLUMN max_weight_kg NUMERIC(10, 2);
ALTER TABLE order_items ADD COLUMN tax_amount NUMERIC(12, 2);
ALTER TABLE inventory ADD COLUMN batch_number VARCHAR(50);
ALTER TABLE audit_logs ADD COLUMN request_method VARCHAR(10);
ALTER TABLE payments ADD COLUMN payment_status VARCHAR(50)