DROP TABLE IF EXISTS audit_logs;
DROP TABLE IF EXISTS loyalty_transactions;
DROP TABLE IF EXISTS inventory_log;
DROP TABLE IF EXISTS shipping_details;
DROP TABLE IF EXISTS customer_reviews;
DROP TABLE IF EXISTS order_items;
DROP TABLE IF EXISTS orders;
DROP TABLE IF EXISTS products;
DROP TABLE IF EXISTS customers;
DROP TABLE IF EXISTS categories;

DROP USER IF EXISTS migration_reporting_user;
DROP USER IF EXISTS migration_agent_user;

CREATE TABLE categories (
    category_id SERIAL PRIMARY KEY,
    category_name VARCHAR(150) NOT NULL UNIQUE,
    description TEXT,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE customers (
    customer_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) NOT NULL UNIQUE,
    phone_number VARCHAR(50),
    date_of_birth DATE,
    registration_date TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    loyalty_points INTEGER DEFAULT 0 CHECK (loyalty_points >= 0),
    meta_data JSON,
    CONSTRAINT chk_email_format CHECK (position('@' in email) > 1 AND position('.' in substring(email from position('@' in email))) > 1)
);

CREATE TABLE products (
    product_id SERIAL PRIMARY KEY,
    category_id INTEGER REFERENCES categories(category_id) ON DELETE CASCADE,
    product_name VARCHAR(255) NOT NULL,
    sku VARCHAR(100) NOT NULL UNIQUE,
    price NUMERIC(12, 2) NOT NULL CHECK (price >= 0.00),
    compare_at_price NUMERIC(12, 2) CHECK (compare_at_price >= price),
    quantity_in_stock INTEGER NOT NULL DEFAULT 0 CHECK (quantity_in_stock >= 0),
    description TEXT,
    is_featured BOOLEAN DEFAULT FALSE,
    weight_kg NUMERIC(6, 2) DEFAULT 0.00,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE orders (
    order_id SERIAL PRIMARY KEY,
    customer_id INTEGER REFERENCES customers(customer_id) ON DELETE CASCADE,
    order_date TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    status VARCHAR(50) NOT NULL DEFAULT 'Pending' CHECK (status IN ('Pending', 'Processing', 'Shipped', 'Delivered', 'Cancelled', 'Refunded')),
    total_amount NUMERIC(12, 2) NOT NULL DEFAULT 0.00 CHECK (total_amount >= 0.00),
    tax_amount NUMERIC(12, 2) NOT NULL DEFAULT 0.00,
    shipping_fee NUMERIC(12, 2) NOT NULL DEFAULT 0.00,
    promo_code VARCHAR(50),
    shipping_address TEXT NOT NULL,
    billing_address TEXT NOT NULL
);

CREATE TABLE order_items (
    order_item_id SERIAL PRIMARY KEY,
    order_id INTEGER REFERENCES orders(order_id) ON DELETE CASCADE,
    product_id INTEGER REFERENCES products(product_id) ON DELETE CASCADE,
    quantity INTEGER NOT NULL CHECK (quantity > 0),
    unit_price NUMERIC(12, 2) NOT NULL CHECK (unit_price >= 0.00),
    discount_amount NUMERIC(12, 2) DEFAULT 0.00 CHECK (discount_amount >= 0.00),
    total_price NUMERIC(12, 2) NOT NULL DEFAULT 0.00
);

CREATE TABLE customer_reviews (
    review_id SERIAL PRIMARY KEY,
    customer_id INTEGER REFERENCES customers(customer_id) ON DELETE CASCADE,
    product_id INTEGER REFERENCES products(product_id) ON DELETE CASCADE,
    rating INTEGER NOT NULL CHECK (rating >= 1 AND rating <= 5),
    review_title VARCHAR(200),
    review_text TEXT,
    is_verified_purchase BOOLEAN DEFAULT FALSE,
    helpful_votes INTEGER DEFAULT 0 CHECK (helpful_votes >= 0),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE shipping_details (
    shipping_id SERIAL PRIMARY KEY,
    order_id INTEGER UNIQUE REFERENCES orders(order_id) ON DELETE CASCADE,
    carrier_name VARCHAR(100) NOT NULL,
    tracking_number VARCHAR(150) UNIQUE,
    estimated_delivery_date DATE,
    actual_delivery_date DATE,
    shipping_status VARCHAR(50) DEFAULT 'In_Transit',
    last_checkpoint TEXT,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE inventory_log (
    log_id SERIAL PRIMARY KEY,
    product_id INTEGER REFERENCES products(product_id) ON DELETE CASCADE,
    transaction_type VARCHAR(50) NOT NULL CHECK (transaction_type IN ('Restock', 'Sale', 'Return', 'Adjustment')),
    quantity_changed INTEGER NOT NULL,
    reason TEXT,
    logged_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE loyalty_transactions (
    transaction_id SERIAL PRIMARY KEY,
    customer_id INTEGER REFERENCES customers(customer_id) ON DELETE CASCADE,
    points_added INTEGER NOT NULL DEFAULT 0,
    points_subtracted INTEGER NOT NULL DEFAULT 0,
    transaction_date TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    description TEXT
);

CREATE TABLE audit_logs (
    log_id SERIAL PRIMARY KEY,
    table_name VARCHAR(100) NOT NULL,
    action_performed VARCHAR(50) NOT NULL,
    performed_by VARCHAR(100) DEFAULT CURRENT_USER,
    performed_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    old_values TEXT,
    new_values TEXT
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

UPDATE orders o
SET
    total_amount = sub.sum_total + o.shipping_fee,
    tax_amount = sub.sum_total * 0.08
FROM (
    SELECT order_id, SUM(total_price) AS sum_total
    FROM order_items
    GROUP BY order_id
) sub
WHERE o.order_id = sub.order_id;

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

INSERT INTO shipping_details (order_id, carrier_name, tracking_number, estimated_delivery_date, actual_delivery_date, shipping_status, last_checkpoint)
SELECT
    o.order_id,
    (ARRAY['FedEx', 'UPS', 'DHL', 'USPS'])[floor(random() * 4 + 1)] AS carrier_name,
    'TRK-' || upper(substring(o.status from 1 for 2)) || '-' || floor(random() * 1000000000 + 100000000)::bigint::text AS tracking_number,
    CAST(o.order_date + INTERVAL '5 days' AS DATE),
    (CASE WHEN o.status = 'Delivered' THEN CAST(o.order_date + INTERVAL '4 days' AS DATE) ELSE NULL END),
    (CASE WHEN o.status = 'Delivered' THEN 'Delivered' WHEN o.status = 'Shipped' THEN 'In_Transit' ELSE 'Pending' END),
    'Checkpoint status update: Sorted and processed through regional facilities.'
FROM orders o
WHERE o.status IN ('Shipped', 'Delivered');

INSERT INTO inventory_log (product_id, transaction_type, quantity_changed, reason)
SELECT
    p.product_id,
    'Restock' AS transaction_type,
    150 AS quantity_changed,
    'System initialization bulk restock event' AS reason
FROM products p;

INSERT INTO loyalty_transactions (customer_id, points_added, points_subtracted, transaction_date, description)
SELECT
    c.customer_id,
    CASE WHEN c.loyalty_points > 1000 THEN 1000 ELSE c.loyalty_points END AS points_added,
    0 AS points_subtracted,
    c.registration_date + INTERVAL '1 day' AS transaction_date,
    'Sign-up reward tier credit assignment' AS description
FROM customers c
WHERE c.loyalty_points > 0;

INSERT INTO audit_logs (table_name, action_performed, old_values, new_values)
VALUES
('categories', 'INSERT', NULL, 'Ingested 5 fundamental business vertical categories.'),
('customers', 'INSERT', NULL, 'Populated mock user registry with system profiles.'),
('products', 'INSERT', NULL, 'Successfully synchronized stock values across initial vendors.'),
('orders', 'INSERT', NULL, 'Registered transactional ledger records with dynamically estimated shipping metadata.'),
('order_items', 'INSERT', NULL, 'Detailed itemized receipts established with corresponding price points.');

CREATE USER migration_reporting_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER migration_agent_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT ON TABLE categories TO migration_reporting_user;
GRANT SELECT ON TABLE customers TO migration_reporting_user;
GRANT SELECT ON TABLE products TO migration_reporting_user;
GRANT SELECT ON TABLE orders TO migration_reporting_user;
GRANT SELECT ON TABLE order_items TO migration_reporting_user;
GRANT SELECT ON TABLE customer_reviews TO migration_reporting_user;
GRANT SELECT ON TABLE shipping_details TO migration_reporting_user;
GRANT SELECT ON TABLE inventory_log TO migration_reporting_user;
GRANT SELECT ON TABLE loyalty_transactions TO migration_reporting_user;
GRANT SELECT ON TABLE audit_logs TO migration_reporting_user;

GRANT SELECT, INSERT, UPDATE ON TABLE orders TO migration_agent_user;
GRANT SELECT, INSERT, UPDATE ON TABLE order_items TO migration_agent_user;
GRANT SELECT, INSERT, UPDATE ON TABLE shipping_details TO migration_agent_user;
GRANT SELECT, INSERT, UPDATE ON TABLE inventory_log TO migration_agent_user;