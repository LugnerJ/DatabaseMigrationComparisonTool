DROP VIEW IF EXISTS corporate_financial_performance_matrix;
DROP VIEW IF EXISTS customer_lifetime_value_analysis;
DROP VIEW IF EXISTS product_inventory_health_check;
DROP TABLE IF EXISTS order_items;
DROP TABLE IF EXISTS orders;
DROP TABLE IF EXISTS inventory_log;
DROP TABLE IF EXISTS products;
DROP TABLE IF EXISTS categories;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS customers;

CREATE TABLE customers (
    customer_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) NOT NULL UNIQUE,
    phone VARCHAR(50),
    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE departments (
    dept_id SERIAL PRIMARY KEY,
    name VARCHAR(150) NOT NULL UNIQUE,
    budget NUMERIC(15, 2) NOT NULL DEFAULT 100000.00,
    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    emp_id SERIAL PRIMARY KEY,
    dept_id INTEGER REFERENCES departments(dept_id),
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) NOT NULL UNIQUE,
    salary NUMERIC(12, 2) NOT NULL,
    hire_date DATE NOT NULL DEFAULT CURRENT_DATE
);

CREATE TABLE categories (
    category_id SERIAL PRIMARY KEY,
    name VARCHAR(100) NOT NULL UNIQUE,
    description TEXT
);

CREATE TABLE products (
    product_id SERIAL PRIMARY KEY,
    category_id INTEGER REFERENCES categories(category_id),
    name VARCHAR(200) NOT NULL,
    description TEXT,
    price NUMERIC(10, 2) NOT NULL,
    stock_qty INTEGER NOT NULL DEFAULT 0,
    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE inventory_log (
    log_id SERIAL PRIMARY KEY,
    product_id INTEGER REFERENCES products(product_id),
    quantity_change INTEGER NOT NULL,
    change_reason VARCHAR(255) NOT NULL,
    change_date TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE orders (
    order_id SERIAL PRIMARY KEY,
    customer_id INTEGER REFERENCES customers(customer_id),
    employee_id INTEGER REFERENCES employees(emp_id),
    order_date TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    status VARCHAR(50) NOT NULL DEFAULT 'Pending'
);

CREATE TABLE order_items (
    order_item_id SERIAL PRIMARY KEY,
    order_id INTEGER REFERENCES orders(order_id),
    product_id INTEGER REFERENCES products(product_id),
    quantity INTEGER NOT NULL,
    unit_price NUMERIC(10, 2) NOT NULL,
    discount NUMERIC(5, 2) NOT NULL DEFAULT 0.00
);

ALTER TABLE departments ADD COLUMN notes TEXT;

CREATE INDEX idx_employees_dept ON employees(dept_id);
CREATE INDEX idx_products_category ON products(category_id);
CREATE INDEX idx_orders_customer ON orders(customer_id);
CREATE INDEX idx_orders_employee ON orders(employee_id);
CREATE INDEX idx_order_items_order ON order_items(order_id);
CREATE INDEX idx_order_items_product ON order_items(product_id);

INSERT INTO departments (name, budget, notes) VALUES
('Executive Suite', 1500000.00, 'Top level operational management budget'),
('Research and Development', 850000.00, 'Product prototyping and core platform maintenance'),
('Sales and Marketing', 1200000.00, 'Global sales acquisition and marketing campaigns'),
('Customer Success', 450000.00, 'Enterprise client support and retention operations'),
('Operations and Logistics', 950000.00, 'Infrastructure, delivery, and system reliability');

INSERT INTO employees (dept_id, first_name, last_name, email, salary, hire_date) VALUES
(1, 'Alice', 'Smith', 'alice.smith@enterprise.com', 185000.00, '2020-01-15'),
(1, 'Bob', 'Jones', 'bob.jones@enterprise.com', 140000.00, '2020-03-22'),
(2, 'Charlie', 'Brown', 'charlie.brown@enterprise.com', 115000.00, '2021-06-01'),
(2, 'Diana', 'Prince', 'diana.prince@enterprise.com', 125000.00, '2019-11-12'),
(3, 'Evan', 'Wright', 'evan.wright@enterprise.com', 95000.00, '2022-02-01'),
(3, 'Fiona', 'Gallagher', 'fiona.gallagher@enterprise.com', 98000.00, '2021-08-19'),
(4, 'George', 'Costanza', 'george.costanza@enterprise.com', 75000.00, '2023-05-10'),
(5, 'Harry', 'Potter', 'harry.potter@enterprise.com', 88000.00, '2020-10-31');

INSERT INTO categories (name, description) VALUES
('Enterprise Software', 'High-end software suites for corporate resource planning and management.'),
('Cloud Infrastructure', 'Virtual servers, managed databases, and serverless compute resources.'),
('Developer Tools', 'Integrated development environments, CI/CD tools, and monitoring systems.'),
('Professional Services', 'Consulting, training, and custom integration services provided by experts.');

INSERT INTO products (category_id, name, description, price, stock_qty) VALUES
(1, 'ERP Suite Ultimate', 'Complete ERP system with finance, HR, and supply chain modules.', 4500.00, 150),
(1, 'CRM Pro', 'Customer relationship management system with AI forecasting.', 1200.00, 300),
(2, 'Compute Instance Large', 'Virtual machine with 16 vCPUs, 64GB RAM.', 150.00, 10000),
(2, 'Managed Database HA', 'High availability PostgreSQL cluster with automatic failover.', 250.00, 500),
(3, 'DevStudio Enterprise', 'Collaborative IDE with advanced debugging and security scanning.', 450.00, 80),
(4, 'Migration Advisory Workshop', '3-day deep dive architecture and migration assessment.', 7500.00, 50),
(4, 'Postgres Tuning Bootcamp', 'Hands-on performance optimization training course.', 1800.00, 120);

INSERT INTO customers (first_name, last_name, email, phone) VALUES
('John', 'Doe', 'john.doe@external.com', '+1-555-0100'),
('Jane', 'Miller', 'jane.miller@external.com', '+1-555-0101'),
('Robert', 'Martin', 'uncle.bob@external.com', '+1-555-0102'),
('Martin', 'Fowler', 'martin.fowler@external.com', '+1-555-0103'),
('Linus', 'Torvalds', 'linus.torvalds@external.com', '+1-555-0104');

INSERT INTO inventory_log (product_id, quantity_change, change_reason, change_date)
SELECT 
    p.product_id,
    CASE 
        WHEN p.product_id % 2 = 0 THEN -15
        ELSE 40
    END,
    CASE 
        WHEN p.product_id % 2 = 0 THEN 'Standard stock adjustment sales'
        ELSE 'Quarterly replenishment batch'
    END,
    CURRENT_TIMESTAMP - (p.product_id * INTERVAL '1 day')
FROM products p;

INSERT INTO orders (customer_id, employee_id, order_date, status)
SELECT 
    c.customer_id,
    e.emp_id,
    CURRENT_TIMESTAMP - (c.customer_id * INTERVAL '4 days' + e.emp_id * INTERVAL '10 hours'),
    CASE 
        WHEN (c.customer_id + e.emp_id) % 3 = 0 THEN 'Shipped'
        WHEN (c.customer_id + e.emp_id) % 3 = 1 THEN 'Processing'
        ELSE 'Delivered'
    END
FROM customers c
CROSS JOIN employees e
WHERE e.dept_id = 3;

INSERT INTO order_items (order_id, product_id, quantity, unit_price, discount)
SELECT 
    o.order_id,
    p.product_id,
    ((o.order_id + p.product_id) % 4) + 1 AS quantity,
    p.price,
    CASE 
        WHEN p.price > 2000.00 THEN 15.00
        WHEN p.price > 500.00 THEN 8.00
        ELSE 0.00
    END AS discount
FROM orders o
CROSS JOIN products p
WHERE (o.order_id + p.product_id) % 3 = 0;

CREATE VIEW product_inventory_health_check AS
SELECT 
    p.product_id,
    p.name AS product_name,
    c.name AS category_name,
    p.stock_qty,
    p.price,
    (p.stock_qty * p.price) AS inventory_valuation,
    CASE 
        WHEN p.stock_qty = 0 THEN 'OUT OF STOCK'
        WHEN p.stock_qty < 10 THEN 'CRITICAL LOW'
        WHEN p.stock_qty < 50 THEN 'LOW STOCK'
        WHEN p.stock_qty >= 50 AND p.stock_qty <= 500 THEN 'HEALTHY'
        ELSE 'OVERSTOCKED'
    END AS stock_status,
    COALESCE(
        (SELECT SUM(ABS(il.quantity_change)) 
         FROM inventory_log il 
         WHERE il.product_id = p.product_id AND il.change_date > CURRENT_TIMESTAMP - INTERVAL '30 days'), 
        0
    ) AS monthly_turnover_qty,
    CASE 
        WHEN p.stock_qty = 0 THEN 0.00
        ELSE ROUND(
            CAST(
                COALESCE(
                    (SELECT SUM(ABS(il.quantity_change)) 
                     FROM inventory_log il 
                     WHERE il.product_id = p.product_id AND il.change_date > CURRENT_TIMESTAMP - INTERVAL '30 days'), 
                    0
                ) AS NUMERIC
            ) / CAST(p.stock_qty AS NUMERIC), 
            4
        )
    END AS turnover_ratio,
    CASE
        WHEN p.stock_qty < 50 THEN (50 - p.stock_qty) * p.price * 1.10
        ELSE 0.00
    END AS restock_estimated_cost
FROM products p
JOIN categories c ON p.category_id = c.category_id;

CREATE VIEW customer_lifetime_value_analysis AS
SELECT 
    cust.customer_id,
    cust.first_name,
    cust.last_name,
    cust.email,
    COUNT(DISTINCT o.order_id) AS total_orders_count,
    COALESCE(SUM(oi.quantity * oi.unit_price * (1.00 - oi.discount / 100.00)), 0.00) AS gross_revenue,
    COALESCE(AVG(oi.quantity * oi.unit_price * (1.00 - oi.discount / 100.00)), 0.00) AS average_order_value,
    EXTRACT(DAY FROM (MAX(o.order_date) - MIN(o.order_date))) AS active_days_span,
    CASE 
        WHEN COUNT(DISTINCT o.order_id) > 0 THEN
            (COALESCE(SUM(oi.quantity * oi.unit_price * (1.00 - oi.discount / 100.00)), 0.00) / COUNT(DISTINCT o.order_id)) * 
            (1.0 + (EXTRACT(YEAR FROM AGE(CURRENT_TIMESTAMP, cust.created_at)) * 0.12))
        ELSE 0.00
    END AS projected_lifetime_value,
    CASE
        WHEN COUNT(DISTINCT o.order_id) >= 10 AND COALESCE(SUM(oi.quantity * oi.unit_price * (1.00 - oi.discount / 100.00)), 0.00) >= 10000.00 THEN 'PLATINUM'
        WHEN COUNT(DISTINCT o.order_id) >= 5 AND COALESCE(SUM(oi.quantity * oi.unit_price * (1.00 - oi.discount / 100.00)), 0.00) >= 3000.00 THEN 'GOLD'
        WHEN COUNT(DISTINCT o.order_id) >= 2 AND COALESCE(SUM(oi.quantity * oi.unit_price * (1.00 - oi.discount / 100.00)), 0.00) >= 500.00 THEN 'SILVER'
        WHEN COUNT(DISTINCT o.order_id) > 0 THEN 'BRONZE'
        ELSE 'PROSPECT'
    END AS customer_tier,
    (
        SELECT p_fav.name 
        FROM order_items oi_fav
        JOIN orders o_fav ON oi_fav.order_id = o_fav.order_id
        JOIN products p_fav ON oi_fav.product_id = p_fav.product_id
        WHERE o_fav.customer_id = cust.customer_id
        GROUP BY p_fav.name
        ORDER BY SUM(oi_fav.quantity) DESC, MAX(o_fav.order_date) DESC
        LIMIT 1
    ) AS most_purchased_product
FROM customers cust
LEFT JOIN orders o ON cust.customer_id = o.customer_id
LEFT JOIN order_items oi ON o.order_id = oi.order_id
GROUP BY cust.customer_id, cust.first_name, cust.last_name, cust.email, cust.created_at;

CREATE VIEW corporate_financial_performance_matrix AS
SELECT 
    d.dept_id,
    d.name AS department_name,
    d.budget AS allocated_budget,
    COALESCE(SUM(e.salary), 0.00) AS total_payroll_expenditure,
    d.budget - COALESCE(SUM(e.salary), 0.00) AS remaining_payroll_budget,
    CASE 
        WHEN d.budget > 0 THEN ROUND((COALESCE(SUM(e.salary), 0.00) / d.budget) * 100, 2)
        ELSE 0.00
    END AS payroll_budget_utilization_percentage,
    (
        SELECT COALESCE(SUM(oi.quantity * oi.unit_price * (1.00 - oi.discount / 100.00)), 0.00)
        FROM orders o
        JOIN order_items oi ON o.order_id = oi.order_id
        WHERE o.employee_id IN (SELECT emp_id FROM employees WHERE dept_id = d.dept_id)
    ) AS total_sales_generated,
    CASE 
        WHEN COALESCE(SUM(e.salary), 0.00) > 0 THEN
            ROUND(
                (
                    SELECT COALESCE(SUM(oi.quantity * oi.unit_price * (1.00 - oi.discount / 100.00)), 0.00)
                    FROM orders o
                    JOIN order_items oi ON o.order_id = oi.order_id
                    WHERE o.employee_id IN (SELECT emp_id FROM employees WHERE dept_id = d.dept_id)
                ) / SUM(e.salary), 
                2
            )
        ELSE 0.00
    END AS roi_ratio_per_payroll_dollar
FROM departments d
LEFT JOIN employees e ON d.dept_id = e.dept_id
GROUP BY d.dept_id, d.name, d.budget;

DROP USER IF EXISTS migration_app_user;
DROP USER IF EXISTS migration_report_user;

CREATE USER migration_app_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER migration_report_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT USAGE ON SCHEMA public TO migration_app_user;
GRANT USAGE ON SCHEMA public TO migration_report_user;

GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO migration_app_user;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO migration_report_user;

GRANT USAGE, SELECT, UPDATE ON ALL SEQUENCES IN SCHEMA public TO migration_app_user;
GRANT SELECT ON ALL SEQUENCES IN SCHEMA public TO migration_report_user;