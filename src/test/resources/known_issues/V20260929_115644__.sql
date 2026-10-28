DROP TABLE IF EXISTS user_activity_logs;
DROP TABLE IF EXISTS reviews;
DROP TABLE IF EXISTS inventory_logs;
DROP TABLE IF EXISTS shipping_details;
DROP TABLE IF EXISTS order_items;
DROP TABLE IF EXISTS orders;
DROP TABLE IF EXISTS products;
DROP TABLE IF EXISTS coupons;
DROP TABLE IF EXISTS categories;
DROP TABLE IF EXISTS customers;

CREATE OR REPLACE FUNCTION public.migration_drop_user_if_exists(usr TEXT) RETURNS VOID AS $$
BEGIN
    IF EXISTS (SELECT 1 FROM pg_roles WHERE rolname = usr) THEN
        EXECUTE 'REVOKE ALL PRIVILEGES ON SCHEMA public FROM ' || quote_ident(usr);
        EXECUTE 'DROP USER ' || quote_ident(usr);
    END IF;
END;
$$ LANGUAGE plpgsql;

SELECT public.migration_drop_user_if_exists('app_developer');
SELECT public.migration_drop_user_if_exists('app_reporter');
SELECT public.migration_drop_user_if_exists('app_analyst');

DROP FUNCTION public.migration_drop_user_if_exists(TEXT);

CREATE USER app_developer WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_reporter WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE customers (
    customer_id BIGSERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    phone_number VARCHAR(50),
    date_of_birth DATE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    metadata JSONB
);

CREATE TABLE categories (
    category_id SERIAL PRIMARY KEY,
    parent_category_id INT REFERENCES categories(category_id),
    category_name VARCHAR(100) NOT NULL,
    description TEXT,
    slug VARCHAR(150) UNIQUE NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE coupons (
    coupon_id SERIAL PRIMARY KEY,
    code VARCHAR(50) UNIQUE NOT NULL,
    discount_type VARCHAR(20) NOT NULL,
    discount_value NUMERIC(10, 2) NOT NULL,
    min_order_value NUMERIC(10, 2) DEFAULT 0.00,
    max_discount_value NUMERIC(10, 2),
    start_date TIMESTAMP WITH TIME ZONE NOT NULL,
    end_date TIMESTAMP WITH TIME ZONE NOT NULL,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE products (
    product_id BIGSERIAL PRIMARY KEY,
    category_id INT REFERENCES categories(category_id),
    product_name VARCHAR(255) NOT NULL,
    sku VARCHAR(100) UNIQUE NOT NULL,
    description TEXT,
    price NUMERIC(12, 2) NOT NULL,
    compare_at_price NUMERIC(12, 2),
    stock_quantity INT NOT NULL DEFAULT 0,
    is_published BOOLEAN DEFAULT FALSE,
    weight_grams INT,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE orders (
    order_id BIGSERIAL PRIMARY KEY,
    customer_id BIGINT REFERENCES customers(customer_id),
    coupon_id INT REFERENCES coupons(coupon_id),
    order_status VARCHAR(50) NOT NULL,
    total_items_price NUMERIC(12, 2) NOT NULL,
    shipping_price NUMERIC(12, 2) NOT NULL DEFAULT 0.00,
    tax_price NUMERIC(12, 2) NOT NULL DEFAULT 0.00,
    discount_amount NUMERIC(12, 2) NOT NULL DEFAULT 0.00,
    total_final_price NUMERIC(12, 2) NOT NULL,
    shipping_address_street VARCHAR(255) NOT NULL,
    shipping_address_city VARCHAR(100) NOT NULL,
    shipping_address_state VARCHAR(100) NOT NULL,
    shipping_address_postal_code VARCHAR(20) NOT NULL,
    shipping_address_country VARCHAR(100) NOT NULL,
    order_date TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE order_items (
    order_item_id BIGSERIAL PRIMARY KEY,
    order_id BIGINT REFERENCES orders(order_id),
    product_id BIGINT REFERENCES products(product_id),
    quantity INT NOT NULL,
    unit_price NUMERIC(12, 2) NOT NULL,
    discount_amount NUMERIC(12, 2) DEFAULT 0.00,
    total_price NUMERIC(12, 2) NOT NULL
);

CREATE TABLE shipping_details (
    shipping_id BIGSERIAL PRIMARY KEY,
    order_id BIGINT UNIQUE REFERENCES orders(order_id),
    carrier VARCHAR(100) NOT NULL,
    tracking_number VARCHAR(100),
    shipping_status VARCHAR(50) NOT NULL,
    estimated_delivery TIMESTAMP WITH TIME ZONE,
    actual_delivery TIMESTAMP WITH TIME ZONE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE inventory_logs (
    log_id BIGSERIAL PRIMARY KEY,
    product_id BIGINT REFERENCES products(product_id),
    quantity_change INT NOT NULL,
    reason VARCHAR(255) NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE reviews (
    review_id BIGSERIAL PRIMARY KEY,
    product_id BIGINT REFERENCES products(product_id),
    customer_id BIGINT REFERENCES customers(customer_id),
    rating INT NOT NULL,
    title VARCHAR(150),
    comment TEXT,
    is_approved BOOLEAN DEFAULT FALSE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE user_activity_logs (
    log_id BIGSERIAL PRIMARY KEY,
    customer_id BIGINT REFERENCES customers(customer_id),
    activity_type VARCHAR(100) NOT NULL,
    ip_address VARCHAR(45),
    user_agent TEXT,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

WITH new_customers AS (
    INSERT INTO customers (first_name, last_name, email, phone_number, date_of_birth, metadata)
    VALUES 
    ('Jane', 'Doe', 'jane.doe@example.com', '+15550199', '1990-05-15', '{"tags": ["VIP", "early-adopter"], "preferences": {"newsletter": true}}'::jsonb),
    ('John', 'Smith', 'john.smith@example.com', '+15550198', '1985-11-23', '{"tags": ["regular"], "preferences": {"newsletter": false}}'::jsonb),
    ('Alice', 'Johnson', 'alice.j@example.com', NULL, '1993-02-09', '{"tags": ["high-value"], "preferences": {"newsletter": true}}'::jsonb)
    RETURNING customer_id, email
),
new_categories AS (
    INSERT INTO categories (category_name, slug, description)
    VALUES
    ('Electronics', 'electronics', 'High-end electronics and components'),
    ('Apparel', 'apparel', 'Designer clothes and accessories'),
    ('Home & Living', 'home-living', 'Furniture and home decor items')
    RETURNING category_id, slug
),
new_coupons AS (
    INSERT INTO coupons (code, discount_type, discount_value, min_order_value, start_date, end_date)
    VALUES
    ('WINTER20', 'percentage', 20.00, 100.00, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP + INTERVAL '90 days'),
    ('SAVE10', 'fixed', 10.00, 50.00, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP + INTERVAL '60 days')
    RETURNING coupon_id, code
)
INSERT INTO products (category_id, product_name, sku, description, price, stock_quantity, is_published)
SELECT 
    c.category_id,
    'Quantum Laptop Pro',
    'LAP-QT-001',
    'Next generation processing power',
    1499.99,
    50,
    TRUE
FROM new_categories c WHERE c.slug = 'electronics'
UNION ALL
SELECT 
    c.category_id,
    'Ergonomic Desk Chair',
    'CHR-ERG-002',
    'Luxury lumbar support executive chair',
    299.99,
    120,
    TRUE
FROM new_categories c WHERE c.slug = 'home-living'
UNION ALL
SELECT 
    c.category_id,
    'Vintage Leather Jacket',
    'JKT-VNT-003',
    'Genuine cowhide leather brown jacket',
    189.50,
    30,
    TRUE
FROM new_categories c WHERE c.slug = 'apparel';

INSERT INTO orders (
    customer_id, 
    coupon_id, 
    order_status, 
    total_items_price, 
    shipping_price, 
    tax_price, 
    discount_amount, 
    total_final_price, 
    shipping_address_street, 
    shipping_address_city, 
    shipping_address_state, 
    shipping_address_postal_code, 
    shipping_address_country
)
VALUES (
    (SELECT customer_id FROM customers WHERE email = 'jane.doe@example.com'),
    (SELECT coupon_id FROM coupons WHERE code = 'WINTER20'),
    'completed',
    1799.98,
    15.00,
    143.99,
    359.99,
    1598.98,
    '123 Future Tech Blvd',
    'San Francisco',
    'CA',
    '94105',
    'USA'
),
(
    (SELECT customer_id FROM customers WHERE email = 'john.smith@example.com'),
    NULL,
    'pending',
    189.50,
    10.00,
    15.16,
    0.00,
    214.66,
    '456 Classic Ave',
    'Boston',
    'MA',
    '02108',
    'USA'
);

INSERT INTO order_items (order_id, product_id, quantity, unit_price, discount_amount, total_price)
VALUES (
    (SELECT order_id FROM orders o JOIN customers c ON o.customer_id = c.customer_id WHERE c.email = 'jane.doe@example.com' LIMIT 1),
    (SELECT product_id FROM products WHERE sku = 'LAP-QT-001'),
    1,
    1499.99,
    299.99,
    1200.00
),
(
    (SELECT order_id FROM orders o JOIN customers c ON o.customer_id = c.customer_id WHERE c.email = 'jane.doe@example.com' LIMIT 1),
    (SELECT product_id FROM products WHERE sku = 'CHR-ERG-002'),
    1,
    299.99,
    60.00,
    239.99
),
(
    (SELECT order_id FROM orders o JOIN customers c ON o.customer_id = c.customer_id WHERE c.email = 'john.smith@example.com' LIMIT 1),
    (SELECT product_id FROM products WHERE sku = 'JKT-VNT-003'),
    1,
    189.50,
    0.00,
    189.50
);

INSERT INTO shipping_details (order_id, carrier, tracking_number, shipping_status, estimated_delivery, actual_delivery)
VALUES (
    (SELECT order_id FROM orders o JOIN customers c ON o.customer_id = c.customer_id WHERE c.email = 'jane.doe@example.com' LIMIT 1),
    'FedEx',
    'FX-982311823-US',
    'delivered',
    CURRENT_TIMESTAMP + INTERVAL '3 days',
    CURRENT_TIMESTAMP + INTERVAL '2 days'
),
(
    (SELECT order_id FROM orders o JOIN customers c ON o.customer_id = c.customer_id WHERE c.email = 'john.smith@example.com' LIMIT 1),
    'UPS',
    NULL,
    'preparing',
    CURRENT_TIMESTAMP + INTERVAL '5 days',
    NULL
);

INSERT INTO inventory_logs (product_id, quantity_change, reason)
VALUES
((SELECT product_id FROM products WHERE sku = 'LAP-QT-001'), -1, 'sale'),
((SELECT product_id FROM products WHERE sku = 'CHR-ERG-002'), -1, 'sale'),
((SELECT product_id FROM products WHERE sku = 'JKT-VNT-003'), -1, 'sale'),
((SELECT product_id FROM products WHERE sku = 'LAP-QT-001'), 10, 'restock');

INSERT INTO reviews (product_id, customer_id, rating, title, comment, is_approved)
VALUES (
    (SELECT product_id FROM products WHERE sku = 'LAP-QT-001'),
    (SELECT customer_id FROM customers WHERE email = 'jane.doe@example.com'),
    5,
    'Absolutely phenomenal laptop',
    'The speed and build quality of this Quantum Laptop are unrivaled. Best purchase of the year!',
    TRUE
);

INSERT INTO user_activity_logs (customer_id, activity_type, ip_address, user_agent)
VALUES 
(
    (SELECT customer_id FROM customers WHERE email = 'jane.doe@example.com'),
    'login',
    '192.168.1.100',
    'Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7)'
),
(
    (SELECT customer_id FROM customers WHERE email = 'jane.doe@example.com'),
    'add_to_cart',
    '192.168.1.100',
    'Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7)'
),
(
    (SELECT customer_id FROM customers WHERE email = 'john.smith@example.com'),
    'login',
    '203.0.113.15',
    'Mozilla/5.0 (Windows NT 10.0; Win64; x64)'
);

REVOKE ALL ON SCHEMA public FROM public;

GRANT USAGE ON SCHEMA public TO app_developer;
GRANT USAGE ON SCHEMA public TO app_reporter;
GRANT USAGE ON SCHEMA public TO app_analyst;

GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE customers TO app_developer;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE categories TO app_developer;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE coupons TO app_developer;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE products TO app_developer;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE orders TO app_developer;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE order_items TO app_developer;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE shipping_details TO app_developer;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE inventory_logs TO app_developer;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE reviews TO app_developer;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE user_activity_logs TO app_developer;

GRANT SELECT ON TABLE customers TO app_reporter;
GRANT SELECT ON TABLE categories TO app_reporter;
GRANT SELECT ON TABLE coupons TO app_reporter;
GRANT SELECT ON TABLE products TO app_reporter;
GRANT SELECT ON TABLE orders TO app_reporter;
GRANT SELECT ON TABLE order_items TO app_reporter;
GRANT SELECT ON TABLE shipping_details TO app_reporter;

GRANT SELECT ON TABLE products TO app_analyst;
GRANT SELECT ON TABLE orders TO app_analyst;
GRANT SELECT ON TABLE order_items TO app_analyst;
GRANT SELECT ON TABLE inventory_logs TO app_analyst;
GRANT SELECT ON TABLE user_activity_logs TO app_analyst;

GRANT USAGE, SELECT, UPDATE ON ALL SEQUENCES IN SCHEMA public TO app_developer;