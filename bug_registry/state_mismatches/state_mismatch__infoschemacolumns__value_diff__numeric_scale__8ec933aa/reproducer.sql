-- Reproducer for state_mismatch__infoschemacolumns__value_diff__numeric_scale__8ec933aa
-- Signature: STATE_MISMATCH|infoSchemaColumns|VALUE_DIFF|numeric_scale
-- Reduced from V20260929_135701__.sql: 43 -> 6 statements, 212 oracle runs
-- Postgres runs every statement cleanly

CREATE TABLE customers (
    customer_id BIGSERIAL,
    email VARCHAR(255),
    first_name VARCHAR(100),
    last_name VARCHAR(100)
);

CREATE TABLE customer_profiles (
    customer_id BIGINT,
    loyalty_points INTEGER
);

CREATE TABLE products (
    product_id BIGSERIAL,
    name VARCHAR(255)
);

CREATE TABLE orders (
    order_id BIGSERIAL,
    customer_id BIGINT,
    order_date TIMESTAMP WITHOUT TIME ZONE,
    total_amount NUMERIC(12, 2)
);

CREATE TABLE order_items (
    order_item_id BIGSERIAL,
    order_id BIGINT,
    product_id BIGINT,
    quantity INTEGER
);

CREATE VIEW customer_order_summary AS
SELECT 
    c.customer_id,
    c.first_name || ' ' || c.last_name AS full_name,
    c.email,
    cp.loyalty_points,
    COUNT(o.order_id) AS total_orders,
    COALESCE(SUM(o.total_amount), 0.00) AS total_spent,
    COALESCE(AVG(o.total_amount), 0.00) AS average_order_value,
    MAX(o.order_date) AS last_order_date,
    CASE 
        WHEN COUNT(o.order_id) >= 10 AND SUM(o.total_amount) >= 1000.00 THEN 'VIP Platinum'
        WHEN COUNT(o.order_id) >= 5 OR SUM(o.total_amount) >= 500.00 THEN 'VIP Gold'
        ELSE 'Standard'
    END AS dynamic_customer_tier,
    (
        SELECT p.name 
        FROM order_items oi
        JOIN orders o2 ON oi.order_id = o2.order_id
        JOIN products p ON oi.product_id = p.product_id
        WHERE o2.customer_id = c.customer_id
        GROUP BY p.product_id, p.name
        ORDER BY COUNT(oi.order_item_id) DESC, SUM(oi.quantity) DESC
        LIMIT 1
    ) AS most_purchased_product
FROM customers c
LEFT JOIN customer_profiles cp ON c.customer_id = cp.customer_id
LEFT JOIN orders o ON c.customer_id = o.customer_id
GROUP BY c.customer_id, c.first_name, c.last_name, c.email, cp.loyalty_points;
