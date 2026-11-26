DROP TABLE IF EXISTS audit_logs;
DROP TABLE IF EXISTS order_items;
DROP TABLE IF EXISTS orders;
DROP TABLE IF EXISTS products;
DROP TABLE IF EXISTS customers;
DROP TABLE IF EXISTS categories;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS sales_manager;
DROP ROLE IF EXISTS read_only_user;
CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    location VARCHAR(255),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    budget NUMERIC(15, 2)
);
CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    department_id INTEGER REFERENCES departments(department_id),
    hire_date DATE,
    salary NUMERIC(15, 2),
    is_active BOOLEAN DEFAULT TRUE
);
CREATE TABLE categories (
    category_id SERIAL PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    parent_category_id INTEGER REFERENCES categories(category_id)
);
CREATE TABLE products (
    product_id SERIAL PRIMARY KEY,
    sku VARCHAR(50) UNIQUE NOT NULL,
    name VARCHAR(255) NOT NULL,
    price NUMERIC(15, 2),
    category_id INTEGER REFERENCES categories(category_id),
    stock_quantity INTEGER DEFAULT 0,
    last_updated TIMESTAMP
);
CREATE TABLE customers (
    customer_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    phone VARCHAR(50),
    registered_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE orders (
    order_id SERIAL PRIMARY KEY,
    customer_id INTEGER REFERENCES customers(customer_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    order_date TIMESTAMP NOT NULL,
    status VARCHAR(50),
    total_amount NUMERIC(15, 2)
);
CREATE TABLE order_items (
    order_item_id SERIAL PRIMARY KEY,
    order_id INTEGER REFERENCES orders(order_id),
    product_id INTEGER REFERENCES products(product_id),
    quantity INTEGER,
    unit_price NUMERIC(15, 2)
);
CREATE TABLE audit_logs (
    log_id SERIAL PRIMARY KEY,
    table_name VARCHAR(100),
    operation VARCHAR(50),
    user_name VARCHAR(100),
    performed_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    details TEXT
);
CREATE ROLE sales_manager WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE read_only_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE ON departments TO sales_manager;
GRANT SELECT, INSERT, UPDATE ON employees TO sales_manager;
GRANT SELECT, INSERT, UPDATE ON products TO sales_manager;
GRANT SELECT, INSERT, UPDATE ON orders TO sales_manager;
GRANT SELECT, INSERT, UPDATE ON order_items TO sales_manager;
GRANT SELECT ON departments TO read_only_user;
GRANT SELECT ON employees TO read_only_user;
GRANT SELECT ON categories TO read_only_user;
GRANT SELECT ON products TO read_only_user;
GRANT SELECT ON customers TO read_only_user;
GRANT SELECT ON orders TO read_only_user;
GRANT SELECT ON order_items TO read_only_user;
INSERT INTO departments (name, location, budget) VALUES ('Sales', 'New York', 500000.00);
INSERT INTO departments (name, location, budget) VALUES ('Marketing', 'Chicago', 300000.00);
INSERT INTO employees (first_name, last_name, email, department_id, salary) VALUES ('John', 'Doe', 'john.doe@example.com', 1, 75000.00);
INSERT INTO employees (first_name, last_name, email, department_id, salary) VALUES ('Jane', 'Smith', 'jane.smith@example.com', 2, 82000.00);
INSERT INTO categories (name) VALUES ('Electronics');
INSERT INTO categories (name) VALUES ('Office Supplies');
INSERT INTO products (sku, name, price, category_id, stock_quantity) VALUES ('ELEC-001', 'Laptop', 1200.00, 1, 50);
INSERT INTO products (sku, name, price, category_id, stock_quantity) VALUES ('OFF-001', 'Printer', 300.00, 2, 20);
INSERT INTO customers (first_name, last_name, email) VALUES ('Alice', 'Brown', 'alice.b@example.com');
INSERT INTO orders (customer_id, employee_id, order_date, status, total_amount) VALUES (1, 1, CURRENT_TIMESTAMP, 'Completed', 1500.00);
INSERT INTO order_items (order_id, product_id, quantity, unit_price) VALUES (1, 1, 1, 1200.00);
INSERT INTO order_items (order_id, product_id, quantity, unit_price) VALUES (1, 2, 1, 300.00);
ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN birth_date DATE;
ALTER TABLE products ADD COLUMN description TEXT;
ALTER TABLE products ADD COLUMN supplier_name VARCHAR(255);
ALTER TABLE orders ADD COLUMN shipping_address TEXT;
ALTER TABLE orders ADD COLUMN delivery_date TIMESTAMP;
ALTER TABLE customers ADD COLUMN address_line1 VARCHAR(255);
ALTER TABLE customers ADD COLUMN city VARCHAR(100);
ALTER TABLE customers ADD COLUMN postal_code VARCHAR(20);
ALTER TABLE categories ADD COLUMN description TEXT;
ALTER TABLE audit_logs ADD COLUMN ip_address VARCHAR(50);
ALTER TABLE audit_logs ADD COLUMN session_id VARCHAR(100);
ALTER TABLE departments ADD COLUMN manager_id INTEGER REFERENCES employees(employee_id);
ALTER TABLE employees ADD COLUMN supervisor_id INTEGER REFERENCES employees(employee_id);
ALTER TABLE order_items ADD COLUMN discount NUMERIC(5, 2);
ALTER TABLE orders ADD COLUMN tracking_number VARCHAR(100);
ALTER TABLE products ADD COLUMN warranty_months INTEGER;
ALTER TABLE customers ADD COLUMN country VARCHAR(100);
ALTER TABLE employees ADD COLUMN nationality VARCHAR(100);
ALTER TABLE departments ADD COLUMN code VARCHAR(10);
ALTER TABLE audit_logs ADD COLUMN status_code INTEGER;
ALTER TABLE order_items ADD COLUMN tax_amount NUMERIC(10, 2);
ALTER TABLE products ADD COLUMN weight NUMERIC(8, 2);
ALTER TABLE employees ADD COLUMN passport_number VARCHAR(50);
ALTER TABLE orders ADD COLUMN payment_method VARCHAR(50);
ALTER TABLE customers ADD COLUMN loyalty_points INTEGER;
ALTER TABLE products ADD COLUMN color VARCHAR(50);
ALTER TABLE employees ADD COLUMN personal_email VARCHAR(255);
ALTER TABLE departments ADD COLUMN head_office_id INTEGER;
ALTER TABLE orders ADD COLUMN gift_message TEXT;
ALTER TABLE order_items ADD COLUMN return_reason TEXT;
ALTER TABLE products ADD COLUMN material VARCHAR(100);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE customers ADD COLUMN company_name VARCHAR(255);
ALTER TABLE departments ADD COLUMN is_operational BOOLEAN DEFAULT TRUE;
ALTER TABLE orders ADD COLUMN priority_level INTEGER;
ALTER TABLE audit_logs ADD COLUMN query_text TEXT;