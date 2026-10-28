DROP VIEW IF EXISTS monthly_sales_trend_v;
DROP VIEW IF EXISTS product_inventory_status_v;
DROP VIEW IF EXISTS employee_performance_v;
DROP VIEW IF EXISTS customer_revenue_summary_v;

DROP TABLE IF EXISTS audit_logs;
DROP TABLE IF EXISTS order_items;
DROP TABLE IF EXISTS orders;
DROP TABLE IF EXISTS products;
DROP TABLE IF EXISTS customers;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;

DROP USER IF EXISTS reporting_user;
DROP USER IF EXISTS app_user;
DROP USER IF EXISTS admin_user;

CREATE USER reporting_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER admin_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    name VARCHAR(100) UNIQUE NOT NULL,
    budget NUMERIC(15, 2) NOT NULL,
    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    hire_date DATE NOT NULL,
    salary NUMERIC(12, 2) NOT NULL,
    department_id INT REFERENCES departments(department_id) ON DELETE CASCADE
);

CREATE TABLE customers (
    customer_id SERIAL PRIMARY KEY,
    company_name VARCHAR(150) NOT NULL,
    contact_name VARCHAR(100) NOT NULL,
    contact_email VARCHAR(100) UNIQUE NOT NULL,
    country VARCHAR(50) NOT NULL,
    credit_limit NUMERIC(12, 2) NOT NULL,
    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE products (
    product_id SERIAL PRIMARY KEY,
    product_name VARCHAR(150) NOT NULL,
    sku VARCHAR(50) UNIQUE NOT NULL,
    unit_price NUMERIC(10, 2) NOT NULL,
    units_in_stock INT NOT NULL,
    discontinued BOOLEAN NOT NULL DEFAULT FALSE
);

CREATE TABLE orders (
    order_id SERIAL PRIMARY KEY,
    customer_id INT REFERENCES customers(customer_id) ON DELETE CASCADE,
    employee_id INT REFERENCES employees(employee_id) ON DELETE CASCADE,
    order_date TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    required_date TIMESTAMP NOT NULL,
    shipped_date TIMESTAMP,
    freight_charge NUMERIC(10, 2) DEFAULT 0.00,
    shipping_status VARCHAR(20) NOT NULL DEFAULT 'Pending'
);

CREATE TABLE order_items (
    order_item_id SERIAL PRIMARY KEY,
    order_id INT REFERENCES orders(order_id) ON DELETE CASCADE,
    product_id INT REFERENCES products(product_id) ON DELETE CASCADE,
    quantity INT NOT NULL,
    unit_price NUMERIC(10, 2) NOT NULL,
    discount_rate NUMERIC(5, 4) DEFAULT 0.0000
);

CREATE TABLE audit_logs (
    log_id SERIAL PRIMARY KEY,
    table_name VARCHAR(100) NOT NULL,
    operation VARCHAR(10) NOT NULL,
    performed_by VARCHAR(100) NOT NULL,
    timestamp TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    payload TEXT NOT NULL
);

INSERT INTO departments (name, budget) VALUES
('Sales and Marketing', 1200000.00),
('Research and Development', 2500000.00),
('Customer Success', 800000.00),
('Finance and Administration', 950000.00),
('Human Resources', 450000.00);

INSERT INTO employees (first_name, last_name, email, hire_date, salary, department_id) VALUES
('John', 'Doe', 'john.doe@enterprise.com', '2021-01-15', 85000.00, 1),
('Jane', 'Smith', 'jane.smith@enterprise.com', '2020-03-22', 92000.00, 1),
('Robert', 'Johnson', 'robert.johnson@enterprise.com', '2019-07-10', 115000.00, 2),
('Emily', 'Davis', 'emily.davis@enterprise.com', '2022-11-01', 65000.00, 3),
('Michael', 'Wilson', 'michael.wilson@enterprise.com', '2018-05-14', 98000.00, 4);

INSERT INTO customers (company_name, contact_name, contact_email, country, credit_limit) VALUES
('Acme Corporation', 'Bugs Bunny', 'bugs@acme.com', 'USA', 500000.00),
('Globex Corporation', 'Hank Scorpio', 'hank@globex.com', 'Canada', 1000000.00),
('Initech LLC', 'Peter Gibbons', 'peter@initech.com', 'USA', 75000.00),
('Umbrella Corp', 'Albert Wesker', 'albert@umbrella.com', 'Germany', 2500000.00),
('Soylent Green Co', 'Robert Thorn', 'thorn@soylent.com', 'UK', 120000.00);

INSERT INTO products (product_name, sku, unit_price, units_in_stock, discontinued) VALUES
('Super Widget Pro', 'WIDG-PRO-001', 49.99, 1200, FALSE),
('Eco-friendly Gadget', 'GADG-ECO-002', 19.95, 350, FALSE),
('Quantum Server Rack', 'SVR-QTM-099', 8999.00, 15, FALSE),
('AI Assistant Hub', 'HUB-AI-303', 149.99, 120, FALSE),
('Legacy Software License', 'LIC-LEG-999', 450.00, 10000, TRUE);

INSERT INTO orders (customer_id, employee_id, order_date, required_date, shipped_date, freight_charge, shipping_status) VALUES
(1, 1, '2023-10-01 10:00:00', '2023-10-10 17:00:00', '2023-10-04 14:30:00', 120.50, 'Shipped'),
(2, 2, '2023-10-02 11:15:00', '2023-10-12 17:00:00', '2023-10-05 09:15:00', 450.00, 'Shipped'),
(3, 1, '2023-10-05 09:00:00', '2023-10-15 17:00:00', NULL, 35.00, 'Pending'),
(4, 3, '2023-10-06 14:00:00', '2023-10-16 17:00:00', '2023-10-08 16:00:00', 1250.00, 'Shipped'),
(5, 4, '2023-10-07 16:30:00', '2023-10-17 17:00:00', NULL, 85.20, 'Pending');

INSERT INTO order_items (order_id, product_id, quantity, unit_price, discount_rate) VALUES
(1, 1, 10, 49.99, 0.0500),
(1, 2, 5, 19.95, 0.0000),
(2, 3, 2, 8999.00, 0.1000),
(2, 4, 15, 149.99, 0.0000),
(3, 2, 1, 19.95, 0.0000),
(4, 3, 5, 8999.00, 0.1500),
(4, 5, 50, 450.00, 0.2000),
(5, 4, 2, 149.99, 0.0000);

INSERT INTO audit_logs (table_name, operation, performed_by, payload) VALUES
('departments', 'INSERT', 'admin', '{"id": 1, "name": "Sales and Marketing"}'),
('employees', 'INSERT', 'admin', '{"id": 1, "name": "John Doe"}'),
('customers', 'INSERT', 'admin', '{"id": 1, "name": "Acme Corporation"}'),
('products', 'INSERT', 'admin', '{"id": 1, "name": "Super Widget Pro"}'),
('orders', 'INSERT', 'admin', '{"id": 1, "customer_id": 1}');

CREATE VIEW customer_revenue_summary_v AS
SELECT
    c.customer_id,
    c.company_name,
    c.contact_name,
    c.country,
    COUNT(DISTINCT o.order_id) AS total_orders,
    COALESCE(SUM(oi.quantity * oi.unit_price * (1.0000 - oi.discount_rate)), 0.0000) AS total_revenue,
    COALESCE(AVG(oi.quantity * oi.unit_price * (1.0000 - oi.discount_rate)), 0.0000) AS avg_item_value,
    COALESCE(SUM(o.freight_charge), 0.00) AS total_freight,
    CASE
        WHEN COALESCE(SUM(oi.quantity * oi.unit_price * (1.0000 - oi.discount_rate)), 0.00) > 100000 THEN 'VIP Gold'
        WHEN COALESCE(SUM(oi.quantity * oi.unit_price * (1.0000 - oi.discount_rate)), 0.00) > 50000 THEN 'VIP Silver'
        WHEN COALESCE(SUM(oi.quantity * oi.unit_price * (1.0000 - oi.discount_rate)), 0.00) > 10000 THEN 'Regular High'
        ELSE 'Regular Low'
    END AS customer_segment,
    (c.credit_limit - COALESCE(SUM(oi.quantity * oi.unit_price * (1.0000 - oi.discount_rate)), 0.0000)) AS remaining_credit_simulation
FROM customers c
LEFT JOIN orders o ON c.customer_id = o.customer_id
LEFT JOIN order_items oi ON o.order_id = oi.order_id
GROUP BY c.customer_id, c.company_name, c.contact_name, c.country, c.credit_limit;

CREATE VIEW employee_performance_v AS
SELECT
    e.employee_id,
    e.first_name || ' ' || e.last_name AS employee_full_name,
    d.name AS department_name,
    e.salary,
    COUNT(DISTINCT o.order_id) AS total_orders_handled,
    COALESCE(SUM(oi.quantity * oi.unit_price * (1.0000 - oi.discount_rate)), 0.00) AS total_sales_volume,
    CASE
        WHEN COUNT(DISTINCT o.order_id) = 0 THEN 0.00
        ELSE COALESCE(SUM(oi.quantity * oi.unit_price * (1.0000 - oi.discount_rate)), 0.00) / COUNT(DISTINCT o.order_id)
    END AS avg_sale_per_order,
    RANK() OVER (PARTITION BY d.department_id ORDER BY COALESCE(SUM(oi.quantity * oi.unit_price * (1.0000 - oi.discount_rate)), 0.00) DESC) AS rank_in_department,
    DENSE_RANK() OVER (ORDER BY COALESCE(SUM(oi.quantity * oi.unit_price * (1.0000 - oi.discount_rate)), 0.00) DESC) AS overall_sales_rank
FROM employees e
INNER JOIN departments d ON e.department_id = d.department_id
LEFT JOIN orders o ON e.employee_id = o.employee_id
LEFT JOIN order_items oi ON o.order_id = oi.order_id
GROUP BY e.employee_id, e.first_name, e.last_name, d.name, d.department_id, e.salary;

CREATE VIEW product_inventory_status_v AS
SELECT
    p.product_id,
    p.product_name,
    p.sku,
    p.unit_price,
    p.units_in_stock,
    (p.unit_price * p.units_in_stock) AS stock_valuation,
    CASE
        WHEN p.units_in_stock = 0 THEN 'OUT OF STOCK'
        WHEN p.units_in_stock < 50 THEN 'CRITICAL LOW'
        WHEN p.units_in_stock < 200 THEN 'LOW STOCK'
        ELSE 'HEALTHY'
    END AS inventory_health_status,
    COALESCE(
        (
            SELECT SUM(oi.quantity)
            FROM order_items oi
            WHERE oi.product_id = p.product_id
        ), 0
    ) AS total_units_sold,
    p.discontinued,
    CASE
        WHEN p.discontinued = TRUE THEN 'ARCHIVED'
        WHEN p.units_in_stock < 50 THEN 'REORDER IMMEDIATE'
        ELSE 'ACTIVE'
    END AS replenishment_action
FROM products p;

CREATE VIEW monthly_sales_trend_v AS
SELECT
    EXTRACT(YEAR FROM o.order_date) AS sales_year,
    EXTRACT(MONTH FROM o.order_date) AS sales_month,
    COUNT(DISTINCT o.order_id) AS total_orders_placed,
    SUM(oi.quantity) AS total_items_sold,
    SUM(oi.quantity * oi.unit_price * (1.0000 - oi.discount_rate)) AS gross_revenue,
    AVG(oi.quantity * oi.unit_price * (1.0000 - oi.discount_rate)) AS average_transaction_value
FROM orders o
INNER JOIN order_items oi ON o.order_id = oi.order_id
GROUP BY EXTRACT(YEAR FROM o.order_date), EXTRACT(MONTH FROM o.order_date);

ALTER TABLE audit_logs ADD COLUMN severity_level VARCHAR(20) DEFAULT 'INFO';

REVOKE ALL ON ALL TABLES IN SCHEMA public FROM public;

GRANT USAGE ON SCHEMA public TO reporting_user, app_user, admin_user;

GRANT SELECT ON ALL TABLES IN SCHEMA public TO reporting_user;

GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO app_user;

GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA public TO admin_user;

GRANT USAGE, SELECT, UPDATE ON ALL SEQUENCES IN SCHEMA public TO app_user, admin_user;