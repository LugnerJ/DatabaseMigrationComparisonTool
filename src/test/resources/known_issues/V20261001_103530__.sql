DROP TABLE IF EXISTS order_items;
DROP TABLE IF EXISTS orders;
DROP TABLE IF EXISTS products;
DROP TABLE IF EXISTS customers;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;

DROP USER IF EXISTS sales_manager;
DROP USER IF EXISTS sales_staff;
DROP USER IF EXISTS analytics_user;

CREATE USER sales_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER sales_staff WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER analytics_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE departments (
    dept_id SERIAL PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    budget NUMERIC(15,2) NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    emp_id SERIAL PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    hire_date DATE NOT NULL,
    salary NUMERIC(10,2) NOT NULL,
    dept_id INT REFERENCES departments(dept_id)
);

CREATE TABLE customers (
    customer_id SERIAL PRIMARY KEY,
    company_name VARCHAR(150) NOT NULL,
    contact_name VARCHAR(100) NOT NULL,
    phone VARCHAR(30),
    email VARCHAR(100),
    active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE products (
    product_id SERIAL PRIMARY KEY,
    product_name VARCHAR(150) NOT NULL,
    unit_price NUMERIC(10,2) NOT NULL,
    units_in_stock INT NOT NULL,
    discontinued BOOLEAN DEFAULT FALSE
);

CREATE TABLE orders (
    order_id SERIAL PRIMARY KEY,
    customer_id INT REFERENCES customers(customer_id),
    emp_id INT REFERENCES employees(emp_id),
    order_date DATE NOT NULL,
    required_date DATE,
    shipped_date DATE,
    freight NUMERIC(10,2) DEFAULT 0.00
);

CREATE TABLE order_items (
    order_id INT REFERENCES orders(order_id),
    product_id INT REFERENCES products(product_id),
    unit_price NUMERIC(10,2) NOT NULL,
    quantity INT NOT NULL,
    discount NUMERIC(4,2) DEFAULT 0.00,
    PRIMARY KEY (order_id, product_id)
);

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(50);
ALTER TABLE employees ADD COLUMN termination_date DATE;
ALTER TABLE orders ADD COLUMN shipping_address VARCHAR(255);
ALTER TABLE products ADD COLUMN product_sku VARCHAR(50);

INSERT INTO departments (dept_name, budget) VALUES 
('Sales', 500000.00),
('Marketing', 300000.00),
('Engineering', 1200000.00),
('Human Resources', 150000.00),
('Finance', 400000.00);

INSERT INTO employees (first_name, last_name, email, hire_date, salary, dept_id, middle_name) VALUES 
('John', 'Doe', 'john.doe@company.com', '2020-01-15', 75000.00, 1, 'Robert'),
('Jane', 'Smith', 'jane.smith@company.com', '2021-03-22', 82000.00, 1, 'Mary'),
('Michael', 'Brown', 'michael.brown@company.com', '2019-06-10', 110000.00, 3, 'James'),
('Emily', 'Davis', 'emily.davis@company.com', '2022-08-01', 60000.00, 4, 'Elizabeth'),
('William', 'Wilson', 'william.wilson@company.com', '2018-11-05', 95000.00, 5, 'Thomas'),
('Olivia', 'Taylor', 'olivia.taylor@company.com', '2023-02-14', 55000.00, 2, 'Grace');

INSERT INTO customers (company_name, contact_name, phone, email, active) VALUES 
('Acme Corporation', 'Arthur Dent', '555-0100', 'arthur@acme.com', TRUE),
('Globex Corporation', 'Hank Scorpio', '555-0200', 'hank@globex.com', TRUE),
('Initech LLC', 'Peter Gibbons', '555-0300', 'peter@initech.com', TRUE),
('Umbrella Corp', 'Albert Wesker', '555-0400', 'albert@umbrella.com', FALSE),
('Hooli Inc', 'Gavin Belson', '555-0500', 'gavin@hooli.com', TRUE),
('Soylent Green Co', 'Robert Thorn', '555-0600', 'robert@soylent.com', TRUE),
('Wayne Enterprises', 'Bruce Wayne', '555-0700', 'bruce@wayne.com', TRUE),
('Stark Industries', 'Tony Stark', '555-0800', 'tony@stark.com', TRUE),
('Tyrell Corp', 'Eldon Tyrell', '555-0900', 'eldon@tyrell.com', TRUE);

INSERT INTO products (product_name, unit_price, units_in_stock, product_sku) VALUES 
('Widget Type A', 19.99, 500, 'WDG-A-001'),
('Widget Type B', 29.99, 300, 'WDG-B-002'),
('Super Widget', 99.99, 50, 'WDG-S-009'),
('Gadget Pro', 149.50, 120, 'GDT-P-101'),
('Gadget Lite', 49.99, 250, 'GDT-L-102'),
('Sprocket Standard', 4.99, 1000, 'SPR-S-501'),
('Sprocket Heavy Duty', 14.99, 400, 'SPR-H-502'),
('Cog Precision', 12.50, 600, 'COG-P-201');

INSERT INTO orders (customer_id, emp_id, order_date, required_date, shipped_date, freight, shipping_address) VALUES 
((SELECT customer_id FROM customers WHERE company_name = 'Acme Corporation'), (SELECT emp_id FROM employees WHERE email = 'john.doe@company.com'), '2023-10-01', '2023-10-15', '2023-10-05', 15.50, '123 Elm St, Springfield'),
((SELECT customer_id FROM customers WHERE company_name = 'Globex Corporation'), (SELECT emp_id FROM employees WHERE email = 'john.doe@company.com'), '2023-10-02', '2023-10-16', '2023-10-06', 42.10, '100 Cypress Creek Rd'),
((SELECT customer_id FROM customers WHERE company_name = 'Initech LLC'), (SELECT emp_id FROM employees WHERE email = 'jane.smith@company.com'), '2023-10-03', '2023-10-17', '2023-10-04', 5.20, '4120 Freemont Ave, Austin'),
((SELECT customer_id FROM customers WHERE company_name = 'Hooli Inc'), (SELECT emp_id FROM employees WHERE email = 'jane.smith@company.com'), '2023-10-04', '2023-10-18', NULL, 120.00, '1200 Amphitheatre Pkwy, Mountain View'),
((SELECT customer_id FROM customers WHERE company_name = 'Wayne Enterprises'), (SELECT emp_id FROM employees WHERE email = 'john.doe@company.com'), '2023-10-05', '2023-10-19', '2023-10-07', 250.00, '1007 Mountain Drive, Gotham'),
((SELECT customer_id FROM customers WHERE company_name = 'Stark Industries'), (SELECT emp_id FROM employees WHERE email = 'jane.smith@company.com'), '2023-10-06', '2023-10-20', '2023-10-07', 180.50, '10880 Wilshire Blvd, Los Angeles');

INSERT INTO order_items (order_id, product_id, unit_price, quantity, discount) VALUES 
(1, (SELECT product_id FROM products WHERE product_sku = 'WDG-A-001'), 19.99, 10, 0.00),
(1, (SELECT product_id FROM products WHERE product_sku = 'SPR-S-501'), 4.99, 50, 0.05),
(2, (SELECT product_id FROM products WHERE product_sku = 'WDG-S-009'), 99.99, 2, 0.10),
(2, (SELECT product_id FROM products WHERE product_sku = 'GDT-P-101'), 149.50, 1, 0.00),
(3, (SELECT product_id FROM products WHERE product_sku = 'GDT-L-102'), 49.99, 5, 0.00),
(4, (SELECT product_id FROM products WHERE product_sku = 'WDG-B-002'), 29.99, 20, 0.15),
(4, (SELECT product_id FROM products WHERE product_sku = 'COG-P-201'), 12.50, 15, 0.00),
(5, (SELECT product_id FROM products WHERE product_sku = 'WDG-S-009'), 99.99, 10, 0.20),
(5, (SELECT product_id FROM products WHERE product_sku = 'GDT-P-101'), 149.50, 5, 0.20),
(5, (SELECT product_id FROM products WHERE product_sku = 'SPR-H-502'), 14.99, 100, 0.10),
(6, (SELECT product_id FROM products WHERE product_sku = 'COG-P-201'), 12.50, 200, 0.25);

UPDATE departments 
SET budget = budget + (
    SELECT COALESCE(SUM(salary) * 1.25, 0) 
    FROM employees 
    WHERE employees.dept_id = departments.dept_id
) 
WHERE dept_name IN ('Sales', 'Engineering', 'Marketing');

UPDATE employees
SET email = LOWER(TRIM(first_name) || '.' || TRIM(last_name) || '@company-global.com')
WHERE salary >= 60000.00;

UPDATE orders
SET freight = freight + (
    SELECT COALESCE(SUM(quantity * unit_price * (1.00 - discount)), 0) * 0.035
    FROM order_items
    WHERE order_items.order_id = orders.order_id
)
WHERE shipping_address IS NOT NULL;

REVOKE ALL ON TABLE departments FROM PUBLIC;
REVOKE ALL ON TABLE employees FROM PUBLIC;
REVOKE ALL ON TABLE customers FROM PUBLIC;
REVOKE ALL ON TABLE products FROM PUBLIC;
REVOKE ALL ON TABLE orders FROM PUBLIC;
REVOKE ALL ON TABLE order_items FROM PUBLIC;

GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE departments TO sales_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE employees TO sales_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE customers TO sales_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE products TO sales_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE orders TO sales_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE order_items TO sales_manager;

GRANT SELECT, INSERT, UPDATE ON TABLE customers TO sales_staff;
GRANT SELECT, INSERT, UPDATE ON TABLE orders TO sales_staff;
GRANT SELECT, INSERT, UPDATE ON TABLE order_items TO sales_staff;
GRANT SELECT ON TABLE products TO sales_staff;
GRANT SELECT ON TABLE employees TO sales_staff;
GRANT SELECT ON TABLE departments TO sales_staff;

GRANT SELECT ON TABLE departments TO analytics_user;
GRANT SELECT ON TABLE employees TO analytics_user;
GRANT SELECT ON TABLE customers TO analytics_user;
GRANT SELECT ON TABLE products TO analytics_user;
GRANT SELECT ON TABLE orders TO analytics_user;
GRANT SELECT ON TABLE order_items TO analytics_user;

GRANT USAGE, SELECT ON SEQUENCE departments_dept_id_seq TO sales_manager;
GRANT USAGE, SELECT ON SEQUENCE employees_emp_id_seq TO sales_manager;
GRANT USAGE, SELECT ON SEQUENCE customers_customer_id_seq TO sales_manager;
GRANT USAGE, SELECT ON SEQUENCE products_product_id_seq TO sales_manager;
GRANT USAGE, SELECT ON SEQUENCE orders_order_id_seq TO sales_manager;

GRANT USAGE, SELECT ON SEQUENCE customers_customer_id_seq TO sales_staff;
GRANT USAGE, SELECT ON SEQUENCE orders_order_id_seq TO sales_staff;