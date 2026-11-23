-- Reproducer for cedar_failure__42804__insert__argument_of_limit_cast_floor_random_as_i__a010d512
-- Signature: CEDAR_FAILURE|42804|INSERT|argument of LIMIT CAST(FLOOR(RANDOM() * ?) + ? AS INT) must be a constant
-- Reduced from V20260929_124746__.sql: 63 -> 4 statements, 156 oracle runs
-- Postgres runs every statement cleanly

CREATE TABLE products (
    product_id SERIAL,
    price NUMERIC(12, 2)
);

CREATE TABLE orders (
    order_id SERIAL
);

CREATE TABLE order_items (
    order_id INT,
    product_id INT,
    quantity INT,
    unit_price NUMERIC(12, 2),
    discount NUMERIC(12, 2)
);

INSERT INTO order_items (order_id, product_id, quantity, unit_price, discount)
SELECT
    o.order_id,
    p.product_id,
    CAST(FLOOR(RANDOM() * 5) + 1 AS INT) AS quantity,
    p.price AS unit_price,
    CASE
        WHEN o.order_id % 5 = 0 THEN CAST(p.price * 0.10 AS NUMERIC(12,2))
        WHEN o.order_id % 5 = 1 THEN CAST(p.price * 0.05 AS NUMERIC(12,2))
        ELSE 0.00
    END AS discount
FROM orders o
CROSS JOIN LATERAL (
    SELECT product_id, price
    FROM products
    ORDER BY (random() * o.order_id)
    LIMIT CAST(FLOOR(RANDOM() * 3) + 1 AS INT)
) p;
