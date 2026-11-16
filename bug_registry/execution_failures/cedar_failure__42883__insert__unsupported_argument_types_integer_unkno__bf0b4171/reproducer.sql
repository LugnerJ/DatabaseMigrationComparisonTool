-- Reproducer for cedar_failure__42883__insert__unsupported_argument_types_integer_unkno__bf0b4171
-- Signature: CEDAR_FAILURE|42883|INSERT|unsupported argument types (integer, unknown) in call to to_char
-- Reduced from V20261001_110317__.sql: 35 -> 2 statements, 230 oracle runs
-- Postgres runs every statement cleanly

CREATE TABLE products (
    product_id UUID,
    sku VARCHAR(100),
    product_name VARCHAR(255),
    category VARCHAR(100),
    price NUMERIC(10, 2),
    cost NUMERIC(10, 2),
    stock_quantity INTEGER,
    is_discontinued BOOLEAN,
    description TEXT,
    created_at TIMESTAMP WITH TIME ZONE,
    updated_at TIMESTAMP WITH TIME ZONE
);

INSERT INTO products (
    product_id,
    sku,
    product_name,
    category,
    price,
    cost,
    stock_quantity,
    is_discontinued,
    description,
    created_at,
    updated_at
)
SELECT
    CAST(CAST(md5('product_' || i) AS UUID) AS UUID),
    'SKU-' || UPPER(SUBSTRING(md5('sku_' || i) FROM 1 FOR 8)) || '-' || TO_CHAR(i, 'FM0000'),
    'Product Item Reference #' || i,
    CASE WHEN i % 5 = 0 THEN 'Electronics' WHEN i % 5 = 1 THEN 'Office Supplies' WHEN i % 5 = 2 THEN 'Apparel' WHEN i % 5 = 3 THEN 'Home & Kitchen' ELSE 'Books' END,
    ROUND(CAST((10.00 + (i * 7.50) + (15.25 * SIN(i::double precision))) AS NUMERIC), 2),
    ROUND(CAST((5.00 + (i * 3.75) + (7.60 * SIN(i::double precision))) AS NUMERIC), 2),
    (i * 13) % 150,
    CASE WHEN i % 15 = 0 THEN TRUE ELSE FALSE END,
    'Product SKU SKU-' || UPPER(SUBSTRING(md5('sku_' || i) FROM 1 FOR 8)) || '-' || TO_CHAR(i, 'FM0000') ||
    ' belongs to category: ' || CASE WHEN i % 5 = 0 THEN 'Electronics' WHEN i % 5 = 1 THEN 'Office Supplies' WHEN i % 5 = 2 THEN 'Apparel' WHEN i % 5 = 3 THEN 'Home & Kitchen' ELSE 'Books' END ||
    '. Cost-to-price ratio is calculated as: ' || CAST(ROUND(CAST((5.00 + (i * 3.75) + (7.60 * SIN(i::double precision))) AS NUMERIC), 2) AS VARCHAR) || ' / ' || CAST(ROUND(CAST((10.00 + (i * 7.50) + (15.25 * SIN(i::double precision))) AS NUMERIC), 2) AS VARCHAR) ||
    '. Stock health indicator is ' || CASE WHEN (i * 13) % 150 < 20 THEN 'CRITICAL' WHEN (i * 13) % 150 < 50 THEN 'WARNING' ELSE 'OK' END || '.',
    CURRENT_TIMESTAMP - (i * INTERVAL '2 days'),
    CURRENT_TIMESTAMP - (i * INTERVAL '1 day')
FROM generate_series(1, 20) AS i;
