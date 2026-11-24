DROP TABLE IF EXISTS sales_summary;
DROP TABLE IF EXISTS audit_logs;
DROP TABLE IF EXISTS order_items;
DROP TABLE IF EXISTS orders;
DROP TABLE IF EXISTS products;
DROP TABLE IF EXISTS customers;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;

DROP ROLE IF EXISTS reporting_user;
DROP ROLE IF EXISTS app_developer;
DROP ROLE IF EXISTS data_analyst;

CREATE ROLE reporting_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE app_developer WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE data_analyst WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(100) UNIQUE NOT NULL,
    budget NUMERIC(15, 2) NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    department_id INT REFERENCES departments(id) ON DELETE CASCADE,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    salary NUMERIC(12, 2) NOT NULL,
    hire_date DATE NOT NULL,
    status VARCHAR(20) DEFAULT 'active'
);

CREATE TABLE customers (
    id SERIAL PRIMARY KEY,
    company_name VARCHAR(150) NOT NULL,
    contact_name VARCHAR(100),
    email VARCHAR(100) UNIQUE,
    phone VARCHAR(30),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE products (
    id SERIAL PRIMARY KEY,
    sku VARCHAR(50) UNIQUE NOT NULL,
    name VARCHAR(150) NOT NULL,
    description TEXT,
    price NUMERIC(10, 2) NOT NULL,
    stock_quantity INT NOT NULL DEFAULT 0
);

CREATE TABLE orders (
    id SERIAL PRIMARY KEY,
    customer_id INT REFERENCES customers(id) ON DELETE CASCADE,
    employee_id INT REFERENCES employees(id) ON DELETE CASCADE,
    order_date TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    status VARCHAR(50) NOT NULL,
    shipping_address TEXT NOT NULL
);

CREATE TABLE order_items (
    id SERIAL PRIMARY KEY,
    order_id INT REFERENCES orders(id) ON DELETE CASCADE,
    product_id INT REFERENCES products(id) ON DELETE CASCADE,
    quantity INT NOT NULL,
    unit_price NUMERIC(10, 2) NOT NULL,
    discount NUMERIC(5, 2) DEFAULT 0.00
);

CREATE TABLE audit_logs (
    id SERIAL PRIMARY KEY,
    table_name VARCHAR(100) NOT NULL,
    action VARCHAR(50) NOT NULL,
    performed_by VARCHAR(100) DEFAULT CURRENT_USER,
    performed_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    old_values TEXT,
    new_values TEXT
);

CREATE TABLE sales_summary (
    id SERIAL PRIMARY KEY,
    calculation_date TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    customer_id INT,
    total_revenue NUMERIC(15, 4),
    discount_impact NUMERIC(15, 4),
    estimated_tax NUMERIC(15, 4),
    net_revenue NUMERIC(15, 4),
    rank_by_revenue INT
);

INSERT INTO departments (name, budget)
SELECT 
    'Department ' || i, 
    (250000.00 * i + (random() * 50000.00))::NUMERIC(15, 2)
FROM generate_series(1, 10) i;

INSERT INTO employees (department_id, first_name, last_name, email, salary, hire_date)
SELECT 
    (1 + (i % 10)), 
    'EmpFirst' || i, 
    'EmpLast' || i, 
    'employee.' || i || '@enterprise-corp.com', 
    (40000.00 + (random() * 80000.00))::NUMERIC(12, 2), 
    (CURRENT_DATE - (i * 12) * INTERVAL '1 day')::DATE
FROM generate_series(1, 50) i;

INSERT INTO customers (company_name, contact_name, email, phone)
SELECT 
    'Enterprise Customer ' || i, 
    'Contact Person ' || i, 
    'contact.' || i || '@customer-domain.org', 
    '+1-555-' || (100000 + i)
FROM generate_series(1, 100) i;

INSERT INTO products (sku, name, description, price, stock_quantity)
SELECT 
    'SKU-' || (1000 + i) || '-' || chr(65 + (i % 26)), 
    'Premium Product ' || i, 
    'High quality description for premium grade catalog item number ' || i, 
    (15.99 + (i * 2.5) + (random() * 10.0))::NUMERIC(10, 2), 
    (10 + (i * 3))
FROM generate_series(1, 150) i;

INSERT INTO orders (customer_id, employee_id, order_date, status, shipping_address)
SELECT 
    (1 + (i % 100)), 
    (1 + (i % 50)), 
    CURRENT_TIMESTAMP - (i * 3) * INTERVAL '1 hour', 
    CASE WHEN i % 5 = 0 THEN 'Pending' WHEN i % 5 = 1 THEN 'Shipped' ELSE 'Delivered' END, 
    'Address Line ' || i || ', Suite ' || (i * 2) || ', Enterprise Park, Postcode ' || (90000 + i)
FROM generate_series(1, 300) i;

INSERT INTO order_items (order_id, product_id, quantity, unit_price, discount)
SELECT 
    (1 + (i % 300)), 
    (1 + (i % 150)), 
    (1 + (i % 10)), 
    (SELECT price FROM products WHERE id = (1 + (i % 150))), 
    (CASE WHEN i % 4 = 0 THEN 0.05 WHEN i % 10 = 0 THEN 0.15 ELSE 0.00 END)::NUMERIC(5, 2)
FROM generate_series(1, 1200) i;

WITH raw_sales AS (
    SELECT 
        o.customer_id,
        (oi.quantity * oi.unit_price) AS gross,
        ((oi.quantity * oi.unit_price) * oi.discount) AS discount_val
    FROM orders o
    JOIN order_items oi ON o.id = oi.order_id
),
aggregated_sales AS (
    SELECT 
        customer_id,
        SUM(gross) AS total_gross,
        SUM(discount_val) AS total_discount,
        SUM(gross - discount_val) AS net_before_tax,
        SUM(
            CASE 
                WHEN (gross - discount_val) > 5000.00 THEN (gross - discount_val) * 0.18
                WHEN (gross - discount_val) > 1000.00 THEN (gross - discount_val) * 0.12
                ELSE (gross - discount_val) * 0.05
            END
        ) AS computed_tax
    FROM raw_sales
    GROUP BY customer_id
)
INSERT INTO sales_summary (customer_id, total_revenue, discount_impact, estimated_tax, net_revenue, rank_by_revenue)
SELECT 
    customer_id,
    total_gross,
    total_discount,
    computed_tax,
    (net_before_tax + computed_tax) AS calculated_net,
    DENSE_RANK() OVER (ORDER BY (net_before_tax + computed_tax) DESC) AS ranking
FROM aggregated_sales;

ALTER TABLE employees ADD COLUMN performance_rating VARCHAR(30) DEFAULT 'Meets Expectations';
ALTER TABLE customers ADD COLUMN risk_tier VARCHAR(10) DEFAULT 'Low';

GRANT SELECT ON ALL TABLES IN SCHEMA public TO reporting_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO app_developer;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO app_developer;
GRANT SELECT ON customers, orders, order_items, products TO data_analyst;

REVOKE ALL PRIVILEGES ON audit_logs FROM data_analyst;
REVOKE DELETE, TRUNCATE ON ALL TABLES IN SCHEMA public FROM reporting_user;