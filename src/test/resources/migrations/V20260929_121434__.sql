DROP VIEW IF EXISTS vw_order_details;
DROP VIEW IF EXISTS vw_inventory_status;
DROP VIEW IF EXISTS vw_employee_performance;

DROP TABLE IF EXISTS order_items;
DROP TABLE IF EXISTS orders;
DROP TABLE IF EXISTS inventory;
DROP TABLE IF EXISTS products;
DROP TABLE IF EXISTS customers;
DROP TABLE IF EXISTS warehouses;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;

DROP USER IF EXISTS app_read_only;
DROP USER IF EXISTS app_read_write;
DROP USER IF EXISTS app_admin;

CREATE USER app_read_only WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_read_write WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE departments (
    dept_id SERIAL PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    budget NUMERIC(15,2) NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    emp_id SERIAL PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    hire_date DATE NOT NULL,
    dept_id INT REFERENCES departments(dept_id),
    active BOOLEAN DEFAULT TRUE
);

CREATE TABLE warehouses (
    warehouse_id SERIAL PRIMARY KEY,
    location VARCHAR(150) NOT NULL,
    capacity INT NOT NULL,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE customers (
    customer_id SERIAL PRIMARY KEY,
    company_name VARCHAR(100) NOT NULL,
    contact_name VARCHAR(100) NOT NULL,
    phone VARCHAR(20),
    active BOOLEAN DEFAULT TRUE
);

CREATE TABLE products (
    product_id SERIAL PRIMARY KEY,
    sku VARCHAR(50) UNIQUE NOT NULL,
    name VARCHAR(150) NOT NULL,
    description TEXT,
    price NUMERIC(10,2) NOT NULL,
    category VARCHAR(50) NOT NULL,
    is_discontinued BOOLEAN DEFAULT FALSE
);

CREATE TABLE inventory (
    inventory_id SERIAL PRIMARY KEY,
    warehouse_id INT REFERENCES warehouses(warehouse_id),
    product_id INT REFERENCES products(product_id),
    quantity INT DEFAULT 0,
    last_updated TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE orders (
    order_id SERIAL PRIMARY KEY,
    customer_id INT REFERENCES customers(customer_id),
    employee_id INT REFERENCES employees(emp_id),
    order_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    status VARCHAR(30) NOT NULL
);

CREATE TABLE order_items (
    order_item_id SERIAL PRIMARY KEY,
    order_id INT REFERENCES orders(order_id),
    product_id INT REFERENCES products(product_id),
    quantity INT NOT NULL,
    unit_price NUMERIC(10,2) NOT NULL
);

ALTER TABLE customers ADD COLUMN notes TEXT;
ALTER TABLE employees ADD COLUMN middle_name VARCHAR(50);
ALTER TABLE order_items ADD COLUMN discount NUMERIC(5,2) DEFAULT 0.00;

INSERT INTO departments (name, budget) VALUES
('Sales', 150000.00),
('Marketing', 80000.00),
('Logistics', 120000.00),
('Engineering', 250000.00),
('Executive', 300000.00);

INSERT INTO employees (first_name, last_name, email, hire_date, dept_id) VALUES
('John', 'Doe', 'john.doe@company.com', '2020-01-15', 1),
('Jane', 'Smith', 'jane.smith@company.com', '2021-03-22', 1),
('Bob', 'Johnson', 'bob.johnson@company.com', '2019-11-01', 3),
('Alice', 'Williams', 'alice.williams@company.com', '2022-06-05', 4),
('Charlie', 'Brown', 'charlie.brown@company.com', '2018-05-12', 5);

INSERT INTO warehouses (location, capacity) VALUES
('New York', 5000),
('Los Angeles', 7500),
('Chicago', 4000);

INSERT INTO customers (company_name, contact_name, phone, active) VALUES
('Acme Corp', 'Wile E. Coyote', '555-0100', TRUE),
('Initech', 'Peter Gibbons', '555-0200', TRUE),
('Hooli', 'Gavin Belson', '555-0300', TRUE),
('Veerdyne', 'Ted Crisp', '555-0400', FALSE);

INSERT INTO products (sku, name, description, price, category) VALUES
('PROD-001', 'Widget A', 'High quality standard widget', 19.99, 'Widgets'),
('PROD-002', 'Widget B', 'Premium widget with advanced features', 29.99, 'Widgets'),
('PROD-003', 'Gadget X', 'Next-generation multipurpose gadget', 99.99, 'Gadgets'),
('PROD-004', 'Gizmo Y', 'Compact structural gizmo', 9.99, 'Gizmos'),
('PROD-005', 'Sprocket Z', 'Heavy duty industrial sprocket', 49.99, 'Sprockets');

INSERT INTO inventory (warehouse_id, product_id, quantity) VALUES
(1, 1, 500),
(1, 2, 300),
(2, 3, 150),
(2, 4, 1000),
(3, 5, 250),
(3, 1, 100);

INSERT INTO orders (customer_id, employee_id, status) VALUES
(1, 1, 'Shipped'),
(2, 2, 'Processing'),
(3, 1, 'Pending'),
(1, 3, 'Completed');

INSERT INTO order_items (order_id, product_id, quantity, unit_price, discount) VALUES
(1, 1, 10, 19.99, 0.05),
(1, 3, 2, 99.99, 0.00),
(2, 2, 5, 29.99, 0.10),
(3, 4, 50, 9.99, 0.00),
(4, 5, 1, 49.99, 0.00);

CREATE VIEW vw_order_details AS
SELECT 
    o.order_id,
    c.company_name AS customer,
    e.first_name || ' ' || e.last_name AS sales_representative,
    o.order_date,
    o.status,
    p.name AS product_name,
    oi.quantity,
    oi.unit_price,
    oi.discount,
    (oi.quantity * oi.unit_price) * (1 - oi.discount) AS total_item_price
FROM orders o
JOIN customers c ON o.customer_id = c.customer_id
JOIN employees e ON o.employee_id = e.emp_id
JOIN order_items oi ON o.order_id = oi.order_id
JOIN products p ON oi.product_id = p.product_id;

CREATE VIEW vw_inventory_status AS
SELECT 
    w.location AS warehouse_location,
    p.sku,
    p.name AS product_name,
    i.quantity AS stock_level,
    p.price,
    (i.quantity * p.price) AS stock_value
FROM inventory i
JOIN warehouses w ON i.warehouse_id = w.warehouse_id
JOIN products p ON i.product_id = p.product_id;

CREATE VIEW vw_employee_performance AS
SELECT 
    e.emp_id,
    e.first_name || ' ' || e.last_name AS employee_name,
    d.name AS department,
    COUNT(o.order_id) AS total_orders_handled,
    SUM((oi.quantity * oi.unit_price) * (1 - oi.discount)) AS total_revenue_generated
FROM employees e
JOIN departments d ON e.dept_id = d.dept_id
LEFT JOIN orders o ON e.emp_id = o.employee_id
LEFT JOIN order_items oi ON o.order_id = oi.order_id
GROUP BY e.emp_id, e.first_name, e.last_name, d.name;

REVOKE ALL ON ALL TABLES IN SCHEMA public FROM public;

GRANT USAGE ON SCHEMA public TO app_read_only, app_read_write, app_admin;

GRANT SELECT ON ALL TABLES IN SCHEMA public TO app_read_only;

GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO app_read_write;
GRANT USAGE, SELECT, UPDATE ON ALL SEQUENCES IN SCHEMA public TO app_read_write;

GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA public TO app_admin;
GRANT ALL PRIVILEGES ON ALL SEQUENCES IN SCHEMA public TO app_admin;