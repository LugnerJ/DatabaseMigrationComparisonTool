DROP VIEW IF EXISTS view_complex_financial_metrics;
DROP VIEW IF EXISTS view_order_summaries;
DROP VIEW IF EXISTS view_employee_salaries;

DROP TABLE IF EXISTS audit_logs;
DROP TABLE IF EXISTS order_items;
DROP TABLE IF EXISTS orders;
DROP TABLE IF EXISTS customers;
DROP TABLE IF EXISTS products;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS suppliers;
DROP TABLE IF EXISTS departments;

DROP USER IF EXISTS erp_read_only_user;
DROP USER IF EXISTS erp_read_write_user;
DROP USER IF EXISTS erp_admin_user;

CREATE USER erp_read_only_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER erp_read_write_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER erp_admin_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE departments (
    dept_id SERIAL PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    budget NUMERIC(15, 2) NOT NULL DEFAULT 0.00,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    emp_id SERIAL PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    phone VARCHAR(20),
    hire_date DATE NOT NULL,
    salary NUMERIC(12, 2) NOT NULL,
    dept_id INTEGER REFERENCES departments(dept_id) ON DELETE CASCADE
);

CREATE TABLE suppliers (
    supplier_id SERIAL PRIMARY KEY,
    company_name VARCHAR(100) NOT NULL,
    contact_name VARCHAR(100),
    phone VARCHAR(20),
    address TEXT,
    rating NUMERIC(3, 2) DEFAULT 5.00
);

CREATE TABLE products (
    product_id SERIAL PRIMARY KEY,
    name VARCHAR(150) NOT NULL,
    sku VARCHAR(50) UNIQUE NOT NULL,
    price NUMERIC(10, 2) NOT NULL,
    stock_quantity INTEGER NOT NULL DEFAULT 0,
    supplier_id INTEGER REFERENCES suppliers(supplier_id) ON DELETE CASCADE,
    details JSONB
);

CREATE TABLE customers (
    customer_id SERIAL PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    register_date TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE orders (
    order_id SERIAL PRIMARY KEY,
    customer_id INTEGER NOT NULL REFERENCES customers(customer_id) ON DELETE CASCADE,
    order_date TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    status VARCHAR(30) DEFAULT 'Pending',
    total_amount NUMERIC(12, 2) DEFAULT 0.00
);

CREATE TABLE order_items (
    order_item_id SERIAL PRIMARY KEY,
    order_id INTEGER NOT NULL REFERENCES orders(order_id) ON DELETE CASCADE,
    product_id INTEGER NOT NULL REFERENCES products(product_id) ON DELETE CASCADE,
    quantity INTEGER NOT NULL,
    unit_price NUMERIC(10, 2) NOT NULL,
    discount NUMERIC(5, 2) DEFAULT 0.00
);

CREATE TABLE audit_logs (
    log_id SERIAL PRIMARY KEY,
    event_type VARCHAR(50) NOT NULL,
    table_name VARCHAR(50) NOT NULL,
    description TEXT NOT NULL,
    performed_by VARCHAR(100) DEFAULT CURRENT_USER,
    event_timestamp TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    ip_address VARCHAR(45)
);

CREATE VIEW view_order_summaries AS
SELECT
    o.order_id,
    o.order_date,
    o.status,
    c.customer_id,
    COALESCE(c.first_name, '') || ' ' || COALESCE(c.last_name, '') AS customer_full_name,
    c.email AS customer_email,
    COUNT(oi.order_item_id) AS total_items,
    SUM(oi.quantity) AS total_quantity_ordered,
    SUM(oi.quantity * oi.unit_price) AS subtotal,
    SUM(oi.quantity * oi.unit_price * (oi.discount / 100.0)) AS total_discount,
    SUM((oi.quantity * oi.unit_price) - (oi.quantity * oi.unit_price * (oi.discount / 100.0))) AS final_price,
    CASE
        WHEN SUM((oi.quantity * oi.unit_price) - (oi.quantity * oi.unit_price * (oi.discount / 100.0))) > 1000 THEN 'High Value Order'
        WHEN SUM((oi.quantity * oi.unit_price) - (oi.quantity * oi.unit_price * (oi.discount / 100.0))) > 500 THEN 'Medium Value Order'
        ELSE 'Standard Value Order'
    END AS order_value_tier,
    CURRENT_TIMESTAMP AS report_generated_at
FROM orders o
JOIN customers c ON o.customer_id = c.customer_id
LEFT JOIN order_items oi ON o.order_id = oi.order_id
GROUP BY o.order_id, o.order_date, o.status, c.customer_id, c.first_name, c.last_name, c.email;

CREATE VIEW view_employee_salaries AS
SELECT
    e.emp_id,
    e.first_name,
    e.last_name,
    e.salary,
    d.name AS department_name,
    d.budget AS department_budget,
    AVG(e.salary) OVER (PARTITION BY e.dept_id) AS avg_dept_salary,
    MAX(e.salary) OVER (PARTITION BY e.dept_id) AS max_dept_salary,
    MIN(e.salary) OVER (PARTITION BY e.dept_id) AS min_dept_salary,
    e.salary - AVG(e.salary) OVER (PARTITION BY e.dept_id) AS salary_diff_from_avg,
    DENSE_RANK() OVER (PARTITION BY e.dept_id ORDER BY e.salary DESC) AS salary_rank_in_dept,
    CASE
        WHEN e.salary > d.budget * 0.1 THEN 'High Earner relative to Budget'
        ELSE 'Normal Range'
    END AS budget_impact_assessment
FROM employees e
JOIN departments d ON e.dept_id = d.dept_id;

CREATE VIEW view_complex_financial_metrics AS
SELECT
    d.dept_id,
    d.name AS department_name,
    d.budget AS department_budget,
    COALESCE(SUM(e.salary), 0) AS total_employee_salaries,
    d.budget - COALESCE(SUM(e.salary), 0) AS remaining_budget,
    ROUND((COALESCE(SUM(e.salary), 0) / NULLIF(d.budget, 0)) * 100, 2) AS budget_utilization_percentage,
    CASE
        WHEN COALESCE(SUM(e.salary), 0) > d.budget THEN 'OVER BUDGET ALERT'
        WHEN COALESCE(SUM(e.salary), 0) > d.budget * 0.9 THEN 'CRITICAL BUDGET LIMIT'
        ELSE 'HEALTHY BUDGET LEVEL'
    END AS budget_status,
    (
        SELECT COUNT(DISTINCT o.order_id)
        FROM orders o
        WHERE o.status = 'Completed'
    ) AS company_total_completed_orders,
    (
        SELECT SUM((oi.quantity * oi.unit_price) - (oi.quantity * oi.unit_price * (oi.discount / 100.0)))
        FROM order_items oi
    ) AS company_total_raw_revenue
FROM departments d
LEFT JOIN employees e ON d.dept_id = e.dept_id
GROUP BY d.dept_id, d.name, d.budget;

INSERT INTO departments (name, budget) VALUES
('Executive', 1500000.00),
('Research and Development', 2400000.00),
('Sales and Marketing', 1800000.00),
('Customer Support', 600000.00),
('Logistics and Operations', 1200000.00);

INSERT INTO employees (first_name, last_name, email, phone, hire_date, salary, dept_id) VALUES
('John', 'Doe', 'john.doe@company.corp', '555-0101', '2020-01-15', 125000.00, 1),
('Jane', 'Smith', 'jane.smith@company.corp', '555-0102', '2020-03-22', 115000.00, 1),
('Alice', 'Johnson', 'alice.johnson@company.corp', '555-0201', '2019-11-01', 98000.00, 2),
('Bob', 'Williams', 'bob.williams@company.corp', '555-0202', '2021-06-10', 92000.00, 2),
('Charlie', 'Brown', 'charlie.brown@company.corp', '555-0301', '2018-05-14', 85000.00, 3),
('Diana', 'Prince', 'diana.prince@company.corp', '555-0302', '2022-02-11', 89000.00, 3),
('Edward', 'Norton', 'edward.norton@company.corp', '555-0401', '2023-01-09', 55000.00, 4),
('Fiona', 'Gallagher', 'fiona.gallagher@company.corp', '555-0402', '2022-08-15', 58000.00, 4),
('George', 'Clooney', 'george.clooney@company.corp', '555-0501', '2017-09-01', 75000.00, 5);

INSERT INTO suppliers (company_name, contact_name, phone, address, rating) VALUES
('Global Tech Corp', 'Sarah Connor', '555-9001', '123 Cyberdyne Way, Los Angeles, CA', 4.85),
('Apex Logistics Supply', 'Bruce Wayne', '555-9002', '1007 Mountain Drive, Gotham', 4.90),
('Prime Goods Ltd', 'Clark Kent', '555-9003', '344 Clinton St, Metropolis', 4.20);

INSERT INTO products (name, sku, price, stock_quantity, supplier_id, details) VALUES
('Quantum Laptop Pro', 'LAP-QNT-001', 1499.99, 150, 1, '{"specs": {"cpu": "Core i9", "ram": "32GB", "storage": "1TB SSD"}, "warranty_months": 24}'),
('Super Charged Battery Block', 'BAT-SUP-002', 89.95, 500, 1, '{"specs": {"capacity": "20000mAh", "ports": 3}, "warranty_months": 12}'),
('Ergonomic Office Chair v2', 'CHR-ERG-003', 349.00, 75, 2, '{"specs": {"material": "Mesh", "max_weight_lbs": 300}, "warranty_months": 36}'),
('Heavy Duty Cargo Straps', 'STR-HDY-004', 19.99, 1200, 2, '{"specs": {"length_ft": 15, "break_strength_lbs": 5000}, "warranty_months": 6}'),
('Ultra-Wide Monitor 34in', 'MON-ULT-005', 499.99, 85, 1, '{"specs": {"resolution": "3440x1440", "panel": "IPS"}, "warranty_months": 24}'),
('Premium Leather Journal', 'JNL-LTH-006', 24.50, 350, 3, '{"specs": {"pages": 200, "paper_type": "Dotted"}, "warranty_months": 0}');

INSERT INTO customers (first_name, last_name, email) VALUES
('Peter', 'Parker', 'peter.parker@dailybugle.com'),
('Tony', 'Stark', 'tony@starkindustries.com'),
('Steve', 'Rogers', 'srogers@brooklyn1918.com'),
('Natasha', 'Romanoff', 'natasha@shield.gov'),
('Bruce', 'Banner', 'hulk@avengers.org');

INSERT INTO orders (customer_id, order_date, status, total_amount) VALUES
(1, '2024-02-15 10:30:00+00', 'Completed', 1589.94),
(2, '2024-02-16 14:20:00+00', 'Completed', 1999.98),
(3, '2024-02-17 09:15:00+00', 'Processing', 349.00),
(4, '2024-02-18 16:45:00+00', 'Pending', 68.98),
(5, '2024-02-19 11:00:00+00', 'Shipped', 1088.94);

INSERT INTO order_items (order_id, product_id, quantity, unit_price, discount) VALUES
(1, 1, 1, 1499.99, 0.00),
(1, 2, 1, 89.95, 0.00),
(2, 1, 1, 1499.99, 5.00),
(2, 5, 1, 499.99, 10.00),
(3, 3, 1, 349.00, 0.00),
(4, 6, 2, 24.50, 0.00),
(4, 4, 1, 19.99, 0.00),
(5, 5, 2, 499.99, 5.00),
(5, 2, 1, 89.95, 0.00);

INSERT INTO audit_logs (event_type, table_name, description, performed_by, ip_address) VALUES
('INITIALIZATION', 'system', 'Database structure initialized and base tables created with multi-schema logic.', 'migration_script', '127.0.0.1'),
('USER_PROMOTION', 'employees', 'Promoted John Doe to Executive Department Lead.', 'system_admin', '10.0.0.5'),
('STOCK_REPLENISHMENT', 'products', 'Restocked SKU MON-ULT-005 with 50 more units.', 'warehouse_mgr', '10.0.0.12');

GRANT SELECT ON ALL TABLES IN SCHEMA public TO erp_read_only_user;

GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO erp_read_write_user;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO erp_read_write_user;

GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA public TO erp_admin_user;
GRANT ALL PRIVILEGES ON ALL SEQUENCES IN SCHEMA public TO erp_admin_user;