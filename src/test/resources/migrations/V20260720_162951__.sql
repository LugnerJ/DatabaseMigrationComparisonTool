DROP VIEW IF EXISTS sales_summary_view;
DROP VIEW IF EXISTS employee_performance_view;
DROP TABLE IF EXISTS order_items;
DROP TABLE IF EXISTS orders;
DROP TABLE IF EXISTS inventory;
DROP TABLE IF EXISTS products;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS customers;

DROP USER IF EXISTS migration_reporting_user;
DROP USER IF EXISTS migration_admin_user;

CREATE USER migration_admin_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER migration_reporting_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(100) NOT NULL UNIQUE,
    budget NUMERIC(15, 2) NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    department_id INTEGER REFERENCES departments(id) ON DELETE CASCADE,
    salary NUMERIC(10, 2) NOT NULL,
    hire_date DATE NOT NULL,
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE customers (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    company_name VARCHAR(150) NOT NULL,
    contact_name VARCHAR(100),
    email VARCHAR(100) UNIQUE,
    region VARCHAR(50) NOT NULL,
    metadata JSONB,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE products (
    id SERIAL PRIMARY KEY,
    sku VARCHAR(50) UNIQUE NOT NULL,
    name VARCHAR(150) NOT NULL,
    description TEXT,
    price NUMERIC(10, 2) NOT NULL,
    category VARCHAR(100) NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE inventory (
    product_id INTEGER PRIMARY KEY REFERENCES products(id) ON DELETE CASCADE,
    quantity INTEGER NOT NULL DEFAULT 0,
    warehouse_location VARCHAR(100) NOT NULL,
    last_updated TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE orders (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    customer_id UUID REFERENCES customers(id) ON DELETE CASCADE,
    employee_id INTEGER REFERENCES employees(id) ON DELETE CASCADE,
    order_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    status VARCHAR(50) DEFAULT 'Pending',
    total_amount NUMERIC(12, 2) DEFAULT 0.00
);

CREATE TABLE order_items (
    id BIGSERIAL PRIMARY KEY,
    order_id UUID REFERENCES orders(id) ON DELETE CASCADE,
    product_id INTEGER REFERENCES products(id) ON DELETE CASCADE,
    quantity INTEGER NOT NULL,
    unit_price NUMERIC(10, 2) NOT NULL,
    discount NUMERIC(5, 2) DEFAULT 0.00
);

ALTER TABLE orders ADD COLUMN tracking_number VARCHAR(100);
ALTER TABLE customers ADD COLUMN total_spent NUMERIC(15, 2) DEFAULT 0.00;

INSERT INTO departments (name, budget) VALUES
('Sales and Marketing', 1200000.00),
('Research and Development', 2500000.00),
('Information Technology', 1800000.00),
('Customer Success', 800000.00),
('Human Resources', 350000.00);

INSERT INTO employees (first_name, last_name, email, department_id, salary, hire_date)
SELECT 
    'Emp_First_' || s.idx AS first_name,
    'Emp_Last_' || s.idx AS last_name,
    'employee.' || s.idx || '@enterprise.company' AS email,
    (s.idx % 5) + 1 AS department_id,
    45000.00 + (s.idx * 1500) AS salary,
    CAST(CURRENT_DATE - (s.idx * 15) AS DATE) AS hire_date
FROM generate_series(1, 40) AS s(idx);
commit;
INSERT INTO customers (company_name, contact_name, email, region, metadata)
SELECT 
    'Enterprise Corp ' || s.idx AS company_name,
    'Client Contact ' || s.idx AS contact_name,
    'contact_' || s.idx || '@enterprisecorp' || s.idx || '.com' AS email,
    CASE 
        WHEN s.idx % 4 = 0 THEN 'North America'
        WHEN s.idx % 4 = 1 THEN 'Europe'
        WHEN s.idx % 4 = 2 THEN 'Asia-Pacific'
        ELSE 'Latin America'
    END AS region,
    CAST('{"tier": "' || CASE WHEN s.idx % 3 = 0 THEN 'Platinum' WHEN s.idx % 3 = 1 THEN 'Gold' ELSE 'Silver' END || '", "preferred_channel": "Email"}' AS JSONB) AS metadata
FROM generate_series(1, 50) AS s(idx);

INSERT INTO products (sku, name, description, price, category)
SELECT 
    'SKU-' || 1000 + s.idx AS sku,
    'Enterprise Solution v' || s.idx || '.0' AS name,
    'High performance system module design version ' || s.idx AS description,
    150.00 + (s.idx * 45.50) AS price,
    CASE 
        WHEN s.idx % 3 = 0 THEN 'Software'
        WHEN s.idx % 3 = 1 THEN 'Hardware'
        ELSE 'SaaS Subscription'
    END AS category
FROM generate_series(1, 30) AS s(idx);

INSERT INTO inventory (product_id, quantity, warehouse_location)
SELECT 
    p.id,
    100 + (p.id * 5) AS quantity,
    'Warehouse Section ' || CHR(65 + (p.id % 6)) || '-' || (p.id % 10) AS warehouse_location
FROM products p;

INSERT INTO orders (id, customer_id, employee_id, order_date, status, total_amount)
SELECT 
    gen_random_uuid() AS id,
    c.id AS customer_id,
    e.id AS employee_id,
    CURRENT_TIMESTAMP - (s.idx * INTERVAL '3 hours') AS order_date,
    CASE 
        WHEN s.idx % 5 = 0 THEN 'Shipped'
        WHEN s.idx % 5 = 1 THEN 'Processing'
        WHEN s.idx % 5 = 2 THEN 'Completed'
        WHEN s.idx % 5 = 3 THEN 'On Hold'
        ELSE 'Cancelled'
    END AS status,
    0.00 AS total_amount
FROM generate_series(1, 100) AS s(idx)
CROSS JOIN LATERAL (SELECT id FROM customers ORDER BY random() LIMIT 1) c
CROSS JOIN LATERAL (SELECT id FROM employees ORDER BY random() LIMIT 1) e;

INSERT INTO order_items (order_id, product_id, quantity, unit_price, discount)
SELECT 
    o.id AS order_id,
    p.id AS product_id,
    (ROW_NUMBER() OVER (PARTITION BY o.id) % 5) + 1 AS quantity,
    p.price AS unit_price,
    CASE WHEN (ROW_NUMBER() OVER (PARTITION BY o.id) % 3) = 0 THEN 5.00 ELSE 0.00 END AS discount
FROM orders o
CROSS JOIN LATERAL (SELECT id, price FROM products ORDER BY random() LIMIT 3) p;

WITH calculated_totals AS (
    SELECT 
        order_id,
        SUM((unit_price * quantity) * (1.00 - (discount / 100.00))) AS calculated_sum
    FROM order_items
    GROUP BY order_id
)
UPDATE orders o
SET total_amount = calculated_totals.calculated_sum
FROM calculated_totals
WHERE o.id = calculated_totals.order_id;

WITH customer_sum AS (
    SELECT 
        customer_id,
        SUM(total_amount) AS sum_spent
    FROM orders
    WHERE status != 'Cancelled'
    GROUP BY customer_id
)
UPDATE customers c
SET total_spent = customer_sum.sum_spent
FROM customer_sum
WHERE c.id = customer_sum.customer_id;

CREATE VIEW sales_summary_view AS
SELECT 
    o.id AS order_id,
    o.order_date,
    o.status AS order_status,
    o.total_amount,
    c.company_name AS customer_name,
    c.region AS customer_region,
    c.metadata->>'tier' AS customer_tier,
    e.first_name || ' ' || e.last_name AS sales_representative,
    d.name AS representative_department,
    COUNT(oi.id) AS unique_items_count,
    SUM(oi.quantity) AS total_items_quantity,
    SUM((oi.unit_price * oi.quantity) * (oi.discount / 100.00)) AS total_discount_given
FROM orders o
JOIN customers c ON o.customer_id = c.id
JOIN employees e ON o.employee_id = e.id
JOIN departments d ON e.department_id = d.id
LEFT JOIN order_items oi ON oi.order_id = o.id
GROUP BY 
    o.id, 
    o.order_date, 
    o.status, 
    o.total_amount, 
    c.company_name, 
    c.region, 
    c.metadata, 
    e.first_name, 
    e.last_name, 
    d.name;
commit;
CREATE VIEW employee_performance_view AS
SELECT 
    e.id AS employee_id,
    e.first_name || ' ' || e.last_name AS employee_full_name,
    d.name AS department_name,
    e.salary,
    COUNT(o.id) FILTER (WHERE o.status != 'Cancelled') AS completed_orders_count,
    COALESCE(SUM(o.total_amount) FILTER (WHERE o.status != 'Cancelled'), 0.00) AS total_sales_volume,
    CASE 
        WHEN COUNT(o.id) FILTER (WHERE o.status != 'Cancelled') > 0 
        THEN COALESCE(SUM(o.total_amount) FILTER (WHERE o.status != 'Cancelled'), 0.00) / COUNT(o.id) FILTER (WHERE o.status != 'Cancelled')
        ELSE 0.00
    END AS average_sale_value,
    DENSE_RANK() OVER (PARTITION BY d.id ORDER BY COALESCE(SUM(o.total_amount) FILTER (WHERE o.status != 'Cancelled'), 0.00) DESC) AS rank_in_department
FROM employees e
JOIN departments d ON e.department_id = d.id
LEFT JOIN orders o ON o.employee_id = e.id
GROUP BY e.id, e.first_name, e.last_name, d.id, d.name, e.salary;

GRANT SELECT ON ALL TABLES IN SCHEMA public TO migration_reporting_user;
GRANT SELECT ON ALL SEQUENCES IN SCHEMA public TO migration_reporting_user;

GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA public TO migration_admin_user;
GRANT ALL PRIVILEGES ON ALL SEQUENCES IN SCHEMA public TO migration_admin_user;