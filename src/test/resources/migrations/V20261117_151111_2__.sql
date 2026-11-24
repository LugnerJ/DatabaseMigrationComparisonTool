DROP TABLE IF EXISTS audit_logs;
DROP TABLE IF EXISTS order_items;
DROP TABLE IF EXISTS orders;
DROP TABLE IF EXISTS products;
DROP TABLE IF EXISTS customers;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS app_user;
DROP ROLE IF EXISTS analyst_user;
CREATE ROLE app_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE analyst_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    description TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE
);
CREATE TABLE customers (
    id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    phone VARCHAR(20),
    registration_date DATE DEFAULT CURRENT_DATE,
    loyalty_points INT DEFAULT 0
);
CREATE TABLE products (
    id SERIAL PRIMARY KEY,
    sku VARCHAR(50) UNIQUE NOT NULL,
    name VARCHAR(255) NOT NULL,
    price DECIMAL(12, 2) NOT NULL,
    stock_quantity INT DEFAULT 0,
    category_id INT REFERENCES departments(id),
    last_updated TIMESTAMP
);
CREATE TABLE orders (
    id SERIAL PRIMARY KEY,
    customer_id INT REFERENCES customers(id),
    order_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    status VARCHAR(50) DEFAULT 'pending',
    total_amount DECIMAL(12, 2) DEFAULT 0.00,
    shipping_address TEXT
);
CREATE TABLE order_items (
    id SERIAL PRIMARY KEY,
    order_id INT REFERENCES orders(id),
    product_id INT REFERENCES products(id),
    quantity INT NOT NULL,
    unit_price DECIMAL(12, 2) NOT NULL
);
CREATE TABLE audit_logs (
    id SERIAL PRIMARY KEY,
    log_time TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    event_type VARCHAR(50),
    entity_name VARCHAR(100),
    entity_id INT,
    description TEXT
);
INSERT INTO departments (name, description) VALUES ('Electronics', 'All electronic devices'), ('Books', 'Hardcover and softcover books'), ('Clothing', 'Apparel and accessories'), ('Home', 'Furniture and home decor'), ('Sports', 'Sports equipment'), ('Toys', 'Games and toys'), ('Health', 'Health and beauty products'), ('Automotive', 'Car parts and accessories'), ('Garden', 'Plants and outdoor tools'), ('Music', 'Instruments and audio equipment');
INSERT INTO customers (first_name, last_name, email, phone) VALUES ('John', 'Doe', 'john.doe@example.com', '555-0101'), ('Jane', 'Smith', 'jane.smith@example.com', '555-0102'), ('Alice', 'Johnson', 'alice.j@example.com', '555-0103'), ('Bob', 'Brown', 'bob.brown@example.com', '555-0104'), ('Charlie', 'Davis', 'charlie.d@example.com', '555-0105'), ('Eve', 'Wilson', 'eve.wilson@example.com', '555-0106'), ('Frank', 'Miller', 'frank.m@example.com', '555-0107'), ('Grace', 'Taylor', 'grace.t@example.com', '555-0108'), ('Hank', 'Anderson', 'hank.a@example.com', '555-0109'), ('Ivy', 'Thomas', 'ivy.t@example.com', '555-0110');
INSERT INTO products (sku, name, price, stock_quantity, category_id) VALUES ('E001', 'Laptop', 1200.00, 50, 1), ('B001', 'Novel', 15.50, 200, 2), ('C001', 'Shirt', 25.00, 100, 3), ('H001', 'Lamp', 45.00, 30, 4), ('S001', 'Ball', 10.00, 500, 5), ('T001', 'Puzzle', 20.00, 80, 6), ('M001', 'Guitar', 300.00, 10, 10), ('A001', 'Oil Filter', 12.00, 60, 8), ('G001', 'Shovel', 35.00, 25, 9), ('X001', 'Vitamin', 25.00, 150, 7);
INSERT INTO orders (customer_id, total_amount, status) VALUES (1, 1200.00, 'shipped'), (2, 15.50, 'delivered'), (3, 25.00, 'processing'), (4, 45.00, 'pending'), (5, 10.00, 'shipped'), (6, 20.00, 'pending'), (7, 300.00, 'delivered'), (8, 12.00, 'processing'), (9, 35.00, 'shipped'), (10, 25.00, 'delivered');
INSERT INTO order_items (order_id, product_id, quantity, unit_price) VALUES (1, 1, 1, 1200.00), (2, 2, 1, 15.50), (3, 3, 1, 25.00), (4, 4, 1, 45.00), (5, 5, 1, 10.00), (6, 6, 1, 20.00), (7, 7, 1, 300.00), (8, 8, 1, 12.00), (9, 9, 1, 35.00), (10, 10, 1, 25.00);
INSERT INTO audit_logs (event_type, entity_name, entity_id, description) VALUES ('INSERT', 'customers', 1, 'Created new user John Doe'), ('INSERT', 'customers', 2, 'Created new user Jane Smith'), ('INSERT', 'customers', 3, 'Created new user Alice Johnson'), ('INSERT', 'customers', 4, 'Created new user Bob Brown'), ('INSERT', 'customers', 5, 'Created new user Charlie Davis'), ('INSERT', 'customers', 6, 'Created new user Eve Wilson'), ('INSERT', 'customers', 7, 'Created new user Frank Miller'), ('INSERT', 'customers', 8, 'Created new user Grace Taylor'), ('INSERT', 'customers', 9, 'Created new user Hank Anderson'), ('INSERT', 'customers', 10, 'Created new user Ivy Thomas');
GRANT SELECT, INSERT, UPDATE ON ALL TABLES IN SCHEMA public TO app_user;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO analyst_user;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO app_user;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO analyst_user;
ALTER TABLE customers ADD COLUMN last_login TIMESTAMP DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE products ADD COLUMN discount_rate DECIMAL(5, 2) DEFAULT 0.00;
ALTER TABLE orders ADD COLUMN priority_level INT DEFAULT 1;
ALTER TABLE departments ADD COLUMN manager_name VARCHAR(100);
ALTER TABLE audit_logs ADD COLUMN severity_level VARCHAR(20) DEFAULT 'INFO';
ALTER TABLE order_items ADD COLUMN tax_amount DECIMAL(10, 2) DEFAULT 0.00;
ALTER TABLE customers ADD COLUMN gender VARCHAR(10);
ALTER TABLE products ADD COLUMN manufacturer VARCHAR(255);
ALTER TABLE orders ADD COLUMN warehouse_id INT;
ALTER TABLE departments ADD COLUMN budget DECIMAL(15, 2);
UPDATE departments SET manager_name = 'Admin' WHERE id > 0;
UPDATE products SET manufacturer = 'Generic Co' WHERE id > 0;
UPDATE orders SET warehouse_id = 101 WHERE id > 0;
UPDATE customers SET gender = 'N/A' WHERE id > 0;
UPDATE order_items SET tax_amount = (unit_price * 0.05) WHERE id > 0;
UPDATE departments SET budget = 50000.00 WHERE id > 0;
UPDATE products SET discount_rate = 0.05 WHERE price > 100;
UPDATE orders SET priority_level = 2 WHERE total_amount > 100;
UPDATE audit_logs SET severity_level = 'WARNING' WHERE entity_name = 'orders';
UPDATE customers SET loyalty_points = 100 WHERE registration_date < '2024-01-01';