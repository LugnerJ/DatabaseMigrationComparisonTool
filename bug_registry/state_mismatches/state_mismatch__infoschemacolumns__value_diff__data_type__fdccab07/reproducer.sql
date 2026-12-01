-- Reproducer for state_mismatch__infoschemacolumns__value_diff__data_type__fdccab07
-- Signature: STATE_MISMATCH|infoSchemaColumns|VALUE_DIFF|data_type
-- Reduced from V20260720_161919__.sql: 56 -> 6 statements, 293 oracle runs
-- Postgres runs every statement cleanly

CREATE TABLE customers (
    customer_id BIGSERIAL,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255)
);

CREATE TABLE products (
    product_id BIGSERIAL,
    product_name VARCHAR(255)
);

CREATE TABLE orders (
    order_id BIGSERIAL,
    customer_id BIGINT,
    order_date TIMESTAMP WITH TIME ZONE,
    freight_cost NUMERIC(12, 4),
    total_amount NUMERIC(15, 4)
);

CREATE TABLE order_items (
    order_id BIGINT,
    product_id BIGINT,
    quantity INT
);

ALTER TABLE customers ADD COLUMN middle_name VARCHAR(100);

CREATE VIEW customer_revenue_summary AS
SELECT 
    c.customer_id,
    TRIM(COALESCE(c.first_name, '') || ' ' || COALESCE(c.middle_name, '') || ' ' || COALESCE(c.last_name, '')) AS full_name,
    LOWER(c.email) AS formatted_email,
    COUNT(DISTINCT o.order_id) AS total_orders_placed,
    COALESCE(SUM(o.total_amount), 0.0000) AS calculated_total_revenue,
    COALESCE(SUM(o.freight_cost), 0.0000) AS total_freight_paid,
    COALESCE(SUM(oi.quantity), 0) AS total_items_purchased,
    CASE 
        WHEN COALESCE(SUM(o.total_amount), 0.0000) >= 25000.0000 THEN 'Elite Diamond'
        WHEN COALESCE(SUM(o.total_amount), 0.0000) >= 10000.0000 AND COALESCE(SUM(o.total_amount), 0.0000) < 25000.0000 THEN 'Platinum tier'
        WHEN COALESCE(SUM(o.total_amount), 0.0000) >= 5000.0000 AND COALESCE(SUM(o.total_amount), 0.0000) < 10000.0000 THEN 'Gold tier'
        WHEN COALESCE(SUM(o.total_amount), 0.0000) >= 1000.0000 AND COALESCE(SUM(o.total_amount), 0.0000) < 5000.0000 THEN 'Silver loyalty tier'
        ELSE 'Standard tier'
    END AS loyalty_tier,
    MAX(o.order_date) AS date_of_last_order,
    COALESCE(AVG(o.total_amount), 0.0000) AS average_order_value,
    COALESCE(
        (SELECT p.product_name 
         FROM order_items oi_sub 
         JOIN products p ON oi_sub.product_id = p.product_id
         JOIN orders o_sub ON oi_sub.order_id = o_sub.order_id
         WHERE o_sub.customer_id = c.customer_id
         GROUP BY p.product_name
         ORDER BY COUNT(*) DESC, p.product_name LIMIT 1), 'None'
    ) AS most_purchased_product
FROM customers c
LEFT JOIN orders o ON c.customer_id = o.customer_id
LEFT JOIN order_items oi ON o.order_id = oi.order_id
GROUP BY c.customer_id, c.first_name, c.middle_name, c.last_name, c.email;
