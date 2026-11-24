DROP ROLE IF EXISTS db_admin;
DROP ROLE IF EXISTS app_user;
DROP ROLE IF EXISTS reporting_user;

CREATE USER db_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER reporting_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

DROP TABLE IF EXISTS audit_logs CASCADE;
DROP TABLE IF EXISTS inventory CASCADE;
DROP TABLE IF EXISTS order_items CASCADE;
DROP TABLE IF EXISTS orders CASCADE;
DROP TABLE IF EXISTS products CASCADE;
DROP TABLE IF EXISTS customers CASCADE;
DROP TABLE IF EXISTS employees CASCADE;
DROP TABLE IF EXISTS departments CASCADE;

CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    department_name VARCHAR(100) NOT NULL,
    location VARCHAR(100) NOT NULL,
    budget NUMERIC(12, 2) DEFAULT 0.00,
    created_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    hire_date DATE NOT NULL,
    salary NUMERIC(10, 2) NOT NULL,
    department_id INT REFERENCES departments(department_id),
    manager_id INT REFERENCES employees(employee_id),
    is_active BOOLEAN DEFAULT TRUE,
    metadata TEXT
);

CREATE TABLE customers (
    customer_id SERIAL PRIMARY KEY,
    company_name VARCHAR(150) NOT NULL,
    contact_name VARCHAR(100) NOT NULL,
    contact_email VARCHAR(100) UNIQUE NOT NULL,
    phone VARCHAR(30),
    country VARCHAR(50) NOT NULL,
    postal_code VARCHAR(20),
    credit_limit NUMERIC(10, 2) DEFAULT 5000.00,
    registered_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE products (
    product_id SERIAL PRIMARY KEY,
    product_name VARCHAR(150) NOT NULL,
    sku VARCHAR(50) UNIQUE NOT NULL,
    unit_price NUMERIC(10, 2) NOT NULL,
    units_in_stock INT DEFAULT 0,
    discontinued BOOLEAN DEFAULT FALSE,
    description TEXT
);

CREATE TABLE orders (
    order_id SERIAL PRIMARY KEY,
    customer_id INT REFERENCES customers(customer_id),
    employee_id INT REFERENCES employees(employee_id),
    order_date TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    required_date TIMESTAMP WITHOUT TIME ZONE,
    shipped_date TIMESTAMP WITHOUT TIME ZONE,
    status VARCHAR(30) DEFAULT 'Pending',
    shipping_fee NUMERIC(8, 2) DEFAULT 0.00,
    shipping_address VARCHAR(255) NOT NULL
);

CREATE TABLE order_items (
    order_item_id SERIAL PRIMARY KEY,
    order_id INT REFERENCES orders(order_id),
    product_id INT REFERENCES products(product_id),
    unit_price NUMERIC(10, 2) NOT NULL,
    quantity INT NOT NULL,
    discount NUMERIC(4, 2) DEFAULT 0.00
);

CREATE TABLE inventory (
    inventory_id SERIAL PRIMARY KEY,
    product_id INT REFERENCES products(product_id),
    warehouse_code VARCHAR(20) NOT NULL,
    quantity_on_hand INT NOT NULL,
    reorder_level INT NOT NULL,
    last_restocked TIMESTAMP WITHOUT TIME ZONE
);

CREATE TABLE audit_logs (
    log_id SERIAL PRIMARY KEY,
    table_name VARCHAR(50) NOT NULL,
    action_type VARCHAR(20) NOT NULL,
    record_id INT NOT NULL,
    performed_by VARCHAR(100) DEFAULT CURRENT_USER,
    performed_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    details TEXT
);

INSERT INTO departments (department_name, location, budget) VALUES
('Executive', 'New York', 2500000.00),
('Sales', 'Chicago', 1200000.00),
('Engineering', 'San Francisco', 4000000.00),
('Human Resources', 'New York', 800000.00);

INSERT INTO employees (first_name, last_name, email, hire_date, salary, department_id, manager_id, is_active, metadata) VALUES
('Alice', 'Smith', 'alice.smith@example.com', '2015-06-01', 120000.00, 1, NULL, TRUE, 'CEO'),
('Bob', 'Jones', 'bob.jones@example.com', '2017-03-15', 85000.00, 2, 1, TRUE, 'VP Sales'),
('Charlie', 'Brown', 'charlie.brown@example.com', '2018-07-20', 110000.00, 3, 1, TRUE, 'Lead Architect'),
('Diana', 'Prince', 'diana.prince@example.com', '2019-11-05', 75000.00, 4, 1, TRUE, 'HR Manager');

INSERT INTO customers (company_name, contact_name, contact_email, phone, country, postal_code, credit_limit) VALUES
('Alpha Corp', 'John Doe', 'john.doe@alphacorp.com', '555-0100', 'USA', '10001', 15000.00),
('Beta LLC', 'Jane Roe', 'jane.roe@betallc.com', '555-0200', 'Canada', 'M5H 2N2', 10000.00),
('Gamma Inc', 'Samwise Gamgee', 'sam@gamgainc.com', '555-0300', 'UK', 'SW1A 1AA', 20000.00);

INSERT INTO products (product_name, sku, unit_price, units_in_stock, description) VALUES
('Enterprise Server X1', 'SRV-X1-001', 2500.00, 50, 'High performance rackmount server'),
('Cloud Router Pro', 'NET-RTR-002', 450.00, 120, 'Enterprise grade cloud router'),
('Workstation Ultra', 'PC-ULT-003', 1200.00, 75, 'Developer workstation with dedicated GPU'),
('Wireless Access Point', 'NET-WAP-004', 150.00, 300, 'Wi-Fi 6 enterprise access point');

INSERT INTO orders (customer_id, employee_id, order_date, required_date, status, shipping_fee, shipping_address) VALUES
(1, 2, CURRENT_TIMESTAMP - INTERVAL '5 days', CURRENT_TIMESTAMP + INTERVAL '2 days', 'Processing', 50.00, '123 Wall St, New York, NY'),
(2, 2, CURRENT_TIMESTAMP - INTERVAL '3 days', CURRENT_TIMESTAMP + INTERVAL '4 days', 'Pending', 75.00, '456 Queen St, Toronto, ON'),
(3, 2, CURRENT_TIMESTAMP - INTERVAL '1 day', CURRENT_TIMESTAMP + INTERVAL '7 days', 'Shipped', 100.00, '789 Downing St, London, UK');

INSERT INTO order_items (order_id, product_id, unit_price, quantity, discount) VALUES
(1, 1, 2500.00, 2, 0.05),
(1, 2, 450.00, 5, 0.00),
(2, 3, 1200.00, 3, 0.10),
(3, 4, 150.00, 10, 0.00);

INSERT INTO inventory (product_id, warehouse_code, quantity_on_hand, reorder_level, last_restocked) VALUES
(1, 'WH-NYC-01', 50, 10, CURRENT_TIMESTAMP - INTERVAL '10 days'),
(2, 'WH-NYC-01', 120, 25, CURRENT_TIMESTAMP - INTERVAL '15 days'),
(3, 'WH-CHI-01', 75, 15, CURRENT_TIMESTAMP - INTERVAL '8 days'),
(4, 'WH-CHI-01', 300, 50, CURRENT_TIMESTAMP - INTERVAL '20 days');

INSERT INTO audit_logs (table_name, action_type, record_id, details) VALUES
('departments', 'INSERT', 1, 'Initial seed of Executive department'),
('employees', 'INSERT', 1, 'Initial seed of CEO');

GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA public TO db_admin;
GRANT ALL PRIVILEGES ON ALL SEQUENCES IN SCHEMA public TO db_admin;

GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO app_user;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO app_user;

GRANT SELECT ON ALL TABLES IN SCHEMA public TO reporting_user;

SELECT COUNT(*) FROM departments;
SELECT COUNT(*) FROM employees;
SELECT COUNT(*) FROM customers;
SELECT COUNT(*) FROM products;
SELECT COUNT(*) FROM orders;
SELECT COUNT(*) FROM order_items;
SELECT COUNT(*) FROM inventory;
SELECT COUNT(*) FROM audit_logs