DROP TABLE IF EXISTS audit_logs;
DROP TABLE IF EXISTS order_items;
DROP TABLE IF EXISTS orders;
DROP TABLE IF EXISTS products;
DROP TABLE IF EXISTS categories;
DROP TABLE IF EXISTS profiles;
DROP TABLE IF EXISTS customers;
DROP USER IF EXISTS service_user;

CREATE TABLE customers (
    id SERIAL PRIMARY KEY,
    username VARCHAR(255) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    rating INTEGER DEFAULT 0,
    internal_code VARCHAR(50)
);

CREATE TABLE profiles (
    id SERIAL PRIMARY KEY,
    customer_id INTEGER REFERENCES customers(id),
    bio TEXT,
    preferences TEXT,
    theme_setting VARCHAR(20) DEFAULT 'light',
    last_login TIMESTAMP
);

CREATE TABLE categories (
    id SERIAL PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    description TEXT,
    parent_id INTEGER
);

CREATE TABLE products (
    id SERIAL PRIMARY KEY,
    category_id INTEGER REFERENCES categories(id),
    sku VARCHAR(100) UNIQUE NOT NULL,
    product_name VARCHAR(255) NOT NULL,
    price NUMERIC(12, 2) NOT NULL,
    stock_quantity INTEGER DEFAULT 0,
    active BOOLEAN DEFAULT TRUE,
    added_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE orders (
    id SERIAL PRIMARY KEY,
    customer_id INTEGER REFERENCES customers(id),
    order_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    total_amount NUMERIC(15, 2) DEFAULT 0.00,
    status VARCHAR(50) DEFAULT 'pending',
    shipping_address TEXT,
    billing_address TEXT
);

CREATE TABLE order_items (
    id SERIAL PRIMARY KEY,
    order_id INTEGER REFERENCES orders(id),
    product_id INTEGER REFERENCES products(id),
    quantity INTEGER NOT NULL,
    unit_price NUMERIC(12, 2) NOT NULL,
    line_total NUMERIC(15, 2)
);

CREATE TABLE audit_logs (
    id SERIAL PRIMARY KEY,
    event_type VARCHAR(100),
    entity_table VARCHAR(100),
    entity_id INTEGER,
    performed_by VARCHAR(100),
    timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    payload TEXT
);

CREATE USER service_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON customers TO service_user;
GRANT SELECT, INSERT, UPDATE ON profiles TO service_user;
GRANT SELECT ON categories TO service_user;
GRANT SELECT, INSERT, UPDATE ON products TO service_user;
GRANT SELECT, INSERT, UPDATE ON orders TO service_user;
GRANT SELECT, INSERT, UPDATE ON order_items TO service_user;
GRANT INSERT ON audit_logs TO service_user;

CREATE INDEX idx_customers_email ON customers(email);
CREATE INDEX idx_products_sku ON products(sku);
CREATE INDEX idx_orders_customer ON orders(customer_id);
CREATE INDEX idx_order_items_order ON order_items(order_id);
CREATE INDEX idx_audit_logs_timestamp ON audit_logs(timestamp);

ALTER TABLE customers ADD COLUMN last_updated TIMESTAMP;
ALTER TABLE products ADD COLUMN weight_grams INTEGER;
ALTER TABLE orders ADD COLUMN currency VARCHAR(3) DEFAULT 'USD';
ALTER TABLE profiles ADD COLUMN avatar_url TEXT;
ALTER TABLE categories ADD COLUMN slug VARCHAR(100);

INSERT INTO categories (name, description, slug) VALUES ('Electronics', 'Devices and gadgets', 'electronics');
INSERT INTO categories (name, description, slug) VALUES ('Books', 'Paperback and hardcover', 'books');
INSERT INTO categories (name, description, slug) VALUES ('Home', 'Furniture and decor', 'home');
INSERT INTO categories (name, description, slug) VALUES ('Toys', 'Games and play', 'toys');
INSERT INTO categories (name, description, slug) VALUES ('Clothing', 'Apparel and accessories', 'clothing');

INSERT INTO products (category_id, sku, product_name, price, stock_quantity, weight_grams) VALUES (1, 'ELEC-001', 'Smartphone', 699.99, 50, 200);
INSERT INTO products (category_id, sku, product_name, price, stock_quantity, weight_grams) VALUES (1, 'ELEC-002', 'Laptop', 1299.99, 20, 1500);
INSERT INTO products (category_id, sku, product_name, price, stock_quantity, weight_grams) VALUES (2, 'BOOK-001', 'Database Design', 45.00, 100, 500);
INSERT INTO products (category_id, sku, product_name, price, stock_quantity, weight_grams) VALUES (3, 'HOME-001', 'Desk Lamp', 25.50, 200, 800);
INSERT INTO products (category_id, sku, product_name, price, stock_quantity, weight_grams) VALUES (4, 'TOY-001', 'Building Blocks', 30.00, 75, 1200);

INSERT INTO customers (username, email, internal_code) VALUES ('john_doe', 'john@example.com', 'CUST-001');
INSERT INTO customers (username, email, internal_code) VALUES ('jane_smith', 'jane@example.com', 'CUST-002');
INSERT INTO customers (username, email, internal_code) VALUES ('alice_w', 'alice@example.com', 'CUST-003');
INSERT INTO customers (username, email, internal_code) VALUES ('bob_t', 'bob@example.com', 'CUST-004');
INSERT INTO customers (username, email, internal_code) VALUES ('charlie_r', 'charlie@example.com', 'CUST-005');

INSERT INTO orders (customer_id, total_amount, status, shipping_address) VALUES (1, 744.99, 'shipped', '123 Maple St');
INSERT INTO orders (customer_id, total_amount, status, shipping_address) VALUES (2, 1299.99, 'pending', '456 Oak Ave');
INSERT INTO orders (customer_id, total_amount, status, shipping_address) VALUES (3, 55.50, 'processing', '789 Pine Rd');
INSERT INTO orders (customer_id, total_amount, status, shipping_address) VALUES (4, 30.00, 'delivered', '321 Birch Ln');
INSERT INTO orders (customer_id, total_amount, status, shipping_address) VALUES (5, 45.00, 'cancelled', '654 Elm St');

INSERT INTO order_items (order_id, product_id, quantity, unit_price, line_total) VALUES (1, 1, 1, 699.99, 699.99);
INSERT INTO order_items (order_id, product_id, quantity, unit_price, line_total) VALUES (1, 3, 1, 45.00, 45.00);
INSERT INTO order_items (order_id, product_id, quantity, unit_price, line_total) VALUES (2, 2, 1, 1299.99, 1299.99);
INSERT INTO order_items (order_id, product_id, quantity, unit_price, line_total) VALUES (3, 4, 1, 25.50, 25.50);
INSERT INTO order_items (order_id, product_id, quantity, unit_price, line_total) VALUES (4, 5, 1, 30.00, 30.00);

UPDATE products SET stock_quantity = stock_quantity - 1 WHERE id = 1;
UPDATE products SET stock_quantity = stock_quantity - 1 WHERE id = 3;
UPDATE products SET stock_quantity = stock_quantity - 1 WHERE id = 2;
UPDATE products SET stock_quantity = stock_quantity - 1 WHERE id = 4;
UPDATE products SET stock_quantity = stock_quantity - 1 WHERE id = 5;

INSERT INTO audit_logs (event_type, entity_table, entity_id, performed_by, payload) VALUES ('CREATE', 'customers', 1, 'admin', 'User john_doe registered');
INSERT INTO audit_logs (event_type, entity_table, entity_id, performed_by, payload) VALUES ('CREATE', 'orders', 1, 'system', 'Order 1 placed by john_doe');
INSERT INTO audit_logs (event_type, entity_table, entity_id, performed_by, payload) VALUES ('UPDATE', 'products', 1, 'system', 'Stock reduced for Smartphone');
INSERT INTO audit_logs (event_type, entity_table, entity_id, performed_by, payload) VALUES ('UPDATE', 'orders', 1, 'admin', 'Order status changed to shipped');
INSERT INTO audit_logs (event_type, entity_table, entity_id, performed_by, payload) VALUES ('CREATE', 'categories', 1, 'admin', 'Category Electronics added');