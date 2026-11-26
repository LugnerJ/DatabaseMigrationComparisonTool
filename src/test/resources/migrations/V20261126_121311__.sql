DROP TABLE IF EXISTS audit_logs;
DROP TABLE IF EXISTS order_items;
DROP TABLE IF EXISTS orders;
DROP TABLE IF EXISTS products;
DROP TABLE IF EXISTS customers;
DROP TABLE IF EXISTS categories;
DROP ROLE IF EXISTS app_user;
CREATE ROLE app_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE categories (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    slug VARCHAR(255) UNIQUE NOT NULL,
    active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE customers (
    id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    phone VARCHAR(50),
    registration_date DATE DEFAULT CURRENT_DATE,
    loyalty_points INTEGER DEFAULT 0
);
CREATE TABLE products (
    id SERIAL PRIMARY KEY,
    category_id INTEGER REFERENCES categories(id),
    sku VARCHAR(100) UNIQUE NOT NULL,
    title VARCHAR(500) NOT NULL,
    price NUMERIC(12, 2) NOT NULL,
    stock_quantity INTEGER DEFAULT 0,
    is_discontinued BOOLEAN DEFAULT FALSE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE orders (
    id SERIAL PRIMARY KEY,
    customer_id INTEGER REFERENCES customers(id),
    order_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    total_amount NUMERIC(12, 2) NOT NULL,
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
    discount_amount NUMERIC(12, 2) DEFAULT 0.00
);
CREATE TABLE audit_logs (
    id SERIAL PRIMARY KEY,
    event_type VARCHAR(100) NOT NULL,
    table_name VARCHAR(100) NOT NULL,
    record_id INTEGER,
    performed_by VARCHAR(100),
    event_timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    details TEXT
);
GRANT SELECT, INSERT, UPDATE ON categories TO app_user;
GRANT SELECT, INSERT, UPDATE ON customers TO app_user;
GRANT SELECT, INSERT, UPDATE ON products TO app_user;
GRANT SELECT, INSERT, UPDATE ON orders TO app_user;
GRANT SELECT, INSERT, UPDATE ON order_items TO app_user;
GRANT SELECT, INSERT ON audit_logs TO app_user;
INSERT INTO categories (name, slug) VALUES ('Electronics', 'electronics');
INSERT INTO categories (name, slug) VALUES ('Books', 'books');
INSERT INTO categories (name, slug) VALUES ('Home', 'home');
INSERT INTO products (category_id, sku, title, price, stock_quantity) VALUES (1, 'ELEC-001', 'Smartphone', 699.99, 50);
INSERT INTO products (category_id, sku, title, price, stock_quantity) VALUES (1, 'ELEC-002', 'Laptop', 1299.99, 20);
INSERT INTO products (category_id, sku, title, price, stock_quantity) VALUES (2, 'BOOK-001', 'PostgreSQL Guide', 45.00, 100);
INSERT INTO customers (first_name, last_name, email, loyalty_points) VALUES ('John', 'Doe', 'john.doe@example.com', 150);
INSERT INTO customers (first_name, last_name, email, loyalty_points) VALUES ('Jane', 'Smith', 'jane.smith@example.com', 200);
INSERT INTO orders (customer_id, total_amount, status) VALUES (1, 744.99, 'completed');
INSERT INTO order_items (order_id, product_id, quantity, unit_price) VALUES (1, 1, 1, 699.99);
INSERT INTO order_items (order_id, product_id, quantity, unit_price) VALUES (1, 3, 1, 45.00);
INSERT INTO audit_logs (event_type, table_name, record_id, performed_by, details) VALUES ('INSERT', 'customers', 1, 'admin', 'Created new customer John Doe');
INSERT INTO audit_logs (event_type, table_name, record_id, performed_by, details) VALUES ('INSERT', 'orders', 1, 'system', 'Processed new order 1');
ALTER TABLE customers ADD COLUMN last_login TIMESTAMP;
ALTER TABLE customers ADD COLUMN newsletter_subscribed BOOLEAN DEFAULT FALSE;
ALTER TABLE products ADD COLUMN weight_kg NUMERIC(8, 2);
ALTER TABLE orders ADD COLUMN internal_notes TEXT;
ALTER TABLE order_items ADD COLUMN tax_rate NUMERIC(5, 2) DEFAULT 0.05;
UPDATE products SET stock_quantity = stock_quantity - 1 WHERE sku = 'ELEC-001';
UPDATE customers SET loyalty_points = loyalty_points + 10 WHERE email = 'john.doe@example.com';
DELETE FROM audit_logs WHERE event_timestamp < CURRENT_DATE - INTERVAL '30 days';
CREATE INDEX idx_products_category ON products(category_id);
CREATE INDEX idx_orders_customer ON orders(customer_id);
CREATE INDEX idx_order_items_order ON order_items(order_id);
CREATE INDEX idx_customers_email ON customers(email);
CREATE INDEX idx_categories_slug ON categories(slug);
ANALYZE categories;
ANALYZE customers;
ANALYZE products;
ANALYZE orders;
ANALYZE order_items;
ANALYZE audit_logs;