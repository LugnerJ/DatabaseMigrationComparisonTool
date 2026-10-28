DROP VIEW IF EXISTS v_customer_sales_analysis;
DROP VIEW IF EXISTS v_order_items_summary;

DROP TABLE IF EXISTS order_items;
DROP TABLE IF EXISTS orders;
DROP TABLE IF EXISTS products;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS customers;

REVOKE ALL ON ALL TABLES IN SCHEMA public FROM public;
REVOKE ALL ON SCHEMA public FROM public;

DROP USER IF EXISTS erp_readonly;
DROP USER IF EXISTS erp_readwrite;
DROP USER IF EXISTS analytics_user;

CREATE USER erp_readonly WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER erp_readwrite WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER analytics_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE departments (
    dept_id SERIAL PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    cost_center VARCHAR(50) UNIQUE NOT NULL,
    budget NUMERIC(15, 2) NOT NULL DEFAULT 100000.00
);

CREATE TABLE employees (
    emp_id SERIAL PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    phone VARCHAR(30),
    hire_date DATE NOT NULL DEFAULT CURRENT_DATE,
    salary NUMERIC(12, 2) NOT NULL,
    manager_id INT REFERENCES employees(emp_id),
    dept_id INT REFERENCES departments(dept_id)
);

CREATE TABLE customers (
    customer_id SERIAL PRIMARY KEY,
    company_name VARCHAR(150) NOT NULL,
    contact_name VARCHAR(100),
    email VARCHAR(100) UNIQUE,
    phone VARCHAR(30),
    active BOOLEAN DEFAULT TRUE NOT NULL,
    credit_limit NUMERIC(12, 2) DEFAULT 50000.00,
    remarks TEXT,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP NOT NULL
);

CREATE TABLE products (
    product_id SERIAL PRIMARY KEY,
    sku VARCHAR(50) UNIQUE NOT NULL,
    name VARCHAR(150) NOT NULL,
    unit_price NUMERIC(12, 2) NOT NULL,
    stock_quantity INT NOT NULL DEFAULT 0,
    category VARCHAR(50) NOT NULL,
    min_stock_level INT DEFAULT 10
);

CREATE TABLE orders (
    order_id SERIAL PRIMARY KEY,
    customer_id INT NOT NULL REFERENCES customers(customer_id),
    emp_id INT REFERENCES employees(emp_id),
    order_date DATE NOT NULL DEFAULT CURRENT_DATE,
    required_date DATE,
    shipped_date DATE,
    freight_charge NUMERIC(10, 2) DEFAULT 0.00,
    tax_rate NUMERIC(4, 2) DEFAULT 0.19 NOT NULL,
    order_status VARCHAR(20) DEFAULT 'Pending' NOT NULL,
    delivery_address VARCHAR(255)
);

CREATE TABLE order_items (
    item_id SERIAL PRIMARY KEY,
    order_id INT NOT NULL REFERENCES orders(order_id) ON DELETE CASCADE,
    product_id INT NOT NULL REFERENCES products(product_id),
    quantity INT NOT NULL,
    unit_price NUMERIC(12, 2) NOT NULL,
    discount NUMERIC(4, 2) DEFAULT 0.00 NOT NULL
);

ALTER TABLE customers ADD COLUMN segment VARCHAR(30) DEFAULT 'Standard';
ALTER TABLE products ADD COLUMN is_discontinued BOOLEAN DEFAULT FALSE;
ALTER TABLE order_items ADD COLUMN tracking_number VARCHAR(100);

INSERT INTO departments (name, cost_center, budget) VALUES 
('Management', 'CC-MGT-001', 500000.00),
('Sales & Marketing', 'CC-SLS-002', 350000.00),
('Logistics', 'CC-LOG-003', 150000.00);

INSERT INTO employees (first_name, last_name, email, phone, hire_date, salary, manager_id, dept_id) VALUES
('Alice', 'Smith', 'alice.smith@compy.com', '555-0101', '2020-01-15', 120000.00, NULL, 1);

INSERT INTO employees (first_name, last_name, email, phone, hire_date, salary, manager_id, dept_id) VALUES
('Bob', 'Jones', 'bob.jones@compy.com', '555-0102', '2021-03-01', 75000.00, 1, 2),
('Charlie', 'Brown', 'charlie.brown@compy.com', '555-0103', '2022-06-15', 60000.00, 1, 3);

INSERT INTO customers (company_name, contact_name, email, phone, active, credit_limit, remarks, segment) VALUES
('Global Corp', 'Sarah Connor', 'sconnor@global.com', '555-2000', TRUE, 100000.00, 'VIP Customer', 'Enterprise'),
('Tech Solutions', 'Miles Dyson', 'mdyson@techsol.com', '555-2001', TRUE, 75000.00, 'Regular tech purchaser', 'Mid-Market'),
('Legacy Retail', 'John Doe', 'jdoe@legacy.com', '555-2002', FALSE, 10000.00, 'Account frozen', 'Retail');

INSERT INTO products (sku, name, unit_price, stock_quantity, category, min_stock_level, is_discontinued) VALUES
('PROD-001', 'Enterprise Server Rack Suite', 1500.00, 50, 'Hardware', 5, FALSE),
('PROD-002', 'High-Speed Fiber Cable 50m', 120.00, 500, 'Cables', 50, FALSE),
('PROD-003', 'Mechanical Keyboard Red Switches', 85.00, 120, 'Accessories', 20, FALSE),
('PROD-004', 'Legacy Monitor 17inch CRT', 45.00, 0, 'Accessories', 0, TRUE);

INSERT INTO orders (customer_id, emp_id, order_date, required_date, shipped_date, freight_charge, tax_rate, order_status, delivery_address) VALUES
(1, 2, '2023-10-01', '2023-10-10', '2023-10-08', 150.00, 0.19, 'Completed', '123 Cyberdyne Blvd'),
(2, 2, '2023-10-15', '2023-10-22', '2023-10-21', 75.00, 0.19, 'Completed', '456 Cyberdyne Rd'),
(1, 2, '2023-11-01', '2023-11-10', NULL, 200.00, 0.19, 'Shipped', '123 Cyberdyne Blvd');

INSERT INTO order_items (order_id, product_id, quantity, unit_price, discount, tracking_number) VALUES
(1, 1, 3, 1450.00, 0.05, 'TRK-10023412'),
(1, 2, 10, 115.00, 0.00, 'TRK-10023413'),
(2, 3, 5, 85.00, 0.10, 'TRK-20045121'),
(3, 1, 5, 1500.00, 0.00, NULL),
(3, 2, 25, 120.00, 0.02, NULL);

CREATE VIEW v_order_items_summary AS
WITH order_base_calculations AS (
    SELECT 
        oi.item_id,
        oi.order_id,
        oi.product_id,
        p.name AS product_name,
        p.sku AS product_sku,
        p.category AS product_category,
        oi.quantity,
        oi.unit_price AS item_unit_price,
        oi.discount AS item_discount_fraction,
        o.tax_rate AS order_tax_rate,
        o.freight_charge AS total_order_freight,
        o.customer_id,
        c.company_name AS customer_company,
        c.segment AS customer_segment,
        e.first_name || ' ' || e.last_name AS sales_representative,
        (oi.quantity * oi.unit_price) AS gross_item_line_amount,
        ((oi.quantity * oi.unit_price) * (1.0 - oi.discount)) AS net_item_line_amount,
        CASE 
            WHEN oi.discount > 0.05 THEN 'High Discount'
            WHEN oi.discount > 0.00 THEN 'Standard Discount'
            ELSE 'No Discount'
        END AS discount_tier
    FROM order_items oi
    JOIN products p ON oi.product_id = p.product_id
    JOIN orders o ON oi.order_id = o.order_id
    JOIN customers c ON o.customer_id = c.customer_id
    LEFT JOIN employees e ON o.emp_id = e.emp_id
),
order_level_shares AS (
    SELECT 
        obc.*,
        SUM(obc.net_item_line_amount) OVER(PARTITION BY obc.order_id) AS total_order_net_amount,
        COUNT(obc.item_id) OVER(PARTITION BY obc.order_id) AS total_items_in_order
    FROM order_base_calculations obc
)
SELECT 
    ols.item_id,
    ols.order_id,
    ols.product_id,
    ols.product_name,
    ols.product_sku,
    ols.product_category,
    ols.quantity,
    ols.item_unit_price,
    ols.item_discount_fraction,
    ols.gross_item_line_amount,
    ols.net_item_line_amount,
    ols.discount_tier,
    ols.total_order_net_amount,
    (ols.net_item_line_amount * ols.order_tax_rate) AS estimated_item_tax,
    (ols.net_item_line_amount + (ols.net_item_line_amount * ols.order_tax_rate)) AS total_item_cost_with_tax,
    CASE 
        WHEN ols.total_order_net_amount > 0 
        THEN ROUND((ols.net_item_line_amount / ols.total_order_net_amount) * ols.total_order_freight, 4)
        ELSE ROUND(ols.total_order_freight / ols.total_items_in_order, 4)
    END AS allocated_item_freight,
    ols.customer_id,
    ols.customer_company,
    ols.customer_segment,
    ols.sales_representative,
    CURRENT_TIMESTAMP AS calculated_at
FROM order_level_shares ols;

CREATE VIEW v_customer_sales_analysis AS
WITH customer_orders_rollup AS (
    SELECT 
        c.customer_id,
        c.company_name,
        c.segment,
        c.credit_limit,
        COUNT(DISTINCT o.order_id) AS total_orders,
        COALESCE(SUM(v.net_item_line_amount), 0.00) AS total_net_spent,
        COALESCE(SUM(v.estimated_item_tax), 0.00) AS total_tax_paid,
        COALESCE(SUM(v.allocated_item_freight), 0.00) AS total_estimated_freight,
        COUNT(CASE WHEN o.order_status = 'Pending' THEN 1 END) AS pending_orders_count,
        COUNT(CASE WHEN o.order_status = 'Shipped' THEN 1 END) AS shipped_orders_count,
        COUNT(CASE WHEN o.order_status = 'Completed' THEN 1 END) AS completed_orders_count
    FROM customers c
    LEFT JOIN orders o ON c.customer_id = o.customer_id
    LEFT JOIN v_order_items_summary v ON o.order_id = v.order_id
    GROUP BY c.customer_id, c.company_name, c.segment, c.credit_limit
)
SELECT 
    cor.customer_id,
    cor.company_name,
    cor.segment,
    cor.credit_limit,
    cor.total_orders,
    ROUND(cor.total_net_spent, 2) AS lifetime_value_net,
    ROUND(cor.total_net_spent + cor.total_tax_paid + cor.total_estimated_freight, 2) AS lifetime_value_gross,
    CASE 
        WHEN cor.total_orders = 0 THEN 0.00
        ELSE ROUND(cor.total_net_spent / cor.total_orders, 2)
    END AS average_net_order_value,
    cor.pending_orders_count,
    cor.shipped_orders_count,
    cor.completed_orders_count,
    CASE 
        WHEN cor.total_net_spent > cor.credit_limit THEN 'EXCEEDS_CREDIT_ALERT'
        WHEN cor.total_net_spent > (cor.credit_limit * 0.8) THEN 'NEAR_CREDIT_LIMIT'
        ELSE 'CREDIT_OK'
    END AS credit_risk_status,
    RANK() OVER (ORDER BY cor.total_net_spent DESC) AS customer_sales_rank,
    NTILE(4) OVER (ORDER BY cor.total_net_spent DESC) AS customer_value_quartile
FROM customer_orders_rollup cor;

GRANT USAGE ON SCHEMA public TO erp_readonly;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO erp_readonly;

GRANT USAGE ON SCHEMA public TO erp_readwrite;
GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO erp_readwrite;
GRANT USAGE, SELECT, UPDATE ON ALL SEQUENCES IN SCHEMA public TO erp_readwrite;

GRANT USAGE ON SCHEMA public TO analytics_user;
GRANT SELECT ON v_order_items_summary TO analytics_user;
GRANT SELECT ON v_customer_sales_analysis TO analytics_user;