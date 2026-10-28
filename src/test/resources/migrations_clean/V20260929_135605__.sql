DROP VIEW IF EXISTS v_comprehensive_sales_dashboard;
DROP VIEW IF EXISTS v_departmental_salary_efficiency;
DROP VIEW IF EXISTS v_product_profitability;
DROP VIEW IF EXISTS v_employee_financial_impact;

DROP TABLE IF EXISTS inventory_log;
DROP TABLE IF EXISTS order_items;
DROP TABLE IF EXISTS orders;
DROP TABLE IF EXISTS products;
DROP TABLE IF EXISTS customers;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;

DROP USER IF EXISTS migration_admin;
DROP USER IF EXISTS migration_readonly;
DROP USER IF EXISTS migration_analyst;

CREATE USER migration_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER migration_readonly WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER migration_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    department_name VARCHAR(150) NOT NULL UNIQUE,
    budget NUMERIC(15, 2) NOT NULL DEFAULT 100000.00,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) NOT NULL UNIQUE,
    hire_date DATE NOT NULL DEFAULT CURRENT_DATE,
    salary NUMERIC(12, 2) NOT NULL,
    department_id INTEGER REFERENCES departments(department_id) ON DELETE CASCADE,
    is_active BOOLEAN NOT NULL DEFAULT TRUE,
    performance_score INTEGER DEFAULT 3,
    notes TEXT,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE customers (
    customer_id SERIAL PRIMARY KEY,
    company_name VARCHAR(200) NOT NULL,
    contact_name VARCHAR(200),
    contact_email VARCHAR(255) UNIQUE,
    credit_limit NUMERIC(12, 2) DEFAULT 50000.00,
    is_premium BOOLEAN DEFAULT FALSE,
    registration_date DATE DEFAULT CURRENT_DATE
);

CREATE TABLE products (
    product_id SERIAL PRIMARY KEY,
    product_name VARCHAR(255) NOT NULL,
    sku VARCHAR(50) NOT NULL UNIQUE,
    unit_price NUMERIC(10, 2) NOT NULL,
    cost_price NUMERIC(10, 2) NOT NULL,
    stock_quantity INTEGER NOT NULL DEFAULT 0,
    reorder_level INTEGER DEFAULT 10,
    is_discontinued BOOLEAN DEFAULT FALSE,
    description TEXT
);

CREATE TABLE orders (
    order_id SERIAL PRIMARY KEY,
    customer_id INTEGER REFERENCES customers(customer_id) ON DELETE CASCADE,
    employee_id INTEGER REFERENCES employees(employee_id) ON DELETE CASCADE,
    order_date TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    required_date TIMESTAMP WITH TIME ZONE,
    shipped_date TIMESTAMP WITH TIME ZONE,
    ship_via VARCHAR(100),
    freight_charge NUMERIC(10, 2) DEFAULT 0.00,
    status VARCHAR(50) DEFAULT 'Pending'
);

CREATE TABLE order_items (
    order_id INTEGER REFERENCES orders(order_id) ON DELETE CASCADE,
    product_id INTEGER REFERENCES products(product_id) ON DELETE CASCADE,
    unit_price NUMERIC(10, 2) NOT NULL,
    quantity INTEGER NOT NULL,
    discount NUMERIC(4, 3) DEFAULT 0.000,
    PRIMARY KEY (order_id, product_id)
);

CREATE TABLE inventory_log (
    log_id SERIAL PRIMARY KEY,
    product_id INTEGER REFERENCES products(product_id) ON DELETE CASCADE,
    change_quantity INTEGER NOT NULL,
    log_type VARCHAR(50) NOT NULL,
    logged_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    remarks TEXT
);

ALTER TABLE departments ADD COLUMN description TEXT DEFAULT 'No description available';
ALTER TABLE customers ADD COLUMN notes TEXT DEFAULT NULL;

INSERT INTO departments (department_name, budget, description) VALUES 
('Executive', 1500000.00, 'Executive board and strategic operations department'),
('Sales and Marketing', 850000.00, 'Inbound, outbound sales and brand promotion channels'),
('Research and Development', 1200000.00, 'Product engineering, scaling and database innovation core'),
('Customer Success', 400000.00, 'Post-sales configuration and corporate support operations'),
('Logistics and Supply Chain', 650000.00, 'Warehouse management, shipping arrangements and physical security');

INSERT INTO employees (first_name, last_name, email, hire_date, salary, department_id, performance_score, notes) VALUES
('John', 'Doe', 'john.doe@enterprise.com', '2020-01-15', 120000.00, 1, 5, 'Exceptional leadership skills shown during reorganization.'),
('Jane', 'Smith', 'jane.smith@enterprise.com', '2021-03-22', 95000.00, 2, 4, 'Exceeded sales targets consistently.'),
('Robert', 'Johnson', 'robert.johnson@enterprise.com', '2019-11-01', 110000.00, 3, 4, 'Lead developer on core product lines.'),
('Emily', 'Davis', 'emily.davis@enterprise.com', '2022-06-10', 65000.00, 4, 3, 'Handles key corporate client relations.'),
('Michael', 'Wilson', 'michael.wilson@enterprise.com', '2020-08-18', 75000.00, 5, 3, 'Optimized inventory transit costs by 12%.'),
('Sarah', 'Miller', 'sarah.miller@enterprise.com', '2023-01-11', 82000.00, 2, 4, 'Strong outbound marketing lead generation.'),
('David', 'Anderson', 'david.anderson@enterprise.com', '2018-05-25', 135000.00, 3, 5, 'Architected the scalable storage systems.');

INSERT INTO customers (company_name, contact_name, contact_email, credit_limit, is_premium) VALUES
('Acme Corporation', 'Arthur Pendragon', 'art@acme.com', 150000.00, TRUE),
('Globex Corporation', 'Hank Scorpio', 'hank@globex.com', 250000.00, TRUE),
('Initech LLC', 'Peter Gibbons', 'peter@initech.com', 45000.00, FALSE),
('Umbrella Corp', 'Albert Wesker', 'albert@umbrella.com', 500000.00, TRUE),
('Hooli Inc', 'Gavin Belson', 'gavin@hooli.xyz', 350000.00, TRUE),
('Soylent Green Co', 'Robert Thorn', 'thorn@soylent.org', 15000.00, FALSE);

INSERT INTO products (product_name, sku, unit_price, cost_price, stock_quantity, reorder_level, description) VALUES
('Enterprise Database Server License', 'SRV-DB-ENT-01', 4999.99, 1200.00, 100, 5, 'Comprehensive relational database license key for critical systems'),
('Cloud Integration Suite Subscription', 'CLD-INT-SUB-12', 299.99, 45.00, 500, 50, 'Annual recurring subscription key for microservices integrations'),
('High-Performance Analytics Module', 'MOD-ANL-HP-09', 1500.00, 350.00, 250, 20, 'Add-on computation framework designed for massive analytical pipelines'),
('Standard Business Workstation Laptop', 'HW-LAP-STD-05', 1199.99, 850.00, 80, 15, '15-inch high performance business laptop configured for security compliance'),
('Ultra-Wide Developer Monitor 49 Inch', 'HW-MON-UW-49', 899.99, 600.00, 120, 10, 'Curved productivity monitor displaying rich color range profiles'),
('Uninterruptible Power Supply 1500VA', 'HW-UPS-1500', 199.99, 110.00, 45, 8, 'Battery backup device with emergency surge protection functions'),
('Secure Hardware Security Module HSM', 'HW-SEC-HSM-99', 8500.00, 4200.00, 15, 3, 'Cryptographic hardware module designed for enterprise access key containment');

INSERT INTO orders (customer_id, employee_id, order_date, required_date, shipped_date, ship_via, freight_charge, status) VALUES
(1, 2, '2023-10-01 10:30:00+00', '2023-10-15 00:00:00+00', '2023-10-05 14:00:00+00', 'DHL Express', 120.50, 'Shipped'),
(2, 6, '2023-10-03 11:15:00+00', '2023-10-17 00:00:00+00', '2023-10-06 09:30:00+00', 'FedEx Overnight', 250.00, 'Shipped'),
(3, 2, '2023-10-04 15:45:00+00', '2023-10-18 00:00:00+00', '2023-10-08 16:20:00+00', 'UPS Ground', 45.00, 'Shipped'),
(4, 4, '2023-10-10 09:00:00+00', '2023-10-24 00:00:00+00', NULL, 'DHL Express', 850.00, 'Processing'),
(5, 6, '2023-10-12 14:20:00+00', '2023-10-26 00:00:00+00', NULL, 'FedEx Ground', 180.00, 'Pending'),
(1, 4, '2023-10-15 16:10:00+00', '2023-10-29 00:00:00+00', NULL, 'DHL Express', 95.00, 'Pending');

INSERT INTO order_items (order_id, product_id, unit_price, quantity, discount) VALUES
(1, 1, 4999.99, 2, 0.050),
(1, 3, 1500.00, 5, 0.100),
(2, 7, 8500.00, 3, 0.150),
(2, 5, 899.99, 10, 0.000),
(3, 4, 1199.99, 5, 0.000),
(3, 6, 199.99, 5, 0.050),
(4, 1, 4999.99, 10, 0.200),
(4, 7, 8500.00, 2, 0.100),
(5, 2, 299.99, 100, 0.250),
(5, 3, 1500.00, 4, 0.000),
(6, 4, 1199.99, 15, 0.050);

INSERT INTO inventory_log (product_id, change_quantity, log_type, remarks) VALUES
(1, 100, 'Restock', 'Initial database load of inventory'),
(1, -2, 'Order Sale', 'Order #1 fulfillment decrement'),
(3, 250, 'Restock', 'Initial database load of inventory'),
(3, -5, 'Order Sale', 'Order #1 fulfillment decrement'),
(7, 15, 'Restock', 'Initial database load of inventory'),
(7, -3, 'Order Sale', 'Order #2 fulfillment decrement');

UPDATE products
SET unit_price = ROUND(unit_price * 1.05, 2)
WHERE product_id IN (
    SELECT product_id 
    FROM order_items 
    GROUP BY product_id 
    HAVING COUNT(order_id) >= 2
);

UPDATE employees
SET salary = salary + (performance_score * 500.00)
WHERE is_active = TRUE;

CREATE VIEW v_employee_financial_impact AS
SELECT 
    e.employee_id,
    e.first_name || ' ' || e.last_name AS employee_full_name,
    d.department_name,
    e.salary,
    COALESCE(SUM(o.freight_charge), 0) AS total_freight_managed,
    COUNT(DISTINCT o.order_id) AS total_orders_processed,
    COALESCE(SUM(oi.quantity * oi.unit_price * (1 - oi.discount)), 0) AS total_sales_generated,
    CASE 
        WHEN e.salary > 0 THEN 
            ROUND((COALESCE(SUM(oi.quantity * oi.unit_price * (1 - oi.discount)), 0) / e.salary) * 100, 2)
        ELSE 0 
    END AS sales_to_salary_ratio_percentage,
    CASE 
        WHEN COUNT(DISTINCT o.order_id) > 0 THEN 
            ROUND(COALESCE(SUM(oi.quantity * oi.unit_price * (1 - oi.discount)), 0) / COUNT(DISTINCT o.order_id), 2)
        ELSE 0 
    END AS average_order_value
FROM employees e
JOIN departments d ON e.department_id = d.department_id
LEFT JOIN orders o ON e.employee_id = o.employee_id
LEFT JOIN order_items oi ON o.order_id = oi.order_id
GROUP BY e.employee_id, e.first_name, e.last_name, d.department_name, e.salary;

CREATE VIEW v_product_profitability AS
SELECT 
    p.product_id,
    p.product_name,
    p.sku,
    p.unit_price,
    p.cost_price,
    (p.unit_price - p.cost_price) AS unit_margin,
    CASE 
        WHEN p.cost_price > 0 THEN 
            ROUND(((p.unit_price - p.cost_price) / p.cost_price) * 100, 2)
        ELSE 0 
    END AS margin_percentage,
    p.stock_quantity,
    (p.stock_quantity * p.unit_price) AS inventory_valuation,
    COALESCE((
        SELECT SUM(oi.quantity) 
        FROM order_items oi 
        WHERE oi.product_id = p.product_id
    ), 0) AS total_units_sold,
    COALESCE((
        SELECT SUM(oi.quantity * (oi.unit_price - p.cost_price))
        FROM order_items oi 
        WHERE oi.product_id = p.product_id
    ), 0) AS total_realized_profit
FROM products p;

CREATE VIEW v_departmental_salary_efficiency AS
SELECT 
    d.department_id,
    d.department_name,
    d.budget AS total_department_budget,
    COALESCE(SUM(e.salary), 0) AS total_allocated_salaries,
    (d.budget - COALESCE(SUM(e.salary), 0)) AS remaining_budget,
    ROUND((COALESCE(SUM(e.salary), 0) / NULLIF(d.budget, 0)) * 100, 2) AS budget_utilization_percentage,
    COUNT(e.employee_id) AS total_employees,
    CASE 
        WHEN COUNT(e.employee_id) > 0 THEN 
            ROUND(COALESCE(SUM(e.salary), 0) / COUNT(e.employee_id), 2)
        ELSE 0 
    END AS average_employee_salary,
    MAX(e.salary) AS maximum_salary_in_dept,
    MIN(e.salary) AS minimum_salary_in_dept
FROM departments d
LEFT JOIN employees e ON d.department_id = e.department_id
GROUP BY d.department_id, d.department_name, d.budget;

CREATE VIEW v_comprehensive_sales_dashboard AS
SELECT 
    o.order_id,
    c.company_name AS customer_name,
    e.first_name || ' ' || e.last_name AS sales_representative,
    o.order_date,
    o.status AS order_status,
    COUNT(oi.product_id) AS total_distinct_items,
    SUM(oi.quantity) AS total_quantity_ordered,
    SUM(oi.quantity * oi.unit_price) AS gross_order_value,
    SUM(oi.quantity * oi.unit_price * oi.discount) AS total_discount_applied,
    SUM(oi.quantity * oi.unit_price * (1 - oi.discount)) + COALESCE(o.freight_charge, 0) AS net_order_value_with_freight,
    CASE 
        WHEN c.is_premium = TRUE THEN 'Premium Tier'
        ELSE 'Standard Tier'
    END AS customer_tier
FROM orders o
JOIN customers c ON o.customer_id = c.customer_id
JOIN employees e ON o.employee_id = e.employee_id
JOIN order_items oi ON o.order_id = oi.order_id
GROUP BY o.order_id, c.company_name, e.first_name, e.last_name, o.order_date, o.status, o.freight_charge, c.is_premium;

REVOKE ALL ON SCHEMA public FROM PUBLIC;
GRANT USAGE ON SCHEMA public TO PUBLIC;

GRANT USAGE ON SCHEMA public TO migration_admin;
GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA public TO migration_admin;
GRANT ALL PRIVILEGES ON ALL SEQUENCES IN SCHEMA public TO migration_admin;

GRANT USAGE ON SCHEMA public TO migration_readonly;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO migration_readonly;

GRANT USAGE ON SCHEMA public TO migration_analyst;
GRANT SELECT, INSERT, UPDATE ON TABLE orders TO migration_analyst;
GRANT SELECT, INSERT, UPDATE ON TABLE order_items TO migration_analyst;
GRANT SELECT ON TABLE customers TO migration_analyst;
GRANT SELECT ON TABLE products TO migration_analyst;
GRANT SELECT ON TABLE v_comprehensive_sales_dashboard TO migration_analyst;
GRANT SELECT ON TABLE v_product_profitability TO migration_analyst;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO migration_analyst;