DROP TABLE IF EXISTS audit_logs;
DROP TABLE IF EXISTS order_items;
DROP TABLE IF EXISTS orders;
DROP TABLE IF EXISTS products;
DROP TABLE IF EXISTS customers;
DROP TABLE IF EXISTS categories;
DROP USER IF EXISTS application_user;
DROP USER IF EXISTS report_viewer;

CREATE USER application_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER report_viewer WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE categories (
    category_id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    description TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    internal_code VARCHAR(50) UNIQUE,
    parent_category_id INTEGER
);

CREATE TABLE customers (
    customer_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) NOT NULL UNIQUE,
    phone VARCHAR(20),
    address_line1 VARCHAR(255),
    city VARCHAR(100),
    postal_code VARCHAR(20),
    country_code CHAR(2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    loyalty_points INTEGER DEFAULT 0,
    last_login TIMESTAMP
);

CREATE TABLE products (
    product_id SERIAL PRIMARY KEY,
    category_id INTEGER REFERENCES categories(category_id),
    sku VARCHAR(100) UNIQUE NOT NULL,
    product_name VARCHAR(255) NOT NULL,
    price NUMERIC(12, 2) NOT NULL,
    stock_quantity INTEGER DEFAULT 0,
    manufacturer VARCHAR(255),
    weight_kg NUMERIC(8, 3),
    dimensions VARCHAR(50),
    is_discontinued BOOLEAN DEFAULT FALSE,
    reorder_level INTEGER DEFAULT 10
);

CREATE TABLE orders (
    order_id SERIAL PRIMARY KEY,
    customer_id INTEGER REFERENCES customers(customer_id),
    order_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    status VARCHAR(50) NOT NULL,
    shipping_address TEXT,
    total_amount NUMERIC(12, 2),
    tax_amount NUMERIC(12, 2),
    discount_amount NUMERIC(12, 2),
    payment_method VARCHAR(50),
    tracking_number VARCHAR(100),
    notes TEXT
);

CREATE TABLE order_items (
    order_item_id SERIAL PRIMARY KEY,
    order_id INTEGER REFERENCES orders(order_id),
    product_id INTEGER REFERENCES products(product_id),
    quantity INTEGER NOT NULL,
    unit_price NUMERIC(12, 2) NOT NULL,
    line_total NUMERIC(12, 2),
    tax_rate NUMERIC(5, 2),
    applied_discount NUMERIC(10, 2)
);

CREATE TABLE audit_logs (
    log_id SERIAL PRIMARY KEY,
    table_name VARCHAR(100),
    operation_type VARCHAR(20),
    record_id INTEGER,
    changed_by VARCHAR(100),
    changed_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    previous_value TEXT,
    new_value TEXT,
    transaction_id BIGINT
);

GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO application_user;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO report_viewer;

ALTER TABLE customers ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE customers ADD COLUMN preferred_language VARCHAR(10);
ALTER TABLE customers ADD COLUMN newsletter_opt_in BOOLEAN DEFAULT FALSE;
ALTER TABLE customers ADD COLUMN account_status VARCHAR(20) DEFAULT 'ACTIVE';
ALTER TABLE customers ADD COLUMN date_of_birth DATE;
ALTER TABLE customers ADD COLUMN profile_picture_url VARCHAR(500);
ALTER TABLE products ADD COLUMN brand_name VARCHAR(255);
ALTER TABLE products ADD COLUMN warranty_months INTEGER;
ALTER TABLE products ADD COLUMN feature_list TEXT;
ALTER TABLE products ADD COLUMN supplier_id INTEGER;
ALTER TABLE products ADD COLUMN warehouse_location VARCHAR(50);
ALTER TABLE products ADD COLUMN shelf_life_days INTEGER;
ALTER TABLE orders ADD COLUMN currency_code CHAR(3) DEFAULT 'USD';
ALTER TABLE orders ADD COLUMN payment_status VARCHAR(50);
ALTER TABLE orders ADD COLUMN fulfillment_center_id INTEGER;
ALTER TABLE orders ADD COLUMN expected_delivery_date DATE;
ALTER TABLE orders ADD COLUMN signature_required BOOLEAN DEFAULT FALSE;
ALTER TABLE orders ADD COLUMN gift_message TEXT;
ALTER TABLE audit_logs ADD COLUMN ip_address VARCHAR(45);
ALTER TABLE audit_logs ADD COLUMN user_agent VARCHAR(255);
ALTER TABLE audit_logs ADD COLUMN session_id VARCHAR(100);
ALTER TABLE audit_logs ADD COLUMN request_id UUID;
ALTER TABLE audit_logs ADD COLUMN error_code VARCHAR(50);
ALTER TABLE audit_logs ADD COLUMN application_version VARCHAR(20);

COMMENT ON TABLE customers IS 'Master customer records';
COMMENT ON COLUMN customers.email IS 'Primary contact email address';
COMMENT ON TABLE products IS 'Inventory items catalog';
COMMENT ON COLUMN products.sku IS 'Stock Keeping Unit identifier';
COMMENT ON TABLE orders IS 'Customer purchase transactions';
COMMENT ON COLUMN orders.total_amount IS 'Final invoice amount including tax';
COMMENT ON TABLE audit_logs IS 'System operation tracking';

INSERT INTO categories (name, description) VALUES ('Electronics', 'Devices and gadgets');
INSERT INTO categories (name, description) VALUES ('Furniture', 'Home and office furniture');
INSERT INTO categories (name, description) VALUES ('Clothing', 'Apparel and accessories');
INSERT INTO categories (name, description) VALUES ('Groceries', 'Food and beverage items');
INSERT INTO categories (name, description) VALUES ('Books', 'Print and digital books');

UPDATE customers SET account_status = 'ACTIVE' WHERE customer_id > 0;
UPDATE products SET is_discontinued = FALSE WHERE stock_quantity > 0;
UPDATE orders SET status = 'PENDING' WHERE status IS NULL;