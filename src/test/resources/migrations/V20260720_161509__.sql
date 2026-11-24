DROP DATABASE IF EXISTS enterprise_migration_db;
CREATE DATABASE enterprise_migration_db;

DROP VIEW IF EXISTS sales_performance_summary;
DROP VIEW IF EXISTS inventory_valuation_report;

DROP TABLE IF EXISTS order_items;
DROP TABLE IF EXISTS orders;
DROP TABLE IF EXISTS inventory;
DROP TABLE IF EXISTS products;
DROP TABLE IF EXISTS warehouses;
DROP TABLE IF EXISTS customers;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;

DROP USER IF EXISTS migration_admin;
DROP USER IF EXISTS migration_readonly;
DROP USER IF EXISTS migration_rw;

CREATE USER migration_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER migration_readonly WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER migration_rw WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    name VARCHAR(150) NOT NULL UNIQUE,
    budget NUMERIC(15, 2) NOT NULL DEFAULT 100000.00,
    postal_code VARCHAR(20),
    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    salary NUMERIC(12, 2) NOT NULL,
    department_id INT REFERENCES departments(department_id),
    hire_date DATE NOT NULL DEFAULT CURRENT_DATE,
    performance_score INT DEFAULT 5 CHECK (performance_score >= 1 AND performance_score <= 10)
);

CREATE TABLE customers (
    customer_id SERIAL PRIMARY KEY,
    company_name VARCHAR(200) NOT NULL,
    contact_name VARCHAR(150),
    email VARCHAR(255) UNIQUE NOT NULL,
    phone VARCHAR(50),
    status VARCHAR(20) DEFAULT 'active',
    credit_limit NUMERIC(12, 2) DEFAULT 50000.00,
    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE warehouses (
    warehouse_id SERIAL PRIMARY KEY,
    location_name VARCHAR(150) NOT NULL UNIQUE,
    address TEXT,
    capacity_sqft INT NOT NULL CHECK (capacity_sqft > 0),
    operational_cost NUMERIC(12, 2) DEFAULT 1500.00
);

CREATE TABLE products (
    product_id SERIAL PRIMARY KEY,
    sku VARCHAR(100) UNIQUE NOT NULL,
    name VARCHAR(255) NOT NULL,
    description TEXT,
    price NUMERIC(12, 2) NOT NULL CHECK (price >= 0),
    cost NUMERIC(12, 2) NOT NULL CHECK (cost >= 0),
    weight_kg NUMERIC(8, 2) DEFAULT 1.00,
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE inventory (
    inventory_id SERIAL PRIMARY KEY,
    warehouse_id INT REFERENCES warehouses(warehouse_id),
    product_id INT REFERENCES products(product_id),
    quantity INT NOT NULL DEFAULT 0 CHECK (quantity >= 0),
    low_stock_threshold INT DEFAULT 10,
    last_counted TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE orders (
    order_id SERIAL PRIMARY KEY,
    customer_id INT REFERENCES customers(customer_id),
    employee_id INT REFERENCES employees(employee_id),
    order_date TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    shipping_address TEXT NOT NULL,
    status VARCHAR(50) DEFAULT 'pending',
    shipping_cost NUMERIC(12, 2) DEFAULT 0.00,
    total_amount NUMERIC(15, 2) DEFAULT 0.00
);

CREATE TABLE order_items (
    order_item_id SERIAL PRIMARY KEY,
    order_id INT REFERENCES orders(order_id),
    product_id INT REFERENCES products(product_id),
    quantity INT NOT NULL CHECK (quantity > 0),
    unit_price NUMERIC(12, 2) NOT NULL,
    discount NUMERIC(5, 2) DEFAULT 0.00 CHECK (discount >= 0.00 AND discount <= 100.00)
);

INSERT INTO departments (name, budget, postal_code) VALUES
('Corporate HQ', 1250000.00, '10001'),
('Logistics & Supply Chain', 850000.00, '90210'),
('Sales & Marketing', 950000.00, '60601'),
('Customer Success', 450000.00, '30301');

INSERT INTO employees (first_name, last_name, email, salary, department_id, hire_date, performance_score)
SELECT
    names.first_name,
    names.last_name,
    LOWER(names.first_name || '.' || names.last_name || '@enterprise.com'),
    base_salary + (random_factor * 15000),
    dept.department_id,
    CURRENT_DATE - (random_days_ago * INTERVAL '1 day'),
    floor(random_score)::int
FROM (
    VALUES
    ('John', 'Doe', 65000.00, 0.45, 'Corporate HQ', 350, 8.2),
    ('Jane', 'Smith', 75000.00, 0.65, 'Corporate HQ', 120, 9.1),
    ('Alice', 'Johnson', 55000.00, 0.20, 'Sales & Marketing', 500, 7.5),
    ('Bob', 'Brown', 58000.00, 0.35, 'Logistics & Supply Chain', 720, 6.8),
    ('Charlie', 'Green', 48000.00, 0.15, 'Customer Success', 80, 8.0)
) AS names(first_name, last_name, base_salary, random_factor, dept_name, random_days_ago, random_score)
JOIN departments dept ON dept.name = names.dept_name;

INSERT INTO customers (company_name, contact_name, email, phone, status, credit_limit) VALUES
('Apex Global', 'Markus Aurelius', 'contact@apexglobal.com', '555-0192', 'active', 150000.00),
('Beacon Solutions', 'Sarah Kerrigan', 'skerrigan@beaconsol.com', '555-0143', 'active', 80000.00),
('Calisto Corp', 'John Sheridan', 'sheridan@calistocorp.net', '555-0188', 'inactive', 25000.00),
('Delta Industries', 'Ellen Ripley', 'ripley@deltaind.org', '555-1122', 'active', 200000.00);

INSERT INTO warehouses (location_name, address, capacity_sqft, operational_cost) VALUES
('East Coast Hub', '100 Industrial Parkway, Newark, NJ', 50000, 4500.00),
('West Coast Terminal', '500 Logistics Drive, Oakland, CA', 75000, 6200.00),
('Midwest Distribution', '250 Freight Ave, Chicago, IL', 60000, 5100.00);

INSERT INTO products (sku, name, description, price, cost, weight_kg) VALUES
('PROD-TECH-001', 'Enterprise Server Rack V1', 'High-performance computing enclosure', 1250.00, 750.00, 45.50),
('PROD-TECH-002', 'Fiber Optic Cable 50m', 'Ultra-low latency single mode cable', 120.00, 45.00, 2.30),
('PROD-OFFICE-101', 'Ergonomic Mesh Chair', 'Fully adjustable mesh seating with lumbar support', 350.00, 180.00, 15.00),
('PROD-OFFICE-102', 'Standing Desk Dual-Motor', 'Electric adjustable height sit-stand desk', 550.00, 290.00, 32.00),
('PROD-LOG-201', 'Heavy Duty Pallet Jack', 'Hydraulic hand pallet truck 2500kg capacity', 450.00, 220.00, 75.00);

INSERT INTO inventory (warehouse_id, product_id, quantity, low_stock_threshold)
SELECT
    w.warehouse_id,
    p.product_id,
    CASE
        WHEN w.location_name = 'East Coast Hub' THEN 150
        WHEN w.location_name = 'West Coast Terminal' THEN 250
        ELSE 100
    END - CASE WHEN p.sku LIKE '%TECH%' THEN 40 ELSE 10 END,
    CASE WHEN p.price > 500.00 THEN 5 ELSE 15 END
FROM warehouses w
CROSS JOIN products p;

INSERT INTO orders (customer_id, employee_id, order_date, shipping_address, status, shipping_cost)
SELECT
    c.customer_id,
    e.employee_id,
    CURRENT_TIMESTAMP - (random_days.n * INTERVAL '1 day'),
    w.address,
    'pending',
    15.00 * random_days.n
FROM customers c
CROSS JOIN (SELECT employee_id FROM employees ORDER BY employee_id LIMIT 1) e
CROSS JOIN (SELECT warehouse_id, address FROM warehouses ORDER BY warehouse_id LIMIT 1) w
CROSS JOIN (VALUES (1), (2), (3)) AS random_days(n)
WHERE c.status = 'active';

INSERT INTO order_items (order_id, product_id, quantity, unit_price, discount)
SELECT
    o.order_id,
    p.product_id,
    (1 + (o.order_id % 3)) AS quantity,
    p.price,
    CASE WHEN (o.order_id % 2) = 0 THEN 10.00 ELSE 0.00 END AS discount
FROM orders o
CROSS JOIN products p
WHERE (o.order_id + p.product_id) % 4 = 1;

UPDATE orders
SET total_amount = calculated_totals.grand_total
FROM (
    SELECT
        oi.order_id,
        COALESCE(SUM((oi.quantity * oi.unit_price) * (1.0 - (oi.discount / 100.0))), 0) + o.shipping_cost AS grand_total
    FROM orders o
    JOIN order_items oi ON o.order_id = oi.order_id
    GROUP BY oi.order_id, o.shipping_cost
) AS calculated_totals
WHERE orders.order_id = calculated_totals.order_id;

UPDATE employees
SET salary = salary * (
    1.0 + (
        CASE
            WHEN performance_score >= 9 THEN 0.15
            WHEN performance_score >= 7 THEN 0.10
            WHEN performance_score >= 5 THEN 0.05
            ELSE 0.02
        END
    ) + (
        CASE
            WHEN hire_date < (CURRENT_DATE - INTERVAL '1095 days') THEN 0.05
            WHEN hire_date < (CURRENT_DATE - INTERVAL '365 days') THEN 0.02
            ELSE 0.00
        END
    )
);

CREATE VIEW sales_performance_summary AS
WITH sales_metrics AS (
    SELECT
        e.employee_id,
        e.first_name || ' ' || e.last_name AS employee_name,
        d.name AS department_name,
        COUNT(DISTINCT o.order_id) AS total_orders_handled,
        COALESCE(SUM(o.total_amount), 0) AS gross_sales_value,
        COALESCE(AVG(o.total_amount), 0) AS average_order_value,
        RANK() OVER (PARTITION BY d.department_id ORDER BY COALESCE(SUM(o.total_amount), 0) DESC) AS sales_rank_in_dept
    FROM employees e
    INNER JOIN departments d ON e.department_id = d.department_id
    LEFT JOIN orders o ON e.employee_id = o.employee_id
    GROUP BY e.employee_id, e.first_name, e.last_name, d.name, d.department_id
)
SELECT
    employee_id,
    employee_name,
    department_name,
    total_orders_handled,
    gross_sales_value,
    average_order_value,
    sales_rank_in_dept,
    CASE
        WHEN gross_sales_value > 5000 THEN 'Elite Performer'
        WHEN gross_sales_value BETWEEN 2000 AND 5000 THEN 'Solid Performer'
        ELSE 'Needs Support/Onboarding'
    END AS performance_bracket
FROM sales_metrics;

CREATE VIEW inventory_valuation_report AS
SELECT
    w.location_name AS warehouse_location,
    p.sku AS product_sku,
    p.name AS product_name,
    i.quantity AS current_stock,
    p.price AS unit_selling_price,
    p.cost AS unit_cost,
    (i.quantity * p.cost) AS total_inventory_cost_value,
    (i.quantity * p.price) AS total_inventory_retail_value,
    ((i.quantity * p.price) - (i.quantity * p.cost)) AS potential_gross_profit,
    CASE
        WHEN i.quantity <= i.low_stock_threshold THEN 'CRITICAL: Reorder Immediately'
        WHEN i.quantity <= (i.low_stock_threshold * 2) THEN 'WARNING: Low Stock Warning'
        ELSE 'OK: Sufficient Stock'
    END AS stock_status
FROM inventory i
JOIN warehouses w ON i.warehouse_id = w.warehouse_id
JOIN products p ON i.product_id = p.product_id;

GRANT USAGE ON SCHEMA public TO migration_admin;
GRANT USAGE ON SCHEMA public TO migration_readonly;
GRANT USAGE ON SCHEMA public TO migration_rw;

GRANT ALL PRIVILEGES ON TABLE departments, employees, customers, warehouses, products, inventory, orders, order_items TO migration_admin;
GRANT SELECT ON TABLE departments, employees, customers, warehouses, products, inventory, orders, order_items TO migration_readonly;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE departments, employees, customers, warehouses, products, inventory, orders, order_items TO migration_rw;

GRANT SELECT ON TABLE sales_performance_summary, inventory_valuation_report TO migration_readonly;
GRANT SELECT ON TABLE sales_performance_summary, inventory_valuation_report TO migration_rw;
GRANT ALL PRIVILEGES ON TABLE sales_performance_summary, inventory_valuation_report TO migration_admin;

GRANT ALL ON ALL SEQUENCES IN SCHEMA public TO migration_admin;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO migration_rw;