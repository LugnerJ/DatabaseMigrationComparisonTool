DROP TABLE IF EXISTS delivery_status;
DROP TABLE IF EXISTS order_items;
DROP TABLE IF EXISTS orders;
DROP TABLE IF EXISTS products;
DROP TABLE IF EXISTS categories;
DROP TABLE IF EXISTS customers;
DROP TABLE IF EXISTS audit_logs;

DROP USER IF EXISTS app_read_user;
DROP USER IF EXISTS app_write_user;
DROP USER IF EXISTS app_admin_user;

CREATE USER app_read_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_write_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_admin_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE categories (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL UNIQUE,
    description TEXT,
    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE products (
    id SERIAL PRIMARY KEY,
    category_id INT NOT NULL REFERENCES categories(id) ON DELETE CASCADE,
    sku VARCHAR(100) NOT NULL UNIQUE,
    name VARCHAR(255) NOT NULL,
    price NUMERIC(12, 2) NOT NULL,
    stock_quantity INT NOT NULL DEFAULT 0,
    is_active BOOLEAN NOT NULL DEFAULT TRUE,
    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE customers (
    id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) NOT NULL UNIQUE,
    phone VARCHAR(50),
    loyalty_points INT NOT NULL DEFAULT 0,
    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE orders (
    id SERIAL PRIMARY KEY,
    customer_id INT NOT NULL REFERENCES customers(id) ON DELETE CASCADE,
    order_date TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    status VARCHAR(50) NOT NULL DEFAULT 'Pending',
    total_amount NUMERIC(12, 2) NOT NULL DEFAULT 0.00,
    shipping_address TEXT NOT NULL,
    billing_address TEXT
);

CREATE TABLE order_items (
    id SERIAL PRIMARY KEY,
    order_id INT NOT NULL REFERENCES orders(id) ON DELETE CASCADE,
    product_id INT NOT NULL REFERENCES products(id) ON DELETE CASCADE,
    quantity INT NOT NULL,
    unit_price NUMERIC(12, 2) NOT NULL
);

CREATE TABLE delivery_status (
    id SERIAL PRIMARY KEY,
    order_id INT NOT NULL UNIQUE REFERENCES orders(id) ON DELETE CASCADE,
    courier_name VARCHAR(150),
    tracking_number VARCHAR(100) UNIQUE,
    current_location VARCHAR(255),
    status VARCHAR(50) NOT NULL DEFAULT 'Pending Dispatch',
    estimated_delivery TIMESTAMP,
    updated_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE audit_logs (
    id SERIAL PRIMARY KEY,
    table_name VARCHAR(100) NOT NULL,
    action VARCHAR(50) NOT NULL,
    performed_by VARCHAR(100) NOT NULL,
    query_executed TEXT,
    logged_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
);

ALTER TABLE products ADD COLUMN discount_percent NUMERIC(5, 2) DEFAULT 0.00;
ALTER TABLE products ADD COLUMN safety_stock_level INT DEFAULT 10;
ALTER TABLE customers ADD COLUMN is_premium BOOLEAN DEFAULT FALSE;
ALTER TABLE orders ADD COLUMN promo_code VARCHAR(50);

WITH category_seed AS (
    INSERT INTO categories (name, description)
    VALUES 
    ('Electronics', 'Devices, gadgets, and hardware components.'),
    ('Books', 'Physical and electronic books across various genres.'),
    ('Clothing', 'Apparel, footwear, and accessories for all ages.'),
    ('Home & Kitchen', 'Furniture, appliances, and kitchenware.'),
    ('Sports', 'Outdoor gear, fitness equipment, and sportswear.')
    RETURNING id, name
)
INSERT INTO products (category_id, sku, name, price, stock_quantity, discount_percent)
SELECT 
    c.id,
    UPPER(SUBSTRING(c.name FROM 1 FOR 3)) || '-' || LPAD(p_idx::text, 4, '0') || '-' || ROUND(RANDOM() * 900 + 100)::text,
    c.name || ' Product Code ' || p_idx,
    ROUND((RANDOM() * 500 + 5.99)::numeric, 2),
    ROUND(RANDOM() * 200 + 10)::int,
    CASE WHEN RANDOM() > 0.7 THEN ROUND((RANDOM() * 25)::numeric, 2) ELSE 0.00 END
FROM category_seed c
CROSS JOIN generate_series(1, 15) AS p_idx;

INSERT INTO customers (first_name, last_name, email, phone, loyalty_points, is_premium)
SELECT 
    'CustomerFN_' || i,
    'CustomerLN_' || i,
    'customer.email.' || i || '@example-domain-name-test.com',
    '+1-555-' || LPAD(i::text, 4, '0'),
    (RANDOM() * 1000)::int,
    CASE WHEN RANDOM() > 0.8 THEN TRUE ELSE FALSE END
FROM generate_series(1, 50) AS i;

WITH order_generation AS (
    INSERT INTO orders (customer_id, order_date, status, shipping_address, billing_address)
    SELECT 
        c.id,
        CURRENT_TIMESTAMP - (RANDOM() * 30 || ' days')::interval,
        (ARRAY['Pending', 'Shipped', 'Delivered', 'Cancelled'])[FLOOR(RANDOM() * 4 + 1)],
        'Street No. ' || ROUND(RANDOM() * 500 + 1) || ', City_' || ROUND(RANDOM() * 100 + 1) || ', Country_XYZ',
        'Street No. ' || ROUND(RANDOM() * 500 + 1) || ', City_' || ROUND(RANDOM() * 100 + 1) || ', Country_XYZ'
    FROM customers c
    CROSS JOIN generate_series(1, 2)
    RETURNING id, customer_id
)
INSERT INTO order_items (order_id, product_id, quantity, unit_price)
SELECT 
    og.id,
    p.id,
    (RANDOM() * 5 + 1)::int,
    p.price
FROM order_generation og
JOIN LATERAL (
    SELECT id, price FROM products ORDER BY RANDOM() LIMIT (RANDOM() * 3 + 1)::int
) p ON TRUE;

WITH order_totals AS (
    SELECT order_id, SUM(quantity * unit_price) AS computed_total
    FROM order_items
    GROUP BY order_id
)
UPDATE orders o
SET total_amount = ot.computed_total
FROM order_totals ot
WHERE o.id = ot.order_id;

INSERT INTO delivery_status (order_id, courier_name, tracking_number, current_location, status, estimated_delivery)
SELECT 
    o.id,
    (ARRAY['FedEx', 'DHL Express', 'UPS', 'USPS'])[FLOOR(RANDOM() * 4 + 1)],
    'TRK-' || UPPER(SUBSTRING(o.status FROM 1 FOR 2)) || '-' || ROUND(RANDOM() * 100000000 + 10000000)::text,
    'Hub_' || ROUND(RANDOM() * 20 + 1),
    CASE 
        WHEN o.status = 'Pending' THEN 'Pending Dispatch'
        WHEN o.status = 'Shipped' THEN 'In Transit'
        WHEN o.status = 'Delivered' THEN 'Delivered'
        ELSE 'Exception'
    END,
    o.order_date + INTERVAL '5 days'
FROM orders o;

INSERT INTO audit_logs (table_name, action, performed_by, query_executed)
VALUES 
('categories', 'INSERT', 'migration_runner', 'Seeded initial categories with batch size 5'),
('products', 'INSERT', 'migration_runner', 'Generated products per category using series logic'),
('customers', 'INSERT', 'migration_runner', 'Created 50 generic customers for testing'),
('orders', 'INSERT', 'migration_runner', 'Generated bulk test orders via cross join generation'),
('order_items', 'INSERT', 'migration_runner', 'Populated line items linked to randomly assigned products'),
('orders', 'UPDATE', 'migration_runner', 'Updated calculated order total amounts dynamically based on order_items');

GRANT SELECT ON ALL TABLES IN SCHEMA public TO app_read_user;
GRANT SELECT ON ALL SEQUENCES IN SCHEMA public TO app_read_user;

GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO app_write_user;
GRANT USAGE, SELECT, UPDATE ON ALL SEQUENCES IN SCHEMA public TO app_write_user;

GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA public TO app_admin_user;
GRANT ALL PRIVILEGES ON ALL SEQUENCES IN SCHEMA public TO app_admin_user;