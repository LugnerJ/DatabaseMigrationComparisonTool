-- Reproducer for state_mismatch__pgsequencesstate__value_diff__last_value__aadc8ed7
-- Signature: STATE_MISMATCH|pgSequencesState|VALUE_DIFF|last_value
-- Reduced from V20260929_111133__.sql: 49 -> 12 statements, 1114 oracle runs
-- Postgres runs every statement cleanly

CREATE TABLE categories (
    category_id SERIAL,
    category_name VARCHAR(150),
    description TEXT
);

CREATE TABLE customers (
    customer_id SERIAL,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255),
    phone_number VARCHAR(50),
    date_of_birth DATE,
    is_active BOOLEAN,
    loyalty_points INTEGER,
    meta_data JSON
);

CREATE TABLE products (
    product_id SERIAL,
    category_id INTEGER,
    product_name VARCHAR(255),
    sku VARCHAR(100),
    price NUMERIC(12, 2),
    compare_at_price NUMERIC(12, 2),
    quantity_in_stock INTEGER,
    description TEXT,
    is_featured BOOLEAN,
    weight_kg NUMERIC(6, 2)
);

CREATE TABLE orders (
    order_id SERIAL,
    customer_id INTEGER,
    order_date TIMESTAMP WITH TIME ZONE,
    status VARCHAR(50),
    total_amount NUMERIC(12, 2),
    tax_amount NUMERIC(12, 2),
    shipping_fee NUMERIC(12, 2),
    promo_code VARCHAR(50),
    shipping_address TEXT,
    billing_address TEXT
);

CREATE TABLE order_items (
    order_id INTEGER,
    product_id INTEGER,
    quantity INTEGER,
    unit_price NUMERIC(12, 2),
    discount_amount NUMERIC(12, 2),
    total_price NUMERIC(12, 2)
);

CREATE TABLE customer_reviews (
    review_id SERIAL,
    customer_id INTEGER,
    product_id INTEGER,
    rating INTEGER,
    review_title VARCHAR(200),
    review_text TEXT,
    is_verified_purchase BOOLEAN,
    helpful_votes INTEGER
);

INSERT INTO categories (category_name, description) VALUES
('Electronics', 'Devices, gadgets, and general electronic hardware including smart devices and components'),
('Apparel', 'Clothing, footwear, and wearable accessories for all genders and age groups'),
('Home & Kitchen', 'Furniture, appliances, cooking utensils, and interior decor items'),
('Books & Stationery', 'Physical books, e-books, journals, pens, and office organization supplies'),
('Sports & Outdoors', 'Athletic gear, outdoor recreational equipment, activewear, and camping supplies');

INSERT INTO customers (first_name, last_name, email, phone_number, date_of_birth, is_active, loyalty_points, meta_data)
SELECT
    split_part(names.full_name, ' ', 1) AS first_name,
    split_part(names.full_name, ' ', 2) AS last_name,
    lower(replace(names.full_name, ' ', '.')) || '@example_migration_db.com' AS email,
    '+1-555-' || lpad(floor(random() * 900 + 100)::text, 3, '0') || '-' || lpad(floor(random() * 9000 + 1000)::text, 4, '0') AS phone_number,
    CAST('1970-01-01'::date + (random() * 12000)::integer * INTERVAL '1 day' AS DATE) AS date_of_birth,
    (CASE WHEN random() > 0.1 THEN TRUE ELSE FALSE END) AS is_active,
    floor(random() * 5000)::integer AS loyalty_points,
    CAST('{"signup_source": "migration_script", "preferred_language": "en"}' AS JSON) AS meta_data
FROM (
    VALUES
    ('John Doe'), ('Jane Smith'), ('Alice Johnson'), ('Bob Brown'), ('Charlie Green'),
    ('David White'), ('Eva Black'), ('Frank Harris'), ('Grace Miller'), ('Henry Davis'),
    ('Ivy Wilson'), ('Jack Taylor'), ('Karen Thomas'), ('Leo Roberts'), ('Mia Clark'),
    ('Nathan Lewis'), ('Olivia Robinson'), ('Paul Walker'), ('Quinn Young'), ('Rachel Allen')
) AS names(full_name);

INSERT INTO products (category_id, product_name, sku, price, compare_at_price, quantity_in_stock, description, is_featured, weight_kg)
SELECT
    c.category_id,
    p.name,
    'SKU-' || upper(substring(c.category_name from 1 for 3)) || '-' || lpad(p.id::text, 4, '0') AS sku,
    p.price,
    p.price * (1.0 + (random() * 0.4)) AS compare_at_price,
    floor(random() * 200 + 10)::integer AS quantity_in_stock,
    'High quality ' || p.name || ' perfect for modern lifestyle and regular utility.' AS description,
    (random() > 0.7) AS is_featured,
    (0.5 + random() * 10.0)::numeric(6,2) AS weight_kg
FROM categories c
JOIN (
    VALUES
    ('Electronics', 1, 'Smartphone X', 799.99), 
    ('Electronics', 2, 'Wireless Earbuds', 149.99), 
    ('Electronics', 3, 'Smart Watch', 249.99),
    ('Apparel', 4, 'Cotton T-Shirt', 24.99), 
    ('Apparel', 5, 'Denim Jeans', 59.99), 
    ('Apparel', 6, 'Leather Jacket', 199.99),
    ('Home & Kitchen', 7, 'Blender 3000', 89.99), 
    ('Home & Kitchen', 8, 'Chef Knife Set', 129.99), 
    ('Home & Kitchen', 9, 'Coffee Maker', 79.99),
    ('Books & Stationery', 10, 'Sci-Fi Novel', 14.99), 
    ('Books & Stationery', 11, 'Leather Journal', 19.99), 
    ('Books & Stationery', 12, 'Fountain Pen', 45.00),
    ('Sports & Outdoors', 13, 'Yoga Mat', 29.99), 
    ('Sports & Outdoors', 14, 'Camping Tent', 159.99), 
    ('Sports & Outdoors', 15, 'Dumbbell Set', 89.99)
) AS p(cat_name, id, name, price) ON c.category_name = p.cat_name;

INSERT INTO orders (customer_id, order_date, status, total_amount, tax_amount, shipping_fee, promo_code, shipping_address, billing_address)
SELECT
    c.customer_id,
    CURRENT_TIMESTAMP - (random() * 30)::integer * INTERVAL '1 day' AS order_date,
    (ARRAY['Pending', 'Processing', 'Shipped', 'Delivered'])[floor(random() * 4 + 1)] AS status,
    0.00 AS total_amount,
    0.00 AS tax_amount,
    (CASE WHEN random() > 0.5 THEN 5.99 ELSE 0.00 END) AS shipping_fee,
    (CASE WHEN random() > 0.7 THEN 'MIGRATE20' ELSE NULL END) AS promo_code,
    'Street No ' || floor(random() * 1000 + 1)::text || ', City District, Postal Code ' || floor(random() * 90000 + 10000)::text AS shipping_address,
    'Street No ' || floor(random() * 1000 + 1)::text || ', City District, Postal Code ' || floor(random() * 90000 + 10000)::text AS billing_address
FROM customers c;

INSERT INTO order_items (order_id, product_id, quantity, unit_price, discount_amount, total_price)
SELECT
    o.order_id,
    p.product_id,
    ord_item.qty,
    p.price,
    (CASE WHEN o.promo_code IS NOT NULL THEN p.price * 0.20 ELSE 0.00 END) AS discount_amount,
    (ord_item.qty * p.price) - (CASE WHEN o.promo_code IS NOT NULL THEN (ord_item.qty * p.price * 0.20) ELSE 0.00 END) AS total_price
FROM orders o
CROSS JOIN LATERAL (
    SELECT product_id, price FROM products ORDER BY random() LIMIT 2
) p
CROSS JOIN LATERAL (
    SELECT floor(random() * 3 + 1)::integer AS qty
) ord_item;

INSERT INTO customer_reviews (customer_id, product_id, rating, review_title, review_text, is_verified_purchase, helpful_votes)
SELECT
    o.customer_id,
    oi.product_id,
    floor(random() * 3 + 3)::integer AS rating,
    'Review for ' || p.product_name AS review_title,
    'Excellent quality product, works exactly as described. The shipping was prompt and customer support was very helpful.' AS review_text,
    TRUE AS is_verified_purchase,
    floor(random() * 50)::integer AS helpful_votes
FROM orders o
JOIN order_items oi ON o.order_id = oi.order_id
JOIN products p ON oi.product_id = p.product_id
WHERE o.status = 'Delivered';
