DROP TABLE IF EXISTS audit_logs;
DROP TABLE IF EXISTS order_items;
DROP TABLE IF EXISTS orders;
DROP TABLE IF EXISTS products;
DROP TABLE IF EXISTS customers;
DROP TABLE IF EXISTS categories;
DROP USER IF EXISTS application_user;
CREATE USER application_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE categories (
    category_id SERIAL PRIMARY KEY,
    name TEXT NOT NULL,
    description TEXT,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE customers (
    customer_id SERIAL PRIMARY KEY,
    first_name TEXT NOT NULL,
    last_name TEXT NOT NULL,
    email TEXT UNIQUE NOT NULL,
    phone_number TEXT,
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE products (
    product_id SERIAL PRIMARY KEY,
    category_id INTEGER REFERENCES categories(category_id),
    name TEXT NOT NULL,
    sku TEXT UNIQUE NOT NULL,
    unit_price NUMERIC(12, 2) NOT NULL,
    stock_quantity INTEGER NOT NULL DEFAULT 0,
    is_discontinued BOOLEAN DEFAULT FALSE,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE orders (
    order_id SERIAL PRIMARY KEY,
    customer_id INTEGER REFERENCES customers(customer_id),
    order_date TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    status TEXT NOT NULL DEFAULT 'PENDING',
    total_amount NUMERIC(12, 2) DEFAULT 0.00,
    shipping_address TEXT,
    notes TEXT
);
CREATE TABLE order_items (
    order_item_id SERIAL PRIMARY KEY,
    order_id INTEGER REFERENCES orders(order_id),
    product_id INTEGER REFERENCES products(product_id),
    quantity INTEGER NOT NULL,
    unit_price_at_time NUMERIC(12, 2) NOT NULL,
    line_total NUMERIC(12, 2) GENERATED ALWAYS AS (quantity * unit_price_at_time) STORED
);
CREATE TABLE audit_logs (
    log_id SERIAL PRIMARY KEY,
    table_name TEXT NOT NULL,
    operation_type TEXT NOT NULL,
    record_id INTEGER,
    changed_by TEXT DEFAULT CURRENT_USER,
    change_timestamp TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
GRANT SELECT, INSERT, UPDATE ON ALL TABLES IN SCHEMA public TO application_user;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO application_user;
ALTER TABLE categories ADD COLUMN IF NOT EXISTS version INTEGER DEFAULT 1;
ALTER TABLE categories ADD COLUMN IF NOT EXISTS metadata TEXT;
ALTER TABLE customers ADD COLUMN IF NOT EXISTS middle_name TEXT;
ALTER TABLE customers ADD COLUMN IF NOT EXISTS birth_date DATE;
ALTER TABLE products ADD COLUMN IF NOT EXISTS weight_kg NUMERIC(10, 3);
ALTER TABLE products ADD COLUMN IF NOT EXISTS manufacturer TEXT;
ALTER TABLE orders ADD COLUMN IF NOT EXISTS payment_method TEXT;
ALTER TABLE orders ADD COLUMN IF NOT EXISTS tracking_number TEXT;
ALTER TABLE order_items ADD COLUMN IF NOT EXISTS discount_applied NUMERIC(10, 2) DEFAULT 0.00;
ALTER TABLE order_items ADD COLUMN IF NOT EXISTS return_reason TEXT;
ALTER TABLE audit_logs ADD COLUMN IF NOT EXISTS previous_value TEXT;
ALTER TABLE audit_logs ADD COLUMN IF NOT EXISTS new_value TEXT;
ALTER TABLE categories ADD COLUMN IF NOT EXISTS last_modified_by TEXT;
ALTER TABLE customers ADD COLUMN IF NOT EXISTS preferred_language TEXT;
ALTER TABLE products ADD COLUMN IF NOT EXISTS warranty_period_months INTEGER;
ALTER TABLE orders ADD COLUMN IF NOT EXISTS tax_amount NUMERIC(10, 2);
ALTER TABLE audit_logs ADD COLUMN IF NOT EXISTS ip_address TEXT;
INSERT INTO categories (name, description) VALUES ('Electronics', 'Devices and gadgets');
INSERT INTO categories (name, description) VALUES ('Home Decor', 'Items for home comfort');
INSERT INTO categories (name, description) VALUES ('Office Supplies', 'Paper and writing tools');
INSERT INTO categories (name, description) VALUES ('Books', 'Educational and leisure reading');
INSERT INTO categories (name, description) VALUES ('Clothing', 'Apparel and accessories');
INSERT INTO products (category_id, name, sku, unit_price, stock_quantity) VALUES (1, 'Laptop Pro', 'EL-LP-001', 1200.00, 50);
INSERT INTO products (category_id, name, sku, unit_price, stock_quantity) VALUES (1, 'Wireless Mouse', 'EL-WM-002', 25.50, 200);
INSERT INTO products (category_id, name, sku, unit_price, stock_quantity) VALUES (3, 'Gel Pen', 'OS-GP-003', 1.50, 1000);
INSERT INTO customers (first_name, last_name, email) VALUES ('John', 'Doe', 'john.doe@example.com');
INSERT INTO customers (first_name, last_name, email) VALUES ('Jane', 'Smith', 'jane.smith@example.com');
INSERT INTO orders (customer_id, status, total_amount) VALUES (1, 'COMPLETED', 1225.50);
INSERT INTO order_items (order_id, product_id, quantity, unit_price_at_time) VALUES (1, 1, 1, 1200.00);
INSERT INTO order_items (order_id, product_id, quantity, unit_price_at_time) VALUES (1, 2, 1, 25.50);
ALTER TABLE categories ADD COLUMN IF NOT EXISTS is_featured BOOLEAN DEFAULT FALSE;
ALTER TABLE customers ADD COLUMN IF NOT EXISTS loyalty_points INTEGER DEFAULT 0;
ALTER TABLE products ADD COLUMN IF NOT EXISTS dimensions TEXT;
ALTER TABLE orders ADD COLUMN IF NOT EXISTS priority_level INTEGER DEFAULT 1;
ALTER TABLE audit_logs ADD COLUMN IF NOT EXISTS session_id TEXT;
ALTER TABLE categories ADD COLUMN IF NOT EXISTS seo_title TEXT;
ALTER TABLE customers ADD COLUMN IF NOT EXISTS newsletter_subscribed BOOLEAN DEFAULT FALSE;
ALTER TABLE products ADD COLUMN IF NOT EXISTS origin_country TEXT;
ALTER TABLE orders ADD COLUMN IF NOT EXISTS expected_delivery DATE;
ALTER TABLE audit_logs ADD COLUMN IF NOT EXISTS log_level TEXT DEFAULT 'INFO';
ALTER TABLE categories ADD COLUMN IF NOT EXISTS internal_code TEXT;
ALTER TABLE customers ADD COLUMN IF NOT EXISTS account_type TEXT;
ALTER TABLE products ADD COLUMN IF NOT EXISTS color TEXT;
ALTER TABLE orders ADD COLUMN IF NOT EXISTS coupon_code TEXT;
ALTER TABLE audit_logs ADD COLUMN IF NOT EXISTS request_id TEXT;
ALTER TABLE categories ADD COLUMN IF NOT EXISTS parent_id INTEGER;
ALTER TABLE customers ADD COLUMN IF NOT EXISTS profile_image_url TEXT;
ALTER TABLE products ADD COLUMN IF NOT EXISTS material TEXT;
ALTER TABLE orders ADD COLUMN IF NOT EXISTS currency_code TEXT DEFAULT 'USD';
ALTER TABLE audit_logs ADD COLUMN IF NOT EXISTS environment TEXT;
ALTER TABLE categories ADD COLUMN IF NOT EXISTS display_order INTEGER;
ALTER TABLE customers ADD COLUMN IF NOT EXISTS gender TEXT;
ALTER TABLE products ADD COLUMN IF NOT EXISTS supplier_id INTEGER;
ALTER TABLE orders ADD COLUMN IF NOT EXISTS feedback_score INTEGER;
ALTER TABLE audit_logs ADD COLUMN IF NOT EXISTS process_name TEXT;
ALTER TABLE categories ADD COLUMN IF NOT EXISTS slug TEXT;
ALTER TABLE customers ADD COLUMN IF NOT EXISTS last_login_at TIMESTAMP WITH TIME ZONE;
ALTER TABLE products ADD COLUMN IF NOT EXISTS tags TEXT;
ALTER TABLE orders ADD COLUMN IF NOT EXISTS shipping_cost NUMERIC(10, 2);
ALTER TABLE audit_logs ADD COLUMN IF NOT EXISTS application_version TEXT;