DROP VIEW IF EXISTS order_financial_summary;
DROP VIEW IF EXISTS employee_performance_report;

DROP TABLE IF EXISTS order_items;
DROP TABLE IF EXISTS orders;
DROP TABLE IF EXISTS inventory;
DROP TABLE IF EXISTS products;
DROP TABLE IF EXISTS warehouses;
DROP TABLE IF EXISTS customers;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS audit_logs;

DROP USER IF EXISTS erp_admin;
DROP USER IF EXISTS erp_reporter;

CREATE USER erp_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER erp_reporter WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE departments (
    dept_id SERIAL PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL UNIQUE,
    budget NUMERIC(15,2) NOT NULL CHECK (budget >= 0.00),
    cost_center_code VARCHAR(50) NOT NULL UNIQUE CHECK (LENGTH(cost_center_code) >= 4),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    emp_id SERIAL PRIMARY KEY,
    dept_id INT REFERENCES departments(dept_id),
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) NOT NULL UNIQUE CHECK (email LIKE '%@%.%'),
    hire_date DATE NOT NULL CHECK (hire_date >= '2000-01-01'),
    salary NUMERIC(10,2) NOT NULL CHECK (salary > 0.00),
    status VARCHAR(20) DEFAULT 'Active' CHECK (status IN ('Active', 'On Leave', 'Terminated', 'Suspended'))
);

CREATE TABLE customers (
    customer_id SERIAL PRIMARY KEY,
    company_name VARCHAR(150) NOT NULL,
    contact_name VARCHAR(100) NOT NULL,
    email VARCHAR(100) NOT NULL UNIQUE CHECK (email LIKE '%@%.%'),
    phone VARCHAR(50),
    credit_limit NUMERIC(12,2) DEFAULT 50000.00 CHECK (credit_limit >= 0.00),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE warehouses (
    warehouse_id SERIAL PRIMARY KEY,
    location_name VARCHAR(150) NOT NULL UNIQUE,
    address TEXT NOT NULL,
    capacity_sqft INT NOT NULL CHECK (capacity_sqft > 0),
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE products (
    product_id SERIAL PRIMARY KEY,
    product_name VARCHAR(150) NOT NULL,
    sku VARCHAR(50) NOT NULL UNIQUE CHECK (LENGTH(sku) >= 5),
    price NUMERIC(10,2) NOT NULL CHECK (price > 0.00),
    cost_price NUMERIC(10,2) NOT NULL CHECK (cost_price > 0.00),
    weight_kg NUMERIC(8,2) CHECK (weight_kg > 0.00),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    CHECK (price >= cost_price)
);

CREATE TABLE inventory (
    inventory_id SERIAL PRIMARY KEY,
    warehouse_id INT REFERENCES warehouses(warehouse_id),
    product_id INT REFERENCES products(product_id),
    quantity INT NOT NULL DEFAULT 0 CHECK (quantity >= 0),
    last_stock_take TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE orders (
    order_id SERIAL PRIMARY KEY,
    customer_id INT REFERENCES customers(customer_id),
    emp_id INT REFERENCES employees(emp_id),
    order_date TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    required_date TIMESTAMP,
    shipped_date TIMESTAMP,
    status VARCHAR(30) NOT NULL CHECK (status IN ('Pending', 'Processing', 'Shipped', 'Delivered', 'Cancelled')),
    freight_cost NUMERIC(10,2) DEFAULT 0.00 CHECK (freight_cost >= 0.00),
    CHECK (required_date >= order_date),
    CHECK (shipped_date >= order_date)
);

CREATE TABLE order_items (
    item_id SERIAL PRIMARY KEY,
    order_id INT REFERENCES orders(order_id),
    product_id INT REFERENCES products(product_id),
    quantity INT NOT NULL CHECK (quantity > 0),
    unit_price NUMERIC(10,2) NOT NULL CHECK (unit_price >= 0.00),
    discount_percent NUMERIC(5,2) DEFAULT 0.00 CHECK (discount_percent >= 0.00 AND discount_percent <= 100.00)
);

CREATE TABLE audit_logs (
    log_id SERIAL PRIMARY KEY,
    table_name VARCHAR(50) NOT NULL,
    action_type VARCHAR(10) NOT NULL CHECK (action_type IN ('INSERT', 'UPDATE', 'DELETE')),
    performed_by VARCHAR(100) NOT NULL,
    old_value TEXT,
    new_value TEXT,
    log_timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

ALTER TABLE products ADD COLUMN description TEXT;
ALTER TABLE customers ADD COLUMN billing_address TEXT;
ALTER TABLE orders ADD COLUMN internal_comments VARCHAR(500);

INSERT INTO departments (dept_name, budget, cost_center_code) VALUES
('Executive', 1500000.00, 'EXEC-001'),
('Sales and Marketing', 850000.00, 'SM-002'),
('Logistics and Supply Chain', 1200000.00, 'LSC-003'),
('Product Engineering', 2000000.00, 'ENG-004');

INSERT INTO employees (dept_id, first_name, last_name, email, hire_date, salary, status) VALUES
((SELECT dept_id FROM departments WHERE cost_center_code = 'EXEC-001'), 'Jane', 'Doe', 'jane.doe@enterprise.com', '2015-03-01', 180000.00, 'Active'),
((SELECT dept_id FROM departments WHERE cost_center_code = 'SM-002'), 'Alice', 'Smith', 'alice.smith@enterprise.com', '2018-06-15', 75000.00, 'Active'),
((SELECT dept_id FROM departments WHERE cost_center_code = 'SM-002'), 'Bob', 'Johnson', 'bob.johnson@enterprise.com', '2019-11-20', 72000.00, 'Active'),
((SELECT dept_id FROM departments WHERE cost_center_code = 'LSC-003'), 'Charlie', 'Brown', 'charlie.brown@enterprise.com', '2020-02-10', 65000.00, 'Active'),
((SELECT dept_id FROM departments WHERE cost_center_code = 'ENG-004'), 'David', 'Miller', 'david.miller@enterprise.com', '2021-08-01', 110000.00, 'Active');

INSERT INTO customers (company_name, contact_name, email, phone, credit_limit, billing_address) VALUES
('Acme Corporation', 'John E. Acme', 'john@acme.com', '+1-555-0199', 150000.00, '123 Industrial Way, Sector 7'),
('Globex Corporation', 'Hank Scorpio', 'hank@globex.com', '+1-555-0288', 300000.00, '100 Cypress Creek Rd'),
('Initech Inc', 'Peter Gibbons', 'peter@initech.com', '+1-555-0377', 20000.00, '4120 Freemont Ave, Austin'),
('Umbrella Corp', 'Albert Wesker', 'albert@umbrella.com', '+1-555-0466', 500000.00, 'Raccoon City Facility');

INSERT INTO warehouses (location_name, address, capacity_sqft, is_active) VALUES
('Primary Logistics Hub - East', '500 Logistics Blvd, Newark NJ', 250000, TRUE),
('Secondary Distribution Center - West', '1200 Freeway Dr, Reno NV', 150000, TRUE);

INSERT INTO products (product_name, sku, price, cost_price, weight_kg, description) VALUES
('Enterprise Server Rack v4', 'SRV-RACK-004', 2499.99, 1500.00, 85.50, 'Standard 42U Server Rack with advanced cooling channels'),
('Gigabit Switch 48-Port', 'SW-GIG-048', 499.99, 250.00, 4.20, 'Managed layer 3 switch with POE support'),
('Fiber Optic Cable LC-LC 10m', 'CAB-FIB-10M', 45.50, 15.00, 0.35, 'Multi-mode duplex fiber patch cable'),
('Uninterruptible Power Supply 3000VA', 'UPS-3000VA', 899.99, 520.00, 28.10, 'Double-conversion online UPS with LCD interface');

INSERT INTO inventory (warehouse_id, product_id, quantity) VALUES
((SELECT warehouse_id FROM warehouses WHERE location_name = 'Primary Logistics Hub - East'), (SELECT product_id FROM products WHERE sku = 'SRV-RACK-004'), 45),
((SELECT warehouse_id FROM warehouses WHERE location_name = 'Primary Logistics Hub - East'), (SELECT product_id FROM products WHERE sku = 'SW-GIG-048'), 120),
((SELECT warehouse_id FROM warehouses WHERE location_name = 'Secondary Distribution Center - West'), (SELECT product_id FROM products WHERE sku = 'CAB-FIB-10M'), 1500),
((SELECT warehouse_id FROM warehouses WHERE location_name = 'Secondary Distribution Center - West'), (SELECT product_id FROM products WHERE sku = 'UPS-3000VA'), 30);

INSERT INTO orders (customer_id, emp_id, order_date, required_date, shipped_date, status, freight_cost) VALUES
(
    (SELECT customer_id FROM customers WHERE company_name = 'Acme Corporation'),
    (SELECT emp_id FROM employees WHERE email = 'alice.smith@enterprise.com'),
    TIMESTAMP '2023-10-01 10:30:00',
    TIMESTAMP '2023-10-10 17:00:00',
    TIMESTAMP '2023-10-05 14:20:00',
    'Shipped',
    150.00
),
(
    (SELECT customer_id FROM customers WHERE company_name = 'Globex Corporation'),
    (SELECT emp_id FROM employees WHERE email = 'bob.johnson@enterprise.com'),
    TIMESTAMP '2023-10-02 11:15:00',
    TIMESTAMP '2023-10-12 17:00:00',
    TIMESTAMP '2023-10-06 09:00:00',
    'Shipped',
    450.00
);

INSERT INTO order_items (order_id, product_id, quantity, unit_price, discount_percent) VALUES
(
    (SELECT order_id FROM orders WHERE customer_id = (SELECT customer_id FROM customers WHERE company_name = 'Acme Corporation') LIMIT 1),
    (SELECT product_id FROM products WHERE sku = 'SRV-RACK-004'),
    2,
    2499.99,
    5.00
),
(
    (SELECT order_id FROM orders WHERE customer_id = (SELECT customer_id FROM customers WHERE company_name = 'Acme Corporation') LIMIT 1),
    (SELECT product_id FROM products WHERE sku = 'SW-GIG-048'),
    5,
    499.99,
    0.00
),
(
    (SELECT order_id FROM orders WHERE customer_id = (SELECT customer_id FROM customers WHERE company_name = 'Globex Corporation') LIMIT 1),
    (SELECT product_id FROM products WHERE sku = 'SRV-RACK-004'),
    10,
    2499.99,
    12.50
),
(
    (SELECT order_id FROM orders WHERE customer_id = (SELECT customer_id FROM customers WHERE company_name = 'Globex Corporation') LIMIT 1),
    (SELECT product_id FROM products WHERE sku = 'UPS-3000VA'),
    8,
    899.99,
    10.00
);

CREATE VIEW order_financial_summary AS
SELECT 
    o.order_id,
    c.company_name AS customer_company,
    CONCAT(e.first_name, ' ', e.last_name) AS sales_representative,
    o.order_date,
    ROUND(SUM(oi.quantity * oi.unit_price), 2) AS gross_amount,
    ROUND(SUM(oi.quantity * oi.unit_price * (oi.discount_percent / 100.00)), 2) AS total_discount,
    ROUND((SUM(oi.quantity * oi.unit_price) - SUM(oi.quantity * oi.unit_price * (oi.discount_percent / 100.00))) + o.freight_cost, 2) AS net_amount,
    ROUND(((SUM(oi.quantity * oi.unit_price) - SUM(oi.quantity * oi.unit_price * (oi.discount_percent / 100.00))) + o.freight_cost) * 0.19, 2) AS calculated_tax_19pct,
    ROUND(((SUM(oi.quantity * oi.unit_price) - SUM(oi.quantity * oi.unit_price * (oi.discount_percent / 100.00))) + o.freight_cost) * 1.19, 2) AS total_inclusive_tax,
    CASE 
        WHEN ((SUM(oi.quantity * oi.unit_price) - SUM(oi.quantity * oi.unit_price * (oi.discount_percent / 100.00))) + o.freight_cost) >= 100000.00 THEN 'Platinum Tier Transaction (Over 100k)'
        WHEN ((SUM(oi.quantity * oi.unit_price) - SUM(oi.quantity * oi.unit_price * (oi.discount_percent / 100.00))) + o.freight_cost) >= 50000.00 THEN 'Gold Tier Transaction (50k-100k)'
        WHEN ((SUM(oi.quantity * oi.unit_price) - SUM(oi.quantity * oi.unit_price * (oi.discount_percent / 100.00))) + o.freight_cost) >= 10000.00 THEN 'Silver Tier Transaction (10k-50k)'
        ELSE 'Standard Tier Transaction (Under 10k)'
    END AS transaction_classification,
    EXTRACT(YEAR FROM o.order_date) AS order_year,
    EXTRACT(MONTH FROM o.order_date) AS order_month,
    TO_CHAR(o.order_date, 'YYYY-MM') AS year_month_period
FROM orders o
JOIN customers c ON o.customer_id = c.customer_id
JOIN employees e ON o.emp_id = e.emp_id
JOIN order_items oi ON o.order_id = oi.order_id
GROUP BY o.order_id, c.company_name, e.first_name, e.last_name, o.order_date, o.freight_cost;

CREATE VIEW employee_performance_report AS
SELECT 
    e.emp_id,
    UPPER(CONCAT(e.last_name, ', ', e.first_name)) AS employee_full_name,
    d.dept_name,
    e.salary,
    COALESCE(COUNT(DISTINCT o.order_id), 0) AS total_orders_processed,
    COALESCE(SUM(oi.quantity * oi.unit_price), 0.00) AS total_sales_volume,
    ROUND(COALESCE(AVG(oi.quantity * oi.unit_price), 0.00), 2) AS average_order_value,
    CASE 
        WHEN e.salary = 0 THEN 0.00
        ELSE ROUND((COALESCE(SUM(oi.quantity * oi.unit_price), 0.00) / e.salary) * 100.00, 2)
    END AS sales_to_salary_ratio_percentage,
    CASE
        WHEN COALESCE(SUM(oi.quantity * oi.unit_price), 0.00) >= 500000.00 THEN 'Elite Performer'
        WHEN COALESCE(SUM(oi.quantity * oi.unit_price), 0.00) >= 250000.00 THEN 'High Performer'
        WHEN COALESCE(SUM(oi.quantity * oi.unit_price), 0.00) >= 100000.00 THEN 'Standard Performer'
        WHEN COALESCE(SUM(oi.quantity * oi.unit_price), 0.00) > 0.00 THEN 'Underperformer'
        ELSE 'No Closed Sales'
    END AS performance_rating
FROM employees e
JOIN departments d ON e.dept_id = d.dept_id
LEFT JOIN orders o ON e.emp_id = o.emp_id
LEFT JOIN order_items oi ON o.order_id = oi.order_id
GROUP BY e.emp_id, e.first_name, e.last_name, d.dept_name, e.salary;

GRANT USAGE ON SCHEMA public TO erp_admin;
GRANT USAGE ON SCHEMA public TO erp_reporter;

GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO erp_admin;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO erp_reporter;

GRANT SELECT ON ALL SEQUENCES IN SCHEMA public TO erp_admin;
GRANT UPDATE ON ALL SEQUENCES IN SCHEMA public TO erp_admin;