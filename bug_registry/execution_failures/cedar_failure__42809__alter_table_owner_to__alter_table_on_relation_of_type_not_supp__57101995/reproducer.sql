-- Reproducer for cedar_failure__42809__alter_table_owner_to__alter_table_on_relation_of_type_not_supp__57101995
-- Signature: CEDAR_FAILURE|42809|ALTER TABLE OWNER TO|ALTER TABLE "?" on relation of type "?" not supported
-- Reduced from V20260625_155605__.sql: 22 -> 5 statements, 97 oracle runs
-- Postgres runs every statement cleanly

CREATE USER app_owner WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE customers (
    id SERIAL,
    name VARCHAR(100)
);

CREATE TABLE orders (
    id BIGSERIAL,
    customer_id INTEGER,
    total_amount NUMERIC(12,2)
);

CREATE VIEW customer_order_summary AS
    SELECT c.id AS customer_id, c.name, COUNT(o.id) AS total_orders, COALESCE(SUM(o.total_amount),0) AS total_spent
    FROM customers c
    LEFT JOIN orders o ON c.id = o.customer_id
    GROUP BY c.id, c.name;

ALTER TABLE customer_order_summary OWNER TO app_owner;
