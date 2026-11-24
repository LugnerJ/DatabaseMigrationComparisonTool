DROP VIEW IF EXISTS sales_performance_summary;
DROP VIEW IF EXISTS customer_lifetime_value;
DROP TABLE IF EXISTS shipping_details;
DROP TABLE IF EXISTS customer_reviews;
DROP TABLE IF EXISTS inventory_logs;
DROP TABLE IF EXISTS payment_transactions;
DROP TABLE IF EXISTS order_items;
DROP TABLE IF EXISTS orders;
DROP TABLE IF EXISTS discount_coupons;
DROP TABLE IF EXISTS products;
DROP TABLE IF EXISTS categories;
DROP TABLE IF EXISTS customers;
DROP USER IF EXISTS reporting_user;
DROP USER IF EXISTS app_backend_user;

CREATE USER reporting_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_backend_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE customers (
    customer_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    phone_number VARCHAR(50),
    created_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    meta_data JSONB
);

CREATE TABLE categories (
    category_id SERIAL PRIMARY KEY,
    category_name VARCHAR(150) NOT NULL,
    parent_category_id INTEGER REFERENCES categories(category_id) ON DELETE CASCADE,
    description TEXT,
    slug VARCHAR(150) UNIQUE NOT NULL
);

CREATE TABLE discount_coupons (
    coupon_id SERIAL PRIMARY KEY,
    coupon_code VARCHAR(50) UNIQUE NOT NULL,
    discount_percentage NUMERIC(5,2) NOT NULL,
    valid_from TIMESTAMP WITHOUT TIME ZONE NOT NULL,
    valid_to TIMESTAMP WITHOUT TIME ZONE NOT NULL,
    max_uses INTEGER NOT NULL,
    current_uses INTEGER DEFAULT 0
);

CREATE TABLE products (
    product_id SERIAL PRIMARY KEY,
    sku VARCHAR(100) UNIQUE NOT NULL,
    product_name VARCHAR(255) NOT NULL,
    category_id INTEGER REFERENCES categories(category_id) ON DELETE CASCADE,
    price NUMERIC(12,2) NOT NULL,
    cost_price NUMERIC(12,2) NOT NULL,
    stock_quantity INTEGER NOT NULL DEFAULT 0,
    description TEXT,
    created_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE orders (
    order_id SERIAL PRIMARY KEY,
    customer_id INTEGER REFERENCES customers(customer_id) ON DELETE CASCADE,
    order_date TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    status VARCHAR(50) DEFAULT 'Pending',
    total_amount NUMERIC(12,2) NOT NULL,
    coupon_id INTEGER REFERENCES discount_coupons(coupon_id) ON DELETE CASCADE,
    shipping_address TEXT NOT NULL,
    billing_address TEXT NOT NULL
);

CREATE TABLE order_items (
    order_item_id SERIAL PRIMARY KEY,
    order_id INTEGER REFERENCES orders(order_id) ON DELETE CASCADE,
    product_id INTEGER REFERENCES products(product_id) ON DELETE CASCADE,
    quantity INTEGER NOT NULL,
    unit_price NUMERIC(12,2) NOT NULL,
    discount_applied NUMERIC(12,2) DEFAULT 0.00
);

CREATE TABLE payment_transactions (
    transaction_id SERIAL PRIMARY KEY,
    order_id INTEGER REFERENCES orders(order_id) ON DELETE CASCADE,
    payment_gateway VARCHAR(100) NOT NULL,
    transaction_reference VARCHAR(255) UNIQUE NOT NULL,
    amount NUMERIC(12,2) NOT NULL,
    currency VARCHAR(10) DEFAULT 'USD',
    status VARCHAR(50) NOT NULL,
    payment_date TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    payload JSONB
);

CREATE TABLE inventory_logs (
    log_id SERIAL PRIMARY KEY,
    product_id INTEGER REFERENCES products(product_id) ON DELETE CASCADE,
    change_amount INTEGER NOT NULL,
    reason VARCHAR(255) NOT NULL,
    logged_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE customer_reviews (
    review_id SERIAL PRIMARY KEY,
    product_id INTEGER REFERENCES products(product_id) ON DELETE CASCADE,
    customer_id INTEGER REFERENCES customers(customer_id) ON DELETE CASCADE,
    rating INTEGER NOT NULL,
    review_text TEXT,
    review_date TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE shipping_details (
    shipping_id SERIAL PRIMARY KEY,
    order_id INTEGER REFERENCES orders(order_id) ON DELETE CASCADE,
    carrier VARCHAR(100) NOT NULL,
    tracking_number VARCHAR(150),
    shipped_date TIMESTAMP WITHOUT TIME ZONE,
    estimated_delivery TIMESTAMP WITHOUT TIME ZONE,
    delivered_date TIMESTAMP WITHOUT TIME ZONE,
    shipping_status VARCHAR(50) DEFAULT 'Preparing'
);

INSERT INTO categories (category_name, parent_category_id, description, slug) VALUES
('Electronics', NULL, 'Electronic devices and accessories', 'electronics'),
('Computers', 1, 'Laptops, Desktops and Servers', 'computers'),
('Smartphones', 1, 'Mobile phones and tablets', 'smartphones'),
('Home Appliances', NULL, 'Household electronic goods', 'home-appliances'),
('Kitchenware', 4, 'Cooking utensils and smart kitchen machines', 'kitchenware');

INSERT INTO discount_coupons (coupon_code, discount_percentage, valid_from, valid_to, max_uses, current_uses) VALUES
('SUMMER2024', 15.00, '2024-06-01 00:00:00', '2024-08-31 23:59:59', 1000, 0),
('WELCOME50', 50.00, '2024-01-01 00:00:00', '2024-12-31 23:59:59', 5000, 0),
('BLACKFRIDAY', 30.00, '2024-11-20 00:00:00', '2024-11-30 23:59:59', 10000, 0);

INSERT INTO customers (first_name, last_name, email, phone_number, meta_data) VALUES
('John', 'Doe', 'john.doe@example.com', '+15550100', CAST('{"referred_by": "organic", "preferred_payment": "Stripe"}' AS JSONB)),
('Jane', 'Smith', 'jane.smith@example.com', '+15550101', CAST('{"referred_by": "google_ads", "preferred_payment": "PayPal"}' AS JSONB)),
('Alice', 'Johnson', 'alice.johnson@example.com', '+15550102', CAST('{"referred_by": "newsletter", "preferred_payment": "Stripe"}' AS JSONB)),
('Bob', 'Brown', 'bob.brown@example.com', '+15550103', CAST('{"referred_by": "organic", "preferred_payment": "ApplePay"}' AS JSONB));

INSERT INTO products (sku, product_name, category_id, price, cost_price, stock_quantity, description) VALUES
('SKU-LAP-001', 'ProBook X15', 2, 1200.00, 800.00, 50, 'High performance professional laptop with 16GB RAM and 512GB SSD'),
('SKU-SMR-002', 'SmartVibe 12', 3, 799.99, 450.00, 120, 'Flagship smartphone featuring vibrant AMOLED display and 108MP camera'),
('SKU-KIT-003', 'NutriBlend 3000', 5, 149.99, 65.00, 200, 'High-speed culinary blender with variable speed controls and preset programs'),
('SKU-APP-004', 'AirPurify Elite', 4, 299.99, 150.00, 80, 'HEPA silent air purifier suitable for large rooms with real-time quality monitor');

INSERT INTO orders (customer_id, order_date, status, total_amount, coupon_id, shipping_address, billing_address)
WITH customer_order_details AS (
    SELECT
        c.customer_id,
        dc.coupon_id,
        (p.price * 2) - ((p.price * 2) * (dc.discount_percentage / 100.00)) AS computed_total,
        '123 Street Road, NY 10001, USA' AS ship_addr,
        '123 Street Road, NY 10001, USA' AS bill_addr
    FROM customers c
    CROSS JOIN products p
    CROSS JOIN discount_coupons dc
    WHERE c.email = 'john.doe@example.com'
      AND p.sku = 'SKU-LAP-001'
      AND dc.coupon_code = 'SUMMER2024'
)
SELECT
    customer_id,
    CURRENT_TIMESTAMP - INTERVAL '10 days',
    'Completed',
    computed_total,
    coupon_id,
    ship_addr,
    bill_addr
FROM customer_order_details;

INSERT INTO orders (customer_id, order_date, status, total_amount, coupon_id, shipping_address, billing_address)
SELECT 
    c.customer_id,
    CURRENT_TIMESTAMP - (INTERVAL '1 day' * (c.customer_id * 3)),
    CASE WHEN c.customer_id % 2 = 0 THEN 'Delivered' ELSE 'Shipped' END,
    COALESCE(
        (SELECT SUM(p.price * 1.5) 
         FROM products p 
         WHERE p.stock_quantity > 10), 
        100.00
    ),
    NULL,
    'Address line ' || c.customer_id || ', City ' || c.first_name,
    'Address line ' || c.customer_id || ', City ' || c.first_name
FROM customers c;

INSERT INTO order_items (order_id, product_id, quantity, unit_price, discount_applied)
SELECT 
    o.order_id,
    p.product_id,
    (o.order_id % 3) + 1,
    p.price,
    (p.price * 0.05)
FROM orders o
CROSS JOIN products p
WHERE p.product_id = (SELECT MIN(product_id) FROM products);

INSERT INTO payment_transactions (order_id, payment_gateway, transaction_reference, amount, currency, status, payment_date, payload)
SELECT
    o.order_id,
    'Stripe_Gateway_v3',
    'TXN-' || UPPER(SUBSTRING(MD5(RANDOM()::TEXT) FROM 1 FOR 12)),
    o.total_amount,
    'USD',
    'SUCCESS',
    o.order_date + INTERVAL '5 minutes',
    CAST('{"gateway_response": "approved", "code": 200}' AS JSONB)
FROM orders o;

INSERT INTO customer_reviews (product_id, customer_id, rating, review_text, review_date)
SELECT 
    p.product_id,
    c.customer_id,
    ((c.customer_id + p.product_id) % 5) + 1,
    'This product SKU ' || p.sku || ' is ' || 
    CASE 
        WHEN ((c.customer_id + p.product_id) % 5) + 1 >= 4 THEN 'absolutely spectacular and I highly recommend it!'
        WHEN ((c.customer_id + p.product_id) % 5) + 1 >= 3 THEN 'decent and does the job as advertised.'
        ELSE 'quite disappointing. I had a rough experience.'
    END,
    CURRENT_TIMESTAMP - (INTERVAL '1 hour' * (c.customer_id * 7))
FROM products p
CROSS JOIN customers c;

INSERT INTO shipping_details (order_id, carrier, tracking_number, shipped_date, estimated_delivery, delivered_date, shipping_status)
SELECT
    o.order_id,
    CASE WHEN o.order_id % 2 = 0 THEN 'FedEx' ELSE 'UPS' END,
    'TRK' || TO_CHAR(o.order_date, 'YYYYMMDD') || o.order_id,
    o.order_date + INTERVAL '1 day',
    o.order_date + INTERVAL '5 days',
    CASE WHEN o.status = 'Delivered' THEN o.order_date + INTERVAL '4 days' ELSE NULL END,
    CASE WHEN o.status = 'Delivered' THEN 'Delivered' ELSE 'In_Transit' END
FROM orders o;

INSERT INTO inventory_logs (product_id, change_amount, reason, logged_at)
SELECT
    p.product_id,
    -15,
    'Initial physical inventory audit adjustment and re-alignment of warehouse stock on ' || TO_CHAR(CURRENT_TIMESTAMP, 'YYYY-MM-DD'),
    CURRENT_TIMESTAMP
FROM products p;

UPDATE products
SET price = price * (
    CASE 
        WHEN category_id IN (SELECT category_id FROM categories WHERE slug = 'computers') THEN 1.05
        WHEN category_id IN (SELECT category_id FROM categories WHERE slug = 'smartphones') THEN 0.95
        ELSE 1.00
    END
),
updated_at = CURRENT_TIMESTAMP,
description = description || ' | Updated pricing strategy applied on ' || TO_CHAR(CURRENT_TIMESTAMP, 'YYYY-MM-DD HH24:MI:SS')
WHERE stock_quantity > 0 AND (price - cost_price) / cost_price > 0.25;

UPDATE shipping_details
SET estimated_delivery = shipped_date + (
    INTERVAL '1 day' * (
        CASE 
            WHEN carrier = 'FedEx' THEN 3
            WHEN carrier = 'UPS' THEN 4
            ELSE 5
        END
    )
),
shipping_status = 'Pending_Dispatched'
WHERE delivered_date IS NULL AND shipped_date IS NOT NULL;

CREATE VIEW sales_performance_summary AS
SELECT
    c.category_name,
    p.product_name,
    SUM(oi.quantity) AS total_units_sold,
    SUM(oi.quantity * oi.unit_price) AS gross_revenue,
    SUM(oi.quantity * (oi.unit_price - p.cost_price)) AS net_profit,
    AVG(oi.discount_applied) AS average_discount_given,
    COUNT(DISTINCT o.order_id) AS distinct_orders,
    CASE 
        WHEN SUM(oi.quantity * oi.unit_price) > 5000 THEN 'HIGH-PERFORMING'
        WHEN SUM(oi.quantity * oi.unit_price) BETWEEN 1000 AND 5000 THEN 'MID-PERFORMING'
        ELSE 'LOW-PERFORMING'
    END AS performance_bracket
FROM order_items oi
JOIN products p ON oi.product_id = p.product_id
JOIN categories c ON p.category_id = c.category_id
JOIN orders o ON oi.order_id = o.order_id
GROUP BY c.category_name, p.product_name;

CREATE VIEW customer_lifetime_value AS
SELECT
    c.customer_id,
    c.first_name || ' ' || c.last_name AS full_name,
    c.email,
    COUNT(o.order_id) AS total_orders_placed,
    COALESCE(SUM(o.total_amount), 0.00) AS total_amount_spent,
    COALESCE(AVG(o.total_amount), 0.00) AS average_order_value,
    MAX(o.order_date) AS last_order_date
FROM customers c
LEFT JOIN orders o ON c.customer_id = o.customer_id
GROUP BY c.customer_id, c.first_name, c.last_name, c.email;

GRANT SELECT ON customers TO reporting_user;
GRANT SELECT ON categories TO reporting_user;
GRANT SELECT ON products TO reporting_user;
GRANT SELECT ON orders TO reporting_user;
GRANT SELECT ON order_items TO reporting_user;
GRANT SELECT ON discount_coupons TO reporting_user;
GRANT SELECT ON payment_transactions TO reporting_user;
GRANT SELECT ON inventory_logs TO reporting_user;
GRANT SELECT ON customer_reviews TO reporting_user;
GRANT SELECT ON shipping_details TO reporting_user;
GRANT SELECT ON sales_performance_summary TO reporting_user;
GRANT SELECT ON customer_lifetime_value TO reporting_user;

GRANT INSERT, UPDATE, SELECT, DELETE ON customers TO app_backend_user;
GRANT INSERT, UPDATE, SELECT, DELETE ON categories TO app_backend_user;
GRANT INSERT, UPDATE, SELECT, DELETE ON products TO app_backend_user;
GRANT INSERT, UPDATE, SELECT, DELETE ON orders TO app_backend_user;
GRANT INSERT, UPDATE, SELECT, DELETE ON order_items TO app_backend_user;
GRANT INSERT, UPDATE, SELECT, DELETE ON discount_coupons TO app_backend_user;
GRANT INSERT, UPDATE, SELECT, DELETE ON payment_transactions TO app_backend_user;
GRANT INSERT, UPDATE, SELECT, DELETE ON inventory_logs TO app_backend_user;
GRANT INSERT, UPDATE, SELECT, DELETE ON customer_reviews TO app_backend_user;
GRANT INSERT, UPDATE, SELECT, DELETE ON shipping_details TO app_backend_user;