DROP TABLE IF EXISTS order_items;
DROP TABLE IF EXISTS orders;
DROP TABLE IF EXISTS products;
DROP TABLE IF EXISTS customers;
DROP USER IF EXISTS service_app;
DROP USER IF EXISTS report_user;
CREATE TABLE customers (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    membership_level VARCHAR(50) DEFAULT 'bronze',
    contact_number VARCHAR(20),
    last_login TIMESTAMP,
    internal_notes TEXT
);
CREATE TABLE products (
    id SERIAL PRIMARY KEY,
    sku VARCHAR(100) UNIQUE NOT NULL,
    title VARCHAR(500) NOT NULL,
    price NUMERIC(12, 2) NOT NULL,
    stock_count INTEGER DEFAULT 0,
    category_id INTEGER,
    supplier_id INTEGER,
    description TEXT,
    is_available BOOLEAN DEFAULT TRUE,
    added_date DATE DEFAULT CURRENT_DATE
);
CREATE TABLE orders (
    id SERIAL PRIMARY KEY,
    customer_id INTEGER NOT NULL REFERENCES customers(id),
    order_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    total_amount NUMERIC(12, 2) DEFAULT 0.00,
    status VARCHAR(50) DEFAULT 'pending',
    shipping_address TEXT,
    tracking_number VARCHAR(100),
    is_gift BOOLEAN DEFAULT FALSE,
    payment_method VARCHAR(50)
);
CREATE TABLE order_items (
    id SERIAL PRIMARY KEY,
    order_id INTEGER NOT NULL REFERENCES orders(id),
    product_id INTEGER NOT NULL REFERENCES products(id),
    quantity INTEGER NOT NULL DEFAULT 1,
    unit_price NUMERIC(12, 2) NOT NULL,
    discount_amount NUMERIC(12, 2) DEFAULT 0.00,
    line_total NUMERIC(12, 2)
);
CREATE USER service_app WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER report_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE ON customers TO service_app;
GRANT SELECT, INSERT, UPDATE ON products TO service_app;
GRANT SELECT, INSERT, UPDATE ON orders TO service_app;
GRANT SELECT, INSERT, UPDATE ON order_items TO service_app;
GRANT SELECT ON customers TO report_user;
GRANT SELECT ON products TO report_user;
GRANT SELECT ON orders TO report_user;
GRANT SELECT ON order_items TO report_user;
ALTER TABLE customers ADD COLUMN IF NOT EXISTS loyalty_points INTEGER DEFAULT 0;
ALTER TABLE customers ADD COLUMN IF NOT EXISTS preferred_language VARCHAR(10) DEFAULT 'en';
ALTER TABLE customers ADD COLUMN IF NOT EXISTS tax_id VARCHAR(50);
ALTER TABLE customers ADD COLUMN IF NOT EXISTS referral_code VARCHAR(20);
ALTER TABLE products ADD COLUMN IF NOT EXISTS weight_kg NUMERIC(8, 2);
ALTER TABLE products ADD COLUMN IF NOT EXISTS dimensions TEXT;
ALTER TABLE products ADD COLUMN IF NOT EXISTS manufacturer VARCHAR(255);
ALTER TABLE orders ADD COLUMN IF NOT EXISTS currency VARCHAR(3) DEFAULT 'USD';
ALTER TABLE orders ADD COLUMN IF NOT EXISTS estimated_delivery DATE;
ALTER TABLE order_items ADD COLUMN IF NOT EXISTS tax_rate NUMERIC(5, 4) DEFAULT 0.0000;
INSERT INTO customers (name, email, membership_level) VALUES ('John Doe', 'john.doe@example.com', 'gold');
INSERT INTO customers (name, email, membership_level) VALUES ('Jane Smith', 'jane.smith@example.com', 'silver');
INSERT INTO products (sku, title, price, stock_count) VALUES ('PROD-001', 'Wireless Mouse', 25.99, 100);
INSERT INTO products (sku, title, price, stock_count) VALUES ('PROD-002', 'Mechanical Keyboard', 89.99, 50);
INSERT INTO orders (customer_id, total_amount, status) VALUES (1, 115.98, 'completed');
INSERT INTO order_items (order_id, product_id, quantity, unit_price) VALUES (1, 1, 2, 25.99);
INSERT INTO order_items (order_id, product_id, quantity, unit_price) VALUES (1, 2, 1, 64.00);
ALTER TABLE customers ALTER COLUMN loyalty_points SET DEFAULT 10;
ALTER TABLE products ALTER COLUMN price SET DEFAULT 0.00;
ALTER TABLE orders ALTER COLUMN status SET DEFAULT 'new';
ALTER TABLE order_items ALTER COLUMN quantity SET DEFAULT 1;
INSERT INTO customers (name, email) VALUES ('Alice Johnson', 'alice@test.com');
INSERT INTO customers (name, email) VALUES ('Bob Brown', 'bob@test.com');
INSERT INTO customers (name, email) VALUES ('Charlie Davis', 'charlie@test.com');
INSERT INTO customers (name, email) VALUES ('Eve White', 'eve@test.com');
INSERT INTO products (sku, title, price) VALUES ('X-100', 'USB Cable', 5.50);
INSERT INTO products (sku, title, price) VALUES ('X-101', 'HDMI Adapter', 12.00);
INSERT INTO products (sku, title, price) VALUES ('X-102', 'Webcam', 45.00);
INSERT INTO products (sku, title, price) VALUES ('X-103', 'Headphones', 30.00);
INSERT INTO orders (customer_id, status) VALUES (2, 'shipped');
INSERT INTO orders (customer_id, status) VALUES (3, 'pending');
INSERT INTO orders (customer_id, status) VALUES (4, 'processing');
INSERT INTO order_items (order_id, product_id, quantity, unit_price) VALUES (2, 3, 1, 5.50);
INSERT INTO order_items (order_id, product_id, quantity, unit_price) VALUES (3, 4, 2, 12.00);
INSERT INTO order_items (order_id, product_id, quantity, unit_price) VALUES (4, 5, 1, 45.00);
COMMIT;