DROP TABLE IF EXISTS product_reviews;
DROP TABLE IF EXISTS payment_transactions;
DROP TABLE IF EXISTS shipping_details;
DROP TABLE IF EXISTS inventory_logs;
DROP TABLE IF EXISTS order_items;
DROP TABLE IF EXISTS orders;
DROP TABLE IF EXISTS products;
DROP TABLE IF EXISTS categories;
DROP TABLE IF EXISTS customers;
DROP TABLE IF EXISTS coupons;

DROP USER IF EXISTS app_read_user;
DROP USER IF EXISTS app_write_user;
DROP USER IF EXISTS app_admin_user;

CREATE USER app_read_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_write_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_admin_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE customers (
    customer_id BIGSERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    phone_number VARCHAR(50),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    metadata JSONB
);

CREATE TABLE categories (
    category_id BIGSERIAL PRIMARY KEY,
    parent_category_id BIGINT REFERENCES categories(category_id),
    category_name VARCHAR(150) NOT NULL,
    description TEXT,
    slug VARCHAR(150) UNIQUE NOT NULL,
    display_order INTEGER DEFAULT 0,
    is_visible BOOLEAN DEFAULT TRUE
);

CREATE TABLE products (
    product_id BIGSERIAL PRIMARY KEY,
    category_id BIGINT REFERENCES categories(category_id),
    sku VARCHAR(100) UNIQUE NOT NULL,
    product_name VARCHAR(255) NOT NULL,
    description TEXT,
    price NUMERIC(12, 2) NOT NULL,
    compare_at_price NUMERIC(12, 2),
    cost_price NUMERIC(12, 2),
    quantity_in_stock INTEGER DEFAULT 0,
    weight_kg NUMERIC(8, 3),
    is_taxable BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE orders (
    order_id BIGSERIAL PRIMARY KEY,
    customer_id BIGINT REFERENCES customers(customer_id),
    order_number VARCHAR(100) UNIQUE NOT NULL,
    order_status VARCHAR(50) DEFAULT 'Pending',
    total_amount NUMERIC(12, 2) NOT NULL,
    tax_amount NUMERIC(12, 2) DEFAULT 0.00,
    shipping_amount NUMERIC(12, 2) DEFAULT 0.00,
    discount_amount NUMERIC(12, 2) DEFAULT 0.00,
    currency VARCHAR(3) DEFAULT 'USD',
    payment_status VARCHAR(50) DEFAULT 'Unpaid',
    shipping_status VARCHAR(50) DEFAULT 'Unshipped',
    notes TEXT,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE order_items (
    order_item_id BIGSERIAL PRIMARY KEY,
    order_id BIGINT REFERENCES orders(order_id) ON DELETE CASCADE,
    product_id BIGINT REFERENCES products(product_id),
    quantity INTEGER NOT NULL,
    unit_price NUMERIC(12, 2) NOT NULL,
    discount_amount NUMERIC(12, 2) DEFAULT 0.00,
    tax_amount NUMERIC(12, 2) DEFAULT 0.00,
    total_price NUMERIC(12, 2) NOT NULL
);

CREATE TABLE inventory_logs (
    log_id BIGSERIAL PRIMARY KEY,
    product_id BIGINT REFERENCES products(product_id),
    change_quantity INTEGER NOT NULL,
    reason VARCHAR(255) NOT NULL,
    reference_id VARCHAR(100),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE shipping_details (
    shipping_id BIGSERIAL PRIMARY KEY,
    order_id BIGINT REFERENCES orders(order_id) ON DELETE CASCADE,
    carrier_name VARCHAR(100) NOT NULL,
    tracking_number VARCHAR(150),
    shipping_method VARCHAR(100),
    estimated_delivery TIMESTAMP WITH TIME ZONE,
    actual_delivery TIMESTAMP WITH TIME ZONE,
    shipping_address_line1 VARCHAR(255) NOT NULL,
    shipping_address_line2 VARCHAR(255),
    shipping_city VARCHAR(100) NOT NULL,
    shipping_state VARCHAR(100),
    shipping_postal_code VARCHAR(20) NOT NULL,
    shipping_country VARCHAR(100) NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE payment_transactions (
    transaction_id BIGSERIAL PRIMARY KEY,
    order_id BIGINT REFERENCES orders(order_id) ON DELETE CASCADE,
    transaction_reference VARCHAR(150) UNIQUE NOT NULL,
    payment_gateway VARCHAR(100) NOT NULL,
    payment_method VARCHAR(50) NOT NULL,
    amount NUMERIC(12, 2) NOT NULL,
    currency VARCHAR(3) DEFAULT 'USD',
    transaction_status VARCHAR(50) DEFAULT 'Pending',
    gateway_response JSONB,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE coupons (
    coupon_id BIGSERIAL PRIMARY KEY,
    code VARCHAR(50) UNIQUE NOT NULL,
    discount_type VARCHAR(20) NOT NULL,
    discount_value NUMERIC(12, 2) NOT NULL,
    min_purchase_amount NUMERIC(12, 2) DEFAULT 0.00,
    max_discount_amount NUMERIC(12, 2),
    starts_at TIMESTAMP WITH TIME ZONE NOT NULL,
    expires_at TIMESTAMP WITH TIME ZONE NOT NULL,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE product_reviews (
    review_id BIGSERIAL PRIMARY KEY,
    product_id BIGINT REFERENCES products(product_id),
    customer_id BIGINT REFERENCES customers(customer_id),
    rating INTEGER NOT NULL,
    title VARCHAR(150),
    review_text TEXT,
    is_verified_purchase BOOLEAN DEFAULT FALSE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

INSERT INTO categories (category_name, parent_category_id, description, slug, display_order, is_visible)
VALUES
('Electronics', NULL, 'Electronic devices, gadgets, and general consumer hardware', 'electronics', 1, TRUE),
('Computers', 1, 'Laptops, desktop systems, and key hardware computing components', 'computers', 1, TRUE),
('Smartphones', 1, 'High-end mobile units, smartphones, tablets, and cellular tech', 'smartphones', 2, TRUE),
('Home & Kitchen', NULL, 'Home appliances, kitchenware, furniture and decor structures', 'home-kitchen', 2, TRUE);

INSERT INTO products (category_id, sku, product_name, description, price, compare_at_price, cost_price, quantity_in_stock, weight_kg, is_taxable)
SELECT
    c.category_id,
    'SKU-' || UPPER(SUBSTRING(c.slug FROM 1 FOR 3)) || '-' || LPAD(CAST(i AS VARCHAR), 5, '0') AS sku,
    'Premium ' || c.category_name || ' Item Model ' || CHR(65 + (i % 26)) AS product_name,
    'High performance specifications and features designed for durability in the category: ' || c.category_name AS description,
    ROUND(CAST((120.00 + (i * 15.50) - (i * 4.25)) AS NUMERIC), 2) AS price,
    ROUND(CAST((150.00 + (i * 18.00)) AS NUMERIC), 2) AS compare_at_price,
    ROUND(CAST((60.00 + (i * 5.75)) AS NUMERIC), 2) AS cost_price,
    (120 - i) * 6 AS quantity_in_stock,
    ROUND(CAST((0.4 + (i * 0.12)) AS NUMERIC), 3) AS weight_kg,
    TRUE
FROM categories c
CROSS JOIN generate_series(1, 6) AS i
WHERE c.parent_category_id IS NOT NULL;

INSERT INTO customers (first_name, last_name, email, phone_number, is_active, metadata)
SELECT
    'ClientFirst' || i AS first_name,
    'ClientLast' || (i * 4) AS last_name,
    'client_email_' || i || '@test-migration-domain.com' AS email,
    '+1-555-' || LPAD(CAST((200 + i) AS VARCHAR), 3, '0') || '-' || LPAD(CAST((2000 + i * 9) AS VARCHAR), 4, '0') AS phone_number,
    (i % 6 <> 0) AS is_active,
    ('{"segment": "commercial", "preferences": {"marketing_emails": ' || CASE WHEN i % 2 = 0 THEN 'true' ELSE 'false' END || ', "preferred_language": "en-US"}}')::jsonb AS metadata
FROM generate_series(1, 12) AS i;

INSERT INTO orders (customer_id, order_number, order_status, total_amount, tax_amount, shipping_amount, discount_amount, currency, payment_status, shipping_status, notes, created_at)
SELECT
    c.customer_id,
    'ORDER-N-' || EXTRACT(YEAR FROM CURRENT_TIMESTAMP) || '-' || LPAD(CAST(c.customer_id AS VARCHAR), 4, '0') || '-' || LPAD(CAST(i AS VARCHAR), 3, '0') AS order_number,
    CASE WHEN i % 3 = 0 THEN 'Completed' WHEN i % 3 = 1 THEN 'Processing' ELSE 'Pending' END AS order_status,
    ROUND(CAST((180.00 + (i * 55.40)) AS NUMERIC), 2) AS total_amount,
    ROUND(CAST(((180.00 + (i * 55.40)) * 0.075) AS NUMERIC), 2) AS tax_amount,
    ROUND(CAST((12.00 + (i * 3.50)) AS NUMERIC), 2) AS shipping_amount,
    ROUND(CAST((i * 4.50) AS NUMERIC), 2) AS discount_amount,
    'USD',
    CASE WHEN i % 3 = 0 THEN 'Paid' WHEN i % 3 = 1 THEN 'Authorized' ELSE 'Unpaid' END AS payment_status,
    CASE WHEN i % 3 = 0 THEN 'Shipped' WHEN i % 3 = 1 THEN 'Processing' ELSE 'Unshipped' END AS shipping_status,
    'System generated database migration simulation order ' || i AS notes,
    CURRENT_TIMESTAMP - (i || ' days')::INTERVAL AS created_at
FROM customers c
CROSS JOIN generate_series(1, 2) AS i
WHERE c.is_active = TRUE;

INSERT INTO order_items (order_id, product_id, quantity, unit_price, discount_amount, tax_amount, total_price)
SELECT
    o.order_id,
    p.product_id,
    (o.order_id % 4) + 1 AS quantity,
    p.price AS unit_price,
    ROUND(CAST((p.price * 0.04) AS NUMERIC), 2) AS discount_amount,
    ROUND(CAST((p.price * 0.075) AS NUMERIC), 2) AS tax_amount,
    ROUND(CAST((((o.order_id % 4) + 1) * p.price * 1.035) AS NUMERIC), 2) AS total_price
FROM orders o
JOIN products p ON p.product_id = ((o.order_id % 12) + 1)
LIMIT 50;

INSERT INTO shipping_details (order_id, carrier_name, tracking_number, shipping_method, estimated_delivery, actual_delivery, shipping_address_line1, shipping_address_line2, shipping_city, shipping_state, shipping_postal_code, shipping_country)
SELECT
    o.order_id,
    CASE WHEN o.order_id % 2 = 0 THEN 'United Parcel Service' ELSE 'Federal Express' END AS carrier_name,
    'TRK-' || UPPER(SUBSTRING(MD5(CAST(o.order_id AS VARCHAR)) FROM 1 FOR 12)) AS tracking_number,
    CASE WHEN o.order_id % 2 = 0 THEN 'Ground Shipping' ELSE 'Next Day Priority' END AS shipping_method,
    o.created_at + INTERVAL '4 days' AS estimated_delivery,
    CASE WHEN o.order_status = 'Completed' THEN o.created_at + INTERVAL '3 days' ELSE NULL END AS actual_delivery,
    'Street Address Road house ' || o.order_id AS shipping_address_line1,
    'Building Apt No ' || (o.order_id * 3) AS shipping_address_line2,
    'Silicon Valley' AS shipping_city,
    'CA' AS shipping_state,
    LPAD(CAST((94025 + o.order_id) AS VARCHAR), 5, '0') AS shipping_postal_code,
    'United States' AS shipping_country
FROM orders o;

INSERT INTO payment_transactions (order_id, transaction_reference, payment_gateway, payment_method, amount, currency, transaction_status, gateway_response, created_at)
SELECT
    o.order_id,
    'TXREF-' || UPPER(SUBSTRING(MD5(CAST(o.order_id * 23 AS VARCHAR)) FROM 1 FOR 14)) AS transaction_reference,
    CASE WHEN o.order_id % 2 = 0 THEN 'Stripe Payments' ELSE 'AuthorizeNet' END AS payment_gateway,
    CASE WHEN o.order_id % 2 = 0 THEN 'Credit Card Visa' ELSE 'eCheck ACH' END AS payment_method,
    o.total_amount AS amount,
    o.currency,
    CASE WHEN o.payment_status = 'Paid' THEN 'Settled' WHEN o.payment_status = 'Authorized' THEN 'Authorized' ELSE 'Declined' END AS transaction_status,
    ('{"gateway_transaction_id": "api_trans_' || SUBSTRING(MD5(CAST(o.order_id AS VARCHAR)) FROM 1 FOR 10) || '", "response_code": 100, "message": "Transaction Successful"}')::jsonb AS gateway_response,
    o.created_at AS created_at
FROM orders o;

INSERT INTO inventory_logs (product_id, change_quantity, reason, reference_id)
SELECT
    p.product_id,
    -15 AS change_quantity,
    'Automatic Migration Seed Initial Stock Allocation' AS reason,
    'REF-SEED-' || p.product_id AS reference_id
FROM products p;

INSERT INTO coupons (code, discount_type, discount_value, min_purchase_amount, max_discount_amount, starts_at, expires_at, is_active)
VALUES
('DISCOUNT10', 'Percentage', 10.00, 50.00, 100.00, CURRENT_TIMESTAMP - INTERVAL '15 days', CURRENT_TIMESTAMP + INTERVAL '45 days', TRUE),
('FLAT50OFF', 'Fixed', 50.00, 200.00, 50.00, CURRENT_TIMESTAMP - INTERVAL '7 days', CURRENT_TIMESTAMP + INTERVAL '14 days', TRUE),
('SEASONAL25', 'Percentage', 25.00, 80.00, 120.00, CURRENT_TIMESTAMP - INTERVAL '2 days', CURRENT_TIMESTAMP + INTERVAL '90 days', TRUE);

INSERT INTO product_reviews (product_id, customer_id, rating, title, review_text, is_verified_purchase)
SELECT
    p.product_id,
    c.customer_id,
    ((p.product_id + c.customer_id) % 5) + 1 AS rating,
    'Product Review Title Model ' || p.product_id AS title,
    'The overall user experience with ' || p.product_name || ' was exceptional. Highly recommended for daily business operations.' AS review_text,
    ((p.product_id + c.customer_id) % 2 = 0) AS is_verified_purchase
FROM products p
CROSS JOIN customers c
WHERE c.customer_id <= 6;

GRANT SELECT ON ALL TABLES IN SCHEMA public TO app_read_user;

GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO app_write_user;

GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA public TO app_admin_user;