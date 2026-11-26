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
    dept_id INTEGER PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    location VARCHAR(255),
    budget NUMERIC(15, 2),
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    manager_name VARCHAR(100)
);
CREATE TABLE employees (
    emp_id INTEGER PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    dept_id INTEGER REFERENCES departments(dept_id),
    hire_date DATE,
    salary INTEGER,
    job_title VARCHAR(100),
    office_phone VARCHAR(20),
    is_manager BOOLEAN DEFAULT FALSE,
    last_login TIMESTAMP
);
CREATE TABLE categories (
    cat_id INTEGER PRIMARY KEY,
    category_name VARCHAR(100) NOT NULL,
    description TEXT,
    parent_cat_id INTEGER REFERENCES categories(cat_id),
    is_taxable BOOLEAN DEFAULT TRUE,
    priority_index INTEGER
);
CREATE TABLE products (
    prod_id INTEGER PRIMARY KEY,
    product_name VARCHAR(255) NOT NULL,
    cat_id INTEGER REFERENCES categories(cat_id),
    price INTEGER,
    stock_quantity INTEGER,
    sku_code VARCHAR(50),
    weight_grams INTEGER,
    manufacturer VARCHAR(200),
    is_discontinued BOOLEAN DEFAULT FALSE,
    last_restock_date DATE
);
CREATE TABLE customers (
    cust_id INTEGER PRIMARY KEY,
    full_name VARCHAR(200),
    email VARCHAR(255),
    address_line1 VARCHAR(255),
    city VARCHAR(100),
    country VARCHAR(100),
    postal_code VARCHAR(20),
    loyalty_level INTEGER,
    account_created DATE,
    marketing_opt_in BOOLEAN
);
CREATE TABLE orders (
    order_id INTEGER PRIMARY KEY,
    cust_id INTEGER REFERENCES customers(cust_id),
    emp_id INTEGER REFERENCES employees(emp_id),
    order_date TIMESTAMP,
    shipping_address VARCHAR(255),
    total_amount INTEGER,
    payment_method VARCHAR(50),
    is_shipped BOOLEAN,
    delivery_date DATE,
    tracking_number VARCHAR(100)
);
CREATE TABLE order_items (
    item_id INTEGER PRIMARY KEY,
    order_id INTEGER REFERENCES orders(order_id),
    prod_id INTEGER REFERENCES products(prod_id),
    quantity INTEGER,
    unit_price INTEGER,
    discount_amount INTEGER,
    tax_amount INTEGER,
    return_status BOOLEAN DEFAULT FALSE,
    notes TEXT
);
CREATE TABLE audit_logs (
    log_id INTEGER PRIMARY KEY,
    table_name VARCHAR(50),
    action_type VARCHAR(20),
    user_performed VARCHAR(100),
    timestamp TIMESTAMP,
    row_id INTEGER,
    details TEXT
);
CREATE ROLE read_only_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE sales_manager WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT ON ALL TABLES IN SCHEMA public TO read_only_user;
GRANT SELECT, INSERT, UPDATE ON orders TO sales_manager;
GRANT SELECT, INSERT, UPDATE ON order_items TO sales_manager;
GRANT SELECT ON customers TO sales_manager;
GRANT SELECT ON products TO sales_manager;
INSERT INTO departments (dept_id, name, location, budget, is_active, manager_name) VALUES (1, 'Sales', 'New York', 500000, TRUE, 'John Doe');
INSERT INTO departments (dept_id, name, location, budget, is_active, manager_name) VALUES (2, 'HR', 'London', 200000, TRUE, 'Jane Smith');
INSERT INTO categories (cat_id, category_name, description, priority_index) VALUES (1, 'Electronics', 'Gadgets', 1);
INSERT INTO categories (cat_id, category_name, description, priority_index) VALUES (2, 'Furniture', 'Home items', 2);
INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, hire_date, salary, job_title) VALUES (101, 'Bob', 'Builder', 'bob@company.com', 1, '2020-01-01', 80000, 'Senior Sales');
INSERT INTO products (prod_id, product_name, cat_id, price, stock_quantity, sku_code) VALUES (501, 'Laptop', 1, 1200, 50, 'LAP-001');
INSERT INTO products (prod_id, product_name, cat_id, price, stock_quantity, sku_code) VALUES (502, 'Desk', 2, 300, 20, 'DSK-001');
INSERT INTO customers (cust_id, full_name, email, city, loyalty_level) VALUES (1001, 'Alice Corp', 'contact@alice.com', 'Berlin', 3);
INSERT INTO orders (order_id, cust_id, emp_id, order_date, total_amount, is_shipped) VALUES (9001, 1001, 101, CURRENT_TIMESTAMP, 1500, FALSE);
INSERT INTO order_items (item_id, order_id, prod_id, quantity, unit_price) VALUES (1, 9001, 501, 1, 1200);
INSERT INTO order_items (item_id, order_id, prod_id, quantity, unit_price) VALUES (2, 9001, 502, 1, 300);
INSERT INTO audit_logs (log_id, table_name, action_type, user_performed, timestamp, row_id) VALUES (1, 'orders', 'INSERT', 'admin', CURRENT_TIMESTAMP, 9001);
ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN personal_email VARCHAR(255);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE employees ADD COLUMN passport_number VARCHAR(50);
ALTER TABLE employees ADD COLUMN home_address VARCHAR(255);
ALTER TABLE products ADD COLUMN brand_name VARCHAR(100);
ALTER TABLE products ADD COLUMN color VARCHAR(50);
ALTER TABLE products ADD COLUMN material VARCHAR(100);
ALTER TABLE products ADD COLUMN warranty_months INTEGER;
ALTER TABLE products ADD COLUMN power_consumption_watts INTEGER;
ALTER TABLE customers ADD COLUMN phone_number VARCHAR(50);
ALTER TABLE customers ADD COLUMN fax_number VARCHAR(50);
ALTER TABLE customers ADD COLUMN website_url VARCHAR(255);
ALTER TABLE customers ADD COLUMN tax_id VARCHAR(50);
ALTER TABLE customers ADD COLUMN internal_notes TEXT;
ALTER TABLE orders ADD COLUMN internal_reference_id VARCHAR(100);
ALTER TABLE orders ADD COLUMN shipping_method VARCHAR(50);
ALTER TABLE orders ADD COLUMN carrier_name VARCHAR(100);
ALTER TABLE orders ADD COLUMN currency_code VARCHAR(10);
ALTER TABLE orders ADD COLUMN is_international BOOLEAN DEFAULT FALSE;
ALTER TABLE order_items ADD COLUMN item_status VARCHAR(50);
ALTER TABLE order_items ADD COLUMN package_weight NUMERIC(10, 2);
ALTER TABLE order_items ADD COLUMN hazardous_material BOOLEAN DEFAULT FALSE;
ALTER TABLE order_items ADD COLUMN warehouse_bin VARCHAR(20);
ALTER TABLE order_items ADD COLUMN shelf_location VARCHAR(20);
ALTER TABLE audit_logs ADD COLUMN transaction_id VARCHAR(100);
ALTER TABLE audit_logs ADD COLUMN system_component VARCHAR(100);
ALTER TABLE audit_logs ADD COLUMN severity_level VARCHAR(20);
ALTER TABLE audit_logs ADD COLUMN client_ip VARCHAR(50);
ALTER TABLE audit_logs ADD COLUMN request_id VARCHAR(100);