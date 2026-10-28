DROP TABLE IF EXISTS sales_performance_report;
DROP TABLE IF EXISTS audit_logs;
DROP TABLE IF EXISTS order_items;
DROP TABLE IF EXISTS orders;
DROP TABLE IF EXISTS products;
DROP TABLE IF EXISTS customers;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;

DROP ROLE IF EXISTS app_admin_user;
DROP ROLE IF EXISTS app_read_write_user;
DROP ROLE IF EXISTS app_read_only_user;

CREATE ROLE app_admin_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE app_read_write_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE app_read_only_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(100) UNIQUE NOT NULL,
    budget NUMERIC(15, 2) NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP NOT NULL
);

CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    department_id INT REFERENCES departments(id) ON DELETE CASCADE,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    salary NUMERIC(12, 2) NOT NULL,
    hire_date DATE NOT NULL,
    is_active BOOLEAN DEFAULT TRUE NOT NULL
);

CREATE TABLE customers (
    id SERIAL PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    phone VARCHAR(20),
    metadata JSONB,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP NOT NULL
);

CREATE TABLE products (
    id SERIAL PRIMARY KEY,
    sku VARCHAR(50) UNIQUE NOT NULL,
    name VARCHAR(150) NOT NULL,
    description TEXT,
    price NUMERIC(10, 2) NOT NULL,
    stock_quantity INT NOT NULL DEFAULT 0,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP NOT NULL
);

CREATE TABLE orders (
    id SERIAL PRIMARY KEY,
    customer_id INT REFERENCES customers(id) ON DELETE CASCADE,
    employee_id INT REFERENCES employees(id) ON DELETE CASCADE,
    order_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP NOT NULL,
    status VARCHAR(30) NOT NULL DEFAULT 'Pending',
    total_amount NUMERIC(12, 2) NOT NULL DEFAULT 0.00
);

CREATE TABLE order_items (
    id SERIAL PRIMARY KEY,
    order_id INT REFERENCES orders(id) ON DELETE CASCADE,
    product_id INT REFERENCES products(id) ON DELETE CASCADE,
    quantity INT NOT NULL,
    unit_price NUMERIC(10, 2) NOT NULL
);

CREATE TABLE audit_logs (
    id SERIAL PRIMARY KEY,
    table_name VARCHAR(100) NOT NULL,
    action_type VARCHAR(50) NOT NULL,
    recorded_by VARCHAR(100) DEFAULT CURRENT_USER NOT NULL,
    payload JSONB,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP NOT NULL
);

CREATE TABLE sales_performance_report (
    id SERIAL PRIMARY KEY,
    employee_name VARCHAR(150) NOT NULL,
    department_name VARCHAR(100) NOT NULL,
    total_sales_count INT NOT NULL,
    total_revenue NUMERIC(15, 2) NOT NULL,
    average_order_value NUMERIC(12, 2) NOT NULL,
    performance_rating VARCHAR(20) NOT NULL,
    calculated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP NOT NULL
);

ALTER TABLE orders ADD COLUMN alternative_delivery_address VARCHAR(255);

INSERT INTO departments (name, budget) VALUES
('Sales', 1500000.00),
('Marketing', 800000.00),
('Product Engineering', 3500000.00),
('Customer Success', 600000.00);

INSERT INTO employees (department_id, first_name, last_name, email, salary, hire_date)
VALUES
((SELECT id FROM departments WHERE name = 'Sales'), 'Alice', 'Smith', 'alice.smith@enterprise.org', 75000.00, '2021-03-15'),
((SELECT id FROM departments WHERE name = 'Sales'), 'Bob', 'Jones', 'bob.jones@enterprise.org', 72000.00, '2022-01-10'),
((SELECT id FROM departments WHERE name = 'Customer Success'), 'Charlie', 'Brown', 'charlie.brown@enterprise.org', 55000.00, '2023-06-01'),
((SELECT id FROM departments WHERE name = 'Product Engineering'), 'Diana', 'Prince', 'diana.prince@enterprise.org', 125000.00, '2020-11-20');

INSERT INTO customers (first_name, last_name, email, phone, metadata)
VALUES
('John', 'Doe', 'john.doe@gmail.com', '+15551234567', '{"tier": "Gold", "preferences": {"marketing": true}}'::jsonb),
('Jane', 'Miller', 'jane.miller@yahoo.com', '+15557654321', '{"tier": "Platinum", "preferences": {"marketing": false}}'::jsonb),
('Robert', 'Taylor', 'robert.t@outlook.com', NULL, '{"tier": "Standard"}'::jsonb);

INSERT INTO products (sku, name, description, price, stock_quantity)
VALUES
('PROD-WGT-001', 'Super Widget X1', 'The ultimate enterprise-grade widget.', 49.99, 500),
('PROD-WGT-002', 'Mini Widget Lite', 'A compact and affordable alternative.', 19.99, 1200),
('PROD-SFT-404', 'Cloud ERP Suite Premium', 'Enterprise license for high volume clients.', 1499.00, 100),
('PROD-HDW-999', 'High Performance Server Rack', 'Standard 42U rack with custom integration options.', 899.50, 45);

INSERT INTO orders (customer_id, employee_id, status, total_amount)
VALUES
(1, 1, 'Completed', 1598.98),
(2, 2, 'Completed', 899.50),
(3, 1, 'Processing', 39.98),
(1, 2, 'Pending', 49.99);

INSERT INTO order_items (order_id, product_id, quantity, unit_price)
VALUES
(1, 3, 1, 1499.00),
(1, 1, 2, 49.99),
(2, 4, 1, 899.50),
(3, 2, 2, 19.99),
(4, 1, 1, 49.99);

INSERT INTO audit_logs (table_name, action_type, payload)
VALUES
('departments', 'INSERT', '{"row_count": 4, "status": "initialized"}'::jsonb),
('employees', 'INSERT', '{"row_count": 4, "status": "initialized"}'::jsonb),
('products', 'INSERT', '{"row_count": 4, "status": "initialized"}'::jsonb);

INSERT INTO sales_performance_report (employee_name, department_name, total_sales_count, total_revenue, average_order_value, performance_rating)
WITH CalculatedSales AS (
    SELECT 
        e.id AS employee_id,
        COALESCE(SUM(o.total_amount), 0.00) AS total_revenue,
        COUNT(o.id) AS total_sales_count,
        CASE 
            WHEN COUNT(o.id) = 0 THEN 0.00 
            ELSE ROUND(COALESCE(SUM(o.total_amount), 0.00) / COUNT(o.id), 2)
        END AS average_order_value
    FROM employees e
    LEFT JOIN orders o ON e.id = o.employee_id
    GROUP BY e.id
)
SELECT 
    (emp.first_name || ' ' || emp.last_name) AS employee_name,
    dept.name AS department_name,
    cs.total_sales_count,
    cs.total_revenue,
    cs.average_order_value,
    CASE 
        WHEN cs.total_revenue >= 1500.00 THEN 'Excellent'
        WHEN cs.total_revenue >= 500.00 AND cs.total_revenue < 1500.00 THEN 'Good'
        WHEN cs.total_revenue > 0.00 AND cs.total_revenue < 500.00 THEN 'Satisfactory'
        ELSE 'Needs Improvement'
    END AS performance_rating
FROM employees emp
INNER JOIN departments dept ON emp.department_id = dept.id
INNER JOIN CalculatedSales cs ON emp.id = cs.employee_id;

GRANT SELECT ON ALL TABLES IN SCHEMA public TO app_read_only_user;

GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO app_read_write_user;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO app_read_write_user;

GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA public TO app_admin_user;
GRANT ALL PRIVILEGES ON ALL SEQUENCES IN SCHEMA public TO app_admin_user;

COMMENT ON TABLE departments IS 'Stores executive organizational units and their financial operations budget';
COMMENT ON TABLE employees IS 'Master registry for company workers, tracking salaries and departmental assignment';
COMMENT ON TABLE customers IS 'Consolidated list of consumer records containing basic info and dynamic metadata attributes';
COMMENT ON TABLE products IS 'Inventory system holding catalog stock identifiers alongside valuation policies';
COMMENT ON TABLE orders IS 'Primary records detailing individual service and retail acquisition operations';
COMMENT ON TABLE order_items IS 'Detailed intersection segments specifying singular purchase quantities and locked prices';
COMMENT ON TABLE audit_logs IS 'Dynamic system tracker tracing metadata events and manual operations';
COMMENT ON TABLE sales_performance_report IS 'Complex aggregate metric reporting targeting general agent performance evaluation metrics';