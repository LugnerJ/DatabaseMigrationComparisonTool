DROP TABLE IF EXISTS order_items;
DROP TABLE IF EXISTS orders;
DROP TABLE IF EXISTS products;
DROP TABLE IF EXISTS customers;
DROP ROLE IF EXISTS app_user;
CREATE ROLE app_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE customers (
    customer_id SERIAL PRIMARY KEY,
    first_name VARCHAR(255) NOT NULL,
    last_name VARCHAR(255) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    account_balance DECIMAL(12, 2) DEFAULT 0.00,
    address_line_1 VARCHAR(255),
    address_line_2 VARCHAR(255),
    city VARCHAR(100),
    zip_code VARCHAR(20),
    country_code CHAR(2),
    last_login TIMESTAMP,
    internal_notes TEXT
);
CREATE TABLE products (
    product_id SERIAL PRIMARY KEY,
    sku VARCHAR(50) UNIQUE NOT NULL,
    product_name VARCHAR(255) NOT NULL,
    unit_price DECIMAL(12, 2) NOT NULL,
    stock_quantity INTEGER DEFAULT 0,
    category VARCHAR(100),
    supplier_name VARCHAR(255),
    is_discontinued BOOLEAN DEFAULT FALSE,
    description TEXT,
    dimensions_mm VARCHAR(50),
    weight_kg DECIMAL(8, 3),
    last_restock_date DATE
);
CREATE TABLE orders (
    order_id SERIAL PRIMARY KEY,
    customer_id INTEGER REFERENCES customers(customer_id),
    order_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    status VARCHAR(50),
    total_amount DECIMAL(12, 2),
    tax_amount DECIMAL(12, 2),
    shipping_fee DECIMAL(12, 2),
    tracking_number VARCHAR(100),
    payment_method VARCHAR(50),
    billing_address_json TEXT,
    shipping_address_json TEXT,
    is_gift BOOLEAN DEFAULT FALSE,
    promotion_code VARCHAR(50)
);
CREATE TABLE order_items (
    order_item_id SERIAL PRIMARY KEY,
    order_id INTEGER REFERENCES orders(order_id),
    product_id INTEGER REFERENCES products(product_id),
    quantity INTEGER NOT NULL,
    unit_price_at_time DECIMAL(12, 2) NOT NULL,
    discount_amount DECIMAL(12, 2) DEFAULT 0.00,
    tax_rate DECIMAL(5, 4),
    item_notes TEXT
);
GRANT SELECT, INSERT, UPDATE ON customers TO app_user;
GRANT SELECT, INSERT, UPDATE ON products TO app_user;
GRANT SELECT, INSERT, UPDATE ON orders TO app_user;
GRANT SELECT, INSERT, UPDATE ON order_items TO app_user;
INSERT INTO customers (first_name, last_name, email, city) VALUES ('John', 'Doe', 'john.doe@example.com', 'New York');
INSERT INTO customers (first_name, last_name, email, city) VALUES ('Jane', 'Smith', 'jane.smith@example.com', 'London');
INSERT INTO products (sku, product_name, unit_price, stock_quantity) VALUES ('SKU-001', 'Widget A', 10.50, 100);
INSERT INTO products (sku, product_name, unit_price, stock_quantity) VALUES ('SKU-002', 'Gadget B', 25.00, 50);
INSERT INTO orders (customer_id, total_amount, status) VALUES (1, 35.50, 'PENDING');
INSERT INTO order_items (order_id, product_id, quantity, unit_price_at_time) VALUES (1, 1, 1, 10.50);
INSERT INTO order_items (order_id, product_id, quantity, unit_price_at_time) VALUES (1, 2, 1, 25.00);
ALTER TABLE customers ADD COLUMN IF NOT EXISTS middle_name VARCHAR(255);
ALTER TABLE customers ADD COLUMN IF NOT EXISTS phone_number VARCHAR(50);
ALTER TABLE products ADD COLUMN IF NOT EXISTS reorder_level INTEGER DEFAULT 10;
ALTER TABLE products ADD COLUMN IF NOT EXISTS manufacturer_id INTEGER;
ALTER TABLE orders ADD COLUMN IF NOT EXISTS processed_by_user_id INTEGER;
ALTER TABLE orders ADD COLUMN IF NOT EXISTS delivery_date TIMESTAMP;
ALTER TABLE orders ADD COLUMN IF NOT EXISTS currency_code CHAR(3) DEFAULT 'USD';
ALTER TABLE order_items ADD COLUMN IF NOT EXISTS shipping_priority INTEGER DEFAULT 1;
ALTER TABLE order_items ADD COLUMN IF NOT EXISTS warehouse_location VARCHAR(50);
ALTER TABLE customers ALTER COLUMN first_name SET DATA TYPE VARCHAR(300);
ALTER TABLE products ALTER COLUMN product_name SET DATA TYPE VARCHAR(500);
ALTER TABLE orders ALTER COLUMN status SET DATA TYPE VARCHAR(100);
INSERT INTO customers (first_name, last_name, email, city) VALUES ('Alice', 'Brown', 'alice.b@example.com', 'Paris');
INSERT INTO customers (first_name, last_name, email, city) VALUES ('Bob', 'White', 'bob.w@example.com', 'Berlin');
INSERT INTO products (sku, product_name, unit_price, stock_quantity) VALUES ('SKU-003', 'Tool C', 5.99, 200);
INSERT INTO products (sku, product_name, unit_price, stock_quantity) VALUES ('SKU-004', 'Part D', 12.00, 75);
INSERT INTO orders (customer_id, total_amount, status) VALUES (2, 12.00, 'COMPLETED');
INSERT INTO order_items (order_id, product_id, quantity, unit_price_at_time) VALUES (2, 4, 1, 12.00);
INSERT INTO customers (first_name, last_name, email, city) VALUES ('Charlie', 'Green', 'c.green@example.com', 'Tokyo');
INSERT INTO products (sku, product_name, unit_price, stock_quantity) VALUES ('SKU-005', 'Accessory E', 45.00, 20);
INSERT INTO orders (customer_id, total_amount, status) VALUES (3, 45.00, 'SHIPPED');
INSERT INTO order_items (order_id, product_id, quantity, unit_price_at_time) VALUES (3, 5, 1, 45.00);
UPDATE customers SET is_active = FALSE WHERE email = 'john.doe@example.com';
UPDATE products SET unit_price = 11.00 WHERE sku = 'SKU-001';
UPDATE orders SET status = 'DELIVERED' WHERE order_id = 2;
INSERT INTO customers (first_name, last_name, email, city) VALUES ('Diana', 'Prince', 'diana@example.com', 'Rome');
INSERT INTO products (sku, product_name, unit_price, stock_quantity) VALUES ('SKU-006', 'Basic Item', 2.00, 1000);
INSERT INTO orders (customer_id, total_amount, status) VALUES (4, 2.00, 'PENDING');
INSERT INTO order_items (order_id, product_id, quantity, unit_price_at_time) VALUES (4, 6, 1, 2.00);
UPDATE customers SET account_balance = 100.00 WHERE customer_id = 1;
UPDATE customers SET account_balance = 50.00 WHERE customer_id = 2;
UPDATE products SET category = 'Electronics' WHERE sku = 'SKU-001';
UPDATE products SET category = 'Office' WHERE sku = 'SKU-002';
UPDATE orders SET payment_method = 'CREDIT_CARD' WHERE order_id = 1;
UPDATE orders SET payment_method = 'PAYPAL' WHERE order_id = 2;