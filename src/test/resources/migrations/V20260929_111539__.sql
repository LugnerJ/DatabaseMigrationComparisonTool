CREATE FUNCTION clean_old_roles() RETURNS void AS $$
BEGIN
    IF EXISTS (SELECT 1 FROM pg_roles WHERE rolname = 'reporting_user') THEN
        EXECUTE 'REVOKE ALL PRIVILEGES ON SCHEMA public FROM reporting_user';
    END IF;
    IF EXISTS (SELECT 1 FROM pg_roles WHERE rolname = 'app_developer') THEN
        EXECUTE 'REVOKE ALL PRIVILEGES ON SCHEMA public FROM app_developer';
    END IF;
END;
$$ LANGUAGE plpgsql;

SELECT clean_old_roles();

DROP FUNCTION clean_old_roles();

DROP TABLE IF EXISTS employee_salary_analysis;
DROP TABLE IF EXISTS customer_analytics_report;
DROP TABLE IF EXISTS order_items;
DROP TABLE IF EXISTS orders;
DROP TABLE IF EXISTS products;
DROP TABLE IF EXISTS customers;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;

DROP USER IF EXISTS reporting_user;
DROP USER IF EXISTS app_developer;

CREATE USER reporting_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_developer WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE departments (
    dept_id SERIAL PRIMARY KEY,
    name VARCHAR(100) NOT NULL UNIQUE,
    budget NUMERIC(15, 2) NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    emp_id SERIAL PRIMARY KEY,
    dept_id INT NOT NULL,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) NOT NULL UNIQUE,
    hire_date DATE NOT NULL,
    salary NUMERIC(12, 2) NOT NULL,
    performance_score INT,
    CONSTRAINT fk_employees_departments FOREIGN KEY (dept_id) REFERENCES departments(dept_id) ON DELETE CASCADE
);

CREATE TABLE customers (
    customer_id SERIAL PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) NOT NULL UNIQUE,
    country VARCHAR(100) NOT NULL,
    registration_date DATE NOT NULL,
    loyalty_points INT DEFAULT 0
);

CREATE TABLE products (
    product_id SERIAL PRIMARY KEY,
    name VARCHAR(150) NOT NULL,
    sku VARCHAR(50) NOT NULL UNIQUE,
    price NUMERIC(10, 2) NOT NULL,
    stock_quantity INT NOT NULL,
    category VARCHAR(100) NOT NULL,
    description TEXT
);

CREATE TABLE orders (
    order_id SERIAL PRIMARY KEY,
    customer_id INT NOT NULL,
    order_date TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    total_amount NUMERIC(12, 2) DEFAULT 0.00,
    status VARCHAR(50) DEFAULT 'Pending',
    CONSTRAINT fk_orders_customers FOREIGN KEY (customer_id) REFERENCES customers(customer_id) ON DELETE CASCADE
);

CREATE TABLE order_items (
    item_id SERIAL PRIMARY KEY,
    order_id INT NOT NULL,
    product_id INT NOT NULL,
    quantity INT NOT NULL,
    unit_price NUMERIC(10, 2) NOT NULL,
    discount NUMERIC(5, 2) DEFAULT 0.00,
    CONSTRAINT fk_items_orders FOREIGN KEY (order_id) REFERENCES orders(order_id) ON DELETE CASCADE,
    CONSTRAINT fk_items_products FOREIGN KEY (product_id) REFERENCES products(product_id) ON DELETE CASCADE
);

INSERT INTO departments (name, budget) VALUES
('Executive Leadership and Global Strategy', 1500000.00),
('Research and Advanced Product Development', 2400000.00),
('Global Sales and Strategic Marketing', 3200000.00),
('Customer Success and Quality Assurance', 1200000.00),
('Human Resources and Talent Acquisition', 800000.00),
('Information Technology and DevOps infrastructure', 1900000.00);

INSERT INTO employees (dept_id, first_name, last_name, email, hire_date, salary, performance_score)
SELECT
    d.dept_id,
    e_data.first_name,
    e_data.last_name,
    LOWER(e_data.first_name || '.' || e_data.last_name || '@enterprise-corp.com') AS email,
    CAST(e_data.hire_date_str AS DATE),
    CAST(d.budget * e_data.budget_percentage AS NUMERIC(12, 2)) AS salary,
    e_data.performance_score
FROM departments d
JOIN (
    VALUES
    ('Executive Leadership and Global Strategy', 'Alice', 'Smith', '2020-01-15', 0.12, 9),
    ('Executive Leadership and Global Strategy', 'Bob', 'Johnson', '2021-03-22', 0.08, 8),
    ('Research and Advanced Product Development', 'Charlie', 'Williams', '2019-06-11', 0.07, 10),
    ('Research and Advanced Product Development', 'Diana', 'Brown', '2022-02-01', 0.05, 7),
    ('Global Sales and Strategic Marketing', 'Edward', 'Jones', '2018-11-30', 0.04, 8),
    ('Global Sales and Strategic Marketing', 'Fiona', 'Miller', '2020-08-14', 0.045, 9),
    ('Customer Success and Quality Assurance', 'George', 'Davis', '2021-09-05', 0.05, 6),
    ('Customer Success and Quality Assurance', 'Hannah', 'Garcia', '2022-11-20', 0.045, 8),
    ('Human Resources and Talent Acquisition', 'Ian', 'Rodriguez', '2017-05-12', 0.08, 9),
    ('Information Technology and DevOps infrastructure', 'Julia', 'Martinez', '2020-04-18', 0.06, 10),
    ('Information Technology and DevOps infrastructure', 'Kevin', 'Hernandez', '2021-12-01', 0.05, 7)
) AS e_data(dept_name, first_name, last_name, hire_date_str, budget_percentage, performance_score)
ON d.name = e_data.dept_name;

INSERT INTO customers (first_name, last_name, email, country, registration_date, loyalty_points)
VALUES
('Liam', 'Smith', 'liam.smith@example.com', 'USA', '2021-01-10', 150),
('Olivia', 'Johnson', 'olivia.johnson@example.uk', 'UK', '2021-03-15', 320),
('Noah', 'Command', 'noah.williams@example.ca', 'Canada', '2021-06-21', 45),
('Emma', 'Brown', 'emma.brown@example.au', 'Australia', '2021-08-05', 610),
('Oliver', 'Jones', 'oliver.jones@example.de', 'Germany', '2021-11-12', 120),
('Ava', 'Miller', 'ava.miller@example.fr', 'France', '2022-01-20', 85),
('Elijah', 'Davis', 'elijah.davis@example.com', 'USA', '2022-04-14', 300),
('Charlotte', 'Garcia', 'charlotte.garcia@example.es', 'Spain', '2022-07-02', 190),
('William', 'Rodriguez', 'william.rodriguez@example.mx', 'Mexico', '2022-09-18', 50),
('Sophia', 'Martinez', 'sophia.martinez@example.com', 'USA', '2022-10-30', 410);

INSERT INTO products (name, sku, price, stock_quantity, category, description)
VALUES
('Enterprise Cloud Suite License', 'SW-CLOUD-ENT-001', 1200.00, 500, 'Software', 'Full enterprise suite for cloud collaboration and storage.'),
('Developer Pro IDE Subscription', 'SW-IDE-PRO-102', 350.00, 1500, 'Software', 'Advanced integrated development environment for professional developers.'),
('Ultra-Wide 34-Inch Developer Monitor', 'HW-MON-UW34-05', 550.00, 120, 'Hardware', '34-inch curved monitor with high color accuracy and multiple inputs.'),
('Ergonomic Mechanical Keyboard', 'HW-KEY-MECH-09', 145.00, 350, 'Hardware', 'Tactile mechanical keyboard with customizable RGB backlighting.'),
('AI Copilot Assistant Monthly Sub', 'SW-AI-COP-03', 20.00, 99999, 'Software', 'AI-driven code completion and productivity assistant.'),
('High-Speed Router Enterprise Edition', 'HW-NET-RTR-77', 890.00, 45, 'Hardware', 'Tri-band gigabit router with advanced security features.');

INSERT INTO orders (customer_id, order_date, status)
SELECT
    c.customer_id,
    CAST(o_data.order_date_str AS TIMESTAMP WITH TIME ZONE),
    o_data.status
FROM customers c
JOIN (
    VALUES
    ('liam.smith@example.com', '2022-02-15 10:30:00+00', 'Completed'),
    ('olivia.johnson@example.uk', '2022-03-18 14:22:00+00', 'Completed'),
    ('emma.brown@example.au', '2022-08-10 09:15:00+00', 'Completed'),
    ('oliver.jones@example.de', '2022-12-01 16:45:00+00', 'Processing'),
    ('elijah.davis@example.com', '2023-01-22 11:00:00+00', 'Completed'),
    ('sophia.martinez@example.com', '2023-03-05 13:10:00+00', 'Pending')
) AS o_data(email, order_date_str, status)
ON c.email = o_data.email;

INSERT INTO order_items (order_id, product_id, quantity, unit_price, discount)
SELECT
    o.order_id,
    p.product_id,
    item_raw.quantity,
    p.price,
    CASE
        WHEN c.country IN ('USA', 'Canada') THEN 0.05
        WHEN c.country = 'Germany' THEN 0.10
        ELSE 0.00
    END AS discount
FROM orders o
JOIN customers c ON o.customer_id = c.customer_id
JOIN (
    VALUES
    ('liam.smith@example.com', '2022-02-15 10:30:00+00', 'SW-CLOUD-ENT-001', 2),
    ('liam.smith@example.com', '2022-02-15 10:30:00+00', 'HW-KEY-MECH-09', 1),
    ('olivia.johnson@example.uk', '2022-03-18 14:22:00+00', 'SW-IDE-PRO-102', 5),
    ('olivia.johnson@example.uk', '2022-03-18 14:22:00+00', 'HW-MON-UW34-05', 2),
    ('emma.brown@example.au', '2022-08-10 09:15:00+00', 'SW-AI-COP-03', 12),
    ('oliver.jones@example.de', '2022-12-01 16:45:00+00', 'HW-NET-RTR-77', 1),
    ('elijah.davis@example.com', '2023-01-22 11:00:00+00', 'SW-CLOUD-ENT-001', 1),
    ('elijah.davis@example.com', '2023-01-22 11:00:00+00', 'HW-MON-UW34-05', 1),
    ('sophia.martinez@example.com', '2023-03-05 13:10:00+00', 'SW-IDE-PRO-102', 2)
) AS item_raw(email, order_date_str, sku, quantity)
ON c.email = item_raw.email AND o.order_date = CAST(item_raw.order_date_str AS TIMESTAMP WITH TIME ZONE)
JOIN products p ON p.sku = item_raw.sku;

UPDATE orders o
SET total_amount = (
    SELECT COALESCE(SUM(oi.quantity * oi.unit_price * (1.00 - oi.discount)), 0.00)
    FROM order_items oi
    WHERE oi.order_id = o.order_id
);

ALTER TABLE customers ADD COLUMN last_active_date TIMESTAMP WITH TIME ZONE;
ALTER TABLE customers ADD COLUMN preferred_language VARCHAR(10) DEFAULT 'en';

UPDATE customers c
SET last_active_date = (
    SELECT MAX(o.order_date)
    FROM orders o
    WHERE o.customer_id = c.customer_id
);

UPDATE customers
SET last_active_date = registration_date + INTERVAL '30 days'
WHERE last_active_date IS NULL;

CREATE TABLE customer_analytics_report (
    report_id SERIAL PRIMARY KEY,
    customer_id INT NOT NULL,
    total_spent NUMERIC(15, 4),
    average_discount NUMERIC(5, 4),
    order_count INT,
    customer_tier VARCHAR(50),
    generated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT fk_analytics_customer FOREIGN KEY (customer_id) REFERENCES customers(customer_id) ON DELETE CASCADE
);

INSERT INTO customer_analytics_report (customer_id, total_spent, average_discount, order_count, customer_tier)
WITH customer_metrics AS (
    SELECT
        c.customer_id,
        COALESCE(SUM(o.total_amount), 0.00) AS total_spent,
        COALESCE(AVG(oi.discount), 0.00) AS average_discount,
        COUNT(DISTINCT o.order_id) AS order_count
    FROM customers c
    LEFT JOIN orders o ON c.customer_id = o.customer_id
    LEFT JOIN order_items oi ON o.order_id = oi.order_id
    GROUP BY c.customer_id
),
ranked_metrics AS (
    SELECT
        customer_id,
        total_spent,
        average_discount,
        order_count,
        PERCENT_RANK() OVER (ORDER BY total_spent DESC) AS spend_percentile
    FROM customer_metrics
)
SELECT
    customer_id,
    total_spent,
    average_discount,
    order_count,
    CASE
        WHEN spend_percentile <= 0.20 AND total_spent > 0 THEN 'Platinum Elite Tier'
        WHEN spend_percentile <= 0.50 AND total_spent > 0 THEN 'Gold Preferred Tier'
        WHEN total_spent > 0 THEN 'Silver Member Tier'
        ELSE 'Standard Registrant'
    END AS customer_tier
FROM ranked_metrics;

CREATE TABLE employee_salary_analysis (
    analysis_id SERIAL PRIMARY KEY,
    emp_id INT NOT NULL,
    department_name VARCHAR(100),
    salary NUMERIC(12, 2),
    dept_budget NUMERIC(15, 2),
    salary_to_budget_ratio NUMERIC(5, 4),
    salary_rank_in_dept INT,
    is_above_dept_average BOOLEAN,
    CONSTRAINT fk_analysis_employee FOREIGN KEY (emp_id) REFERENCES employees(emp_id) ON DELETE CASCADE
);

INSERT INTO employee_salary_analysis (
    emp_id,
    department_name,
    salary,
    dept_budget,
    salary_to_budget_ratio,
    salary_rank_in_dept,
    is_above_dept_average
)
WITH dept_stats AS (
    SELECT
        d.dept_id,
        d.name AS dept_name,
        d.budget AS dept_budget,
        AVG(e.salary) OVER (PARTITION BY d.dept_id) AS avg_dept_salary
    FROM departments d
    LEFT JOIN employees e ON d.dept_id = e.dept_id
),
employee_rankings AS (
    SELECT
        e.emp_id,
        e.salary,
        ds.dept_name,
        ds.dept_budget,
        ds.avg_dept_salary,
        CASE
            WHEN ds.dept_budget > 0 THEN CAST(e.salary / ds.dept_budget AS NUMERIC(5, 4))
            ELSE 0.0000
        END AS budget_ratio,
        ROW_NUMBER() OVER (PARTITION BY e.dept_id ORDER BY e.salary DESC) AS salary_rank
    FROM employees e
    JOIN dept_stats ds ON e.dept_id = ds.dept_id
)
SELECT
    er.emp_id,
    er.dept_name,
    er.salary,
    er.dept_budget,
    er.budget_ratio,
    er.salary_rank,
    CASE
        WHEN er.salary > er.avg_dept_salary THEN TRUE
        ELSE FALSE
    END AS is_above_dept_average
FROM employee_rankings er;

GRANT USAGE ON SCHEMA public TO reporting_user;
GRANT USAGE ON SCHEMA public TO app_developer;

GRANT SELECT ON ALL TABLES IN SCHEMA public TO reporting_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO app_developer;
GRANT USAGE, SELECT, UPDATE ON ALL SEQUENCES IN SCHEMA public TO app_developer;