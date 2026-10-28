DROP TABLE IF EXISTS order_items;
DROP TABLE IF EXISTS inventory_log;
DROP TABLE IF EXISTS orders;
DROP TABLE IF EXISTS products;
DROP TABLE IF EXISTS categories;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS customers;

CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    department_name VARCHAR(150) NOT NULL UNIQUE,
    budget NUMERIC(15, 2) NOT NULL DEFAULT 100000.00,
    description TEXT,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT chk_dept_budget CHECK (budget >= 10000.00)
);

CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    department_id INTEGER REFERENCES departments(department_id) ON DELETE RESTRICT,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) NOT NULL UNIQUE,
    salary NUMERIC(12, 2) NOT NULL,
    hire_date DATE NOT NULL DEFAULT CURRENT_DATE,
    performance_score INTEGER DEFAULT 3,
    CONSTRAINT chk_emp_salary CHECK (salary > 15000.00),
    CONSTRAINT chk_emp_performance CHECK (performance_score BETWEEN 1 AND 5)
);

CREATE TABLE categories (
    category_id SERIAL PRIMARY KEY,
    category_name VARCHAR(100) NOT NULL,
    parent_category_id INTEGER REFERENCES categories(category_id) ON DELETE RESTRICT,
    is_active BOOLEAN NOT NULL DEFAULT TRUE,
    CONSTRAINT chk_cat_name_len CHECK (char_length(category_name) >= 3)
);

CREATE TABLE products (
    product_id SERIAL PRIMARY KEY,
    category_id INTEGER REFERENCES categories(category_id) ON DELETE RESTRICT,
    sku VARCHAR(50) NOT NULL UNIQUE,
    product_name VARCHAR(200) NOT NULL,
    description TEXT,
    price NUMERIC(10, 2) NOT NULL,
    cost NUMERIC(10, 2) NOT NULL,
    stock_quantity INTEGER NOT NULL DEFAULT 0,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT chk_prod_price_positive CHECK (price >= 0.00),
    CONSTRAINT chk_prod_cost_positive CHECK (cost >= 0.00),
    CONSTRAINT chk_prod_profitability CHECK (price >= cost)
);

CREATE TABLE customers (
    customer_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) NOT NULL UNIQUE,
    phone_number VARCHAR(50),
    loyalty_points INTEGER DEFAULT 0,
    date_registered TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT chk_cust_loyalty CHECK (loyalty_points >= 0)
);

CREATE TABLE orders (
    order_id SERIAL PRIMARY KEY,
    customer_id INTEGER REFERENCES customers(customer_id) ON DELETE RESTRICT,
    order_date TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    total_amount NUMERIC(12, 2) NOT NULL DEFAULT 0.00,
    shipping_address TEXT NOT NULL,
    order_status VARCHAR(50) NOT NULL DEFAULT 'Pending',
    CONSTRAINT chk_ord_total CHECK (total_amount >= 0.00)
);

CREATE TABLE order_items (
    order_item_id SERIAL PRIMARY KEY,
    order_id INTEGER REFERENCES orders(order_id) ON DELETE CASCADE,
    product_id INTEGER REFERENCES products(product_id) ON DELETE RESTRICT,
    quantity INTEGER NOT NULL,
    price_per_unit NUMERIC(10, 2) NOT NULL,
    discount NUMERIC(5, 2) DEFAULT 0.00,
    CONSTRAINT chk_item_qty CHECK (quantity > 0),
    CONSTRAINT chk_item_price CHECK (price_per_unit >= 0.00),
    CONSTRAINT chk_item_discount CHECK (discount >= 0.00 AND discount <= 100.00)
);

CREATE TABLE inventory_log (
    log_id SERIAL PRIMARY KEY,
    product_id INTEGER REFERENCES products(product_id) ON DELETE CASCADE,
    quantity_changed INTEGER NOT NULL,
    change_type VARCHAR(50) NOT NULL,
    logged_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT chk_inv_qty CHECK (quantity_changed <> 0)
);

INSERT INTO departments (department_name, budget, description)
VALUES
('Executive Management', (150000.00 * 3.14159 / 2.0) + 50000.00, 'Responsible for high-level company direction and strategic planning across all global sectors'),
('Research and Development', (250000.00 * sqrt(2.0)) + 75000.00, 'Focused on inventing new products, prototyping next-generation technologies, and researching core market advancements'),
('Sales and Marketing', (120000.00 * ln(100.0)) + 30000.00, 'Tasked with expanding customer acquisition, managing public relations campaigns, and executing modern digital strategies'),
('Customer Success', (80000.00 * exp(0.5)) + 15000.00, 'Dedicated to resolving client inquiries, post-purchase onboarding, and maximizing lifetime value retention rates');

INSERT INTO employees (department_id, first_name, last_name, email, salary, hire_date, performance_score)
VALUES
(1, 'Alexander', 'Hamilton', 'a.hamilton@enterprise-solutions.com', (120000.00 * 1.15) + (5000.00 * random()), CURRENT_DATE - INTERVAL '5 years', 5),
(1, 'Elizabeth', 'Schuyler', 'e.schuyler@enterprise-solutions.com', (115000.00 * 1.10) + (3000.00 * random()), CURRENT_DATE - INTERVAL '4 years', 4),
(2, 'Nikola', 'Tesla', 'n.tesla@enterprise-solutions.com', (140000.00 * 1.25) + (10000.00 * random()), CURRENT_DATE - INTERVAL '3 years', 5),
(2, 'Marie', 'Curie', 'm.curie@enterprise-solutions.com', (135000.00 * 1.20) + (8000.00 * random()), CURRENT_DATE - INTERVAL '2 years', 5),
(3, 'David', 'Ogilvy', 'd.ogilvy@enterprise-solutions.com', (95000.00 * 1.05) + (2000.00 * random()), CURRENT_DATE - INTERVAL '6 years', 4),
(4, 'Florence', 'Nightingale', 'f.nightingale@enterprise-solutions.com', (85000.00 * 1.08) + (1500.00 * random()), CURRENT_DATE - INTERVAL '1 year', 4);

UPDATE employees
SET salary = salary * (
    CASE
        WHEN performance_score = 5 THEN 1.15 + ((SELECT budget FROM departments WHERE departments.department_id = employees.department_id) / 10000000.00)
        WHEN performance_score = 4 THEN 1.08 + ((SELECT budget FROM departments WHERE departments.department_id = employees.department_id) / 15000000.00)
        WHEN performance_score = 3 THEN 1.03
        ELSE 1.00
    END
)
WHERE hire_date < CURRENT_DATE - INTERVAL '2 years';

INSERT INTO categories (category_name, parent_category_id, is_active)
VALUES
('Electronics', NULL, TRUE);

INSERT INTO categories (category_name, parent_category_id, is_active)
VALUES
('Computers & Laptops', (SELECT category_id FROM categories WHERE category_name = 'Electronics' LIMIT 1), TRUE),
('Smartphones & Accessories', (SELECT category_id FROM categories WHERE category_name = 'Electronics' LIMIT 1), TRUE);

INSERT INTO categories (category_name, parent_category_id, is_active)
VALUES
('Home Appliances', NULL, TRUE);

INSERT INTO categories (category_name, parent_category_id, is_active)
VALUES
('Kitchen Tools', (SELECT category_id FROM categories WHERE category_name = 'Home Appliances' LIMIT 1), TRUE);

INSERT INTO products (category_id, sku, product_name, description, price, cost, stock_quantity)
VALUES
((SELECT category_id FROM categories WHERE category_name = 'Computers & Laptops' LIMIT 1), 'SKU-COMP-001', 'QuantumBook Pro 15', 'High performance quantum-enhanced laptop with 32GB RAM and 1TB SSD storage architecture.', 2499.99, 1500.00, 45),
((SELECT category_id FROM categories WHERE category_name = 'Computers & Laptops' LIMIT 1), 'SKU-COMP-002', 'MiniStation X7', 'Compact desktop workstation featuring dedicated cooling and octacore computing units.', 1299.50, 800.00, 30),
((SELECT category_id FROM categories WHERE category_name = 'Smartphones & Accessories' LIMIT 1), 'SKU-MOB-001', 'AetherPhone 12', 'Sub-millimeter wave communication smartphone with holographic projection modules.', 999.00, 550.00, 120),
((SELECT category_id FROM categories WHERE category_name = 'Kitchen Tools' LIMIT 1), 'SKU-KIT-001', 'ThermalBrew Elite', 'Multi-zone smart coffee maker with remote temperature profile calibration.', 189.95, 95.00, 60);

INSERT INTO customers (first_name, last_name, email, phone_number, loyalty_points)
VALUES
('Thomas', 'Jefferson', 't.jefferson@monticello.org', '+1-555-1776', 150),
('Ada', 'Lovelace', 'ada.lovelace@analytical.engine', '+44-20-1843', 450),
('Grace', 'Hopper', 'grace.hopper@cobol.gov', '+1-703-1947', 320);

INSERT INTO orders (customer_id, order_date, total_amount, shipping_address, order_status)
VALUES
((SELECT customer_id FROM customers WHERE email = 't.jefferson@monticello.org'), CURRENT_TIMESTAMP - INTERVAL '15 days', 2499.99, '931 Thomas Jefferson Parkway, Charlottesville, VA 22902', 'Delivered'),
((SELECT customer_id FROM customers WHERE email = 'ada.lovelace@analytical.engine'), CURRENT_TIMESTAMP - INTERVAL '10 days', 1188.95, '10 St James''s Square, London, SW1Y 4PD, United Kingdom', 'Delivered'),
((SELECT customer_id FROM customers WHERE email = 'grace.hopper@cobol.gov'), CURRENT_TIMESTAMP - INTERVAL '2 days', 999.00, 'Arlington National Cemetery, Arlington, VA 22211', 'Processing');

INSERT INTO order_items (order_id, product_id, quantity, price_per_unit, discount)
VALUES
((SELECT order_id FROM orders WHERE customer_id = (SELECT customer_id FROM customers WHERE email = 't.jefferson@monticello.org') LIMIT 1), (SELECT product_id FROM products WHERE sku = 'SKU-COMP-001'), 1, 2499.99, 0.00),
((SELECT order_id FROM orders WHERE customer_id = (SELECT customer_id FROM customers WHERE email = 'ada.lovelace@analytical.engine') LIMIT 1), (SELECT product_id FROM products WHERE sku = 'SKU-MOB-001'), 1, 999.00, 5.00),
((SELECT order_id FROM orders WHERE customer_id = (SELECT customer_id FROM customers WHERE email = 'ada.lovelace@analytical.engine') LIMIT 1), (SELECT product_id FROM products WHERE sku = 'SKU-KIT-001'), 1, 189.95, 0.00),
((SELECT order_id FROM orders WHERE customer_id = (SELECT customer_id FROM customers WHERE email = 'grace.hopper@cobol.gov') LIMIT 1), (SELECT product_id FROM products WHERE sku = 'SKU-MOB-001'), 1, 999.00, 0.00);

WITH customer_spend AS (
    SELECT
        o.customer_id,
        SUM(oi.quantity * oi.price_per_unit * (1.0 - (oi.discount / 100.0))) AS total_spent,
        DENSE_RANK() OVER (ORDER BY SUM(oi.quantity * oi.price_per_unit * (1.0 - (oi.discount / 100.0))) DESC) AS spend_rank
    FROM orders o
    JOIN order_items oi ON o.order_id = oi.order_id
    GROUP BY o.customer_id
)
UPDATE customers
SET loyalty_points = loyalty_points + CAST(
    CASE
        WHEN customer_spend.spend_rank = 1 THEN (customer_spend.total_spent * 0.10)
        WHEN customer_spend.spend_rank = 2 THEN (customer_spend.total_spent * 0.05)
        ELSE (customer_spend.total_spent * 0.02)
    END AS INTEGER
)
FROM customer_spend
WHERE customers.customer_id = customer_spend.customer_id;

ALTER TABLE orders ADD COLUMN tracking_number VARCHAR(100);
ALTER TABLE orders ADD COLUMN estimated_delivery TIMESTAMP WITH TIME ZONE;
ALTER TABLE products ADD COLUMN is_discontinued BOOLEAN DEFAULT FALSE;

REVOKE ALL ON ALL TABLES IN SCHEMA public FROM public;
REVOKE ALL ON ALL SEQUENCES IN SCHEMA public FROM public;

DROP ROLE IF EXISTS report_reader;
DROP ROLE IF EXISTS migration_admin;

CREATE ROLE report_reader WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE migration_admin WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT ON ALL TABLES IN SCHEMA public TO report_reader;
GRANT SELECT ON ALL SEQUENCES IN SCHEMA public TO report_reader;

GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO migration_admin;
GRANT USAGE, SELECT, UPDATE ON ALL SEQUENCES IN SCHEMA public TO migration_admin;