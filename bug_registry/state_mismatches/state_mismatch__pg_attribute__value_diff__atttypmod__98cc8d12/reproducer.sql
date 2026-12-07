-- Reproducer for state_mismatch__pg_attribute__value_diff__atttypmod__98cc8d12
-- Signature: STATE_MISMATCH|pg_attribute|VALUE_DIFF|atttypmod
-- Reduced from V20260625_120420__.sql: 22 -> 3 statements, 65 oracle runs
-- Postgres runs every statement cleanly

CREATE SCHEMA sales;

CREATE TABLE sales.orders (
    order_total numeric(10,2),
    order_date date
);

CREATE VIEW sales.monthly_sales AS
    SELECT date_trunc('month', order_date) AS month, SUM(order_total) AS total_sales
    FROM sales.orders
    GROUP BY month;
