-- Reproducer for state_mismatch__tabledata__value_diff__bool__9b284aaa
-- Signature: STATE_MISMATCH|tableData|VALUE_DIFF|bool
-- Reduced from V20260923_085021__.sql: 37 -> 4 statements, 173 oracle runs
-- Postgres runs every statement cleanly

CREATE TABLE categories (
    category_id SERIAL,
    name VARCHAR(100),
    description TEXT
);

CREATE TABLE products (
    product_id SERIAL PRIMARY KEY,
    category_id INT,
    sku VARCHAR(50),
    name VARCHAR(150),
    description TEXT,
    price NUMERIC(12, 2),
    discount NUMERIC(5, 2),
    is_active BOOLEAN
);

INSERT INTO categories (name, description) VALUES
('Electronics', 'Devices, gadgets, and general electronic appliances'),
('Books', 'Physical books, e-books, and audiobooks across various genres'),
('Apparel', 'Clothing, footwear, and accessories for all ages'),
('Home & Garden', 'Furniture, decor, and outdoor gardening tools');

INSERT INTO products (category_id, sku, name, description, price, discount, is_active)
SELECT
    c.category_id,
    'SKU-' || UPPER(SUBSTRING(c.name FROM 1 FOR 3)) || '-' || LPAD(CAST(s.i AS VARCHAR), 4, '0') AS sku,
    c.name || ' Product No ' || CAST(s.i AS VARCHAR) AS name,
    'Detailed description for ' || LOWER(c.name) || ' item ' || CAST(s.i AS VARCHAR) || ' featuring advanced specifications and reliable warranty structures.' AS description,
    ROUND(CAST((15.50 * s.i + 4.99) AS NUMERIC), 2) AS price,
    CASE
        WHEN s.i % 3 = 0 THEN ROUND(CAST((s.i * 1.5) AS NUMERIC), 2)
        ELSE 0.00
    END AS discount,
    CASE
        WHEN s.i % 10 = 0 THEN FALSE
        ELSE TRUE
    END AS is_active
FROM categories c
CROSS JOIN (SELECT generate_series(1, 15) AS i) s;
