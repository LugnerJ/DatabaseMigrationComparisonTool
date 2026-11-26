DROP TABLE IF EXISTS audit_logs;
DROP TABLE IF EXISTS order_items;
DROP TABLE IF EXISTS orders;
DROP TABLE IF EXISTS products;
DROP TABLE IF EXISTS customers;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS application_user;
DROP USER IF EXISTS reporting_user;
CREATE TABLE customers (
    customer_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    account_balance NUMERIC(15, 2) DEFAULT 0.00,
    phone_number VARCHAR(20),
    address_line1 VARCHAR(255),
    address_line2 VARCHAR(255),
    city VARCHAR(100),
    postal_code VARCHAR(20),
    country_code CHAR(2)
);
CREATE TABLE products (
    product_id SERIAL PRIMARY KEY,
    product_name VARCHAR(255) NOT NULL,
    sku VARCHAR(50) UNIQUE NOT NULL,
    description TEXT,
    price NUMERIC(12, 2) NOT NULL,
    stock_quantity INTEGER DEFAULT 0,
    category_id INTEGER,
    supplier_id INTEGER,
    is_discontinued BOOLEAN DEFAULT FALSE,
    reorder_level INTEGER DEFAULT 10
);
CREATE TABLE orders (
    order_id SERIAL PRIMARY KEY,
    customer_id INTEGER REFERENCES customers(customer_id),
    order_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    status VARCHAR(50),
    total_amount NUMERIC(15, 2),
    shipping_address TEXT,
    billing_address TEXT,
    tracking_number VARCHAR(100),
    notes TEXT
);
CREATE TABLE order_items (
    order_item_id SERIAL PRIMARY KEY,
    order_id INTEGER REFERENCES orders(order_id),
    product_id INTEGER REFERENCES products(product_id),
    quantity INTEGER NOT NULL,
    unit_price NUMERIC(12, 2) NOT NULL,
    discount NUMERIC(5, 2) DEFAULT 0.00
);
CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    full_name VARCHAR(200),
    department VARCHAR(100),
    job_title VARCHAR(100),
    hire_date DATE,
    salary NUMERIC(15, 2),
    manager_id INTEGER REFERENCES employees(employee_id)
);
CREATE TABLE audit_logs (
    log_id SERIAL PRIMARY KEY,
    table_name VARCHAR(50),
    operation VARCHAR(10),
    changed_by VARCHAR(50),
    changed_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    old_data TEXT,
    new_data TEXT
);
CREATE USER application_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER reporting_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE ON customers TO application_user;
GRANT SELECT, INSERT, UPDATE ON products TO application_user;
GRANT SELECT, INSERT, UPDATE ON orders TO application_user;
GRANT SELECT, INSERT, UPDATE ON order_items TO application_user;
GRANT SELECT ON customers TO reporting_user;
GRANT SELECT ON products TO reporting_user;
GRANT SELECT ON orders TO reporting_user;
GRANT SELECT ON order_items TO reporting_user;
GRANT SELECT ON employees TO reporting_user;
ALTER TABLE customers ADD COLUMN last_login TIMESTAMP;
ALTER TABLE customers ADD COLUMN loyalty_points INTEGER DEFAULT 0;
ALTER TABLE products ADD COLUMN weight_kg NUMERIC(8, 3);
ALTER TABLE products ADD COLUMN dimensions_cm VARCHAR(50);
ALTER TABLE orders ADD COLUMN payment_method VARCHAR(50);
ALTER TABLE orders ADD COLUMN expected_delivery DATE;
ALTER TABLE employees ADD COLUMN email_address VARCHAR(255);
ALTER TABLE employees ADD COLUMN active_status BOOLEAN DEFAULT TRUE;
INSERT INTO customers (first_name, last_name, email) VALUES ('John', 'Doe', 'john.doe@example.com');
INSERT INTO customers (first_name, last_name, email) VALUES ('Jane', 'Smith', 'jane.smith@example.com');
INSERT INTO products (product_name, sku, price) VALUES ('Laptop', 'LAP-001', 1200.00);
INSERT INTO products (product_name, sku, price) VALUES ('Mouse', 'MSE-001', 25.00);
INSERT INTO orders (customer_id, total_amount, status) VALUES (1, 1225.00, 'PENDING');
INSERT INTO order_items (order_id, product_id, quantity, unit_price) VALUES (1, 1, 1, 1200.00);
INSERT INTO order_items (order_id, product_id, quantity, unit_price) VALUES (1, 2, 1, 25.00);
INSERT INTO employees (full_name, department, job_title) VALUES ('Alice Manager', 'IT', 'CTO');
INSERT INTO employees (full_name, department, job_title, manager_id) VALUES ('Bob Developer', 'IT', 'Senior Dev', 1);
INSERT INTO audit_logs (table_name, operation, changed_by) VALUES ('customers', 'INSERT', 'admin');
INSERT INTO audit_logs (table_name, operation, changed_by) VALUES ('products', 'INSERT', 'admin');
INSERT INTO audit_logs (table_name, operation, changed_by) VALUES ('orders', 'INSERT', 'admin');
INSERT INTO audit_logs (table_name, operation, changed_by) VALUES ('order_items', 'INSERT', 'admin');
INSERT INTO audit_logs (table_name, operation, changed_by) VALUES ('employees', 'INSERT', 'admin');
INSERT INTO audit_logs (table_name, operation, changed_by) VALUES ('customers', 'UPDATE', 'admin');
INSERT INTO audit_logs (table_name, operation, changed_by) VALUES ('products', 'UPDATE', 'admin');
INSERT INTO audit_logs (table_name, operation, changed_by) VALUES ('orders', 'UPDATE', 'admin');
INSERT INTO audit_logs (table_name, operation, changed_by) VALUES ('order_items', 'UPDATE', 'admin');
INSERT INTO audit_logs (table_name, operation, changed_by) VALUES ('employees', 'UPDATE', 'admin');
UPDATE customers SET last_login = CURRENT_TIMESTAMP WHERE email = 'john.doe@example.com';
UPDATE products SET stock_quantity = 50 WHERE sku = 'LAP-001';
UPDATE products SET stock_quantity = 200 WHERE sku = 'MSE-001';
UPDATE orders SET status = 'SHIPPED' WHERE order_id = 1;
UPDATE employees SET salary = 90000.00 WHERE full_name = 'Alice Manager';
UPDATE employees SET salary = 75000.00 WHERE full_name = 'Bob Developer';
INSERT INTO customers (first_name, last_name, email) VALUES ('Charlie', 'Brown', 'charlie.b@example.com');
INSERT INTO customers (first_name, last_name, email) VALUES ('Diana', 'Prince', 'diana.p@example.com');
INSERT INTO products (product_name, sku, price) VALUES ('Keyboard', 'KBD-001', 50.00);
INSERT INTO products (product_name, sku, price) VALUES ('Monitor', 'MON-001', 300.00);
INSERT INTO orders (customer_id, total_amount, status) VALUES (2, 350.00, 'COMPLETED');
INSERT INTO order_items (order_id, product_id, quantity, unit_price) VALUES (2, 3, 1, 50.00);
INSERT INTO order_items (order_id, product_id, quantity, unit_price) VALUES (2, 4, 1, 300.00);
INSERT INTO employees (full_name, department, job_title) VALUES ('Eve Clerk', 'HR', 'Assistant');
INSERT INTO employees (full_name, department, job_title, manager_id) VALUES ('Frank Staff', 'HR', 'Recruiter', 3);
UPDATE customers SET loyalty_points = 100 WHERE email = 'john.doe@example.com';
UPDATE customers SET loyalty_points = 50 WHERE email = 'jane.smith@example.com';
UPDATE products SET weight_kg = 2.5 WHERE sku = 'LAP-001';
UPDATE products SET weight_kg = 0.2 WHERE sku = 'MSE-001';
UPDATE products SET weight_kg = 0.8 WHERE sku = 'KBD-001';
UPDATE products SET weight_kg = 5.0 WHERE sku = 'MON-001';
UPDATE orders SET payment_method = 'Credit Card' WHERE order_id = 1;
UPDATE orders SET payment_method = 'PayPal' WHERE order_id = 2;
UPDATE employees SET email_address = 'alice@example.com' WHERE full_name = 'Alice Manager';
UPDATE employees SET email_address = 'bob@example.com' WHERE full_name = 'Bob Developer';
UPDATE employees SET email_address = 'eve@example.com' WHERE full_name = 'Eve Clerk';
UPDATE employees SET email_address = 'frank@example.com' WHERE full_name = 'Frank Staff';
INSERT INTO audit_logs (table_name, operation, changed_by) VALUES ('customers', 'UPDATE', 'system');
INSERT INTO audit_logs (table_name, operation, changed_by) VALUES ('products', 'UPDATE', 'system');
INSERT INTO audit_logs (table_name, operation, changed_by) VALUES ('orders', 'UPDATE', 'system');
INSERT INTO audit_logs (table_name, operation, changed_by) VALUES ('employees', 'UPDATE', 'system')