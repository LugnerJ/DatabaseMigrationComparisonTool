DROP TABLE IF EXISTS order_items;
DROP TABLE IF EXISTS orders;
DROP TABLE IF EXISTS products;
DROP TABLE IF EXISTS customers;
DROP TABLE IF EXISTS departments;

DROP USER IF EXISTS migration_reporting_user;
DROP USER IF EXISTS migration_admin_user;

CREATE USER migration_admin_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER migration_reporting_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE departments (
    dept_id SERIAL PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    cost_center_code VARCHAR(50) UNIQUE NOT NULL,
    budget NUMERIC(15, 4) DEFAULT 100000.0000,
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE customers (
    customer_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    phone VARCHAR(50),
    loyalty_points INTEGER DEFAULT 0,
    signup_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    notes TEXT
);

CREATE TABLE products (
    product_id SERIAL PRIMARY KEY,
    product_name VARCHAR(255) NOT NULL,
    sku VARCHAR(100) UNIQUE NOT NULL,
    description TEXT,
    price NUMERIC(12, 4) NOT NULL,
    discount_rate NUMERIC(5, 4) DEFAULT 0.0000,
    stock_quantity INTEGER DEFAULT 0,
    dept_id INTEGER REFERENCES departments(dept_id),
    is_discontinued BOOLEAN DEFAULT FALSE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE orders (
    order_id SERIAL PRIMARY KEY,
    customer_id INTEGER REFERENCES customers(customer_id),
    order_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    shipping_address TEXT,
    billing_address TEXT,
    order_status VARCHAR(50) DEFAULT 'Pending',
    tax_rate NUMERIC(5, 4) DEFAULT 0.0500,
    shipping_cost NUMERIC(10, 4) DEFAULT 0.0000
);

CREATE TABLE order_items (
    item_id SERIAL PRIMARY KEY,
    order_id INTEGER REFERENCES orders(order_id),
    product_id INTEGER REFERENCES products(product_id),
    quantity INTEGER NOT NULL,
    unit_price NUMERIC(12, 4) NOT NULL,
    discount_applied NUMERIC(12, 4) DEFAULT 0.0000
);

INSERT INTO departments (dept_name, cost_center_code, budget, is_active)
VALUES 
('Electronics', 'CC-ELEC-01', 500000.0000, TRUE),
('Home & Kitchen', 'CC-HOME-02', 300000.0000, TRUE),
('Books & Stationery', 'CC-BOOK-03', 150000.0000, TRUE),
('Apparel & Fashion', 'CC-FASH-04', 450000.0000, TRUE),
('Automotive', 'CC-AUTO-05', 250000.0000, FALSE);

INSERT INTO customers (first_name, last_name, email, phone, loyalty_points, signup_date, notes)
SELECT 
    CASE (g.id % 5)
        WHEN 0 THEN 'John'
        WHEN 1 THEN 'Jane'
        WHEN 2 THEN 'Alice'
        WHEN 3 THEN 'Bob'
        ELSE 'Charlie'
    END AS first_name,
    CASE (g.id % 4)
        WHEN 0 THEN 'Smith'
        WHEN 1 THEN 'Doe'
        WHEN 2 THEN 'Johnson'
        ELSE 'Brown'
    END AS last_name,
    'user_' || g.id || '_' || LOWER(SUBSTRING(MD5(g.id::text) FROM 1 FOR 5)) || '@example.com' AS email,
    '+1-555-' || LPAD(((g.id * 17) % 10000)::text, 4, '0') AS phone,
    (g.id * 13) % 1000 AS loyalty_points,
    CURRENT_TIMESTAMP - (g.id * INTERVAL '1 day') AS signup_date,
    'Auto-generated profile with sequence identifier ' || g.id || ' and hash ' || MD5(g.id::text) AS notes
FROM generate_series(1, 150) AS g(id);

INSERT INTO products (product_name, sku, description, price, discount_rate, stock_quantity, dept_id, is_discontinued)
SELECT 
    'Product Model ' || CHR(65 + (g.id % 26)) || '-' || g.id AS product_name,
    'SKU-' || UPPER(SUBSTRING(MD5(g.id::text) FROM 1 FOR 8)) || '-' || g.id AS sku,
    'High quality product from department ' || (1 + (g.id % 5)) || '. Manufactured using premium materials. Serial key: ' || MD5(g.id::text) AS description,
    (10.50 + (g.id * 7.75) - (g.id * 1.25))::NUMERIC(12, 4) AS price,
    (CASE WHEN g.id % 10 = 0 THEN 0.1500 WHEN g.id % 7 = 0 THEN 0.1000 ELSE 0.0000 END)::NUMERIC(5, 4) AS discount_rate,
    ((g.id * 33) % 250) + 10 AS stock_quantity,
    (1 + (g.id % 5)) AS dept_id,
    CASE WHEN g.id % 30 = 0 THEN TRUE ELSE FALSE END AS is_discontinued
FROM generate_series(1, 100) AS g(id);

INSERT INTO orders (customer_id, order_date, shipping_address, billing_address, order_status, tax_rate, shipping_cost)
SELECT 
    (1 + (g.id % 150)) AS customer_id,
    CURRENT_TIMESTAMP - (g.id * 3 * INTERVAL '1 hour') AS order_date,
    'Street Address No ' || g.id || ', City of ' || CASE (g.id % 3) WHEN 0 THEN 'New York' WHEN 1 THEN 'Los Angeles' ELSE 'Chicago' END || ', ZIP ' || (10000 + g.id) AS shipping_address,
    'Street Address No ' || g.id || ', City of ' || CASE (g.id % 3) WHEN 0 THEN 'New York' WHEN 1 THEN 'Los Angeles' ELSE 'Chicago' END || ', ZIP ' || (10000 + g.id) AS billing_address,
    CASE (g.id % 4)
        WHEN 0 THEN 'Shipped'
        WHEN 1 THEN 'Delivered'
        WHEN 2 THEN 'Processing'
        ELSE 'Cancelled'
    END AS order_status,
    (0.05 + (g.id % 3) * 0.02)::NUMERIC(5, 4) AS tax_rate,
    (5.00 + (g.id % 10) * 1.50)::NUMERIC(10, 4) AS shipping_cost
FROM generate_series(1, 200) AS g(id);

INSERT INTO order_items (order_id, product_id, quantity, unit_price, discount_applied)
SELECT 
    o.order_id,
    p.product_id,
    (1 + (o.order_id * p.product_id) % 5) AS quantity,
    p.price AS unit_price,
    (p.price * p.discount_rate) AS discount_applied
FROM orders o
JOIN products p ON (p.product_id = 1 + (o.order_id * 3 + 7) % 100)
WHERE o.order_status <> 'Cancelled';

WITH customer_spending AS (
    SELECT 
        o.customer_id,
        SUM((oi.quantity * (oi.unit_price - oi.discount_applied)) * (1 + o.tax_rate) + o.shipping_cost) AS total_spent
    FROM orders o
    JOIN order_items oi ON o.order_id = oi.order_id
    WHERE o.order_status = 'Delivered'
    GROUP BY o.customer_id
)
UPDATE customers c
SET loyalty_points = c.loyalty_points + FLOOR(cs.total_spent / 10.00)::INTEGER,
    notes = c.notes || ' | Updated loyalty points based on total spent: ' || ROUND(cs.total_spent, 2)::TEXT
FROM customer_spending cs
WHERE c.customer_id = cs.customer_id;

WITH department_stats AS (
    SELECT 
        p.dept_id,
        COUNT(p.product_id) AS total_products,
        SUM(p.stock_quantity * p.price) AS total_inventory_value
    FROM products p
    GROUP BY p.dept_id
)
UPDATE departments d
SET budget = d.budget + (ds.total_inventory_value * 0.05) - (ds.total_products * 100.00),
    cost_center_code = d.cost_center_code || '-REV'
FROM department_stats ds
WHERE d.dept_id = ds.dept_id AND d.is_active = TRUE;

GRANT USAGE ON SCHEMA public TO migration_reporting_user;
GRANT USAGE ON SCHEMA public TO migration_admin_user;

GRANT SELECT ON departments TO migration_reporting_user;
GRANT SELECT ON customers TO migration_reporting_user;
GRANT SELECT ON products TO migration_reporting_user;
GRANT SELECT ON orders TO migration_reporting_user;
GRANT SELECT ON order_items TO migration_reporting_user;

GRANT ALL PRIVILEGES ON departments TO migration_admin_user;
GRANT ALL PRIVILEGES ON customers TO migration_admin_user;
GRANT ALL PRIVILEGES ON products TO migration_admin_user;
GRANT ALL PRIVILEGES ON orders TO migration_admin_user;
GRANT ALL PRIVILEGES ON order_items TO migration_admin_user;

GRANT USAGE, SELECT, UPDATE ON SEQUENCE departments_dept_id_seq TO migration_admin_user;
GRANT USAGE, SELECT, UPDATE ON SEQUENCE customers_customer_id_seq TO migration_admin_user;
GRANT USAGE, SELECT, UPDATE ON SEQUENCE products_product_id_seq TO migration_admin_user;
GRANT USAGE, SELECT, UPDATE ON SEQUENCE orders_order_id_seq TO migration_admin_user;
GRANT USAGE, SELECT, UPDATE ON SEQUENCE order_items_item_id_seq TO migration_admin_user;