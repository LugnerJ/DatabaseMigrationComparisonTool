DROP TABLE IF EXISTS order_items;
DROP TABLE IF EXISTS orders;
DROP TABLE IF EXISTS customers;
DROP TABLE IF EXISTS products;
DROP TABLE IF EXISTS categories;
DROP USER IF EXISTS service_user_app;
CREATE USER service_user_app WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE categories (
    category_id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    description TEXT,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE
);
CREATE TABLE products (
    product_id SERIAL PRIMARY KEY,
    category_id INTEGER REFERENCES categories(category_id),
    sku VARCHAR(100) UNIQUE NOT NULL,
    name VARCHAR(255) NOT NULL,
    base_price NUMERIC(12, 2) NOT NULL,
    stock_quantity INTEGER NOT NULL DEFAULT 0,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE customers (
    customer_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    phone_number VARCHAR(20),
    registration_date DATE DEFAULT CURRENT_DATE
);
CREATE TABLE orders (
    order_id SERIAL PRIMARY KEY,
    customer_id INTEGER REFERENCES customers(customer_id),
    order_date TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    status VARCHAR(50) DEFAULT 'pending',
    total_amount NUMERIC(15, 2) DEFAULT 0.00
);
CREATE TABLE order_items (
    item_id SERIAL PRIMARY KEY,
    order_id INTEGER REFERENCES orders(order_id),
    product_id INTEGER REFERENCES products(product_id),
    quantity INTEGER NOT NULL,
    price_at_purchase NUMERIC(12, 2) NOT NULL
);
GRANT SELECT, INSERT, UPDATE ON categories TO service_user_app;
GRANT SELECT, INSERT, UPDATE ON products TO service_user_app;
GRANT SELECT, INSERT, UPDATE ON customers TO service_user_app;
GRANT SELECT, INSERT, UPDATE ON orders TO service_user_app;
GRANT SELECT, INSERT, UPDATE ON order_items TO service_user_app;
INSERT INTO categories (name, description) VALUES ('Electronics', 'Devices and gadgets');
INSERT INTO categories (name, description) VALUES ('Books', 'Physical and digital literature');
INSERT INTO products (category_id, sku, name, base_price, stock_quantity) VALUES (1, 'ELEC-001', 'Laptop', 1200.00, 50);
INSERT INTO products (category_id, sku, name, base_price, stock_quantity) VALUES (1, 'ELEC-002', 'Smartphone', 800.00, 100);
INSERT INTO products (category_id, sku, name, base_price, stock_quantity) VALUES (2, 'BOOK-001', 'PostgreSQL Handbook', 45.00, 200);
INSERT INTO customers (first_name, last_name, email) VALUES ('John', 'Doe', 'john.doe@example.com');
INSERT INTO customers (first_name, last_name, email) VALUES ('Jane', 'Smith', 'jane.smith@example.com');
INSERT INTO orders (customer_id, status, total_amount) VALUES (1, 'completed', 1245.00);
INSERT INTO order_items (order_id, product_id, quantity, price_at_purchase) VALUES (1, 1, 1, 1200.00);
INSERT INTO order_items (order_id, product_id, quantity, price_at_purchase) VALUES (1, 3, 1, 45.00);
ALTER TABLE customers ADD COLUMN address_line1 VARCHAR(255);
ALTER TABLE customers ADD COLUMN city VARCHAR(100);
ALTER TABLE customers ADD COLUMN zip_code VARCHAR(20);
ALTER TABLE products ADD COLUMN weight_kg NUMERIC(8, 2);
ALTER TABLE products ADD COLUMN supplier_id INTEGER;
ALTER TABLE orders ADD COLUMN shipping_address TEXT;
ALTER TABLE orders ADD COLUMN tracking_number VARCHAR(100);
INSERT INTO categories (name, description) VALUES ('Home', 'Furniture and decor');
INSERT INTO categories (name, description) VALUES ('Sports', 'Equipment and apparel');
INSERT INTO products (category_id, sku, name, base_price, stock_quantity) VALUES (3, 'HOME-001', 'Desk Lamp', 25.00, 300);
INSERT INTO products (category_id, sku, name, base_price, stock_quantity) VALUES (4, 'SPRT-001', 'Yoga Mat', 30.00, 150);
INSERT INTO customers (first_name, last_name, email) VALUES ('Alice', 'Johnson', 'alice.j@example.com');
INSERT INTO customers (first_name, last_name, email) VALUES ('Bob', 'Williams', 'bob.w@example.com');
INSERT INTO orders (customer_id, status, total_amount) VALUES (2, 'processing', 830.00);
INSERT INTO order_items (order_id, product_id, quantity, price_at_purchase) VALUES (2, 2, 1, 800.00);
INSERT INTO order_items (order_id, product_id, quantity, price_at_purchase) VALUES (2, 4, 1, 30.00);
UPDATE products SET stock_quantity = stock_quantity - 1 WHERE product_id = 1;
UPDATE products SET stock_quantity = stock_quantity - 1 WHERE product_id = 3;
UPDATE products SET stock_quantity = stock_quantity - 1 WHERE product_id = 2;
UPDATE products SET stock_quantity = stock_quantity - 1 WHERE product_id = 4;
ALTER TABLE categories ALTER COLUMN name SET NOT NULL;
ALTER TABLE orders ALTER COLUMN status SET DEFAULT 'pending';
ALTER TABLE products ALTER COLUMN base_price SET DEFAULT 0.00;
ALTER TABLE order_items ALTER COLUMN quantity SET DEFAULT 1;
INSERT INTO categories (name, description) VALUES ('Gardening', 'Tools and seeds');
INSERT INTO products (category_id, sku, name, base_price, stock_quantity) VALUES (5, 'GARD-001', 'Garden Hose', 55.00, 40);
INSERT INTO products (category_id, sku, name, base_price, stock_quantity) VALUES (5, 'GARD-002', 'Shovel', 20.00, 80);
INSERT INTO customers (first_name, last_name, email) VALUES ('Charlie', 'Brown', 'c.brown@example.com');
INSERT INTO orders (customer_id, status, total_amount) VALUES (3, 'pending', 55.00);
INSERT INTO order_items (order_id, product_id, quantity, price_at_purchase) VALUES (3, 5, 1, 55.00);
UPDATE products SET stock_quantity = stock_quantity - 1 WHERE product_id = 5;
COMMIT;