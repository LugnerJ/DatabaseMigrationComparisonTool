DROP VIEW IF EXISTS vw_sales_and_performance_analytics;
DROP VIEW IF EXISTS vw_customer_financial_health;
DROP TABLE IF EXISTS audit_logs;
DROP TABLE IF EXISTS order_items;
DROP TABLE IF EXISTS orders;
DROP TABLE IF EXISTS products;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS customers;

DROP USER IF EXISTS erp_admin;
DROP USER IF EXISTS erp_analyst;
DROP USER IF EXISTS erp_read_only;

CREATE USER erp_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER erp_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER erp_read_only WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE departments (
    dept_id SERIAL PRIMARY KEY,
    dept_name VARCHAR(150) NOT NULL UNIQUE,
    budget NUMERIC(15, 2) NOT NULL CHECK (budget > 0.00 AND budget < 100000000.00),
    tax_code VARCHAR(50) DEFAULT 'TAX-STANDARD-001'
);

CREATE TABLE employees (
    emp_id SERIAL PRIMARY KEY,
    dept_id INT REFERENCES departments(dept_id),
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE CHECK (email ~* '^[A-Za-z0-9._%-]+@[A-Za-z0-9.-]+\.[A-Za-z]{2,4}$'),
    salary NUMERIC(12, 2) NOT NULL CHECK (salary >= 20000.00),
    hire_date DATE NOT NULL DEFAULT CURRENT_DATE,
    performance_score INT DEFAULT 3 CHECK (performance_score BETWEEN 1 AND 5),
    meta_info VARCHAR(1000) DEFAULT 'INIT-RECORD-EMP'
);

CREATE TABLE customers (
    cust_id SERIAL PRIMARY KEY,
    company_name VARCHAR(200) NOT NULL,
    contact_email VARCHAR(255) NOT NULL UNIQUE CHECK (contact_email ~* '^[A-Za-z0-9._%-]+@[A-Za-z0-9.-]+\.[A-Za-z]{2,4}$'),
    country VARCHAR(100) DEFAULT 'United States',
    credit_limit NUMERIC(12, 2) DEFAULT 5000.00 CHECK (credit_limit >= 0.00),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    account_status VARCHAR(20) DEFAULT 'ACTIVE' CHECK (account_status IN ('ACTIVE', 'SUSPENDED', 'INACTIVE'))
);

CREATE TABLE products (
    prod_id SERIAL PRIMARY KEY,
    sku VARCHAR(100) UNIQUE NOT NULL CHECK (LENGTH(sku) >= 8),
    prod_name VARCHAR(200) NOT NULL,
    unit_price NUMERIC(10, 2) NOT NULL CHECK (unit_price > 0.00),
    stock_qty INT NOT NULL DEFAULT 0 CHECK (stock_qty >= 0),
    weight_kg NUMERIC(6, 2) DEFAULT 1.00 CHECK (weight_kg > 0.00),
    safety_stock_level INT DEFAULT 10 CHECK (safety_stock_level >= 0)
);

CREATE TABLE orders (
    order_id SERIAL PRIMARY KEY,
    cust_id INT REFERENCES customers(cust_id),
    emp_id INT REFERENCES employees(emp_id),
    order_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    required_date TIMESTAMP,
    shipped_date TIMESTAMP,
    ship_via VARCHAR(100),
    freight_cost NUMERIC(8, 2) DEFAULT 0.00 CHECK (freight_cost >= 0.00),
    status VARCHAR(30) DEFAULT 'PENDING' CHECK (status IN ('PENDING', 'PROCESSING', 'SHIPPED', 'CANCELLED', 'DELIVERED'))
);

CREATE TABLE order_items (
    order_id INT REFERENCES orders(order_id),
    prod_id INT REFERENCES products(prod_id),
    quantity INT NOT NULL CHECK (quantity > 0),
    unit_price NUMERIC(10, 2) NOT NULL CHECK (unit_price >= 0.00),
    discount NUMERIC(4, 2) DEFAULT 0.00 CHECK (discount >= 0.00 AND discount <= 1.00),
    PRIMARY KEY (order_id, prod_id)
);

CREATE TABLE audit_logs (
    log_id SERIAL PRIMARY KEY,
    log_timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    actor VARCHAR(100) DEFAULT CURRENT_USER,
    action VARCHAR(50) NOT NULL,
    impacted_table VARCHAR(100) NOT NULL,
    old_values VARCHAR(2000),
    new_values VARCHAR(2000),
    severity VARCHAR(10) CHECK (severity IN ('INFO', 'WARNING', 'CRITICAL'))
);

ALTER TABLE departments ADD COLUMN notes VARCHAR(500);
ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE customers ADD COLUMN tax_identifier VARCHAR(50);

CREATE VIEW vw_sales_and_performance_analytics AS
WITH sales_per_item AS (
    SELECT 
        oi.order_id,
        oi.prod_id,
        oi.quantity,
        oi.unit_price,
        oi.discount,
        (oi.quantity * oi.unit_price * (1.00 - oi.discount)) AS gross_item_revenue,
        CASE 
            WHEN oi.discount > 0.15 THEN 'HIGH_DISCOUNT'
            WHEN oi.discount > 0.00 THEN 'STANDARD_DISCOUNT'
            ELSE 'NO_DISCOUNT'
        END AS discount_tier
    FROM order_items oi
),
order_metrics AS (
    SELECT 
        o.order_id,
        o.cust_id,
        o.emp_id,
        o.order_date,
        COALESCE(o.freight_cost, 0.00) AS freight,
        SUM(spi.gross_item_revenue) AS raw_order_total,
        SUM(spi.gross_item_revenue) + COALESCE(o.freight_cost, 0.00) AS net_order_total,
        COUNT(spi.prod_id) AS distinct_products_ordered
    FROM orders o
    JOIN sales_per_item spi ON o.order_id = spi.order_id
    GROUP BY o.order_id, o.cust_id, o.emp_id, o.order_date, o.freight_cost
),
employee_performance AS (
    SELECT 
        e.emp_id,
        e.first_name,
        e.last_name,
        e.salary,
        e.performance_score,
        d.dept_name,
        COUNT(om.order_id) AS total_orders_handled,
        COALESCE(SUM(om.net_order_total), 0.00) AS total_sales_volume,
        CASE 
            WHEN e.performance_score = 5 THEN COALESCE(SUM(om.net_order_total), 0.00) * 0.10
            WHEN e.performance_score = 4 THEN COALESCE(SUM(om.net_order_total), 0.00) * 0.07
            WHEN e.performance_score = 3 THEN COALESCE(SUM(om.net_order_total), 0.00) * 0.04
            ELSE 0.00
        END AS projected_commission
    FROM employees e
    JOIN departments d ON e.dept_id = d.dept_id
    LEFT JOIN order_metrics om ON e.emp_id = om.emp_id
    GROUP BY e.emp_id, e.first_name, e.last_name, e.salary, e.performance_score, d.dept_name
),
ranked_analytics AS (
    SELECT 
        ep.emp_id,
        ep.first_name || ' ' || ep.last_name AS full_name,
        ep.dept_name,
        ep.salary,
        ep.performance_score,
        ep.total_orders_handled,
        ep.total_sales_volume,
        ep.projected_commission,
        RANK() OVER (PARTITION BY ep.dept_name ORDER BY ep.total_sales_volume DESC) AS rank_in_dept,
        DENSE_RANK() OVER (ORDER BY ep.total_sales_volume DESC) AS global_sales_rank,
        AVG(ep.total_sales_volume) OVER (PARTITION BY ep.dept_name) AS avg_dept_sales_volume,
        (ep.total_sales_volume - AVG(ep.total_sales_volume) OVER (PARTITION BY ep.dept_name)) AS dept_variance
    FROM employee_performance ep
)
SELECT 
    ra.emp_id,
    ra.full_name,
    ra.dept_name,
    ra.salary,
    ra.performance_score,
    ra.total_orders_handled,
    ra.total_sales_volume,
    ra.projected_commission,
    ra.rank_in_dept,
    ra.global_sales_rank,
    ra.avg_dept_sales_volume,
    ra.dept_variance,
    '{"employee_id":' || ra.emp_id || 
    ',"name":"' || ra.full_name || 
    '","performance_tier":"' || 
    CASE 
        WHEN ra.performance_score >= 4 AND ra.total_sales_volume > ra.avg_dept_sales_volume THEN 'ELITE'
        WHEN ra.performance_score >= 3 THEN 'PROFICIENT'
        ELSE 'NEEDS_IMPROVEMENT'
    END || '"}' AS summary_payload
FROM ranked_analytics ra;

CREATE VIEW vw_customer_financial_health AS
WITH customer_orders AS (
    SELECT 
        c.cust_id,
        c.company_name,
        c.credit_limit,
        c.country,
        COUNT(o.order_id) AS total_orders,
        COALESCE(SUM(oi.quantity * oi.unit_price * (1.00 - oi.discount)), 0.00) AS total_spent,
        COALESCE(AVG(oi.quantity * oi.unit_price * (1.00 - oi.discount)), 0.00) AS avg_order_value
    FROM customers c
    LEFT JOIN orders o ON c.cust_id = o.cust_id
    LEFT JOIN order_items oi ON o.order_id = oi.order_id
    GROUP BY c.cust_id, c.company_name, c.credit_limit, c.country
)
SELECT 
    co.cust_id,
    co.company_name,
    co.country,
    co.credit_limit,
    co.total_orders,
    co.total_spent,
    co.avg_order_value,
    (co.credit_limit - co.total_spent) AS remaining_credit_exposure,
    CASE 
        WHEN co.total_spent > co.credit_limit THEN 'OVER_EXTENDED'
        WHEN co.total_spent > (co.credit_limit * 0.75) THEN 'WARNING_HIGH_UTILIZATION'
        ELSE 'HEALTHY'
    END AS credit_risk_assessment,
    NTILE(4) OVER (ORDER BY co.total_spent DESC) AS spend_quartile
FROM customer_orders co;

GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA public TO erp_admin;
GRANT ALL PRIVILEGES ON ALL SEQUENCES IN SCHEMA public TO erp_admin;

GRANT SELECT, INSERT, UPDATE ON TABLE orders TO erp_analyst;
GRANT SELECT, INSERT, UPDATE ON TABLE order_items TO erp_analyst;
GRANT SELECT ON TABLE customers TO erp_analyst;
GRANT SELECT ON TABLE products TO erp_analyst;
GRANT SELECT ON TABLE employees TO erp_analyst;
GRANT SELECT ON TABLE departments TO erp_analyst;
GRANT SELECT ON vw_sales_and_performance_analytics TO erp_analyst;
GRANT SELECT ON vw_customer_financial_health TO erp_analyst;

GRANT SELECT ON ALL TABLES IN SCHEMA public TO erp_read_only;
GRANT SELECT ON ALL SEQUENCES IN SCHEMA public TO erp_read_only;