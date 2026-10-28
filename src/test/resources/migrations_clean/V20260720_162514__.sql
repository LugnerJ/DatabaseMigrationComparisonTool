DROP VIEW IF EXISTS analytics.v_employee_perf_summary;
DROP VIEW IF EXISTS analytics.v_detailed_sales_report;
DROP TABLE IF EXISTS analytics.monthly_sales_summary;
DROP TABLE IF EXISTS e_commerce.order_items;
DROP TABLE IF EXISTS e_commerce.orders;
DROP TABLE IF EXISTS e_commerce.products;
DROP TABLE IF EXISTS e_commerce.customers;
DROP TABLE IF EXISTS hr.salaries;
DROP TABLE IF EXISTS hr.employees;
DROP TABLE IF EXISTS hr.departments;
DROP SCHEMA IF EXISTS analytics;
DROP SCHEMA IF EXISTS e_commerce;
DROP SCHEMA IF EXISTS hr;

DROP USER IF EXISTS erp_admin;
DROP USER IF EXISTS erp_analyst;

CREATE SCHEMA hr;
CREATE SCHEMA e_commerce;
CREATE SCHEMA analytics;

CREATE USER erp_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER erp_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE hr.departments (
    department_id UUID PRIMARY KEY,
    department_name VARCHAR(150) NOT NULL UNIQUE,
    budget NUMERIC(15, 2) NOT NULL CHECK (budget > 0),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP NOT NULL,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP NOT NULL
);

CREATE TABLE hr.employees (
    employee_id UUID PRIMARY KEY,
    department_id UUID REFERENCES hr.departments(department_id),
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) NOT NULL UNIQUE,
    author_hire_date DATE DEFAULT CURRENT_DATE,
    hire_date DATE NOT NULL,
    is_active BOOLEAN DEFAULT TRUE NOT NULL,
    performance_score INTEGER DEFAULT 3 CHECK (performance_score >= 1 AND performance_score <= 5),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP NOT NULL
);

CREATE TABLE hr.salaries (
    salary_id UUID PRIMARY KEY,
    employee_id UUID REFERENCES hr.employees(employee_id) ON DELETE CASCADE,
    base_salary NUMERIC(12, 2) NOT NULL CHECK (base_salary > 0),
    bonus NUMERIC(12, 2) DEFAULT 0.00 CHECK (bonus >= 0),
    effective_date DATE NOT NULL,
    is_current BOOLEAN DEFAULT TRUE NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP NOT NULL
);

CREATE TABLE e_commerce.customers (
    customer_id UUID PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) NOT NULL UNIQUE,
    phone_number VARCHAR(50),
    date_of_birth DATE,
    loyalty_points INTEGER DEFAULT 0 NOT NULL CHECK (loyalty_points >= 0),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP NOT NULL
);

CREATE TABLE e_commerce.products (
    product_id UUID PRIMARY KEY,
    sku VARCHAR(100) NOT NULL UNIQUE,
    product_name VARCHAR(255) NOT NULL,
    description TEXT,
    price NUMERIC(10, 2) NOT NULL CHECK (price >= 0),
    stock_quantity INTEGER NOT NULL DEFAULT 0 CHECK (stock_quantity >= 0),
    is_available BOOLEAN DEFAULT TRUE NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP NOT NULL
);

CREATE TABLE e_commerce.orders (
    order_id UUID PRIMARY KEY,
    customer_id UUID REFERENCES e_commerce.customers(customer_id),
    order_date TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP NOT NULL,
    order_status VARCHAR(50) DEFAULT 'Pending' CHECK (order_status IN ('Pending', 'Processing', 'Shipped', 'Delivered', 'Cancelled')),
    total_amount NUMERIC(12, 2) DEFAULT 0.00 NOT NULL CHECK (total_amount >= 0),
    shipping_address TEXT NOT NULL,
    billing_address TEXT NOT NULL
);

CREATE TABLE e_commerce.order_items (
    order_item_id UUID PRIMARY KEY,
    order_id UUID REFERENCES e_commerce.orders(order_id) ON DELETE CASCADE,
    product_id UUID REFERENCES e_commerce.products(product_id),
    quantity INTEGER NOT NULL CHECK (quantity > 0),
    unit_price NUMERIC(10, 2) NOT NULL CHECK (unit_price >= 0),
    discount_amount NUMERIC(10, 2) DEFAULT 0.00 NOT NULL CHECK (discount_amount >= 0),
    total_item_price NUMERIC(12, 2) NOT NULL
);

CREATE TABLE analytics.monthly_sales_summary (
    summary_id UUID PRIMARY KEY,
    year_month VARCHAR(7) NOT NULL,
    total_sales NUMERIC(15, 2) DEFAULT 0.00,
    total_orders INTEGER DEFAULT 0,
    unique_customers INTEGER DEFAULT 0,
    last_updated TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP NOT NULL
);

CREATE VIEW analytics.v_detailed_sales_report AS
SELECT
    o.order_id,
    o.order_date,
    o.order_status,
    c.customer_id,
    CONCAT(c.last_name, ', ', c.first_name) AS customer_name,
    c.email AS customer_email,
    p.product_id,
    p.sku AS product_sku,
    p.product_name,
    oi.quantity,
    oi.unit_price,
    oi.discount_amount,
    oi.total_item_price,
    ((oi.quantity * p.price) - oi.discount_amount) AS calculated_gross_amount,
    CASE
        WHEN oi.total_item_price > 1000 THEN 'Platinum Tier'
        WHEN oi.total_item_price BETWEEN 500 AND 1000 THEN 'Gold Tier'
        WHEN oi.total_item_price BETWEEN 100 AND 499.99 THEN 'Silver Tier'
        ELSE 'Bronze Tier'
    END AS transaction_tier,
    EXTRACT(YEAR FROM o.order_date) AS order_year,
    EXTRACT(MONTH FROM o.order_date) AS order_month,
    ROW_NUMBER() OVER (PARTITION BY c.customer_id ORDER BY o.order_date DESC) AS customer_order_sequence,
    COALESCE(c.loyalty_points, 0) AS customer_loyalty_standing
FROM e_commerce.orders o
JOIN e_commerce.customers c ON o.customer_id = c.customer_id
JOIN e_commerce.order_items oi ON o.order_id = oi.order_id
JOIN e_commerce.products p ON oi.product_id = p.product_id;

CREATE VIEW analytics.v_employee_perf_summary AS
SELECT
    d.department_name,
    COUNT(e.employee_id) AS total_employees,
    ROUND(AVG(e.performance_score), 2) AS average_performance,
    SUM(s.base_salary) AS total_base_payroll,
    SUM(s.bonus) AS total_payroll_bonuses,
    ROUND(AVG(s.base_salary + s.bonus), 2) AS average_total_compensation,
    MIN(s.base_salary) AS lowest_salary,
    MAX(s.base_salary) AS highest_salary,
    STDDEV(s.base_salary) AS salary_standard_deviation,
    SUM(s.base_salary + s.bonus) FILTER (WHERE e.performance_score >= 4) AS high_performer_cost
FROM hr.employees e
JOIN hr.departments d ON e.department_id = d.department_id
LEFT JOIN hr.salaries s ON e.employee_id = s.employee_id AND s.is_current = TRUE
WHERE e.is_active = TRUE
GROUP BY d.department_name, d.budget
HAVING SUM(s.base_salary) < d.budget;

INSERT INTO hr.departments (department_id, department_name, budget)
VALUES
('00000000-0000-0000-0000-000000000101', 'Engineering', 1500000.00),
('00000000-0000-0000-0000-000000000102', 'Sales', 950000.00),
('00000000-0000-0000-0000-000000000103', 'Marketing', 600000.00),
('00000000-0000-0000-0000-000000000104', 'Human Resources', 450000.00);

INSERT INTO hr.employees (employee_id, department_id, first_name, last_name, email, hire_date, performance_score)
VALUES
('00000000-0000-0000-0000-000000000201', '00000000-0000-0000-0000-000000000101', 'Alice', 'Smith', 'alice.smith@enterprise.com', '2021-03-15', 5),
('00000000-0000-0000-0000-000000000202', '00000000-0000-0000-0000-000000000101', 'Bob', 'Jones', 'bob.jones@enterprise.com', '2022-06-01', 4),
('00000000-0000-0000-0000-000000000203', '00000000-0000-0000-0000-000000000102', 'Charlie', 'Brown', 'charlie.brown@enterprise.com', '2020-01-10', 3),
('00000000-0000-0000-0000-000000000204', '00000000-0000-0000-0000-000000000103', 'Diana', 'Prince', 'diana.prince@enterprise.com', '2023-01-15', 5),
('00000000-0000-0000-0000-000000000205', '00000000-0000-0000-0000-000000000104', 'Evan', 'Wright', 'evan.wright@enterprise.com', '2021-11-20', 4);

INSERT INTO hr.salaries (salary_id, employee_id, base_salary, bonus, effective_date, is_current)
VALUES
('00000000-0000-0000-0000-000000000301', '00000000-0000-0000-0000-000000000201', 120000.00, 15000.00, '2021-03-15', TRUE),
('00000000-0000-0000-0000-000000000302', '00000000-0000-0000-0000-000000000202', 95000.00, 8000.00, '2022-06-01', TRUE),
('00000000-0000-0000-0000-000000000303', '00000000-0000-0000-0000-000000000203', 85000.00, 20000.00, '2020-01-10', TRUE),
('00000000-0000-0000-0000-000000000304', '00000000-0000-0000-0000-000000000204', 75000.00, 5000.00, '2023-01-15', TRUE),
('00000000-0000-0000-0000-000000000305', '00000000-0000-0000-0000-000000000205', 65000.00, 3000.00, '2021-11-20', TRUE);

INSERT INTO e_commerce.customers (customer_id, first_name, last_name, email, phone_number, loyalty_points)
VALUES
('00000000-0000-0000-0000-000000000401', 'John', 'Doe', 'john.doe@gmail.com', '1-555-0199', 150),
('00000000-0000-0000-0000-000000000402', 'Jane', 'Miller', 'jane.miller@yahoo.com', '1-555-0144', 320),
('00000000-0000-0000-0000-000000000403', 'Robert', 'Taylor', 'robert.t@outlook.com', NULL, 50);

INSERT INTO e_commerce.products (product_id, sku, product_name, description, price, stock_quantity)
VALUES
('00000000-0000-0000-0000-000000000501', 'SKU-LAP-001', 'Enterprise Laptop X1', 'High-end developer laptop with 32GB RAM', 1499.99, 50),
('00000000-0000-0000-0000-000000000502', 'SKU-MON-002', 'UltraWide Monitor 34', '34-inch curved productivity monitor', 449.99, 120),
('00000000-0000-0000-0000-000000000503', 'SKU-KEY-003', 'Mechanical Keyboard', 'Tactile wireless mechanical keyboard', 129.99, 200);

INSERT INTO e_commerce.orders (order_id, customer_id, order_status, total_amount, shipping_address, billing_address)
VALUES
('00000000-0000-0000-0000-000000000601', '00000000-0000-0000-0000-000000000401', 'Delivered', 1949.98, '123 Main St, Springfield', '123 Main St, Springfield'),
('00000000-0000-0000-0000-000000000602', '00000000-0000-0000-0000-000000000402', 'Processing', 579.98, '456 Oak Rd, Metropolis', '456 Oak Rd, Metropolis');

INSERT INTO e_commerce.order_items (order_item_id, order_id, product_id, quantity, unit_price, discount_amount, total_item_price)
VALUES
('00000000-0000-0000-0000-000000000701', '00000000-0000-0000-0000-000000000601', '00000000-0000-0000-0000-000000000501', 1, 1499.99, 0.00, 1499.99),
('00000000-0000-0000-0000-000000000702', '00000000-0000-0000-0000-000000000601', '00000000-0000-0000-0000-000000000502', 1, 449.99, 0.00, 449.99),
('00000000-0000-0000-0000-000000000703', '00000000-0000-0000-0000-000000000602', '00000000-0000-0000-0000-000000000502', 1, 449.99, 0.00, 449.99),
('00000000-0000-0000-0000-000000000704', '00000000-0000-0000-0000-000000000602', '00000000-0000-0000-0000-000000000503', 1, 129.99, 0.00, 129.99);

INSERT INTO analytics.monthly_sales_summary (summary_id, year_month, total_sales, total_orders, unique_customers)
SELECT
    gen_random_uuid(),
    TO_CHAR(order_date, 'YYYY-MM') AS year_month,
    SUM(total_amount) AS total_sales,
    COUNT(order_id) AS total_orders,
    COUNT(DISTINCT customer_id) AS unique_customers
FROM e_commerce.orders
GROUP BY TO_CHAR(order_date, 'YYYY-MM');

ALTER TABLE e_commerce.customers ADD COLUMN last_login_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE hr.employees ADD COLUMN middle_name VARCHAR(100);

REVOKE ALL ON SCHEMA hr, e_commerce, analytics FROM PUBLIC;

GRANT USAGE ON SCHEMA hr TO erp_admin;
GRANT USAGE ON SCHEMA e_commerce TO erp_admin;
GRANT USAGE ON SCHEMA analytics TO erp_admin;

GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA hr TO erp_admin;
GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA e_commerce TO erp_admin;
GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA analytics TO erp_admin;

GRANT USAGE ON SCHEMA analytics TO erp_analyst;
GRANT USAGE ON SCHEMA e_commerce TO erp_analyst;

GRANT SELECT ON ALL TABLES IN SCHEMA analytics TO erp_analyst;
GRANT SELECT ON e_commerce.products TO erp_analyst;
GRANT SELECT ON e_commerce.orders TO erp_analyst;