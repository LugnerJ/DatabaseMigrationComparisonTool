DROP TABLE IF EXISTS order_items;
DROP TABLE IF EXISTS orders;
DROP TABLE IF EXISTS products;
DROP TABLE IF EXISTS customers;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;

DROP USER IF EXISTS app_reader;
DROP USER IF EXISTS app_writer;
DROP USER IF EXISTS reporting_user;

CREATE USER app_reader WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_writer WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER reporting_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE departments (
    dept_id SERIAL PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL UNIQUE,
    budget NUMERIC(15,2) NOT NULL DEFAULT 100000.00,
    description TEXT,
    is_active BOOLEAN NOT NULL DEFAULT TRUE,
    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    emp_id SERIAL PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) NOT NULL UNIQUE,
    phone_number VARCHAR(50),
    hire_date DATE NOT NULL DEFAULT CURRENT_DATE,
    job_title VARCHAR(100) NOT NULL,
    salary NUMERIC(12,2) NOT NULL CHECK (salary > 0),
    commission_pct NUMERIC(5,2) DEFAULT 0.00,
    dept_id INT REFERENCES departments(dept_id),
    manager_id INT REFERENCES employees(emp_id),
    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE customers (
    customer_id SERIAL PRIMARY KEY,
    company_name VARCHAR(150) NOT NULL,
    contact_name VARCHAR(100) NOT NULL,
    contact_title VARCHAR(50),
    email VARCHAR(100) UNIQUE,
    phone VARCHAR(30),
    fax VARCHAR(30),
    billing_address VARCHAR(255),
    billing_city VARCHAR(100),
    billing_postal_code VARCHAR(20),
    billing_country VARCHAR(100),
    shipping_address VARCHAR(255),
    shipping_city VARCHAR(100),
    shipping_postal_code VARCHAR(20),
    shipping_country VARCHAR(100),
    credit_limit NUMERIC(12,2) DEFAULT 50000.00,
    is_active BOOLEAN NOT NULL DEFAULT TRUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE products (
    product_id SERIAL PRIMARY KEY,
    product_name VARCHAR(150) NOT NULL,
    sku VARCHAR(50) NOT NULL UNIQUE,
    unit_price NUMERIC(10,2) NOT NULL CHECK (unit_price >= 0),
    units_in_stock INT NOT NULL DEFAULT 0 CHECK (units_in_stock >= 0),
    units_on_order INT NOT NULL DEFAULT 0 CHECK (units_on_order >= 0),
    reorder_level INT NOT NULL DEFAULT 10,
    is_discontinued BOOLEAN NOT NULL DEFAULT FALSE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE orders (
    order_id SERIAL PRIMARY KEY,
    customer_id INT NOT NULL REFERENCES customers(customer_id),
    employee_id INT NOT NULL REFERENCES employees(emp_id),
    order_date TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    required_date TIMESTAMP,
    shipped_date TIMESTAMP,
    ship_via VARCHAR(100),
    freight NUMERIC(10,2) DEFAULT 0.00,
    ship_name VARCHAR(150),
    ship_address VARCHAR(255),
    ship_city VARCHAR(100),
    ship_postal_code VARCHAR(20),
    ship_country VARCHAR(100),
    status VARCHAR(50) DEFAULT 'Pending' CHECK (status IN ('Pending', 'Processing', 'Shipped', 'Delivered', 'Cancelled')),
    total_amount NUMERIC(12,2) DEFAULT 0.00,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE order_items (
    order_id INT NOT NULL REFERENCES orders(order_id),
    product_id INT NOT NULL REFERENCES products(product_id),
    unit_price NUMERIC(10,2) NOT NULL CHECK (unit_price >= 0),
    quantity INT NOT NULL CHECK (quantity > 0),
    discount NUMERIC(5,2) DEFAULT 0.00 CHECK (discount >= 0.00 AND discount <= 1.00),
    PRIMARY KEY (order_id, product_id)
);

ALTER TABLE departments ADD COLUMN notes TEXT;
ALTER TABLE employees ADD COLUMN middle_name VARCHAR(50);

INSERT INTO departments (dept_name, budget, description) VALUES
('Executive', 1500000.00, 'Executive Management and Board of Directors'),
('Human Resources', 350000.00, 'Employee Relations, Recruitment, and Benefits'),
('Finance', 500000.00, 'Accounting, Financial Reporting, and Tax Compliance'),
('Research and Development', 2500000.00, 'Product Innovation and Core Technology development'),
('Sales and Marketing', 1800000.00, 'Customer Acquisition, Advertising, and Revenue Generation'),
('Customer Support', 600000.00, 'Post-sale customer assistance and service excellence');

INSERT INTO employees (first_name, last_name, email, phone_number, hire_date, job_title, salary, dept_id) VALUES
('John', 'Doe', 'john.doe@company.com', '555-0100', '2020-01-15', 'Chief Executive Officer', 250000.00, 1),
('Jane', 'Smith', 'jane.smith@company.com', '555-0101', '2020-02-01', 'HR Director', 120000.00, 2),
('Robert', 'Johnson', 'robert.johnson@company.com', '555-0102', '2019-11-10', 'Chief Financial Officer', 195000.00, 3),
('Emily', 'Davis', 'emily.davis@company.com', '555-0103', '2021-06-01', 'Lead R&D Engineer', 160000.00, 4),
('Michael', 'Wilson', 'michael.wilson@company.com', '555-0104', '2020-08-15', 'VP of Sales', 180000.00, 5),
('Sarah', 'Brown', 'sarah.brown@company.com', '555-0105', '2022-03-10', 'Support Manager', 95000.00, 6);

UPDATE employees 
SET manager_id = (SELECT emp_id FROM employees WHERE email = 'john.doe@company.com') 
WHERE email != 'john.doe@company.com';

INSERT INTO customers (company_name, contact_name, contact_title, email, phone, billing_address, billing_city, billing_postal_code, billing_country, shipping_address, shipping_city, shipping_postal_code, shipping_country) VALUES
('Acme Corporation', 'Arthur Pendragon', 'Purchasing Manager', 'arthur@acme.com', '555-0200', '123 Camelot Way', 'London', 'EC1A 1BB', 'United Kingdom', '123 Camelot Way', 'London', 'EC1A 1BB', 'United Kingdom'),
('Globex Corporation', 'Hank Scorpio', 'President', 'hank@globex.com', '555-0201', '1000 Cypress Creek Rd', 'Cypress Creek', '90210', 'United States', '1000 Cypress Creek Rd', 'Cypress Creek', '90210', 'United States'),
('Initech LLC', 'Peter Gibbons', 'Software Developer', 'peter@initech.com', '555-0202', '4120 Freemont Ave', 'Austin', '78701', 'United States', '4120 Freemont Ave', 'Austin', '78701', 'United States'),
('Umbrella Corp', 'Albert Wesker', 'Director of Research', 'wesker@umbrella.com', '555-0203', 'Raccoon City Industrial Park', 'Raccoon City', '45201', 'United States', 'Raccoon City Industrial Park', 'Raccoon City', '45201', 'United States');

INSERT INTO products (product_name, sku, unit_price, units_in_stock, units_on_order, reorder_level) VALUES
('Enterprise Database Server License', 'SVR-DB-ENT-01', 4999.99, 100, 0, 5),
('Cloud Storage 1TB Annual Subscription', 'CLD-STG-1TB', 120.00, 1000, 0, 50),
('Developer Workstation Pro', 'HW-WK-PRO-10', 2499.00, 25, 5, 2),
('Virtual Private Network Router', 'NET-VPN-RTR', 350.00, 50, 10, 10),
('AI Analytics Suite Suite', 'SW-AI-ANL-05', 1500.00, 200, 0, 10);

INSERT INTO orders (customer_id, employee_id, order_date, required_date, ship_name, ship_address, ship_city, ship_postal_code, ship_country, status, total_amount) VALUES
((SELECT customer_id FROM customers WHERE company_name = 'Acme Corporation'), (SELECT emp_id FROM employees WHERE email = 'michael.wilson@company.com'), CURRENT_TIMESTAMP - INTERVAL '10 days', CURRENT_TIMESTAMP - INTERVAL '5 days', 'Acme Corporation', '123 Camelot Way', 'London', 'EC1A 1BB', 'United Kingdom', 'Shipped', 10349.98),
((SELECT customer_id FROM customers WHERE company_name = 'Globex Corporation'), (SELECT emp_id FROM employees WHERE email = 'michael.wilson@company.com'), CURRENT_TIMESTAMP - INTERVAL '5 days', CURRENT_TIMESTAMP + INTERVAL '2 days', 'Globex Corporation', '1000 Cypress Creek Rd', 'Cypress Creek', '90210', 'United States', 'Processing', 5349.99),
((SELECT customer_id FROM customers WHERE company_name = 'Initech LLC'), (SELECT emp_id FROM employees WHERE email = 'michael.wilson@company.com'), CURRENT_TIMESTAMP - INTERVAL '2 days', CURRENT_TIMESTAMP + INTERVAL '5 days', 'Initech LLC', '4120 Freemont Ave', 'Austin', '78701', 'United States', 'Pending', 2499.00);

INSERT INTO order_items (order_id, product_id, unit_price, quantity, discount)
SELECT o.order_id, p.product_id, p.unit_price, 2, 0.00
FROM orders o, products p
WHERE o.ship_name = 'Acme Corporation' AND p.sku = 'SVR-DB-ENT-01';

INSERT INTO order_items (order_id, product_id, unit_price, quantity, discount)
SELECT o.order_id, p.product_id, p.unit_price, 1, 0.00
FROM orders o, products p
WHERE o.ship_name = 'Acme Corporation' AND p.sku = 'NET-VPN-RTR';

INSERT INTO order_items (order_id, product_id, unit_price, quantity, discount)
SELECT o.order_id, p.product_id, p.unit_price, 1, 0.00
FROM orders o, products p
WHERE o.ship_name = 'Globex Corporation' AND p.sku = 'SVR-DB-ENT-01';

INSERT INTO order_items (order_id, product_id, unit_price, quantity, discount)
SELECT o.order_id, p.product_id, p.unit_price, 1, 0.00
FROM orders o, products p
WHERE o.ship_name = 'Globex Corporation' AND p.sku = 'NET-VPN-RTR';

INSERT INTO order_items (order_id, product_id, unit_price, quantity, discount)
SELECT o.order_id, p.product_id, p.unit_price, 1, 0.00
FROM orders o, products p
WHERE o.ship_name = 'Initech LLC' AND p.sku = 'HW-WK-PRO-10';

UPDATE orders
SET total_amount = (
    SELECT COALESCE(SUM(oi.unit_price * oi.quantity * (1.00 - oi.discount)), 0.00)
    FROM order_items oi
    WHERE oi.order_id = orders.order_id
)
WHERE order_id IN (SELECT order_id FROM orders);

UPDATE departments
SET budget = budget * 1.10 + (
    SELECT COALESCE(SUM(e.salary), 0.00) * 0.15
    FROM employees e
    WHERE e.dept_id = departments.dept_id
)
WHERE is_active = TRUE;

GRANT SELECT ON departments, employees, customers, products, orders, order_items TO app_reader;

GRANT SELECT, INSERT, UPDATE, DELETE ON departments, employees, customers, products, orders, order_items TO app_writer;
GRANT USAGE, SELECT ON SEQUENCE departments_dept_id_seq TO app_writer;
GRANT USAGE, SELECT ON SEQUENCE employees_emp_id_seq TO app_writer;
GRANT USAGE, SELECT ON SEQUENCE customers_customer_id_seq TO app_writer;
GRANT USAGE, SELECT ON SEQUENCE products_product_id_seq TO app_writer;
GRANT USAGE, SELECT ON SEQUENCE orders_order_id_seq TO app_writer;

GRANT SELECT ON orders, order_items, customers TO reporting_user;