DROP TABLE IF EXISTS audit_logs;
DROP TABLE IF EXISTS order_items;
DROP TABLE IF EXISTS orders;
DROP TABLE IF EXISTS products;
DROP TABLE IF EXISTS customers;
DROP TABLE IF EXISTS employees;
DROP ROLE IF EXISTS app_user;
DROP ROLE IF EXISTS analyst_user;
CREATE ROLE app_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE analyst_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE customers (
    id SERIAL PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    active BOOLEAN DEFAULT TRUE,
    rating INTEGER DEFAULT 0,
    region VARCHAR(50)
);
CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    name VARCHAR(100),
    department VARCHAR(100),
    salary NUMERIC(12, 2),
    hire_date DATE,
    is_manager BOOLEAN DEFAULT FALSE
);
CREATE TABLE products (
    id SERIAL PRIMARY KEY,
    sku VARCHAR(50) UNIQUE,
    product_name VARCHAR(255),
    unit_price NUMERIC(12, 2),
    stock_quantity INTEGER,
    category VARCHAR(100)
);
CREATE TABLE orders (
    id SERIAL PRIMARY KEY,
    customer_id INTEGER REFERENCES customers(id),
    order_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    total_amount NUMERIC(15, 2),
    status VARCHAR(20),
    tracking_number VARCHAR(100)
);
CREATE TABLE order_items (
    id SERIAL PRIMARY KEY,
    order_id INTEGER REFERENCES orders(id),
    product_id INTEGER REFERENCES products(id),
    quantity INTEGER,
    price_at_purchase NUMERIC(12, 2)
);
CREATE TABLE audit_logs (
    id SERIAL PRIMARY KEY,
    table_name VARCHAR(50),
    operation_type VARCHAR(10),
    executed_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    user_identity VARCHAR(100)
);
INSERT INTO customers (first_name, last_name, email, rating, region) VALUES ('John', 'Doe', 'john.doe@example.com', 5, 'North');
INSERT INTO customers (first_name, last_name, email, rating, region) VALUES ('Jane', 'Smith', 'jane.smith@example.com', 4, 'South');
INSERT INTO products (sku, product_name, unit_price, stock_quantity, category) VALUES ('A001', 'Laptop', 1200.00, 50, 'Electronics');
INSERT INTO products (sku, product_name, unit_price, stock_quantity, category) VALUES ('B002', 'Office Chair', 150.00, 200, 'Furniture');
GRANT SELECT, INSERT, UPDATE ON customers TO app_user;
GRANT SELECT, INSERT, UPDATE ON orders TO app_user;
GRANT SELECT, INSERT, UPDATE ON order_items TO app_user;
GRANT SELECT, INSERT, UPDATE ON products TO app_user;
GRANT SELECT ON customers TO analyst_user;
GRANT SELECT ON orders TO analyst_user;
GRANT SELECT ON order_items TO analyst_user;
GRANT SELECT ON products TO analyst_user;
GRANT SELECT ON employees TO analyst_user;
ALTER TABLE customers ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE customers ADD COLUMN last_login TIMESTAMP;
ALTER TABLE customers ADD COLUMN loyalty_points INTEGER DEFAULT 0;
ALTER TABLE orders ADD COLUMN shipping_address TEXT;
ALTER TABLE orders ADD COLUMN billing_address TEXT;
ALTER TABLE orders ADD COLUMN tax_amount NUMERIC(10, 2);
ALTER TABLE products ADD COLUMN description TEXT;
ALTER TABLE products ADD COLUMN weight NUMERIC(8, 2);
ALTER TABLE products ADD COLUMN manufacturer VARCHAR(100);
ALTER TABLE employees ADD COLUMN manager_id INTEGER;
ALTER TABLE employees ADD COLUMN office_location VARCHAR(100);
ALTER TABLE employees ADD COLUMN contract_type VARCHAR(50);
INSERT INTO audit_logs (table_name, operation_type, user_identity) VALUES ('customers', 'INSERT', 'admin');
INSERT INTO audit_logs (table_name, operation_type, user_identity) VALUES ('products', 'INSERT', 'admin');
INSERT INTO audit_logs (table_name, operation_type, user_identity) VALUES ('employees', 'INSERT', 'admin');
INSERT INTO audit_logs (table_name, operation_type, user_identity) VALUES ('orders', 'INSERT', 'admin');
SELECT id, first_name, last_name FROM customers WHERE rating > 3;
SELECT product_name, unit_price FROM products WHERE stock_quantity < 100;
SELECT * FROM orders WHERE status = 'PENDING';
SELECT name, department FROM employees WHERE salary > 50000;
SELECT table_name, operation_type FROM audit_logs ORDER BY executed_at DESC;
UPDATE customers SET loyalty_points = 10 WHERE rating = 5;
UPDATE products SET unit_price = 1150.00 WHERE sku = 'A001';
UPDATE orders SET status = 'COMPLETED' WHERE total_amount > 1000;
UPDATE employees SET is_manager = TRUE WHERE department = 'Sales';
DELETE FROM audit_logs WHERE executed_at < CURRENT_TIMESTAMP - INTERVAL '30 days';
INSERT INTO customers (first_name, last_name, email, rating, region) VALUES ('Alice', 'Brown', 'alice.b@example.com', 3, 'East');
INSERT INTO customers (first_name, last_name, email, rating, region) VALUES ('Bob', 'White', 'bob.w@example.com', 2, 'West');
INSERT INTO products (sku, product_name, unit_price, stock_quantity, category) VALUES ('C003', 'Monitor', 300.00, 80, 'Electronics');
INSERT INTO products (sku, product_name, unit_price, stock_quantity, category) VALUES ('D004', 'Desk', 250.00, 30, 'Furniture');
INSERT INTO employees (name, department, salary, hire_date, is_manager) VALUES ('Charlie', 'HR', 45000, '2022-01-15', FALSE);
INSERT INTO employees (name, department, salary, hire_date, is_manager) VALUES ('Diana', 'IT', 95000, '2021-06-20', TRUE);
SELECT COUNT(*) FROM customers;
SELECT AVG(salary) FROM employees;
SELECT SUM(total_amount) FROM orders;
SELECT MAX(unit_price) FROM products;
SELECT MIN(unit_price) FROM products;
SELECT category, AVG(unit_price) FROM products GROUP BY category;
SELECT region, COUNT(*) FROM customers GROUP BY region;
SELECT department, SUM(salary) FROM employees GROUP BY department;
SELECT status, COUNT(*) FROM orders GROUP BY status;
SELECT table_name, COUNT(*) FROM audit_logs GROUP BY table_name;
SELECT id, email FROM customers WHERE email LIKE '%@example.com';
SELECT sku, product_name FROM products WHERE product_name ILIKE '%chair%';
SELECT name FROM employees WHERE name LIKE 'D%';
SELECT status FROM orders WHERE status IN ('PENDING', 'SHIPPED');
SELECT * FROM customers ORDER BY last_name ASC;
SELECT * FROM products ORDER BY unit_price DESC;
SELECT * FROM employees ORDER BY salary DESC;
SELECT * FROM orders ORDER BY order_date DESC;
SELECT * FROM audit_logs ORDER BY executed_at ASC;
UPDATE customers SET active = FALSE WHERE rating < 2;
UPDATE products SET stock_quantity = stock_quantity + 10 WHERE category = 'Electronics';
UPDATE orders SET tax_amount = total_amount * 0.08;
UPDATE employees SET salary = salary * 1.05 WHERE department = 'IT';
UPDATE audit_logs SET operation_type = 'UPDATE' WHERE operation_type = 'MOD';
SELECT DISTINCT category FROM products;
SELECT DISTINCT region FROM customers;
SELECT DISTINCT department FROM employees;
SELECT DISTINCT status FROM orders;
SELECT DISTINCT table_name FROM audit_logs;