DROP VIEW IF EXISTS sales_summary;
DROP TABLE IF EXISTS shipping_details;
DROP TABLE IF EXISTS reviews;
DROP TABLE IF EXISTS order_items;
DROP TABLE IF EXISTS orders;
DROP TABLE IF EXISTS inventory;
DROP TABLE IF EXISTS products;
DROP TABLE IF EXISTS categories;
DROP TABLE IF EXISTS customers;

DROP USER IF EXISTS ecommerce_admin;
DROP USER IF EXISTS ecommerce_analyst;

CREATE USER ecommerce_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER ecommerce_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE customers (
    customer_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    phone_number VARCHAR(50),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    metadata JSONB,
    CONSTRAINT email_format_check CHECK (email LIKE '%@%')
);

CREATE TABLE categories (
    category_id SERIAL PRIMARY KEY,
    name VARCHAR(150) UNIQUE NOT NULL,
    description TEXT,
    parent_id INTEGER REFERENCES categories(category_id) ON DELETE CASCADE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE products (
    product_id SERIAL PRIMARY KEY,
    category_id INTEGER REFERENCES categories(category_id) ON DELETE CASCADE,
    sku VARCHAR(100) UNIQUE NOT NULL,
    name VARCHAR(255) NOT NULL,
    description TEXT,
    price NUMERIC(12, 2) NOT NULL,
    compare_at_price NUMERIC(12, 2),
    is_published BOOLEAN DEFAULT FALSE,
    weight_grams INTEGER,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT positive_price CHECK (price > 0),
    CONSTRAINT compare_price_check CHECK (compare_at_price IS NULL OR compare_at_price >= price)
);

CREATE TABLE inventory (
    inventory_id SERIAL PRIMARY KEY,
    product_id INTEGER UNIQUE REFERENCES products(product_id) ON DELETE CASCADE,
    quantity_on_hand INTEGER NOT NULL DEFAULT 0,
    quantity_reserved INTEGER NOT NULL DEFAULT 0,
    reorder_point INTEGER DEFAULT 10,
    last_stocked_at TIMESTAMP WITH TIME ZONE,
    CONSTRAINT non_negative_quantity CHECK (quantity_on_hand >= 0),
    CONSTRAINT non_negative_reserved CHECK (quantity_reserved >= 0)
);

CREATE TABLE orders (
    order_id SERIAL PRIMARY KEY,
    customer_id INTEGER REFERENCES customers(customer_id) ON DELETE CASCADE,
    order_number VARCHAR(100) UNIQUE NOT NULL,
    status VARCHAR(50) NOT NULL DEFAULT 'pending',
    total_amount NUMERIC(12, 2) NOT NULL DEFAULT 0.00,
    tax_amount NUMERIC(12, 2) NOT NULL DEFAULT 0.00,
    shipping_amount NUMERIC(12, 2) NOT NULL DEFAULT 0.00,
    currency VARCHAR(3) DEFAULT 'USD',
    payment_status VARCHAR(50) DEFAULT 'unpaid',
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT positive_total CHECK (total_amount >= 0)
);

CREATE TABLE order_items (
    order_item_id SERIAL PRIMARY KEY,
    order_id INTEGER REFERENCES orders(order_id) ON DELETE CASCADE,
    product_id INTEGER REFERENCES products(product_id) ON DELETE CASCADE,
    quantity INTEGER NOT NULL,
    unit_price NUMERIC(12, 2) NOT NULL,
    total_price NUMERIC(12, 2) NOT NULL,
    discount_amount NUMERIC(12, 2) DEFAULT 0.00,
    CONSTRAINT positive_quantity CHECK (quantity > 0),
    CONSTRAINT positive_unit_price CHECK (unit_price >= 0)
);

CREATE TABLE reviews (
    review_id SERIAL PRIMARY KEY,
    product_id INTEGER REFERENCES products(product_id) ON DELETE CASCADE,
    customer_id INTEGER REFERENCES customers(customer_id) ON DELETE CASCADE,
    rating INTEGER NOT NULL,
    title VARCHAR(255),
    comment TEXT,
    is_approved BOOLEAN DEFAULT FALSE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT rating_range CHECK (rating >= 1 AND rating <= 5)
);

CREATE TABLE shipping_details (
    shipping_id SERIAL PRIMARY KEY,
    order_id INTEGER UNIQUE REFERENCES orders(order_id) ON DELETE CASCADE,
    carrier VARCHAR(100) NOT NULL,
    tracking_number VARCHAR(150),
    shipping_status VARCHAR(50) NOT NULL DEFAULT 'unshipped',
    estimated_delivery TIMESTAMP WITH TIME ZONE,
    delivered_at TIMESTAMP WITH TIME ZONE,
    shipping_address_street VARCHAR(255) NOT NULL,
    shipping_address_city VARCHAR(100) NOT NULL,
    shipping_address_state VARCHAR(100),
    shipping_address_postal_code VARCHAR(20) NOT NULL,
    shipping_address_country VARCHAR(100) NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE VIEW sales_summary AS
SELECT
    p.product_id AS id,
    p.sku AS product_sku,
    p.name AS product_name,
    c.name AS category_name,
    COALESCE((
        SELECT SUM(oi.quantity)
        FROM order_items oi
        WHERE oi.product_id = p.product_id
    ), 0) AS units_sold,
    COALESCE((
        SELECT SUM(oi.total_price)
        FROM order_items oi
        WHERE oi.product_id = p.product_id
    ), 0.00) AS gross_revenue,
    COALESCE((
        SELECT AVG(r.rating)
        FROM reviews r
        WHERE r.product_id = p.product_id AND r.is_approved = TRUE
    ), 0.00) AS rating_average
FROM products p
LEFT JOIN categories c ON p.category_id = c.category_id;

CREATE INDEX idx_products_category ON products(category_id);
CREATE INDEX idx_products_price_published ON products(price) WHERE is_published = TRUE;
CREATE INDEX idx_orders_customer ON orders(customer_id);
CREATE INDEX idx_orders_status ON orders(status);
CREATE INDEX idx_order_items_order ON order_items(order_id);
CREATE INDEX idx_reviews_product ON reviews(product_id);

INSERT INTO customers (first_name, last_name, email, phone_number, metadata)
VALUES
('John', 'Doe', 'john.doe@example.com', '+15550100', '{"tags": ["VIP", "Newsletter"], "preferences": {"theme": "dark"}}'::jsonb),
('Jane', 'Smith', 'jane.smith@example.com', '+15550101', '{"tags": ["Regular"], "preferences": {"theme": "light"}}'::jsonb),
('Alice', 'Johnson', 'alice.johnson@example.com', NULL, '{"tags": [], "preferences": {}}'::jsonb),
('Bob', 'Brown', 'bob.brown@example.com', '+15550103', '{"tags": ["Banned"], "status": "suspended"}'::jsonb);

INSERT INTO categories (name, description, parent_id)
VALUES
('Tech', 'All technology products', NULL);

INSERT INTO categories (name, description, parent_id)
VALUES
('Audio', 'Sound systems and headphones', 1);

INSERT INTO categories (name, description, parent_id)
VALUES
('Appliances', 'Household electrical machines', NULL);

INSERT INTO products (category_id, sku, name, description, price, compare_at_price, is_published, weight_grams)
VALUES
(2, 'AUD-WHP-99', 'Premium Wireless Headphones', 'Active noise cancelling headphones with 40h battery life', 299.99, 349.99, TRUE, 350),
(2, 'AUD-EBP-50', 'Sport Earbuds', 'Sweatproof bluetooth earbuds with secure fit', 79.99, 99.99, TRUE, 50),
(3, 'APP-COF-12', 'Espresso Coffee Machine', '15-bar pump espresso maker with milk frother', 189.50, NULL, TRUE, 4500);

INSERT INTO inventory (product_id, quantity_on_hand, quantity_reserved, reorder_point, last_stocked_at)
SELECT
    product_id,
    (50 + (product_id * 17) % 100) AS quantity_on_hand,
    ((product_id * 3) % 10) AS quantity_reserved,
    15 AS reorder_point,
    CURRENT_TIMESTAMP - (INTERVAL '1 day' * ((product_id * 7) % 30))
FROM products;

ALTER TABLE customers ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE orders ADD COLUMN notes TEXT;
ALTER TABLE products ADD COLUMN discount_percent NUMERIC(5, 2) DEFAULT 0.00;

GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE customers TO ecommerce_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE categories TO ecommerce_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE products TO ecommerce_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE inventory TO ecommerce_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE orders TO ecommerce_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE order_items TO ecommerce_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE reviews TO ecommerce_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE shipping_details TO ecommerce_admin;

GRANT USAGE, SELECT, UPDATE ON ALL SEQUENCES IN SCHEMA public TO ecommerce_admin;

GRANT SELECT ON TABLE sales_summary TO ecommerce_analyst;
GRANT SELECT ON TABLE customers TO ecommerce_analyst;
GRANT SELECT ON TABLE orders TO ecommerce_analyst;
GRANT SELECT ON TABLE order_items TO ecommerce_analyst;
GRANT SELECT ON TABLE products TO ecommerce_analyst;