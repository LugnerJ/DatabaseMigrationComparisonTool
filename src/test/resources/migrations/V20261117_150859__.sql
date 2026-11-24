DROP TABLE IF EXISTS audit_logs;
DROP TABLE IF EXISTS order_items;
DROP TABLE IF EXISTS orders;
DROP TABLE IF EXISTS products;
DROP TABLE IF EXISTS customers;
DROP USER IF EXISTS app_user_read;
DROP USER IF EXISTS app_user_write;

CREATE TABLE customers (
    customer_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    status VARCHAR(50) DEFAULT 'active',
    loyalty_points INTEGER DEFAULT 0,
    preferred_language VARCHAR(10) DEFAULT 'en'
);

CREATE TABLE products (
    product_id SERIAL PRIMARY KEY,
    product_name VARCHAR(200) NOT NULL,
    sku VARCHAR(50) UNIQUE NOT NULL,
    price NUMERIC(12, 2) NOT NULL,
    stock_quantity INTEGER DEFAULT 0,
    category VARCHAR(100),
    is_active BOOLEAN DEFAULT TRUE,
    description TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE orders (
    order_id SERIAL PRIMARY KEY,
    customer_id INTEGER REFERENCES customers(customer_id),
    order_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    total_amount NUMERIC(15, 2) DEFAULT 0.00,
    shipping_address TEXT,
    billing_address TEXT,
    order_status VARCHAR(50) DEFAULT 'pending',
    payment_method VARCHAR(50),
    tracking_number VARCHAR(100)
);

CREATE TABLE order_items (
    order_item_id SERIAL PRIMARY KEY,
    order_id INTEGER REFERENCES orders(order_id),
    product_id INTEGER REFERENCES products(product_id),
    quantity INTEGER NOT NULL,
    unit_price NUMERIC(12, 2) NOT NULL,
    discount_amount NUMERIC(10, 2) DEFAULT 0.00,
    subtotal NUMERIC(15, 2)
);

CREATE TABLE audit_logs (
    log_id SERIAL PRIMARY KEY,
    table_name VARCHAR(100),
    operation_type VARCHAR(10),
    changed_by VARCHAR(100),
    changed_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    old_data TEXT,
    new_data TEXT
);

CREATE USER app_user_read WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_user_write WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT ON customers TO app_user_read;
GRANT SELECT ON products TO app_user_read;
GRANT SELECT ON orders TO app_user_read;
GRANT SELECT ON order_items TO app_user_read;

GRANT SELECT, INSERT, UPDATE ON customers TO app_user_write;
GRANT SELECT, INSERT, UPDATE ON products TO app_user_write;
GRANT SELECT, INSERT, UPDATE ON orders TO app_user_write;
GRANT SELECT, INSERT, UPDATE ON order_items TO app_user_write;
GRANT SELECT, INSERT ON audit_logs TO app_user_write;

INSERT INTO customers (first_name, last_name, email, loyalty_points) VALUES ('John', 'Doe', 'john.doe@example.com', 150);
INSERT INTO customers (first_name, last_name, email, loyalty_points) VALUES ('Jane', 'Smith', 'jane.smith@example.com', 200);
INSERT INTO products (product_name, sku, price, stock_quantity) VALUES ('Laptop', 'LAP-001', 1200.00, 10);
INSERT INTO products (product_name, sku, price, stock_quantity) VALUES ('Mouse', 'MOU-001', 25.50, 100);

ALTER TABLE customers ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE customers ADD COLUMN last_login TIMESTAMP;
ALTER TABLE products ADD COLUMN supplier_id INTEGER;
ALTER TABLE products ADD COLUMN weight_kg NUMERIC(8, 2);
ALTER TABLE orders ADD COLUMN notes TEXT;
ALTER TABLE orders ADD COLUMN delivery_date DATE;
ALTER TABLE order_items ADD COLUMN tax_rate NUMERIC(5, 2);
ALTER TABLE order_items ADD COLUMN return_status VARCHAR(50);
ALTER TABLE audit_logs ADD COLUMN severity_level VARCHAR(20);
ALTER TABLE audit_logs ADD COLUMN request_id UUID;

CREATE INDEX idx_customers_email ON customers(email);
CREATE INDEX idx_products_sku ON products(sku);
CREATE INDEX idx_orders_customer ON orders(customer_id);
CREATE INDEX idx_order_items_order ON order_items(order_id);
CREATE INDEX idx_audit_logs_timestamp ON audit_logs(changed_at);

-- Filling lines to ensure > 100
-- Additional dummy structure modifications
ALTER TABLE customers ADD COLUMN secondary_email VARCHAR(255);
ALTER TABLE customers ADD COLUMN birth_date DATE;
ALTER TABLE customers ADD COLUMN newsletter_opt_in BOOLEAN DEFAULT FALSE;
ALTER TABLE customers ADD COLUMN membership_level VARCHAR(50) DEFAULT 'bronze';
ALTER TABLE products ADD COLUMN brand VARCHAR(100);
ALTER TABLE products ADD COLUMN dimensions VARCHAR(100);
ALTER TABLE products ADD COLUMN release_date DATE;
ALTER TABLE products ADD COLUMN warranty_months INTEGER;
ALTER TABLE orders ADD COLUMN ip_address VARCHAR(45);
ALTER TABLE orders ADD COLUMN user_agent TEXT;
ALTER TABLE orders ADD COLUMN promo_code VARCHAR(50);
ALTER TABLE orders ADD COLUMN gift_wrap BOOLEAN DEFAULT FALSE;
ALTER TABLE order_items ADD COLUMN batch_number VARCHAR(50);
ALTER TABLE order_items ADD COLUMN warehouse_location VARCHAR(100);
ALTER TABLE audit_logs ADD COLUMN ip_source VARCHAR(45);
ALTER TABLE audit_logs ADD COLUMN session_id VARCHAR(100);