DROP TABLE IF EXISTS audit_logs;
DROP TABLE IF EXISTS order_items;
DROP TABLE IF EXISTS orders;
DROP TABLE IF EXISTS products;
DROP TABLE IF EXISTS customers;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS application_user;
DROP USER IF EXISTS readonly_user;
CREATE TABLE departments (
    dept_id INT PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    manager_name VARCHAR(100),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    budget NUMERIC(15, 2),
    location_code CHAR(5)
);
CREATE TABLE employees (
    emp_id INT PRIMARY KEY,
    first_name VARCHAR(50),
    last_name VARCHAR(50),
    email VARCHAR(100) UNIQUE,
    dept_id INT,
    hire_date DATE,
    is_active BOOLEAN DEFAULT TRUE,
    salary INT,
    job_title VARCHAR(50),
    performance_rating SMALLINT,
    phone_number VARCHAR(20)
);
CREATE TABLE customers (
    cust_id INT PRIMARY KEY,
    full_name VARCHAR(100),
    email VARCHAR(100),
    loyalty_level INT,
    is_premium BOOLEAN DEFAULT FALSE,
    registration_date TIMESTAMP,
    country_code CHAR(3),
    last_login_ip VARCHAR(15),
    notes TEXT
);
CREATE TABLE products (
    prod_id INT PRIMARY KEY,
    product_name VARCHAR(200),
    sku VARCHAR(50) UNIQUE,
    price INT,
    stock_quantity INT,
    category_id INT,
    is_discontinued BOOLEAN DEFAULT FALSE,
    weight_grams INT,
    dimensions_cm VARCHAR(20)
);
CREATE TABLE orders (
    order_id INT PRIMARY KEY,
    cust_id INT,
    order_date TIMESTAMP,
    total_amount INT,
    status VARCHAR(20),
    shipping_address TEXT,
    billing_address TEXT,
    tracking_number VARCHAR(50),
    payment_method VARCHAR(20)
);
CREATE TABLE order_items (
    item_id INT PRIMARY KEY,
    order_id INT,
    prod_id INT,
    quantity INT,
    unit_price INT,
    discount_amount INT,
    tax_rate INT
);
CREATE TABLE audit_logs (
    log_id SERIAL PRIMARY KEY,
    entity_name VARCHAR(50),
    action_type VARCHAR(20),
    user_performed VARCHAR(50),
    timestamp_executed TIMESTAMP,
    details TEXT
);
CREATE USER application_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER readonly_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE departments TO application_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE employees TO application_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE customers TO application_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE products TO application_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE orders TO application_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE order_items TO application_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE audit_logs TO application_user;
GRANT SELECT ON TABLE departments TO readonly_user;
GRANT SELECT ON TABLE employees TO readonly_user;
GRANT SELECT ON TABLE customers TO readonly_user;
GRANT SELECT ON TABLE products TO readonly_user;
GRANT SELECT ON TABLE orders TO readonly_user;
GRANT SELECT ON TABLE order_items TO readonly_user;
GRANT SELECT ON TABLE audit_logs TO readonly_user;
ALTER TABLE employees ADD COLUMN middle_name VARCHAR(50);
ALTER TABLE employees ADD COLUMN office_number VARCHAR(10);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(100);
ALTER TABLE employees ADD COLUMN secondary_email VARCHAR(100);
ALTER TABLE customers ADD COLUMN tax_id VARCHAR(20);
ALTER TABLE customers ADD COLUMN date_of_birth DATE;
ALTER TABLE products ADD COLUMN brand VARCHAR(50);
ALTER TABLE products ADD COLUMN supplier_id INT;
ALTER TABLE orders ADD COLUMN internal_comments TEXT;
ALTER TABLE orders ADD COLUMN discount_code VARCHAR(20);
ALTER TABLE audit_logs ADD COLUMN session_id VARCHAR(100);
ALTER TABLE audit_logs ADD COLUMN source_application VARCHAR(50);
INSERT INTO departments (dept_id, dept_name, manager_name) VALUES (1, 'Engineering', 'Alice');
INSERT INTO departments (dept_id, dept_name, manager_name) VALUES (2, 'Sales', 'Bob');
INSERT INTO departments (dept_id, dept_name, manager_name) VALUES (3, 'HR', 'Charlie');
INSERT INTO products (prod_id, product_name, sku, price, stock_quantity) VALUES (1, 'Laptop', 'LPT-001', 1200, 50);
INSERT INTO products (prod_id, product_name, sku, price, stock_quantity) VALUES (2, 'Mouse', 'MSE-001', 25, 200);
INSERT INTO products (prod_id, product_name, sku, price, stock_quantity) VALUES (3, 'Keyboard', 'KBD-001', 45, 150);
INSERT INTO customers (cust_id, full_name, email) VALUES (1, 'John Doe', 'john@example.com');
INSERT INTO customers (cust_id, full_name, email) VALUES (2, 'Jane Smith', 'jane@example.com');
UPDATE departments SET budget = 500000 WHERE dept_id = 1;
UPDATE departments SET budget = 300000 WHERE dept_id = 2;
UPDATE departments SET budget = 100000 WHERE dept_id = 3;
UPDATE products SET brand = 'TechCorp' WHERE prod_id = 1;
UPDATE products SET brand = 'Logi' WHERE prod_id = 2;
UPDATE products SET brand = 'Logi' WHERE prod_id = 3;
UPDATE customers SET loyalty_level = 5 WHERE cust_id = 1;
UPDATE customers SET loyalty_level = 3 WHERE cust_id = 2;
INSERT INTO audit_logs (entity_name, action_type, user_performed, timestamp_executed) VALUES ('Initialization', 'MIGRATE', 'admin', CURRENT_TIMESTAMP);
INSERT INTO audit_logs (entity_name, action_type, user_performed, timestamp_executed) VALUES ('DataSeed', 'INSERT', 'admin', CURRENT_TIMESTAMP);
INSERT INTO audit_logs (entity_name, action_type, user_performed, timestamp_executed) VALUES ('DataUpdate', 'UPDATE', 'admin', CURRENT_TIMESTAMP);
INSERT INTO audit_logs (entity_name, action_type, user_performed, timestamp_executed) VALUES ('Permissions', 'GRANT', 'admin', CURRENT_TIMESTAMP);
INSERT INTO audit_logs (entity_name, action_type, user_performed, timestamp_executed) VALUES ('SchemaAlter', 'ALTER', 'admin', CURRENT_TIMESTAMP);
INSERT INTO audit_logs (entity_name, action_type, user_performed, timestamp_executed) VALUES ('System', 'USER_CREATE', 'admin', CURRENT_TIMESTAMP);
INSERT INTO audit_logs (entity_name, action_type, user_performed, timestamp_executed) VALUES ('System', 'USER_CREATE', 'admin', CURRENT_TIMESTAMP)