DROP TABLE IF EXISTS audit_logs;
DROP TABLE IF EXISTS shipping_details;
DROP TABLE IF EXISTS order_items;
DROP TABLE IF EXISTS orders;
DROP TABLE IF EXISTS inventory;
DROP TABLE IF EXISTS category_product_mapping;
DROP TABLE IF EXISTS categories;
DROP TABLE IF EXISTS products;
DROP TABLE IF EXISTS customers;

DROP SCHEMA IF EXISTS public CASCADE;
CREATE SCHEMA public;

DROP USER IF EXISTS migration_admin;
DROP USER IF EXISTS migration_readonly;
DROP USER IF EXISTS migration_app;

CREATE USER migration_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER migration_readonly WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER migration_app WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE customers (
    customer_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) NOT NULL UNIQUE,
    phone VARCHAR(50),
    loyalty_points INTEGER DEFAULT 0,
    status VARCHAR(20) DEFAULT 'active',
    created_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT chk_email_format CHECK (email ~* '^[A-Za-z0-9._%-]+@[A-Za-z0-9.-]+\.[A-Za-z]{2,4}$'),
    CONSTRAINT chk_loyalty_points CHECK (loyalty_points >= 0),
    CONSTRAINT chk_customer_status CHECK (status IN ('active', 'suspended', 'deleted'))
);

CREATE TABLE categories (
    category_id SERIAL PRIMARY KEY,
    parent_id INTEGER REFERENCES categories(category_id),
    name VARCHAR(100) NOT NULL,
    slug VARCHAR(120) UNIQUE NOT NULL,
    description TEXT,
    is_active BOOLEAN DEFAULT TRUE,
    CONSTRAINT chk_category_slug CHECK (slug ~* '^[a-z0-9-]+$')
);

CREATE TABLE products (
    product_id SERIAL PRIMARY KEY,
    sku VARCHAR(50) NOT NULL UNIQUE,
    name VARCHAR(200) NOT NULL,
    description TEXT,
    price NUMERIC(12, 2) NOT NULL,
    cost NUMERIC(12, 2) NOT NULL,
    weight_kg NUMERIC(8, 3) DEFAULT 0.000,
    dimensions VARCHAR(100),
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT chk_sku_format CHECK (sku ~* '^[A-Z0-9]{3,10}-[A-Z0-9]{3,10}-[A-Z0-9]{2,10}$'),
    CONSTRAINT chk_price_positive CHECK (price > 0),
    CONSTRAINT chk_cost_positive CHECK (cost >= 0),
    CONSTRAINT chk_margin CHECK (price >= cost),
    CONSTRAINT chk_weight CHECK (weight_kg >= 0.000)
);

CREATE TABLE category_product_mapping (
    category_id INTEGER NOT NULL REFERENCES categories(category_id) ON DELETE CASCADE,
    product_id INTEGER NOT NULL REFERENCES products(product_id) ON DELETE CASCADE,
    PRIMARY KEY (category_id, product_id)
);

CREATE TABLE inventory (
    inventory_id SERIAL PRIMARY KEY,
    product_id INTEGER NOT NULL REFERENCES products(product_id) ON DELETE CASCADE,
    quantity_available INTEGER NOT NULL DEFAULT 0,
    quantity_reserved INTEGER NOT NULL DEFAULT 0,
    warehouse_location VARCHAR(100) NOT NULL,
    min_stock_level INTEGER DEFAULT 10,
    max_stock_level INTEGER DEFAULT 1000,
    last_restocked TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT chk_quantity_available CHECK (quantity_available >= 0),
    CONSTRAINT chk_quantity_reserved CHECK (quantity_reserved >= 0),
    CONSTRAINT chk_stock_limits CHECK (min_stock_level <= max_stock_level)
);

CREATE TABLE orders (
    order_id SERIAL PRIMARY KEY,
    customer_id INTEGER NOT NULL REFERENCES customers(customer_id) ON DELETE CASCADE,
    order_date TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    status VARCHAR(50) NOT NULL,
    total_amount NUMERIC(12, 2) NOT NULL DEFAULT 0.00,
    tax_amount NUMERIC(12, 2) NOT NULL DEFAULT 0.00,
    shipping_cost NUMERIC(12, 2) NOT NULL DEFAULT 0.00,
    discount_amount NUMERIC(12, 2) NOT NULL DEFAULT 0.00,
    shipping_address TEXT NOT NULL,
    billing_address TEXT,
    payment_method VARCHAR(50),
    CONSTRAINT chk_order_status CHECK (status IN ('pending', 'processing', 'shipped', 'delivered', 'cancelled', 'refunded')),
    CONSTRAINT chk_amounts CHECK (total_amount >= 0 AND tax_amount >= 0 AND shipping_cost >= 0 AND discount_amount >= 0)
);

CREATE TABLE order_items (
    order_item_id SERIAL PRIMARY KEY,
    order_id INTEGER NOT NULL REFERENCES orders(order_id) ON DELETE CASCADE,
    product_id INTEGER NOT NULL REFERENCES products(product_id) ON DELETE CASCADE,
    quantity INTEGER NOT NULL,
    unit_price NUMERIC(12, 2) NOT NULL,
    discount NUMERIC(12, 2) NOT NULL DEFAULT 0.00,
    tax_rate NUMERIC(5, 2) NOT NULL DEFAULT 0.00,
    total_item_price NUMERIC(12, 2) NOT NULL,
    CONSTRAINT chk_item_quantity CHECK (quantity > 0),
    CONSTRAINT chk_item_price CHECK (unit_price >= 0),
    CONSTRAINT chk_item_discount CHECK (discount >= 0 AND discount <= (unit_price * quantity)),
    CONSTRAINT chk_item_tax CHECK (tax_rate >= 0.00 AND tax_rate <= 100.00),
    CONSTRAINT chk_total_item_price CHECK (total_item_price >= 0)
);

CREATE TABLE shipping_details (
    shipping_id SERIAL PRIMARY KEY,
    order_id INTEGER NOT NULL REFERENCES orders(order_id) ON DELETE CASCADE,
    carrier VARCHAR(100) NOT NULL,
    tracking_number VARCHAR(100) UNIQUE,
    estimated_delivery DATE NOT NULL,
    actual_delivery DATE,
    shipping_status VARCHAR(50) NOT NULL,
    shipping_notes TEXT,
    CONSTRAINT chk_shipping_status CHECK (shipping_status IN ('manifest_created', 'in_transit', 'out_for_delivery', 'delivered', 'delayed', 'returned')),
    CONSTRAINT chk_delivery_dates CHECK (actual_delivery IS NULL OR actual_delivery >= (estimated_delivery - INTERVAL '15 days'))
);

CREATE TABLE audit_logs (
    log_id SERIAL PRIMARY KEY,
    table_name VARCHAR(100) NOT NULL,
    operation VARCHAR(50) NOT NULL,
    old_value TEXT,
    new_value TEXT,
    performed_by VARCHAR(100) DEFAULT CURRENT_USER,
    timestamp TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT chk_operation CHECK (operation IN ('INSERT', 'UPDATE', 'DELETE', 'METRIC_CALCULATION'))
);

ALTER TABLE customers ADD COLUMN internal_notes TEXT;
ALTER TABLE products ADD COLUMN search_keywords VARCHAR(255)[];

INSERT INTO customers (first_name, last_name, email, phone, loyalty_points, status) VALUES
('Alexander', 'Hamilton', 'alex.hamilton@treasury.gov', '+1-555-1789', 500, 'active'),
('Thomas', 'Jefferson', 't.jefferson@monticello.org', '+1-555-1801', 350, 'active'),
('Benjamin', 'Franklin', 'b.franklin@poorrichard.com', '+1-555-1706', 1200, 'active'),
('John', 'Adams', 'j.adams@braintree.gov', '+1-555-1797', 150, 'suspended'),
('George', 'Washington', 'g.washington@mtvernon.org', '+1-555-1789', 2500, 'active');

INSERT INTO products (sku, name, description, price, cost, weight_kg, dimensions) VALUES
('APP-PHONE-01', 'Smartphone Pro', 'Flagship smartphone with high-end specs', 999.99, 450.00, 0.189, '146.7 x 71.5 x 7.65 mm'),
('LAP-WORK-02', 'Workstation Laptop', 'Powerful work laptop with 32GB RAM and 1TB SSD', 1499.99, 850.00, 1.850, '357.9 x 245.9 x 16.2 mm'),
('ACC-CHRG-03', 'Wireless Charger Duo', 'Fast wireless charging pad for phone and watch', 59.99, 15.50, 0.120, '150 x 80 x 10 mm'),
('AUDIO-POD-04', 'ANC Earbuds', 'Active noise cancelling wireless earbuds', 199.99, 60.00, 0.045, '60 x 45 x 22 mm'),
('HOME-SPK-05', 'Smart Speaker', 'Voice-controlled assistant and smart home hub', 89.99, 30.00, 0.450, '100 x 100 x 120 mm');

INSERT INTO inventory (product_id, quantity_available, quantity_reserved, warehouse_location, min_stock_level, max_stock_level)
SELECT 
    product_id,
    CASE 
        WHEN sku = 'APP-PHONE-01' THEN 150
        WHEN sku = 'LAP-WORK-02' THEN 75
        WHEN sku = 'ACC-CHRG-03' THEN 500
        WHEN sku = 'AUDIO-POD-04' THEN 300
        ELSE 200
    END AS quantity_available,
    CASE 
        WHEN sku = 'APP-PHONE-01' THEN 10
        WHEN sku = 'LAP-WORK-02' THEN 5
        ELSE 0
    END AS quantity_reserved,
    CASE 
        WHEN sku LIKE 'APP%' OR sku LIKE 'LAP%' THEN 'WH-ALPHA-SEC-A'
        ELSE 'WH-BETA-SEC-B'
    END AS warehouse_location,
    25,
    1000
FROM products;

INSERT INTO categories (parent_id, name, slug, description) VALUES
(NULL, 'Electronics', 'electronics', 'Electronic gadgets, devices, and accessories'),
(NULL, 'Home Appliances', 'home-appliances', 'Smart appliances and home utilities');

INSERT INTO categories (parent_id, name, slug, description) VALUES
(
    (SELECT category_id FROM categories WHERE slug = 'electronics'),
    'Computers & Laptops',
    'computers-laptops',
    'Laptops, desktops, workstations, and high-end rigs'
),
(
    (SELECT category_id FROM categories WHERE slug = 'electronics'),
    'Mobile Devices',
    'mobile-devices',
    'Smartphones, cellular devices, and tablets'
),
(
    (SELECT category_id FROM categories WHERE slug = 'electronics'),
    'Audio Gear',
    'audio-gear',
    'Headphones, earbuds, smart speakers, and professional sound systems'
);

INSERT INTO category_product_mapping (category_id, product_id) VALUES
(
    (SELECT category_id FROM categories WHERE slug = 'mobile-devices'),
    (SELECT product_id FROM products WHERE sku = 'APP-PHONE-01')
),
(
    (SELECT category_id FROM categories WHERE slug = 'computers-laptops'),
    (SELECT product_id FROM products WHERE sku = 'LAP-WORK-02')
),
(
    (SELECT category_id FROM categories WHERE slug = 'electronics'),
    (SELECT product_id FROM products WHERE sku = 'ACC-CHRG-03')
),
(
    (SELECT category_id FROM categories WHERE slug = 'audio-gear'),
    (SELECT product_id FROM products WHERE sku = 'AUDIO-POD-04')
),
(
    (SELECT category_id FROM categories WHERE slug = 'audio-gear'),
    (SELECT product_id FROM products WHERE sku = 'HOME-SPK-05')
);

INSERT INTO orders (customer_id, order_date, status, total_amount, tax_amount, shipping_cost, discount_amount, shipping_address, billing_address, payment_method)
VALUES
(
    (SELECT customer_id FROM customers WHERE email = 'alex.hamilton@treasury.gov'),
    CURRENT_TIMESTAMP - INTERVAL '5 days',
    'delivered',
    1059.98,
    60.00,
    15.00,
    15.01,
    '111 Wall Street, New York, NY 10005',
    '111 Wall Street, New York, NY 10005',
    'Credit Card'
),
(
    (SELECT customer_id FROM customers WHERE email = 't.jefferson@monticello.org'),
    CURRENT_TIMESTAMP - INTERVAL '3 days',
    'shipped',
    1559.99,
    90.00,
    20.00,
    50.00,
    '931 Thomas Jefferson Pkwy, Charlottesville, VA 22902',
    '931 Thomas Jefferson Pkwy, Charlottesville, VA 22902',
    'Bank Transfer'
),
(
    (SELECT customer_id FROM customers WHERE email = 'g.washington@mtvernon.org'),
    CURRENT_TIMESTAMP - INTERVAL '1 day',
    'pending',
    1329.96,
    75.00,
    10.00,
    100.00,
    '3200 Mount Vernon Memorial Hwy, Mount Vernon, VA 22121',
    NULL,
    'Credit Card'
);

INSERT INTO order_items (order_id, product_id, quantity, unit_price, discount, tax_rate, total_item_price)
VALUES
(
    (SELECT order_id FROM orders WHERE customer_id = (SELECT customer_id FROM customers WHERE email = 'alex.hamilton@treasury.gov') LIMIT 1),
    (SELECT product_id FROM products WHERE sku = 'APP-PHONE-01'),
    1,
    999.99,
    15.01,
    6.00,
    1044.08
),
(
    (SELECT order_id FROM orders WHERE customer_id = (SELECT customer_id FROM customers WHERE email = 'alex.hamilton@treasury.gov') LIMIT 1),
    (SELECT product_id FROM products WHERE sku = 'ACC-CHRG-03'),
    1,
    59.99,
    0.00,
    6.00,
    63.59
),
(
    (SELECT order_id FROM orders WHERE customer_id = (SELECT customer_id FROM customers WHERE email = 't.jefferson@monticello.org') LIMIT 1),
    (SELECT product_id FROM products WHERE sku = 'LAP-WORK-02'),
    1,
    1499.99,
    50.00,
    6.00,
    1536.99
),
(
    (SELECT order_id FROM orders WHERE customer_id = (SELECT customer_id FROM customers WHERE email = 'g.washington@mtvernon.org') LIMIT 1),
    (SELECT product_id FROM products WHERE sku = 'APP-PHONE-01'),
    1,
    999.99,
    100.00,
    5.00,
    944.99
),
(
    (SELECT order_id FROM orders WHERE customer_id = (SELECT customer_id FROM customers WHERE email = 'g.washington@mtvernon.org') LIMIT 1),
    (SELECT product_id FROM products WHERE sku = 'AUDIO-POD-04'),
    2,
    199.99,
    0.00,
    5.00,
    419.98
);

INSERT INTO shipping_details (order_id, carrier, tracking_number, estimated_delivery, actual_delivery, shipping_status, shipping_notes)
VALUES
(
    (SELECT order_id FROM orders WHERE customer_id = (SELECT customer_id FROM customers WHERE email = 'alex.hamilton@treasury.gov') LIMIT 1),
    'Federal Express',
    'TRK-HAM-78901',
    (CURRENT_DATE - INTERVAL '3 days')::DATE,
    (CURRENT_DATE - INTERVAL '3 days')::DATE,
    'delivered',
    'Delivered to front desk signee Hamilton'
),
(
    (SELECT order_id FROM orders WHERE customer_id = (SELECT customer_id FROM customers WHERE email = 't.jefferson@monticello.org') LIMIT 1),
    'United Parcel Service',
    'TRK-JEF-12345',
    (CURRENT_DATE + INTERVAL '2 days')::DATE,
    NULL,
    'in_transit',
    'Package is currently in transit between sorting facilities'
);

UPDATE customers
SET internal_notes = 'VIP Client with loyalty score: ' || 
                     CAST(loyalty_points AS VARCHAR) || 
                     '. Segment: ' || 
                     CASE 
                         WHEN loyalty_points >= 2000 THEN 'PLATINUM ELITE'
                         WHEN loyalty_points >= 1000 THEN 'GOLD MEMBER'
                         WHEN loyalty_points >= 500 THEN 'SILVER MEMBER'
                         ELSE 'STANDARD MEMBER'
                     END || 
                     '. Initial email domain: ' || 
                     SUBSTRING(email FROM POSITION('@' IN email) + 1)
WHERE status = 'active';

UPDATE orders o
SET total_amount = COALESCE(
    (
        SELECT SUM(oi.total_item_price)
        FROM order_items oi
        WHERE oi.order_id = o.order_id
    ), 
    0.00
) + o.shipping_cost - o.discount_amount;

INSERT INTO audit_logs (table_name, operation, old_value, new_value)
WITH OrderMetrics AS (
    SELECT 
        o.order_id,
        o.total_amount,
        c.email,
        c.loyalty_points,
        (
            SELECT COUNT(*) 
            FROM order_items oi 
            WHERE oi.order_id = o.order_id
        ) AS item_count,
        ROW_NUMBER() OVER (PARTITION BY o.customer_id ORDER BY o.order_date DESC) as seq
    FROM orders o
    JOIN customers c ON o.customer_id = c.customer_id
)
SELECT 
    'orders' AS table_name,
    'METRIC_CALCULATION' AS operation,
    'Calculating analytics for order: ' || CAST(order_id AS VARCHAR) AS old_value,
    'customer=' || email || 
    ', items_purchased=' || CAST(item_count AS VARCHAR) || 
    ', total_revenue=' || CAST(total_amount AS VARCHAR) || 
    ', current_loyalty_score=' || CAST(loyalty_points AS VARCHAR) || 
    ', customer_recency_rank=' || CAST(seq AS VARCHAR) AS new_value
FROM OrderMetrics;

REVOKE ALL ON SCHEMA public FROM PUBLIC;

GRANT ALL PRIVILEGES ON SCHEMA public TO migration_admin;
GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA public TO migration_admin;
GRANT ALL PRIVILEGES ON ALL SEQUENCES IN SCHEMA public TO migration_admin;

GRANT USAGE ON SCHEMA public TO migration_app;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE customers TO migration_app;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE categories TO migration_app;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE products TO migration_app;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE category_product_mapping TO migration_app;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE inventory TO migration_app;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE orders TO migration_app;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE order_items TO migration_app;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE shipping_details TO migration_app;
GRANT SELECT, INSERT ON TABLE audit_logs TO migration_app;
GRANT USAGE, SELECT, UPDATE ON ALL SEQUENCES IN SCHEMA public TO migration_app;

GRANT USAGE ON SCHEMA public TO migration_readonly;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO migration_readonly;