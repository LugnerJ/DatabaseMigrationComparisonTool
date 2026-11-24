CREATE TABLE customers (
    customer_id SERIAL PRIMARY KEY
);

CREATE VIEW customer_totals AS
    SELECT c.customer_id
    FROM customers c;