DROP TABLE IF EXISTS audit_logs;
DROP TABLE IF EXISTS shipping_details;
DROP TABLE IF EXISTS order_items;
DROP TABLE IF EXISTS reviews;
DROP TABLE IF EXISTS orders;
DROP TABLE IF EXISTS products;
DROP TABLE IF EXISTS categories;
DROP TABLE IF EXISTS customers;

DROP ROLE IF EXISTS ecommerce_admin;
DROP ROLE IF EXISTS ecommerce_app;
DROP ROLE IF EXISTS ecommerce_analyst;

CREATE ROLE ecommerce_admin WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE ecommerce_app WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE ecommerce_analyst WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE categories (
    category_id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    description TEXT,
    created_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    active_status BOOLEAN DEFAULT TRUE,
    code VARCHAR(50) UNIQUE
);
commit;
CREATE TABLE customers (
    customer_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    phone VARCHAR(50),
    created_at TIMESTAMP WITHOUT TIME ZONE DEFAULT (CURRENT_TIMESTAMP - INTERVAL '10 days'),
    loyalty_points INTEGER DEFAULT 0,
    account_balance NUMERIC(12, 2) DEFAULT 0.00,
    is_active BOOLEAN DEFAULT TRUE,
    profile_metadata JSON DEFAULT '{}'::json
);

CREATE TABLE products (
    product_id SERIAL PRIMARY KEY,
    category_id INTEGER REFERENCES categories(category_id) ON DELETE CASCADE,
    name VARCHAR(255) NOT NULL,
    sku VARCHAR(100) UNIQUE NOT NULL,
    description TEXT,
    price NUMERIC(10, 2) NOT NULL,
    discount_percentage NUMERIC(5, 2) DEFAULT 0.00,
    stock_quantity INTEGER NOT NULL DEFAULT 0,
    weight_kg NUMERIC(6, 2) DEFAULT 0.00,
    is_available BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    search_vector_placeholder TEXT
);

CREATE TABLE orders (
    order_id SERIAL PRIMARY KEY,
    customer_id INTEGER REFERENCES customers(customer_id) ON DELETE CASCADE,
    order_date TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    status VARCHAR(50) DEFAULT 'Pending',
    total_amount NUMERIC(12, 2) DEFAULT 0.00,
    tax_amount NUMERIC(12, 2) DEFAULT 0.00,
    shipping_cost NUMERIC(12, 2) DEFAULT 0.00,
    promo_code VARCHAR(50),
    delivery_instructions TEXT
);
commit;
CREATE TABLE order_items (
    order_item_id SERIAL PRIMARY KEY,
    order_id INTEGER REFERENCES orders(order_id) ON DELETE CASCADE,
    product_id INTEGER REFERENCES products(product_id) ON DELETE CASCADE,
    quantity INTEGER NOT NULL,
    unit_price NUMERIC(10, 2) NOT NULL,
    discount_applied NUMERIC(10, 2) DEFAULT 0.00,
    total_item_price NUMERIC(12, 2) NOT NULL
);

CREATE TABLE reviews (
    review_id SERIAL PRIMARY KEY,
    product_id INTEGER REFERENCES products(product_id) ON DELETE CASCADE,
    customer_id INTEGER REFERENCES customers(customer_id) ON DELETE CASCADE,
    rating INTEGER NOT NULL,
    title VARCHAR(255),
    comment TEXT,
    helpful_votes INTEGER DEFAULT 0,
    review_date TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE shipping_details (
    shipping_id SERIAL PRIMARY KEY,
    order_id INTEGER UNIQUE REFERENCES orders(order_id) ON DELETE CASCADE,
    shipping_address TEXT NOT NULL,
    city VARCHAR(100) NOT NULL,
    postal_code VARCHAR(20) NOT NULL,
    country VARCHAR(100) NOT NULL,
    carrier VARCHAR(100),
    tracking_number VARCHAR(100),
    shipment_date TIMESTAMP WITHOUT TIME ZONE,
    delivered_date TIMESTAMP WITHOUT TIME ZONE
);
commit;
CREATE TABLE audit_logs (
    log_id SERIAL PRIMARY KEY,
    table_name VARCHAR(100) NOT NULL,
    operation_type VARCHAR(50) NOT NULL,
    old_row_data JSON,
    new_row_data JSON,
    changed_by VARCHAR(100) DEFAULT CURRENT_USER,
    changed_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
commit;
ALTER TABLE reviews ADD COLUMN moderation_status VARCHAR(50) DEFAULT 'Pending';
ALTER TABLE customers ADD COLUMN nickname VARCHAR(100);

INSERT INTO categories (name, description, code, active_status)
VALUES
('Electronics', 'Devices, widgets, mechanisms and state of the art gadgets: ' || UPPER(md5('electronics')), 'CAT-ELEC-' || substring(md5(random()::text) from 1 for 6), TRUE),
('Books & Literature', 'Printed physical content and electronic literature source files: ' || UPPER(md5('books')), 'CAT-BOOK-' || substring(md5(random()::text) from 1 for 6), TRUE),
('Home & Kitchen', 'Advanced internal residence appliances and decorative materials: ' || UPPER(md5('home')), 'CAT-HOME-' || substring(md5(random()::text) from 1 for 6), FALSE),
('Clothing & Apparel', 'Fashionable wear textiles designed for all relative seasons: ' || UPPER(md5('clothing')), 'CAT-CLTO-' || substring(md5(random()::text) from 1 for 6), TRUE),
('Sports & Outdoors', 'Athletic support systems, sports tracking gear and survival tools: ' || UPPER(md5('sports')), 'CAT-SPOR-' || substring(md5(random()::text) from 1 for 6), TRUE);

INSERT INTO customers (first_name, last_name, email, phone, loyalty_points, account_balance, profile_metadata)
SELECT
    'CustFirstName' || idx AS first_name,
    'CustLastName' || idx AS last_name,
    'customer_alias_email_' || idx || '@digitalstoredomain_' || (idx % 3 + 1) || '.org' AS email,
    '+1-800-' || LPAD((idx * 43)::text, 7, '0') AS phone,
    (idx * 29) % 1500 AS loyalty_points,
    CASE
        WHEN idx % 3 = 0 THEN (idx * 47.65)::numeric(12,2)
        ELSE 0.00
    END AS account_balance,
    ('{"tier": "' || CASE WHEN idx % 10 = 0 THEN 'Gold_Status' WHEN idx % 5 = 0 THEN 'Silver_Status' ELSE 'Bronze_Status' END || '", "preferences": {"newsletter": ' || CASE WHEN idx % 2 = 0 THEN 'true' ELSE 'false' END || ', "preferred_shipping": "air_express"}}')::json AS profile_metadata
FROM generate_series(1, 50) AS idx;
commit;
INSERT INTO products (category_id, name, sku, description, price, discount_percentage, stock_quantity, weight_kg, is_available)
SELECT
    (idx % 5) + 1 AS category_id,
    'Enterprise Architectural Product ' || chr(65 + (idx % 26)) || ' Series ' || idx AS name,
    'SKU-GEN-' || (250000 + idx)::text || '-' || UPPER(substring(md5(idx::text) from 1 for 5)) AS sku,
    'A deeply complex design solution optimized for product line index value ' || idx || '. This physical item incorporates top-tier robust technology and dynamic flexibility structures.' AS description,
    (15.99 + (idx * 31.25) - (idx % 4 * 7.75))::numeric(10,2) AS price,
    (CASE WHEN idx % 3 = 0 THEN (idx % 25)::numeric(5,2) ELSE 0.00 END) AS discount_percentage,
    (idx * 11) % 600 AS stock_quantity,
    (0.85 + (idx * 0.45))::numeric(6,2) AS weight_kg,
    CASE WHEN (idx % 11) != 0 THEN TRUE ELSE FALSE END AS is_available
FROM generate_series(1, 50) AS idx;
commit;
INSERT INTO orders (customer_id, order_date, status, total_amount, tax_amount, shipping_cost, promo_code, delivery_instructions)
SELECT
    (idx % 50) + 1 AS customer_id,
    CURRENT_TIMESTAMP - (idx * INTERVAL '15 hours') AS order_date,
    CASE
        WHEN idx % 5 = 0 THEN 'Pending'
        WHEN idx % 5 = 1 THEN 'Processing'
        WHEN idx % 5 = 2 THEN 'Shipped'
        WHEN idx % 5 = 3 THEN 'Delivered'
        ELSE 'Cancelled'
    END AS status,
    0.00 AS total_amount,
    0.00 AS tax_amount,
    (15.00 + (idx * 2.25))::numeric(12,2) AS shipping_cost,
    CASE WHEN idx % 5 = 0 THEN 'DISCOUNT_PROMO_' || idx ELSE NULL END AS promo_code,
    'Package must drop off at side door entrance sequence number #' || (5000 + idx) AS delivery_instructions
FROM generate_series(1, 30) AS idx;

INSERT INTO order_items (order_id, product_id, quantity, unit_price, discount_applied, total_item_price)
SELECT
    o.order_id,
    p.product_id,
    q.qty,
    p.price,
    (p.price * (p.discount_percentage / 100.00))::numeric(10,2) AS discount_applied,
    (q.qty * (p.price - (p.price * (p.discount_percentage / 100.00))))::numeric(12,2) AS total_item_price
FROM orders o
JOIN products p ON p.product_id = ((o.order_id * 7 + 13) % 50) + 1
CROSS JOIN LATERAL (SELECT ((o.order_id * 3 + 2) % 4) + 1 AS qty) q;

UPDATE orders o
SET
    total_amount = COALESCE((
        SELECT SUM(oi.total_item_price)
        FROM order_items oi
        WHERE oi.order_id = o.order_id
    ), 0.00) + o.shipping_cost,
    tax_amount = (COALESCE((
        SELECT SUM(oi.total_item_price)
        FROM order_items oi
        WHERE oi.order_id = o.order_id
    ), 0.00) * 0.19)::numeric(12,2)
WHERE o.order_id > 0;
commit;
INSERT INTO shipping_details (order_id, shipping_address, city, postal_code, country, carrier, tracking_number, shipment_date, delivered_date)
SELECT
    o.order_id,
    'Avenue Boulevard Extension ' || (o.order_id * 19) || ', Apartment Complex ' || (o.order_id % 5 + 1) AS shipping_address,
    CASE
        WHEN o.order_id % 3 = 0 THEN 'San Francisco'
        WHEN o.order_id % 3 = 1 THEN 'London City'
        ELSE 'Tokyo Metropol'
    END AS city,
    UPPER(substring(md5(o.order_id::text) from 1 for 8)) AS postal_code,
    CASE
        WHEN o.order_id % 3 = 0 THEN 'United States of America'
        WHEN o.order_id % 3 = 1 THEN 'United Kingdom'
        ELSE 'Japan'
    END AS country,
    CASE
        WHEN o.order_id % 2 = 0 THEN 'Velocity Express Services'
        ELSE 'Standard Global Delivery'
    END AS carrier,
    'TRK-GLOBAL-' || (88880000 + o.order_id)::text AS tracking_number,
    o.order_date + INTERVAL '24 hours' AS shipment_date,
    CASE
        WHEN o.status = 'Delivered' THEN o.order_date + INTERVAL '72 hours'
        ELSE NULL
    END AS delivered_date
FROM orders o
WHERE o.status IN ('Shipped', 'Delivered');
commit;
INSERT INTO reviews (product_id, customer_id, rating, title, comment, helpful_votes, review_date, moderation_status)
SELECT
    p.product_id,
    c.customer_id,
    ((p.product_id * 5 + c.customer_id * 11) % 5) + 1 AS rating,
    'Comprehensive Evaluation for SKU: ' || p.sku AS title,
    'This systematic review contains objective verification notes. User feedback outlines that performance was ' ||
    CASE
        WHEN ((p.product_id * 5 + c.customer_id * 11) % 5) + 1 >= 4 THEN 'phenomenally optimized, robust, and highly recommended for large deployments.'
        WHEN ((p.product_id * 5 + c.customer_id * 11) % 5) + 1 >= 2 THEN 'passable at best, with regular performance bottlenecks occurring during routine operations.'
        ELSE 'a complete architectural failure. It did not hold up to nominal configuration metrics.'
    END AS comment,
    ((p.product_id * 17) % 80) AS helpful_votes,
    CURRENT_TIMESTAMP - (c.customer_id * INTERVAL '3 hours') AS review_date,
    CASE WHEN (p.product_id * c.customer_id) % 3 = 0 THEN 'Approved' ELSE 'Pending' END AS moderation_status
FROM products p
JOIN customers c ON c.customer_id = ((p.product_id * 19) % 50) + 1
WHERE p.product_id <= 25;
commit;
INSERT INTO audit_logs (table_name, operation_type, old_row_data, new_row_data)
SELECT
    'customers' AS table_name,
    'INSERT' AS operation_type,
    NULL AS old_row_data,
    ('{"customer_id": ' || customer_id || ', "email": "' || email || '" , "action": "onboarding_migration_verification"}')::json AS new_row_data
FROM customers
WHERE customer_id <= 15;

REVOKE ALL ON ALL TABLES IN SCHEMA public FROM public;

GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO ecommerce_admin;
GRANT SELECT, INSERT, UPDATE ON TABLE customers, orders, order_items, reviews, shipping_details TO ecommerce_app;
GRANT SELECT ON TABLE customers, products, reviews, categories, order_items TO ecommerce_analyst;
commit;
SELECT
    c.customer_id,
    c.first_name || ' ' || c.last_name AS full_name,
    c.email AS contact_email,
    COALESCE(SUM(o.total_amount), 0.00) AS absolute_total_spent,
    COALESCE(AVG(o.total_amount), 0.00) AS average_order_value,
    COUNT(DISTINCT o.order_id) AS total_orders_placed,
    COUNT(DISTINCT oi.product_id) AS variety_count,
    MAX(o.order_date) AS most_recent_purchase,
    CASE
        WHEN COALESCE(SUM(o.total_amount), 0.00) >= 3000.00 THEN 'Platinum High Roller Cohort'
        WHEN COALESCE(SUM(o.total_amount), 0.00) >= 1000.00 THEN 'Gold Tier Cohort'
        WHEN COALESCE(SUM(o.total_amount), 0.00) >= 500.00 THEN 'Silver Tier Cohort'
        ELSE 'Bronze Regular Consumer Cohort'
    END AS customer_cohort,
    (SELECT COUNT(*) FROM reviews r WHERE r.customer_id = c.customer_id) AS public_reviews_submitted,
    RANK() OVER (ORDER BY COALESCE(SUM(o.total_amount), 0.00) DESC) AS cohort_ranking
FROM customers c
LEFT JOIN orders o ON c.customer_id = o.customer_id
LEFT JOIN order_items oi ON o.order_id = oi.order_id
GROUP BY c.customer_id, c.first_name, c.last_name, c.email
ORDER BY absolute_total_spent DESC, cohort_ranking ASC
LIMIT 20;