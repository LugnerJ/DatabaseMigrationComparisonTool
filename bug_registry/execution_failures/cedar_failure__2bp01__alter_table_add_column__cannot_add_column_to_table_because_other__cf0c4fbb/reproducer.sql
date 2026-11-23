-- Reproducer for cedar_failure__2bp01__alter_table_add_column__cannot_add_column_to_table_because_other__cf0c4fbb
-- Signature: CEDAR_FAILURE|2BP01|ALTER TABLE ADD COLUMN|cannot add column to table "?" because other objects depend on it
-- Reduced from V20260929_115420__.sql: 62 -> 6 statements, 333 oracle runs
-- Postgres runs every statement cleanly

CREATE TABLE customers (
    customer_id INT,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255),
    loyalty_points INT,
    status VARCHAR(20)
);

CREATE TABLE products (
    product_id INT,
    category VARCHAR(100)
);

CREATE TABLE orders (
    order_id INT,
    customer_id INT,
    order_date TIMESTAMP WITH TIME ZONE,
    status VARCHAR(50),
    total_amount NUMERIC(14, 2)
);

CREATE TABLE order_items (
    order_id INT,
    product_id INT,
    quantity INT,
    unit_price NUMERIC(12, 2)
);

CREATE VIEW customer_sales_analytics_view AS
SELECT 
    c.customer_id,
    c.first_name,
    c.last_name,
    c.email,
    c.loyalty_points,
    c.status AS customer_status,
    COUNT(DISTINCT o.order_id) AS total_orders_placed,
    COALESCE(SUM(o.total_amount), 0.00) AS total_spent,
    COALESCE(AVG(o.total_amount), 0.00) AS average_order_value,
    MAX(o.order_date) AS last_order_date,
    MIN(o.order_date) AS first_order_date,
    CASE 
        WHEN COALESCE(SUM(o.total_amount), 0.00) > 10000.00 THEN 'PLATINUM'
        WHEN COALESCE(SUM(o.total_amount), 0.00) BETWEEN 5000.00 AND 10000.00 THEN 'GOLD'
        WHEN COALESCE(SUM(o.total_amount), 0.00) BETWEEN 1000.00 AND 4999.99 THEN 'SILVER'
        ELSE 'BRONZE'
    END AS calculated_tier,
    (
        SELECT p.category 
        FROM order_items oi
        JOIN products p ON oi.product_id = p.product_id
        JOIN orders ord ON oi.order_id = ord.order_id
        WHERE ord.customer_id = c.customer_id
        GROUP BY p.category
        ORDER BY COUNT(*) DESC, SUM(oi.quantity * oi.unit_price) DESC
        LIMIT 1
    ) AS preferred_category
FROM customers c
LEFT JOIN orders o ON c.customer_id = o.customer_id AND o.status != 'CANCELLED'
GROUP BY c.customer_id, c.first_name, c.last_name, c.email, c.loyalty_points, c.status;

ALTER TABLE products ADD COLUMN is_discontinued BOOLEAN;
