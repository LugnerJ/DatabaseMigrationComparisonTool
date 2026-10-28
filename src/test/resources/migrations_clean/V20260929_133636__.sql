DROP VIEW IF EXISTS top_selling_products_by_category;
DROP VIEW IF EXISTS sales_performance_summary;
DROP TABLE IF EXISTS customer_reviews;
DROP TABLE IF EXISTS inventory_logs;
DROP TABLE IF EXISTS order_items;
DROP TABLE IF EXISTS orders;
DROP TABLE IF EXISTS products;
DROP TABLE IF EXISTS categories;
DROP TABLE IF EXISTS customers;

DROP USER IF EXISTS migration_admin;
DROP USER IF EXISTS migration_readonly;
DROP USER IF EXISTS migration_readwrite;

CREATE USER migration_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER migration_readonly WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER migration_readwrite WITH PASSWORD 'iAmAHighlySecure!Password!1';

REVOKE ALL ON SCHEMA public FROM public;
GRANT USAGE ON SCHEMA public TO migration_readonly, migration_readwrite, migration_admin;

CREATE TABLE customers (
    customer_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    phone VARCHAR(50),
    status VARCHAR(20) DEFAULT 'active' CHECK (status IN ('active', 'inactive', 'suspended')),
    loyalty_points INTEGER DEFAULT 0 CHECK (loyalty_points >= 0),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE categories (
    category_id SERIAL PRIMARY KEY,
    name VARCHAR(100) UNIQUE NOT NULL,
    description TEXT,
    parent_category_id INTEGER REFERENCES categories(category_id),
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE products (
    product_id SERIAL PRIMARY KEY,
    category_id INTEGER REFERENCES categories(category_id),
    name VARCHAR(255) NOT NULL,
    sku VARCHAR(100) UNIQUE NOT NULL,
    description TEXT,
    price NUMERIC(12, 2) NOT NULL CHECK (price >= 0.00),
    cost_price NUMERIC(12, 2) NOT NULL CHECK (cost_price >= 0.00),
    stock_quantity INTEGER NOT NULL DEFAULT 0 CHECK (stock_quantity >= 0),
    min_stock_level INTEGER DEFAULT 5,
    status VARCHAR(20) DEFAULT 'draft' CHECK (status IN ('draft', 'published', 'archived', 'out_of_stock')),
    weight_kg NUMERIC(6, 2) DEFAULT 0.00,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE orders (
    order_id SERIAL PRIMARY KEY,
    customer_id INTEGER REFERENCES customers(customer_id),
    order_date TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    shipping_address TEXT NOT NULL,
    billing_address TEXT,
    total_amount NUMERIC(12, 2) DEFAULT 0.00 CHECK (total_amount >= 0.00),
    tax_amount NUMERIC(12, 2) DEFAULT 0.00,
    shipping_cost NUMERIC(12, 2) DEFAULT 0.00,
    status VARCHAR(50) DEFAULT 'pending' CHECK (status IN ('pending', 'processing', 'shipped', 'delivered', 'cancelled', 'refunded')),
    payment_method VARCHAR(50),
    tracking_number VARCHAR(100),
    estimated_delivery TIMESTAMP WITH TIME ZONE
);

CREATE TABLE order_items (
    order_item_id SERIAL PRIMARY KEY,
    order_id INTEGER REFERENCES orders(order_id),
    product_id INTEGER REFERENCES products(product_id),
    quantity INTEGER NOT NULL CHECK (quantity > 0),
    unit_price NUMERIC(12, 2) NOT NULL CHECK (unit_price >= 0.00),
    discount_amount NUMERIC(12, 2) DEFAULT 0.00 CHECK (discount_amount >= 0.00),
    tax_rate NUMERIC(4, 2) DEFAULT 0.00 CHECK (tax_rate >= 0.00)
);

CREATE TABLE inventory_logs (
    log_id SERIAL PRIMARY KEY,
    product_id INTEGER REFERENCES products(product_id),
    transaction_type VARCHAR(20) CHECK (transaction_type IN ('restock', 'sale', 'return', 'adjustment', 'damage')),
    quantity_changed INTEGER NOT NULL,
    previous_quantity INTEGER NOT NULL,
    new_quantity INTEGER NOT NULL,
    reason TEXT,
    created_by VARCHAR(100),
    logged_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE customer_reviews (
    review_id SERIAL PRIMARY KEY,
    customer_id INTEGER REFERENCES customers(customer_id),
    product_id INTEGER REFERENCES products(product_id),
    rating INTEGER NOT NULL CHECK (rating >= 1 AND rating <= 5),
    title VARCHAR(150),
    review_text TEXT,
    is_verified_purchase BOOLEAN DEFAULT FALSE,
    helpful_votes INTEGER DEFAULT 0 CHECK (helpful_votes >= 0),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE VIEW sales_performance_summary AS
SELECT
    p.product_id,
    p.name AS product_name,
    c.name AS category_name,
    COALESCE(SUM(oi.quantity), 0) AS total_units_sold,
    COALESCE(SUM(oi.quantity * oi.unit_price), 0.00) AS gross_revenue,
    COALESCE(SUM(oi.quantity * (oi.unit_price - p.cost_price)), 0.00) AS net_profit
FROM products p
JOIN categories c ON p.category_id = c.category_id
LEFT JOIN order_items oi ON p.product_id = oi.product_id
GROUP BY p.product_id, p.name, c.name;

CREATE VIEW top_selling_products_by_category AS
WITH ranked_products AS (
    SELECT
        p.product_id,
        p.name AS product_name,
        c.name AS category_name,
        SUM(oi.quantity) AS units_sold,
        ROW_NUMBER() OVER (PARTITION BY c.category_id ORDER BY SUM(oi.quantity) DESC NULLS LAST) AS rank
    FROM products p
    JOIN categories c ON p.category_id = c.category_id
    LEFT JOIN order_items oi ON p.product_id = oi.product_id
    GROUP BY p.product_id, p.name, c.category_id, c.name
)
SELECT
    product_id,
    product_name,
    category_name,
    COALESCE(units_sold, 0) AS total_units_sold
FROM ranked_products
WHERE rank <= 3;

INSERT INTO categories (name, description, parent_category_id) VALUES
('Electronics', 'Devices, gadgets, and hardware components', NULL),
('Computers', 'Laptops, Desktops, and essential peripherals', 1),
('Smartphones', 'Mobile phones and smart hand-held devices', 1),
('Home Appliances', 'Appliances built for household chores and comfort', NULL),
('Kitchen', 'Kitchenware and advanced cooking appliances', 4);

INSERT INTO customers (first_name, last_name, email, phone, status, loyalty_points)
SELECT
    'UserFirstName_' || i AS first_name,
    'UserLastName_' || i AS last_name,
    'user' || i || '@complexmigrationexample.com' AS email,
    '+1-555-' || LPAD(i::text, 4, '0') AS phone,
    (ARRAY['active', 'inactive', 'suspended'])[floor(random() * 3) + 1] AS status,
    floor(random() * 5000)::integer AS loyalty_points
FROM generate_series(1, 50) s(i);

INSERT INTO products (category_id, name, sku, description, price, cost_price, stock_quantity, status)
SELECT
    (SELECT category_id FROM categories ORDER BY random() LIMIT 1),
    'Product Catalog Name ' || i,
    'SKU-' || UPPER(SUBSTRING(MD5(i::text) FROM 1 FOR 8)),
    'Detailed description and specifications for product number ' || i || ' containing synthetic data attributes.',
    (20.00 + (random() * 980.00))::numeric(12,2) AS price,
    (10.00 + (random() * 450.00))::numeric(12,2) AS cost_price,
    floor(random() * 200)::integer AS stock_quantity,
    (ARRAY['draft', 'published', 'archived'])[floor(random() * 3) + 1] AS status
FROM generate_series(1, 40) s(i);

UPDATE products SET cost_price = price * 0.60 WHERE cost_price >= price;

INSERT INTO orders (customer_id, shipping_address, billing_address, total_amount, status, payment_method)
SELECT
    c.customer_id,
    'Street Road Address No. ' || floor(random() * 1000)::text || ', City, Country',
    'Street Road Address No. ' || floor(random() * 1000)::text || ', City, Country',
    0.00,
    (ARRAY['pending', 'processing', 'shipped', 'delivered', 'cancelled'])[floor(random() * 5) + 1],
    (ARRAY['credit_card', 'paypal', 'bank_transfer'])[floor(random() * 3) + 1]
FROM customers c
LIMIT 30;

INSERT INTO order_items (order_id, product_id, quantity, unit_price, discount_amount)
SELECT
    o.order_id,
    p.product_id,
    (floor(random() * 5) + 1)::integer,
    p.price,
    (CASE WHEN random() > 0.8 THEN p.price * 0.1 ELSE 0.00 END)::numeric(12,2)
FROM orders o
CROSS JOIN LATERAL (
    SELECT product_id, price FROM products ORDER BY random() LIMIT 3
) p;

UPDATE orders o
SET total_amount = (
    SELECT COALESCE(SUM((oi.unit_price - oi.discount_amount) * oi.quantity), 0.00)
    FROM order_items oi
    WHERE oi.order_id = o.order_id
);

INSERT INTO inventory_logs (product_id, transaction_type, quantity_changed, previous_quantity, new_quantity, reason, created_by)
SELECT
    p.product_id,
    'restock',
    100,
    p.stock_quantity,
    p.stock_quantity + 100,
    'Initial massive system replenishment and catalog import log execution.',
    'migration_admin'
FROM products p;

INSERT INTO customer_reviews (customer_id, product_id, rating, title, review_text, is_verified_purchase)
SELECT
    c.customer_id,
    p.product_id,
    (floor(random() * 5) + 1)::integer,
    'Review Title for Product ' || p.product_id,
    'This is a long review description for product ' || p.name || '. The build quality feels excellent and reliable.',
    (random() > 0.3)
FROM customers c
CROSS JOIN LATERAL (
    SELECT product_id, name FROM products ORDER BY random() LIMIT 1
) p
LIMIT 25;

WITH customer_spending AS (
    SELECT
        o.customer_id,
        SUM(o.total_amount) AS total_spent
    FROM orders o
    WHERE o.status != 'cancelled'
    GROUP BY o.customer_id
)
UPDATE customers c
SET loyalty_points = loyalty_points + floor(cs.total_spent / 10)::integer
FROM customer_spending cs
WHERE c.customer_id = cs.customer_id;

GRANT SELECT ON ALL TABLES IN SCHEMA public TO migration_readonly;
GRANT SELECT ON ALL SEQUENCES IN SCHEMA public TO migration_readonly;

GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO migration_readwrite;
GRANT USAGE, SELECT, UPDATE ON ALL SEQUENCES IN SCHEMA public TO migration_readwrite;

GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA public TO migration_admin;
GRANT ALL PRIVILEGES ON ALL SEQUENCES IN SCHEMA public TO migration_admin;