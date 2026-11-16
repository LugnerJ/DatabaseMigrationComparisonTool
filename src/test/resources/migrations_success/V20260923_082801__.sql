DROP TABLE IF EXISTS customer_reviews;
DROP TABLE IF EXISTS shipping_details;
DROP TABLE IF EXISTS inventory_log;
DROP TABLE IF EXISTS order_items;
DROP TABLE IF EXISTS orders;
DROP TABLE IF EXISTS products;
DROP TABLE IF EXISTS categories;
DROP TABLE IF EXISTS customers;

DROP USER IF EXISTS app_developer;
DROP USER IF EXISTS reporting_user;
DROP USER IF EXISTS inventory_manager;

CREATE USER app_developer WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER reporting_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER inventory_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE customers (
    customer_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) NOT NULL,
    phone VARCHAR(50),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    status VARCHAR(20) DEFAULT 'active',
    metadata JSONB,
    CONSTRAINT uq_customers_email UNIQUE (email)
);

CREATE TABLE categories (
    category_id SERIAL PRIMARY KEY,
    parent_category_id INT,
    name VARCHAR(100) NOT NULL,
    description TEXT,
    slug VARCHAR(150) NOT NULL,
    CONSTRAINT uq_categories_slug UNIQUE (slug),
    CONSTRAINT fk_categories_parent FOREIGN KEY (parent_category_id) REFERENCES categories (category_id)
);

CREATE TABLE products (
    product_id SERIAL PRIMARY KEY,
    category_id INT NOT NULL,
    sku VARCHAR(100) NOT NULL,
    name VARCHAR(200) NOT NULL,
    description TEXT,
    price NUMERIC(12, 2) NOT NULL,
    compare_at_price NUMERIC(12, 2),
    is_active BOOLEAN DEFAULT TRUE,
    weight_kg NUMERIC(8, 3),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT uq_products_sku UNIQUE (sku),
    CONSTRAINT fk_products_category FOREIGN KEY (category_id) REFERENCES categories (category_id)
);

CREATE TABLE orders (
    order_id SERIAL PRIMARY KEY,
    customer_id INT NOT NULL,
    order_number VARCHAR(100) NOT NULL,
    total_amount NUMERIC(12, 2) NOT NULL,
    tax_amount NUMERIC(12, 2) DEFAULT 0.00,
    shipping_amount NUMERIC(12, 2) DEFAULT 0.00,
    discount_amount NUMERIC(12, 2) DEFAULT 0.00,
    status VARCHAR(50) DEFAULT 'pending',
    order_date TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT uq_orders_number UNIQUE (order_number),
    CONSTRAINT fk_orders_customer FOREIGN KEY (customer_id) REFERENCES customers (customer_id)
);

CREATE TABLE order_items (
    order_item_id SERIAL PRIMARY KEY,
    order_id INT NOT NULL,
    product_id INT NOT NULL,
    quantity INT NOT NULL,
    unit_price NUMERIC(12, 2) NOT NULL,
    total_price NUMERIC(12, 2) NOT NULL,
    CONSTRAINT fk_order_items_order FOREIGN KEY (order_id) REFERENCES orders (order_id),
    CONSTRAINT fk_order_items_product FOREIGN KEY (product_id) REFERENCES products (product_id)
);

CREATE TABLE shipping_details (
    shipping_id SERIAL PRIMARY KEY,
    order_id INT NOT NULL,
    carrier VARCHAR(100) NOT NULL,
    tracking_number VARCHAR(150),
    shipping_status VARCHAR(50) DEFAULT 'pending',
    address_line1 VARCHAR(255) NOT NULL,
    address_line2 VARCHAR(255),
    city VARCHAR(100) NOT NULL,
    state VARCHAR(100),
    postal_code VARCHAR(20) NOT NULL,
    country VARCHAR(100) NOT NULL,
    shipped_at TIMESTAMP WITH TIME ZONE,
    CONSTRAINT fk_shipping_order FOREIGN KEY (order_id) REFERENCES orders (order_id)
);

CREATE TABLE inventory_log (
    log_id SERIAL PRIMARY KEY,
    product_id INT NOT NULL,
    quantity_changed INT NOT NULL,
    reason VARCHAR(255) NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT fk_inventory_log_product FOREIGN KEY (product_id) REFERENCES products (product_id)
);

CREATE TABLE customer_reviews (
    review_id SERIAL PRIMARY KEY,
    customer_id INT NOT NULL,
    product_id INT NOT NULL,
    rating INT NOT NULL,
    comment TEXT,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT fk_reviews_customer FOREIGN KEY (customer_id) REFERENCES customers (customer_id),
    CONSTRAINT fk_reviews_product FOREIGN KEY (product_id) REFERENCES products (product_id)
);

INSERT INTO customers (first_name, last_name, email, phone, metadata)
VALUES
('John', 'Doe', 'john.doe@example.com', '123-456-7890', '{"tags": ["premium", "newsletter"], "preferences": {"theme": "dark"}}'::jsonb),
('Jane', 'Smith', 'jane.smith@example.com', '987-654-3210', '{"tags": ["regular"], "preferences": {"theme": "light"}}'::jsonb),
('Alice', 'Johnson', 'alice.johnson@example.com', NULL, '{"tags": ["vip"], "preferences": {"theme": "dark"}}'::jsonb),
('Bob', 'Brown', 'bob.brown@example.com', '555-555-5555', '{"tags": ["inactive"], "preferences": {"theme": "light"}}'::jsonb);

INSERT INTO categories (parent_category_id, name, description, slug)
VALUES
(NULL, 'Electronics', 'Electronic devices and gadgets', 'electronics'),
(NULL, 'Apparel', 'Clothing and fashion accessories', 'apparel');

INSERT INTO categories (parent_category_id, name, description, slug)
SELECT category_id, 'Smartphones', 'Mobile phones and accessories', 'electronics-smartphones'
FROM categories
WHERE slug = 'electronics';

INSERT INTO categories (parent_category_id, name, description, slug)
SELECT category_id, 'Menswear', 'Fashion for men', 'apparel-menswear'
FROM categories
WHERE slug = 'apparel';

INSERT INTO products (category_id, sku, name, description, price, compare_at_price, is_active, weight_kg)
SELECT
    category_id,
    COALESCE(UPPER(CONCAT(SUBSTRING(slug FROM 1 FOR 4), '-', 'PRD-NEW-XYZ')), 'TEMP-SKU-001') AS sku,
    'Elite Wireless Headphones' AS name,
    'Experience immersive sound with active noise-cancelling technology, 40-hour battery life, and ergonomic design.' AS description,
    299.99 AS price,
    349.99 AS compare_at_price,
    TRUE AS is_active,
    0.280 AS weight_kg
FROM categories
WHERE slug = 'electronics';

INSERT INTO products (category_id, sku, name, description, price, compare_at_price, is_active, weight_kg)
SELECT
    category_id,
    UPPER(CONCAT(SUBSTRING(slug FROM 1 FOR 3), '-', 'PHN12', 'A')) AS sku,
    'Premium Smartphone X' AS name,
    'A high-end smartphone with cutting-edge capabilities.' AS description,
    999.99 AS price,
    1199.99 AS compare_at_price,
    TRUE AS is_active,
    0.195 AS weight_kg
FROM categories
WHERE slug = 'electronics-smartphones';

INSERT INTO products (category_id, sku, name, description, price, compare_at_price, is_active, weight_kg)
SELECT
    category_id,
    UPPER(CONCAT(SUBSTRING(slug FROM 1 FOR 3), '-', 'SHR34', 'B')) AS sku,
    'Classic Cotton T-Shirt' AS name,
    'Comfortable everyday wear t-shirt.' AS description,
    24.99 AS price,
    29.99 AS compare_at_price,
    TRUE AS is_active,
    0.150 AS weight_kg
FROM categories
WHERE slug = 'apparel-menswear';

INSERT INTO orders (customer_id, order_number, total_amount, tax_amount, shipping_amount, discount_amount, status)
SELECT
    cust.customer_id,
    CONCAT('ORD-', EXTRACT(YEAR FROM CURRENT_TIMESTAMP), '-', LPAD(CAST(cust.customer_id AS VARCHAR), 6, '0'), '-', UPPER(SUBSTRING(cust.last_name FROM 1 FOR 3))) AS order_number,
    ROUND(CAST(((p.price * 2) + 12.50 - 25.00) AS NUMERIC), 2) AS total_amount,
    ROUND(CAST(((p.price * 2) * 0.085) AS NUMERIC), 2) AS tax_amount,
    12.50 AS shipping_amount,
    25.00 AS discount_amount,
    'completed' AS status
FROM customers cust
CROSS JOIN products p
WHERE cust.email = 'jane.smith@example.com'
  AND p.name = 'Elite Wireless Headphones';

INSERT INTO order_items (order_id, product_id, quantity, unit_price, total_price)
SELECT
    ord.order_id,
    prod.product_id,
    2 AS quantity,
    prod.price AS unit_price,
    ROUND(CAST((prod.price * 2) AS NUMERIC), 2) AS total_price
FROM orders ord
JOIN customers cust ON ord.customer_id = cust.customer_id
CROSS JOIN products prod
WHERE cust.email = 'jane.smith@example.com'
  AND prod.name = 'Elite Wireless Headphones'
  AND ord.order_number LIKE 'ORD-%';

INSERT INTO shipping_details (order_id, carrier, tracking_number, shipping_status, address_line1, address_line2, city, state, postal_code, country, shipped_at)
SELECT
    ord.order_id,
    'FedEx' AS carrier,
    CONCAT('FTX', LPAD(CAST(ord.order_id AS VARCHAR), 10, '0')) AS tracking_number,
    'shipped' AS shipping_status,
    '123 Main St' AS address_line1,
    'Suite 400' AS address_line2,
    'San Francisco' AS city,
    'CA' AS state,
    '94105' AS postal_code,
    'USA' AS country,
    CURRENT_TIMESTAMP - INTERVAL '1 day' AS shipped_at
FROM orders ord;

INSERT INTO inventory_log (product_id, quantity_changed, reason)
SELECT
    p.product_id,
    -15 AS quantity_changed,
    CONCAT('Initial stock dispatch for promo event on ', TO_CHAR(CURRENT_TIMESTAMP, 'YYYY-MM-DD HH24:MI:SS')) AS reason
FROM products p
WHERE p.sku LIKE 'ELEC%';

INSERT INTO customer_reviews (customer_id, product_id, rating, comment)
SELECT
    c.customer_id,
    p.product_id,
    5 AS rating,
    CONCAT('Absolutely stellar product! Worth every penny. Purchased on ', TO_CHAR(o.order_date, 'Mon DD, YYYY')) AS comment
FROM customers c
JOIN orders o ON o.customer_id = c.customer_id
CROSS JOIN products p
WHERE c.email = 'jane.smith@example.com'
  AND p.name = 'Elite Wireless Headphones';

GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE customers TO app_developer;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE categories TO app_developer;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE products TO app_developer;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE orders TO app_developer;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE order_items TO app_developer;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE shipping_details TO app_developer;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE inventory_log TO app_developer;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE customer_reviews TO app_developer;

GRANT SELECT ON TABLE customers TO reporting_user;
GRANT SELECT ON TABLE categories TO reporting_user;
GRANT SELECT ON TABLE products TO reporting_user;
GRANT SELECT ON TABLE orders TO reporting_user;
GRANT SELECT ON TABLE order_items TO reporting_user;
GRANT SELECT ON TABLE shipping_details TO reporting_user;
GRANT SELECT ON TABLE inventory_log TO reporting_user;
GRANT SELECT ON TABLE customer_reviews TO reporting_user;

GRANT SELECT, UPDATE ON TABLE products TO inventory_manager;
GRANT SELECT, INSERT, UPDATE ON TABLE inventory_log TO inventory_manager;

GRANT USAGE, SELECT, UPDATE ON ALL SEQUENCES IN SCHEMA public TO app_developer;
GRANT USAGE, SELECT, UPDATE ON ALL SEQUENCES IN SCHEMA public TO inventory_manager;