DROP VIEW IF EXISTS employee_sales_performance;
DROP VIEW IF EXISTS customer_revenue_summary;

DROP TABLE IF EXISTS audit_logs;
DROP TABLE IF EXISTS order_items;
DROP TABLE IF EXISTS orders;
DROP TABLE IF EXISTS products;
DROP TABLE IF EXISTS categories;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS customers;
DROP TABLE IF EXISTS departments;

DROP USER IF EXISTS reporting_user;
DROP USER IF EXISTS app_developer;

CREATE USER reporting_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_developer WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(150) NOT NULL UNIQUE,
    code VARCHAR(10) NOT NULL UNIQUE,
    budget NUMERIC(15, 2) DEFAULT 100000.00,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    department_id INTEGER REFERENCES departments(id),
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) NOT NULL UNIQUE,
    salary NUMERIC(12, 2) NOT NULL,
    hire_date DATE DEFAULT CURRENT_DATE,
    performance_score INTEGER DEFAULT 3,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE customers (
    id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) NOT NULL UNIQUE,
    phone VARCHAR(50),
    date_of_birth DATE,
    loyalty_points INTEGER DEFAULT 0,
    metadata TEXT
);

CREATE TABLE categories (
    id SERIAL PRIMARY KEY,
    name VARCHAR(100) NOT NULL UNIQUE,
    description TEXT
);

CREATE TABLE products (
    id SERIAL PRIMARY KEY,
    category_id INTEGER REFERENCES categories(id),
    sku VARCHAR(100) NOT NULL UNIQUE,
    name VARCHAR(200) NOT NULL,
    price NUMERIC(10, 2) NOT NULL,
    stock_quantity INTEGER DEFAULT 0,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE orders (
    id SERIAL PRIMARY KEY,
    customer_id INTEGER REFERENCES customers(id),
    employee_id INTEGER REFERENCES employees(id),
    order_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    status VARCHAR(50) DEFAULT 'Pending',
    shipping_address TEXT NOT NULL
);

CREATE TABLE order_items (
    id SERIAL PRIMARY KEY,
    order_id INTEGER REFERENCES orders(id) ON DELETE CASCADE,
    product_id INTEGER REFERENCES products(id) ON DELETE CASCADE,
    quantity INTEGER NOT NULL,
    unit_price NUMERIC(10, 2) NOT NULL
);

CREATE TABLE audit_logs (
    id SERIAL PRIMARY KEY,
    table_name VARCHAR(100) NOT NULL,
    operation VARCHAR(50) NOT NULL,
    performed_by VARCHAR(100) NOT NULL,
    timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    old_values TEXT,
    new_values TEXT
);

INSERT INTO departments (name, code, budget) VALUES 
('Sales and Marketing Division', 'SAL-MKT', 500000.00),
('Research and Development', 'RND-DEV', 1200000.00),
('Customer Success and Support', 'CSS-SUP', 250000.00);

INSERT INTO employees (department_id, first_name, last_name, email, salary, hire_date, performance_score, is_active) VALUES
(1, 'John', 'Doe', 'john.doe@company.com', 75000.00, '2020-01-15', 4, TRUE),
(1, 'Jane', 'Smith', 'jane.smith@company.com', 82000.00, '2019-03-10', 5, TRUE),
(2, 'Alice', 'Johnson', 'alice.johnson@company.com', 110000.00, '2018-11-23', 5, TRUE),
(3, 'Bob', 'Brown', 'bob.brown@company.com', 55000.00, '2021-06-01', 3, TRUE);

INSERT INTO customers (first_name, last_name, email, phone, date_of_birth, loyalty_points, metadata) VALUES
('Michael', 'Green', 'michael.green@gmail.com', '+1-555-0199', '1985-05-12', 150, 'Preferred shipping method: Express'),
('Sarah', 'White', 'sarah.white@yahoo.com', '+1-555-0123', '1990-09-25', 45, 'Prefers email communication over phone calls'),
('David', 'Black', 'david.black@outlook.com', '+1-555-0145', '1978-12-02', 320, 'Vip tier customer');

INSERT INTO categories (name, description) VALUES
('Electronics', 'Gadgets, devices, hardware, and electronic accessories'),
('Office Supplies', 'Pens, notebooks, organizers, and office furniture'),
('Books', 'Educational, fictional, and scientific literature');

INSERT INTO products (category_id, sku, name, price, stock_quantity) VALUES
(1, 'SKU-ELEC-001', 'High-Performance Wireless Mouse', 49.99, 120),
(1, 'SKU-ELEC-002', 'Mechanical RGB Gaming Keyboard', 119.99, 45),
(2, 'SKU-OFFI-001', 'Ergonomic Mesh Office Chair', 249.99, 15),
(3, 'SKU-BOOK-001', 'Advanced PostgreSQL Administration', 59.99, 100);

INSERT INTO orders (customer_id, employee_id, order_date, status, shipping_address) VALUES
(1, 1, '2023-10-01 10:15:00', 'Shipped', '123 Main St, New York, NY 10001'),
(2, 2, '2023-10-02 14:30:00', 'Delivered', '456 Oak Ave, Los Angeles, CA 90001'),
(3, 1, '2023-10-03 09:00:00', 'Processing', '789 Pine Rd, Chicago, IL 60601');

INSERT INTO order_items (order_id, product_id, quantity, unit_price) VALUES
(1, 1, 2, 49.99),
(1, 3, 1, 249.99),
(2, 2, 1, 119.99),
(3, 4, 3, 59.99),
(3, 1, 1, 49.99);

CREATE VIEW customer_revenue_summary AS
SELECT 
    c.id AS customer_id,
    UPPER(c.last_name) || ', ' || c.first_name AS customer_full_name,
    c.email AS customer_email,
    COUNT(DISTINCT o.id) AS total_orders_placed,
    COALESCE(SUM(oi.quantity), 0) AS total_items_purchased,
    COALESCE(SUM(oi.quantity * oi.unit_price), 0.00) AS total_revenue_generated,
    CASE 
        WHEN COALESCE(SUM(oi.quantity * oi.unit_price), 0.00) >= 500.00 THEN 'Platinum tier'
        WHEN COALESCE(SUM(oi.quantity * oi.unit_price), 0.00) >= 200.00 THEN 'Gold tier'
        ELSE 'Silver tier'
    END AS customer_revenue_tier,
    AVG(oi.unit_price) AS average_item_cost,
    MAX(o.order_date) AS most_recent_order_date
FROM customers c
LEFT JOIN orders o ON c.id = o.customer_id
LEFT JOIN order_items oi ON o.id = oi.order_id
GROUP BY c.id, c.last_name, c.first_name, c.email;

CREATE VIEW employee_sales_performance AS
SELECT 
    e.id AS employee_id,
    e.first_name || ' ' || e.last_name AS employee_name,
    d.name AS department_name,
    e.salary AS base_salary,
    COUNT(DISTINCT o.id) AS orders_handled,
    COALESCE(SUM(oi.quantity * oi.unit_price), 0.00) AS sales_volume,
    CASE 
        WHEN COUNT(DISTINCT o.id) > 1 THEN COALESCE(SUM(oi.quantity * oi.unit_price), 0.00) * 0.05
        ELSE 0.00
    END AS estimated_commission,
    CASE 
        WHEN COALESCE(SUM(oi.quantity * oi.unit_price), 0.00) > 300.00 THEN 'Outstanding Performance'
        WHEN COALESCE(SUM(oi.quantity * oi.unit_price), 0.00) > 100.00 THEN 'Satisfactory Performance'
        ELSE 'Needs Improvement'
    END AS performance_evaluation
FROM employees e
INNER JOIN departments d ON e.department_id = d.id
LEFT JOIN orders o ON e.id = o.employee_id
LEFT JOIN order_items oi ON o.id = oi.order_id
GROUP BY e.id, e.first_name, e.last_name, d.name, e.salary;

ALTER TABLE customers ADD COLUMN created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE products ADD COLUMN updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP;

GRANT USAGE ON SCHEMA public TO reporting_user;
GRANT USAGE ON SCHEMA public TO app_developer;

GRANT SELECT ON TABLE customers TO reporting_user;
GRANT SELECT ON TABLE products TO reporting_user;
GRANT SELECT ON TABLE categories TO reporting_user;
GRANT SELECT ON TABLE customer_revenue_summary TO reporting_user;
GRANT SELECT ON TABLE employee_sales_performance TO reporting_user;

GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE customers TO app_developer;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE orders TO app_developer;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE order_items TO app_developer;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE products TO app_developer;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE categories TO app_developer;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE employees TO app_developer;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE departments TO app_developer;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE audit_logs TO app_developer;

GRANT USAGE, SELECT ON SEQUENCE customers_id_seq TO app_developer;
GRANT USAGE, SELECT ON SEQUENCE orders_id_seq TO app_developer;
GRANT USAGE, SELECT ON SEQUENCE order_items_id_seq TO app_developer;
GRANT USAGE, SELECT ON SEQUENCE products_id_seq TO app_developer;
GRANT USAGE, SELECT ON SEQUENCE categories_id_seq TO app_developer;
GRANT USAGE, SELECT ON SEQUENCE employees_id_seq TO app_developer;
GRANT USAGE, SELECT ON SEQUENCE departments_id_seq TO app_developer;
GRANT USAGE, SELECT ON SEQUENCE audit_logs_id_seq TO app_developer;