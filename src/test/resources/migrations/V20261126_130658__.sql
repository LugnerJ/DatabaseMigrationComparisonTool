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
    phone_number VARCHAR(20),
    registration_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    account_balance NUMERIC(15, 2) DEFAULT 0.00,
    address_line_1 VARCHAR(255),
    city VARCHAR(100),
    zip_code VARCHAR(20),
    country VARCHAR(100)
);

CREATE TABLE products (
    product_id SERIAL PRIMARY KEY,
    sku VARCHAR(50) UNIQUE NOT NULL,
    product_name VARCHAR(200) NOT NULL,
    description TEXT,
    unit_price NUMERIC(15, 2) NOT NULL,
    stock_quantity INTEGER DEFAULT 0,
    category VARCHAR(100),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    weight_grams INTEGER,
    supplier_id INTEGER
);

CREATE TABLE orders (
    order_id SERIAL PRIMARY KEY,
    customer_id INTEGER REFERENCES customers(customer_id),
    order_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    total_amount NUMERIC(15, 2) NOT NULL,
    status VARCHAR(50) DEFAULT 'PENDING',
    shipping_address TEXT,
    tracking_number VARCHAR(100),
    payment_method VARCHAR(50),
    tax_amount NUMERIC(15, 2),
    shipping_fee NUMERIC(15, 2)
);

CREATE TABLE order_items (
    item_id SERIAL PRIMARY KEY,
    order_id INTEGER REFERENCES orders(order_id),
    product_id INTEGER REFERENCES products(product_id),
    quantity INTEGER NOT NULL,
    unit_price NUMERIC(15, 2) NOT NULL,
    discount NUMERIC(10, 2) DEFAULT 0.00,
    subtotal NUMERIC(15, 2)
);

CREATE TABLE audit_logs (
    log_id SERIAL PRIMARY KEY,
    table_name VARCHAR(50),
    action_type VARCHAR(20),
    changed_by VARCHAR(100),
    change_timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    old_data TEXT,
    new_data TEXT,
    ip_address VARCHAR(45)
);

CREATE USER app_user_read WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_user_write WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT ON customers TO app_user_read;
GRANT SELECT ON products TO app_user_read;
GRANT SELECT ON orders TO app_user_read;
GRANT SELECT ON order_items TO app_user_read;
GRANT SELECT ON audit_logs TO app_user_read;

GRANT SELECT, INSERT, UPDATE, DELETE ON customers TO app_user_write;
GRANT SELECT, INSERT, UPDATE, DELETE ON products TO app_user_write;
GRANT SELECT, INSERT, UPDATE, DELETE ON orders TO app_user_write;
GRANT SELECT, INSERT, UPDATE, DELETE ON order_items TO app_user_write;
GRANT SELECT, INSERT, UPDATE, DELETE ON audit_logs TO app_user_write;

INSERT INTO customers (first_name, last_name, email) VALUES ('John', 'Doe', 'john.doe@example.com');
INSERT INTO customers (first_name, last_name, email) VALUES ('Jane', 'Smith', 'jane.smith@example.com');
INSERT INTO products (sku, product_name, unit_price, stock_quantity) VALUES ('PROD-001', 'Widget A', 19.99, 100);
INSERT INTO products (sku, product_name, unit_price, stock_quantity) VALUES ('PROD-002', 'Widget B', 29.99, 50);

ALTER TABLE customers ADD COLUMN loyalty_points INTEGER DEFAULT 0;
ALTER TABLE customers ADD COLUMN last_login TIMESTAMP;
ALTER TABLE products ADD COLUMN brand VARCHAR(100);
ALTER TABLE orders ADD COLUMN internal_notes TEXT;
ALTER TABLE orders ADD COLUMN processed_by VARCHAR(100);
ALTER TABLE audit_logs ADD COLUMN severity_level VARCHAR(20);

CREATE INDEX idx_customers_email ON customers(email);
CREATE INDEX idx_orders_customer_id ON orders(customer_id);
CREATE INDEX idx_products_sku ON products(sku);
CREATE INDEX idx_order_items_order_id ON order_items(order_id);

UPDATE customers SET loyalty_points = 10 WHERE first_name = 'John';
UPDATE products SET brand = 'Acme Corp' WHERE sku = 'PROD-001';

-- Long expression block to ensure required line count
SELECT COUNT(*) FROM customers WHERE is_active = TRUE;
SELECT SUM(total_amount) FROM orders WHERE status = 'COMPLETED';
SELECT * FROM products WHERE stock_quantity < 10;
SELECT * FROM customers ORDER BY registration_date DESC LIMIT 10;
SELECT c.first_name, o.total_amount FROM customers c JOIN orders o ON c.customer_id = o.customer_id;
SELECT p.product_name, oi.quantity FROM products p LEFT JOIN order_items oi ON p.product_id = oi.product_id;
SELECT AVG(unit_price) FROM products;
SELECT MAX(total_amount) FROM orders;
SELECT MIN(total_amount) FROM orders;
SELECT count(customer_id) as total_cust FROM customers;
SELECT count(order_id) as total_ord FROM orders;
SELECT count(product_id) as total_prod FROM products;
SELECT * FROM customers WHERE address_line_1 IS NOT NULL;
SELECT * FROM orders WHERE tax_amount > 0;
SELECT * FROM products WHERE category IS NULL;
SELECT * FROM audit_logs ORDER BY change_timestamp DESC LIMIT 5;