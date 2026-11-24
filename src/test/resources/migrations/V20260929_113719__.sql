DROP TABLE IF EXISTS order_shipments;
DROP TABLE IF EXISTS shipping_methods;
DROP TABLE IF EXISTS coupons;
DROP TABLE IF EXISTS audit_logs;
DROP TABLE IF EXISTS order_items;
DROP TABLE IF EXISTS orders;
DROP TABLE IF EXISTS products;
DROP TABLE IF EXISTS categories;
DROP TABLE IF EXISTS customers;

CREATE FUNCTION public.safely_prepare_roles() RETURNS void AS $$
BEGIN
    IF NOT EXISTS (SELECT 1 FROM pg_roles WHERE rolname = 'migration_admin') THEN
        CREATE ROLE migration_admin WITH PASSWORD 'iAmAHighlySecure!Password!1' LOGIN;
    END IF;
    IF NOT EXISTS (SELECT 1 FROM pg_roles WHERE rolname = 'migration_reporter') THEN
        CREATE ROLE migration_reporter WITH PASSWORD 'iAmAHighlySecure!Password!1' LOGIN;
    END IF;

    EXECUTE 'REVOKE ALL PRIVILEGES ON SCHEMA public FROM migration_admin';
    EXECUTE 'REVOKE ALL PRIVILEGES ON SCHEMA public FROM migration_reporter';

    EXECUTE 'REVOKE ALL PRIVILEGES ON DATABASE ' || quote_ident(current_database()) || ' FROM migration_admin';
    EXECUTE 'REVOKE ALL PRIVILEGES ON DATABASE ' || quote_ident(current_database()) || ' FROM migration_reporter';
END;
$$ LANGUAGE plpgsql;

SELECT public.safely_prepare_roles();

DROP FUNCTION public.safely_prepare_roles();

DROP ROLE IF EXISTS migration_admin;
DROP ROLE IF EXISTS migration_reporter;

CREATE USER migration_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER migration_reporter WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE customers (
    id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) NOT NULL UNIQUE,
    balance NUMERIC(15, 2) NOT NULL DEFAULT 0.00,
    tags JSONB,
    created_at TIMESTAMP WITH TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE categories (
    id SERIAL PRIMARY KEY,
    name VARCHAR(100) NOT NULL UNIQUE,
    description TEXT,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE products (
    id SERIAL PRIMARY KEY,
    category_id INT REFERENCES categories(id) ON DELETE CASCADE,
    name VARCHAR(255) NOT NULL,
    sku VARCHAR(100) UNIQUE NOT NULL,
    description TEXT,
    price NUMERIC(12, 2) NOT NULL,
    stock_quantity INT NOT NULL,
    attributes JSONB,
    created_at TIMESTAMP WITH TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE orders (
    id SERIAL PRIMARY KEY,
    customer_id INT REFERENCES customers(id) ON DELETE CASCADE,
    order_date TIMESTAMP WITH TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
    total_amount NUMERIC(15, 2) NOT NULL,
    status VARCHAR(50) NOT NULL DEFAULT 'Pending',
    shipping_address TEXT NOT NULL
);

CREATE TABLE order_items (
    id SERIAL PRIMARY KEY,
    order_id INT REFERENCES orders(id) ON DELETE CASCADE,
    product_id INT REFERENCES products(id) ON DELETE CASCADE,
    quantity INT NOT NULL,
    unit_price NUMERIC(12, 2) NOT NULL
);

CREATE TABLE audit_logs (
    id SERIAL PRIMARY KEY,
    table_name VARCHAR(100) NOT NULL,
    action VARCHAR(50) NOT NULL,
    old_values JSONB,
    new_values JSONB,
    performed_by VARCHAR(100) DEFAULT CURRENT_USER,
    performed_at TIMESTAMP WITH TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE coupons (
    id SERIAL PRIMARY KEY,
    code VARCHAR(50) UNIQUE NOT NULL,
    discount_percentage NUMERIC(5, 2) NOT NULL,
    active_until TIMESTAMP WITH TIME ZONE NOT NULL,
    max_uses INT NOT NULL DEFAULT 100,
    current_uses INT NOT NULL DEFAULT 0
);

CREATE TABLE shipping_methods (
    id SERIAL PRIMARY KEY,
    name VARCHAR(100) UNIQUE NOT NULL,
    base_cost NUMERIC(10, 2) NOT NULL DEFAULT 0.00,
    est_delivery_days INT NOT NULL DEFAULT 3
);

CREATE TABLE order_shipments (
    id SERIAL PRIMARY KEY,
    order_id INT REFERENCES orders(id) ON DELETE CASCADE,
    shipping_method_id INT REFERENCES shipping_methods(id) ON DELETE CASCADE,
    tracking_number VARCHAR(100) UNIQUE NOT NULL,
    shipped_at TIMESTAMP WITH TIME ZONE,
    delivery_status VARCHAR(50) NOT NULL DEFAULT 'In Transit'
);

INSERT INTO customers (first_name, last_name, email, balance, tags, created_at)
SELECT 
    (ARRAY['Michael', 'Sarah', 'David', 'Emily', 'James', 'Jessica', 'Daniel', 'Ashley', 'Robert', 'Megan'])[floor(random() * 10) + 1] AS first_name,
    (ARRAY['Johnson', 'Smith', 'Williams', 'Brown', 'Jones', 'Garcia', 'Miller', 'Davis', 'Rodriguez', 'Martinez'])[floor(random() * 10) + 1] AS last_name,
    CONCAT(
        (ARRAY['michael', 'sarah', 'david', 'emily', 'james', 'jessica', 'daniel', 'ashley', 'robert', 'megan'])[floor(random() * 10) + 1],
        '.',
        (ARRAY['johnson', 'smith', 'williams', 'brown', 'jones', 'garcia', 'miller', 'davis', 'rodriguez', 'martinez'])[floor(random() * 10) + 1],
        (floor(random() * 90000) + 10000)::text,
        '@migration-domain.net'
    ) AS email,
    ROUND((random() * 12500.50 + 25.50)::numeric, 2) AS balance,
    CASE 
        WHEN random() > 0.5 THEN '{"tier": "gold", "preferences": {"newsletter": true}}'::jsonb
        ELSE '{"tier": "silver", "preferences": {"newsletter": false}}'::jsonb
    END AS tags,
    CURRENT_TIMESTAMP - (random() * 300) * INTERVAL '1 day' AS created_at
FROM generate_series(1, 150) s
ON CONFLICT (email) DO NOTHING;

INSERT INTO categories (name, description, is_active) VALUES
('Computing Hardware', 'Laptops, motherboards, RAM, and CPUs', true),
('Smart Home Devices', 'Thermostats, smart bulbs, and smart speakers', true),
('Acoustic Audio', 'Headphones, dynamic speakers, and amplifiers', true),
('Kitchen Equipment', 'Blenders, air fryers, and high-end coffee makers', true),
('Fitness Gear', 'Treadmills, adjustable dumbbells, and activity trackers', true);

INSERT INTO products (category_id, name, sku, description, price, stock_quantity, attributes, created_at)
SELECT 
    cat.id,
    CONCAT(cat.name, ' - Model ', UPPER(SUBSTRING(MD5(random()::text) FROM 1 FOR 6))),
    CONCAT('SKU-', UPPER(SUBSTRING(cat.name FROM 1 FOR 3)), '-', (floor(random() * 899999) + 100000)::text),
    CONCAT('Engineered with premium materials, this ', LOWER(cat.name), ' item is fully optimized for demanding workloads and daily utilization.'),
    ROUND((random() * 1450.00 + 49.99)::numeric, 2),
    (floor(random() * 450) + 5)::int,
    (
        '{"manufacturer": "Vertex Global", "energy_rating": "' || 
        (ARRAY['A+++', 'A++', 'A+', 'B'])[floor(random() * 4) + 1] || 
        '", "specs": {"weight_kg": ' || 
        ROUND((random() * 15.5 + 0.1)::numeric, 2)::text || 
        '}}'
    )::jsonb,
    CURRENT_TIMESTAMP - (random() * 120) * INTERVAL '1 day'
FROM generate_series(1, 30) s
CROSS JOIN (SELECT id, name FROM categories) cat;

INSERT INTO shipping_methods (name, base_cost, est_delivery_days) VALUES
('Standard Delivery', 4.99, 5),
('Express Delivery', 14.99, 2),
('Overnight Shipping', 29.99, 1),
('Eco-Saver Shipping', 2.50, 8);

INSERT INTO coupons (code, discount_percentage, active_until, max_uses, current_uses) VALUES
('SUMMER24', 15.00, CURRENT_TIMESTAMP + INTERVAL '60 days', 500, 0),
('WELCOME10', 10.00, CURRENT_TIMESTAMP + INTERVAL '365 days', 1000, 0),
('FLASHFORTY', 40.00, CURRENT_TIMESTAMP + INTERVAL '3 days', 50, 0),
('FREESHIP', 5.00, CURRENT_TIMESTAMP + INTERVAL '120 days', 200, 0);

WITH inserted_orders AS (
    INSERT INTO orders (customer_id, order_date, total_amount, status, shipping_address)
    SELECT 
        c.id,
        CURRENT_TIMESTAMP - (random() * 45) * INTERVAL '1 day',
        0.00,
        (ARRAY['Pending', 'Shipped', 'Delivered', 'Cancelled'])[floor(random() * 4) + 1],
        CONCAT(floor(random() * 9999 + 1), ' ', (ARRAY['Oak Ave', 'Pine Rd', 'Maple Blvd', 'Broadway', 'Cedar Ln'])[floor(random() * 5) + 1], ', Suite ', floor(random() * 200 + 1), ', Metro City, MC 90210')
    FROM customers c
    ORDER BY random()
    LIMIT 100
    RETURNING id, customer_id
),
selected_products AS (
    SELECT id, price FROM products
),
items_to_insert AS (
    SELECT 
        io.id AS order_id,
        p.id AS product_id,
        (floor(random() * 4) + 1)::int AS quantity,
        p.price AS unit_price
    FROM inserted_orders io
    CROSS JOIN LATERAL (
        SELECT id, price FROM selected_products ORDER BY random() LIMIT (floor(random() * 3) + 1)::int
    ) p
)
INSERT INTO order_items (order_id, product_id, quantity, unit_price)
SELECT order_id, product_id, quantity, unit_price FROM items_to_insert;

UPDATE orders o
SET total_amount = ROUND((
    SELECT COALESCE(SUM(oi.quantity * oi.unit_price), 0.00) * 1.10 + 5.99
    FROM order_items oi
    WHERE oi.order_id = o.id
), 2)
WHERE EXISTS (
    SELECT 1 FROM order_items oi WHERE oi.order_id = o.id
);

INSERT INTO order_shipments (order_id, shipping_method_id, tracking_number, shipped_at, delivery_status)
SELECT 
    o.id,
    (SELECT id FROM shipping_methods ORDER BY random() LIMIT 1),
    CONCAT('TRK-', UPPER(SUBSTRING(MD5(o.id::text || random()::text) FROM 1 FOR 12))),
    o.order_date + INTERVAL '1 day',
    CASE 
        WHEN o.status = 'Delivered' THEN 'Delivered'
        ELSE 'In Transit'
    END
FROM orders o
WHERE o.status IN ('Shipped', 'Delivered');

ALTER TABLE customers ADD COLUMN last_login_at TIMESTAMP WITH TIME ZONE DEFAULT NULL;
ALTER TABLE customers ADD COLUMN is_premium BOOLEAN DEFAULT FALSE;

UPDATE customers 
SET is_premium = TRUE 
WHERE balance > 2500.00;

ALTER TABLE orders ADD COLUMN promo_code_applied VARCHAR(50) DEFAULT NULL;
ALTER TABLE orders ADD COLUMN loyalty_points_earned INT DEFAULT 0;

UPDATE orders
SET loyalty_points_earned = FLOOR(total_amount)::int
WHERE total_amount > 0;

WITH customer_spending AS (
    SELECT 
        customer_id, 
        SUM(total_amount) AS total_spent,
        COUNT(id) AS number_of_orders
    FROM orders
    GROUP BY customer_id
)
UPDATE customers c
SET balance = ROUND(c.balance + (cs.total_spent * 0.02)::numeric, 2),
    tags = (tags || '{"cashback_eligible": true}'::jsonb)
FROM customer_spending cs
WHERE c.id = cs.customer_id 
  AND cs.number_of_orders >= 2;

INSERT INTO audit_logs (table_name, action, old_values, new_values, performed_by)
SELECT 
    'orders',
    'BATCH_UPDATE',
    '{"active_orders": 0}'::jsonb,
    (
        '{"total_orders": ' || count(1) || 
        ', "total_revenue": ' || SUM(total_amount) || 
        ', "loyalty_points_issued": ' || SUM(loyalty_points_earned) || '}'
    )::jsonb,
    CURRENT_USER
FROM orders;

UPDATE coupons
SET current_uses = current_uses + COALESCE((
    SELECT count(1) 
    FROM orders o 
    WHERE o.shipping_address LIKE '%Broadway%' 
      AND o.total_amount > 150.00
), 0)
WHERE code = 'WELCOME10';

GRANT CONNECT ON DATABASE postgres TO migration_admin;
GRANT CONNECT ON DATABASE postgres TO migration_reporter;

GRANT USAGE ON SCHEMA public TO migration_admin;
GRANT USAGE ON SCHEMA public TO migration_reporter;

GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO migration_admin;
GRANT USAGE, SELECT, UPDATE ON ALL SEQUENCES IN SCHEMA public TO migration_admin;

GRANT SELECT ON TABLE customers, products, categories, orders, order_items, order_shipments, shipping_methods TO migration_reporter;