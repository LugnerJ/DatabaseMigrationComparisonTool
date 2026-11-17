DROP TABLE IF EXISTS order_items;
DROP TABLE IF EXISTS orders;
DROP TABLE IF EXISTS products;
DROP TABLE IF EXISTS customers;
DROP USER IF EXISTS app_user;
CREATE USER app_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE customers (
    id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    phone_number VARCHAR(20),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    loyalty_points INTEGER DEFAULT 0,
    preferred_language VARCHAR(10) DEFAULT 'en'
);
CREATE TABLE products (
    id SERIAL PRIMARY KEY,
    product_code VARCHAR(50) UNIQUE NOT NULL,
    product_name VARCHAR(255) NOT NULL,
    description TEXT,
    price NUMERIC(12, 2) NOT NULL,
    stock_quantity INTEGER DEFAULT 0,
    is_discontinued BOOLEAN DEFAULT FALSE,
    category_id INTEGER,
    tax_rate NUMERIC(5, 4) DEFAULT 0.0500,
    supplier_id INTEGER,
    weight_kg NUMERIC(8, 3),
    min_stock_level INTEGER DEFAULT 10
);
CREATE TABLE orders (
    id SERIAL PRIMARY KEY,
    customer_id INTEGER REFERENCES customers(id),
    order_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    status VARCHAR(50) NOT NULL,
    total_amount NUMERIC(15, 2) DEFAULT 0.00,
    shipping_address_line1 VARCHAR(255),
    shipping_address_line2 VARCHAR(255),
    shipping_city VARCHAR(100),
    shipping_zip_code VARCHAR(20),
    tracking_number VARCHAR(100),
    is_paid BOOLEAN DEFAULT FALSE,
    payment_method VARCHAR(50),
    notes TEXT
);
CREATE TABLE order_items (
    id SERIAL PRIMARY KEY,
    order_id INTEGER REFERENCES orders(id),
    product_id INTEGER REFERENCES products(id),
    quantity INTEGER NOT NULL,
    unit_price NUMERIC(12, 2) NOT NULL,
    discount_amount NUMERIC(10, 2) DEFAULT 0.00,
    line_total NUMERIC(12, 2) NOT NULL,
    tax_amount NUMERIC(10, 2) DEFAULT 0.00,
    item_status VARCHAR(50)
);
GRANT SELECT, INSERT, UPDATE, DELETE ON customers TO app_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON products TO app_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON orders TO app_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON order_items TO app_user;
ALTER TABLE customers ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE customers ADD COLUMN date_of_birth DATE;
ALTER TABLE customers ADD COLUMN referral_code VARCHAR(50);
ALTER TABLE customers ADD COLUMN internal_notes TEXT;
ALTER TABLE products ADD COLUMN brand_name VARCHAR(100);
ALTER TABLE products ADD COLUMN dimension_x NUMERIC(8, 2);
ALTER TABLE products ADD COLUMN dimension_y NUMERIC(8, 2);
ALTER TABLE products ADD COLUMN dimension_z NUMERIC(8, 2);
ALTER TABLE products ADD COLUMN manufacturer_url VARCHAR(500);
ALTER TABLE orders ADD COLUMN estimated_delivery_date DATE;
ALTER TABLE orders ADD COLUMN actual_delivery_date DATE;
ALTER TABLE orders ADD COLUMN courier_name VARCHAR(100);
ALTER TABLE orders ADD COLUMN customer_ip_address VARCHAR(45);
ALTER TABLE order_items ADD COLUMN return_reason TEXT;
ALTER TABLE order_items ADD COLUMN is_returned BOOLEAN DEFAULT FALSE;
ALTER TABLE order_items ADD COLUMN returned_at TIMESTAMP;
INSERT INTO customers (first_name, last_name, email) VALUES ('John', 'Doe', 'john.doe@example.com');
INSERT INTO customers (first_name, last_name, email) VALUES ('Jane', 'Smith', 'jane.smith@example.com');
INSERT INTO products (product_code, product_name, price) VALUES ('P001', 'Generic Widget', 19.99);
INSERT INTO products (product_code, product_name, price) VALUES ('P002', 'Pro Widget', 49.99);
INSERT INTO orders (customer_id, status, total_amount) VALUES (1, 'PENDING', 19.99);
INSERT INTO order_items (order_id, product_id, quantity, unit_price, line_total) VALUES (1, 1, 1, 19.99, 19.99);
UPDATE customers SET loyalty_points = 100 WHERE id = 1;
UPDATE products SET stock_quantity = 500 WHERE product_code = 'P001';
UPDATE orders SET status = 'SHIPPED' WHERE id = 1;
UPDATE order_items SET item_status = 'DELIVERED' WHERE order_id = 1;
DELETE FROM order_items WHERE id = 1;
DELETE FROM orders WHERE id = 1;
DELETE FROM products WHERE product_code = 'P002';
DELETE FROM customers WHERE id = 2;