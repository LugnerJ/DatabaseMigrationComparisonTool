DROP VIEW IF EXISTS product_inventory_analysis_v;
DROP VIEW IF EXISTS sales_report_v;

DROP TABLE IF EXISTS order_promotions;
DROP TABLE IF EXISTS user_sessions;
DROP TABLE IF EXISTS audit_trail;
DROP TABLE IF EXISTS inventory_log;
DROP TABLE IF EXISTS order_items;
DROP TABLE IF EXISTS orders;
DROP TABLE IF EXISTS products;
DROP TABLE IF EXISTS categories;
DROP TABLE IF EXISTS promotions;
DROP TABLE IF EXISTS customers;

DROP USER IF EXISTS app_admin;
DROP USER IF EXISTS app_writer;
DROP USER IF EXISTS app_reader;

CREATE USER app_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_writer WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_reader WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE customers (
    customer_id BIGSERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    phone_number VARCHAR(50),
    date_of_birth DATE,
    is_active BOOLEAN DEFAULT TRUE NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP NOT NULL,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP NOT NULL
);

CREATE TABLE categories (
    category_id SERIAL PRIMARY KEY,
    parent_category_id INT REFERENCES categories(category_id) ON DELETE RESTRICT,
    name VARCHAR(150) NOT NULL UNIQUE,
    description TEXT,
    slug VARCHAR(150) NOT NULL UNIQUE,
    display_order INT DEFAULT 0 NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP NOT NULL
);

CREATE TABLE products (
    product_id BIGSERIAL PRIMARY KEY,
    category_id INT NOT NULL REFERENCES categories(category_id) ON DELETE RESTRICT,
    sku VARCHAR(100) UNIQUE NOT NULL,
    name VARCHAR(255) NOT NULL,
    description TEXT,
    price NUMERIC(12,2) NOT NULL,
    cost_price NUMERIC(12,2),
    stock_quantity INT DEFAULT 0 NOT NULL,
    is_discontinued BOOLEAN DEFAULT FALSE NOT NULL,
    weight_kg NUMERIC(6,2),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP NOT NULL,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP NOT NULL
);

CREATE TABLE orders (
    order_id BIGSERIAL PRIMARY KEY,
    customer_id BIGINT NOT NULL REFERENCES customers(customer_id) ON DELETE RESTRICT,
    order_number VARCHAR(100) UNIQUE NOT NULL,
    order_status VARCHAR(50) DEFAULT 'Pending' NOT NULL,
    total_amount NUMERIC(12,2) DEFAULT 0.00 NOT NULL,
    tax_amount NUMERIC(12,2) DEFAULT 0.00 NOT NULL,
    shipping_amount NUMERIC(12,2) DEFAULT 0.00 NOT NULL,
    discount_amount NUMERIC(12,2) DEFAULT 0.00 NOT NULL,
    shipping_address_line1 VARCHAR(255) NOT NULL,
    shipping_address_line2 VARCHAR(255),
    shipping_city VARCHAR(100) NOT NULL,
    shipping_state VARCHAR(100) NOT NULL,
    shipping_zip VARCHAR(20) NOT NULL,
    shipping_country VARCHAR(100) NOT NULL,
    tracking_number VARCHAR(100),
    placed_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP NOT NULL,
    shipped_at TIMESTAMP WITH TIME ZONE,
    delivered_at TIMESTAMP WITH TIME ZONE
);

CREATE TABLE order_items (
    order_item_id BIGSERIAL PRIMARY KEY,
    order_id BIGINT NOT NULL REFERENCES orders(order_id) ON DELETE CASCADE,
    product_id BIGINT NOT NULL REFERENCES products(product_id) ON DELETE RESTRICT,
    quantity INT NOT NULL,
    unit_price NUMERIC(12,2) NOT NULL,
    discount_amount NUMERIC(12,2) DEFAULT 0.00 NOT NULL,
    net_amount NUMERIC(12,2) NOT NULL
);

CREATE TABLE inventory_log (
    log_id BIGSERIAL PRIMARY KEY,
    product_id BIGINT NOT NULL REFERENCES products(product_id) ON DELETE CASCADE,
    quantity_change INT NOT NULL,
    change_reason VARCHAR(255) NOT NULL,
    reference_order_id BIGINT REFERENCES orders(order_id) ON DELETE RESTRICT,
    logged_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP NOT NULL
);

CREATE TABLE promotions (
    promotion_id SERIAL PRIMARY KEY,
    code VARCHAR(50) UNIQUE NOT NULL,
    name VARCHAR(150) NOT NULL,
    description TEXT,
    discount_type VARCHAR(20) NOT NULL,
    discount_value NUMERIC(12,2) NOT NULL,
    start_date TIMESTAMP WITH TIME ZONE NOT NULL,
    end_date TIMESTAMP WITH TIME ZONE NOT NULL,
    usage_limit INT,
    usage_count INT DEFAULT 0 NOT NULL,
    is_active BOOLEAN DEFAULT TRUE NOT NULL
);

CREATE TABLE order_promotions (
    order_id BIGINT NOT NULL REFERENCES orders(order_id) ON DELETE CASCADE,
    promotion_id INT NOT NULL REFERENCES promotions(promotion_id) ON DELETE CASCADE,
    applied_discount NUMERIC(12,2) NOT NULL,
    PRIMARY KEY (order_id, promotion_id)
);

CREATE TABLE user_sessions (
    session_id VARCHAR(255) PRIMARY KEY,
    customer_id BIGINT REFERENCES customers(customer_id) ON DELETE CASCADE,
    ip_address VARCHAR(45),
    user_agent TEXT,
    payload TEXT,
    last_activity TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP NOT NULL
);

CREATE TABLE audit_trail (
    audit_id BIGSERIAL PRIMARY KEY,
    table_name VARCHAR(100) NOT NULL,
    action_type VARCHAR(20) NOT NULL,
    record_id BIGINT NOT NULL,
    old_values TEXT,
    new_values TEXT,
    performed_by VARCHAR(100) DEFAULT CURRENT_USER NOT NULL,
    performed_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP NOT NULL
);

ALTER TABLE customers ADD COLUMN notes TEXT;
ALTER TABLE products ADD COLUMN internal_tags VARCHAR(255);

REVOKE ALL ON ALL TABLES IN SCHEMA public FROM PUBLIC;
REVOKE ALL ON ALL SEQUENCES IN SCHEMA public FROM PUBLIC;

GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA public TO app_admin;
GRANT ALL PRIVILEGES ON ALL SEQUENCES IN SCHEMA public TO app_admin;

GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO app_writer;
GRANT USAGE, SELECT, UPDATE ON ALL SEQUENCES IN SCHEMA public TO app_writer;

GRANT SELECT ON ALL TABLES IN SCHEMA public TO app_reader;
GRANT SELECT ON ALL SEQUENCES IN SCHEMA public TO app_reader;

INSERT INTO categories (name, slug, display_order) VALUES
('Electronics', 'electronics', 10),
('Computers', 'computers', 20),
('Smartphones', 'smartphones', 30),
('Accessories', 'accessories', 40);

UPDATE categories SET parent_category_id = (SELECT category_id FROM categories WHERE slug = 'electronics') WHERE slug IN ('computers', 'smartphones', 'accessories');

INSERT INTO customers (first_name, last_name, email, phone_number, date_of_birth, is_active) VALUES
('John', 'Doe', 'john.doe@example.com', '+15550199', '1985-05-15', TRUE),
('Jane', 'Smith', 'jane.smith@example.com', '+15550200', '1990-11-23', TRUE),
('Alice', 'Johnson', 'alice.johnson@example.com', NULL, '1978-02-04', TRUE),
('Bob', 'Brown', 'bob.brown@example.com', '+15550202', '1995-07-12', FALSE);

INSERT INTO products (category_id, sku, name, description, price, cost_price, stock_quantity, weight_kg) VALUES
(
    (SELECT category_id FROM categories WHERE slug = 'computers'),
    'LAP-DLX-001',
    'Deluxe Laptop 15"',
    'High-performance laptop for professionals with 16GB RAM and 512GB SSD.',
    (1200.00 * 1.10),
    (1200.00 * 0.70),
    50,
    2.3
),
(
    (SELECT category_id FROM categories WHERE slug = 'smartphones'),
    'PHN-PHR-002',
    'Pharos Smartphone 6S',
    'Latest generation smartphone with advanced camera systems.',
    (799.99 * 1.05),
    (799.99 * 0.65),
    120,
    0.18
),
(
    (SELECT category_id FROM categories WHERE slug = 'accessories'),
    'ACC-WCH-003',
    'Wireless Charger Stand',
    'Fast charging wireless stand compatible with Qi-enabled devices.',
    (29.99 + 5.00),
    (29.99 * 0.40),
    300,
    0.15
);

CREATE VIEW sales_report_v AS
SELECT
    c.customer_id,
    c.first_name || ' ' || c.last_name AS full_name,
    c.email,
    COUNT(o.order_id) AS total_orders,
    COALESCE(SUM(o.total_amount), 0.00) AS gross_spend,
    COALESCE(SUM(o.discount_amount), 0.00) AS total_discounts,
    COALESCE(SUM(o.total_amount - o.discount_amount), 0.00) AS net_spend,
    AVG(o.total_amount) AS average_order_value,
    MAX(o.placed_at) AS last_order_date
FROM customers c
LEFT JOIN orders o ON c.customer_id = o.customer_id
GROUP BY c.customer_id, c.first_name, c.last_name, c.email;

CREATE VIEW product_inventory_analysis_v AS
SELECT
    p.product_id,
    p.sku,
    p.name AS product_name,
    cat.name AS category_name,
    p.price,
    p.cost_price,
    (p.price - COALESCE(p.cost_price, 0.00)) AS unit_margin,
    CASE
        WHEN p.price > 0 THEN ((p.price - COALESCE(p.cost_price, 0.00)) / p.price) * 100
        ELSE 0.00
    END AS margin_percentage,
    p.stock_quantity,
    (p.stock_quantity * p.price) AS total_inventory_value,
    (p.stock_quantity * COALESCE(p.cost_price, 0.00)) AS total_inventory_cost,
    RANK() OVER (PARTITION BY p.category_id ORDER BY p.stock_quantity DESC) AS stock_rank_in_category
FROM products p
JOIN categories cat ON p.category_id = cat.category_id;

INSERT INTO orders (customer_id, order_number, order_status, total_amount, tax_amount, shipping_amount, discount_amount, shipping_address_line1, shipping_city, shipping_state, shipping_zip, shipping_country)
VALUES (
    (SELECT customer_id FROM customers WHERE email = 'john.doe@example.com'),
    'ORD-2023-0001',
    'Completed',
    1355.00,
    55.00,
    15.00,
    15.00,
    '123 Main St',
    'Springfield',
    'IL',
    '62701',
    'USA'
);

INSERT INTO order_items (order_id, product_id, quantity, unit_price, discount_amount, net_amount)
VALUES (
    (SELECT order_id FROM orders WHERE order_number = 'ORD-2023-0001'),
    (SELECT product_id FROM products WHERE sku = 'LAP-DLX-001'),
    1,
    1320.00,
    0.00,
    1320.00
);

UPDATE orders o
SET total_amount = (
    SELECT COALESCE(SUM(oi.net_amount), 0.00) + o.tax_amount + o.shipping_amount - o.discount_amount
    FROM order_items oi
    WHERE oi.order_id = o.order_id
)
WHERE o.order_number = 'ORD-2023-0001';