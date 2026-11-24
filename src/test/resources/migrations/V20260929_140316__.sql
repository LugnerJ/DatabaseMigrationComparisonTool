DROP TABLE IF EXISTS customer_order_summaries;
DROP TABLE IF EXISTS customer_reviews;
DROP TABLE IF EXISTS shipping_details;
DROP TABLE IF EXISTS payment_transactions;
DROP TABLE IF EXISTS inventory_logs;
DROP TABLE IF EXISTS order_items;
DROP TABLE IF EXISTS orders;
DROP TABLE IF EXISTS products;
DROP TABLE IF EXISTS categories;
DROP TABLE IF EXISTS addresses;
DROP TABLE IF EXISTS customers;

DROP USER IF EXISTS migration_admin;
DROP USER IF EXISTS migration_reporting;
DROP USER IF EXISTS migration_app;

CREATE USER migration_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER migration_reporting WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER migration_app WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE customers (
    customer_id BIGSERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    phone VARCHAR(50),
    date_of_birth DATE,
    is_active BOOLEAN DEFAULT TRUE NOT NULL,
    metadata JSONB,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP NOT NULL,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP NOT NULL
);

CREATE TABLE addresses (
    address_id BIGSERIAL PRIMARY KEY,
    customer_id BIGINT NOT NULL,
    address_type VARCHAR(20) DEFAULT 'shipping' NOT NULL,
    street_address TEXT NOT NULL,
    extended_address TEXT,
    city VARCHAR(100) NOT NULL,
    state_province VARCHAR(100) NOT NULL,
    postal_code VARCHAR(20) NOT NULL,
    country_code VARCHAR(3) NOT NULL,
    is_default BOOLEAN DEFAULT FALSE NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP NOT NULL,
    CONSTRAINT fk_addresses_customer FOREIGN KEY (customer_id) REFERENCES customers(customer_id) ON DELETE CASCADE
);

CREATE TABLE categories (
    category_id SERIAL PRIMARY KEY,
    parent_category_id INTEGER,
    category_name VARCHAR(100) NOT NULL,
    category_description TEXT,
    slug VARCHAR(150) UNIQUE NOT NULL,
    is_visible BOOLEAN DEFAULT TRUE NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP NOT NULL,
    CONSTRAINT fk_categories_parent FOREIGN KEY (parent_category_id) REFERENCES categories(category_id)
);

CREATE TABLE products (
    product_id BIGSERIAL PRIMARY KEY,
    category_id INTEGER NOT NULL,
    sku VARCHAR(100) UNIQUE NOT NULL,
    product_name VARCHAR(255) NOT NULL,
    product_description TEXT,
    price NUMERIC(12, 2) NOT NULL,
    compare_at_price NUMERIC(12, 2),
    cost_price NUMERIC(12, 2),
    quantity_in_stock INT DEFAULT 0 NOT NULL,
    weight_kg NUMERIC(8, 3),
    is_published BOOLEAN DEFAULT FALSE NOT NULL,
    attributes JSONB,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP NOT NULL,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP NOT NULL,
    CONSTRAINT fk_products_category FOREIGN KEY (category_id) REFERENCES categories(category_id) ON DELETE CASCADE
);

CREATE TABLE orders (
    order_id BIGSERIAL PRIMARY KEY,
    customer_id BIGINT NOT NULL,
    shipping_address_id BIGINT NOT NULL,
    billing_address_id BIGINT NOT NULL,
    order_status VARCHAR(50) DEFAULT 'pending' NOT NULL,
    total_items_price NUMERIC(12, 2) NOT NULL,
    shipping_price NUMERIC(12, 2) DEFAULT 0.00 NOT NULL,
    tax_price NUMERIC(12, 2) DEFAULT 0.00 NOT NULL,
    total_price NUMERIC(12, 2) NOT NULL,
    promo_code VARCHAR(50),
    discount_amount NUMERIC(12, 2) DEFAULT 0.00 NOT NULL,
    ip_address VARCHAR(45),
    user_agent TEXT,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP NOT NULL,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP NOT NULL,
    CONSTRAINT fk_orders_customer FOREIGN KEY (customer_id) REFERENCES customers(customer_id) ON DELETE CASCADE,
    CONSTRAINT fk_orders_shipping_address FOREIGN KEY (shipping_address_id) REFERENCES addresses(address_id),
    CONSTRAINT fk_orders_billing_address FOREIGN KEY (billing_address_id) REFERENCES addresses(address_id)
);

CREATE TABLE order_items (
    order_item_id BIGSERIAL PRIMARY KEY,
    order_id BIGINT NOT NULL,
    product_id BIGINT NOT NULL,
    sku VARCHAR(100) NOT NULL,
    quantity INTEGER NOT NULL,
    unit_price NUMERIC(12, 2) NOT NULL,
    discount_amount NUMERIC(12, 2) DEFAULT 0.00 NOT NULL,
    total_price NUMERIC(12, 2) NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP NOT NULL,
    CONSTRAINT fk_order_items_order FOREIGN KEY (order_id) REFERENCES orders(order_id) ON DELETE CASCADE,
    CONSTRAINT fk_order_items_product FOREIGN KEY (product_id) REFERENCES products(product_id) ON DELETE CASCADE
);

CREATE TABLE inventory_logs (
    log_id BIGSERIAL PRIMARY KEY,
    product_id BIGINT NOT NULL,
    quantity_changed INTEGER NOT NULL,
    log_reason VARCHAR(100) NOT NULL,
    reference_order_id BIGINT,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP NOT NULL,
    CONSTRAINT fk_inventory_logs_product FOREIGN KEY (product_id) REFERENCES products(product_id) ON DELETE CASCADE,
    CONSTRAINT fk_inventory_logs_order FOREIGN KEY (reference_order_id) REFERENCES orders(order_id)
);

CREATE TABLE payment_transactions (
    transaction_id BIGSERIAL PRIMARY KEY,
    order_id BIGINT NOT NULL,
    payment_gateway VARCHAR(100) NOT NULL,
    gateway_reference_id VARCHAR(255),
    amount NUMERIC(12, 2) NOT NULL,
    currency VARCHAR(3) DEFAULT 'USD' NOT NULL,
    transaction_status VARCHAR(50) NOT NULL,
    payment_method VARCHAR(50) NOT NULL,
    error_message TEXT,
    gateway_response JSONB,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP NOT NULL,
    CONSTRAINT fk_payments_order FOREIGN KEY (order_id) REFERENCES orders(order_id) ON DELETE CASCADE
);

CREATE TABLE shipping_details (
    shipping_id BIGSERIAL PRIMARY KEY,
    order_id BIGINT NOT NULL,
    carrier_name VARCHAR(100) NOT NULL,
    tracking_number VARCHAR(100),
    shipping_status VARCHAR(50) NOT NULL,
    estimated_delivery TIMESTAMP WITH TIME ZONE,
    shipped_at TIMESTAMP WITH TIME ZONE,
    delivered_at TIMESTAMP WITH TIME ZONE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP NOT NULL,
    CONSTRAINT fk_shipping_order FOREIGN KEY (order_id) REFERENCES orders(order_id) ON DELETE CASCADE
);

CREATE TABLE customer_reviews (
    review_id BIGSERIAL PRIMARY KEY,
    product_id BIGINT NOT NULL,
    customer_id BIGINT NOT NULL,
    rating INTEGER NOT NULL,
    review_title VARCHAR(255),
    review_body TEXT,
    is_approved BOOLEAN DEFAULT FALSE NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP NOT NULL,
    CONSTRAINT fk_reviews_product FOREIGN KEY (product_id) REFERENCES products(product_id) ON DELETE CASCADE,
    CONSTRAINT fk_reviews_customer FOREIGN KEY (customer_id) REFERENCES customers(customer_id) ON DELETE CASCADE
);

CREATE TABLE customer_order_summaries (
    summary_id BIGSERIAL PRIMARY KEY,
    customer_id BIGINT UNIQUE NOT NULL,
    total_spent NUMERIC(12, 2) DEFAULT 0.00 NOT NULL,
    orders_count INTEGER DEFAULT 0 NOT NULL,
    average_order_value NUMERIC(12, 2) DEFAULT 0.00 NOT NULL,
    last_order_date TIMESTAMP WITH TIME ZONE,
    calculated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP NOT NULL,
    CONSTRAINT fk_summaries_customer FOREIGN KEY (customer_id) REFERENCES customers(customer_id) ON DELETE CASCADE
);

ALTER TABLE customers ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE products ADD COLUMN barcode_ean VARCHAR(100);

INSERT INTO categories (category_name, slug, category_description)
VALUES
('Electronics', 'electronics', 'All electronic devices and accessories including smart gadgets'),
('Home & Kitchen', 'home-kitchen', 'Appliances, furniture, decor, and kitchen essentials'),
('Apparel & Fashion', 'apparel-fashion', 'Clothing, shoes, accessories for men, women, and kids');

INSERT INTO categories (parent_category_id, category_name, slug, category_description)
SELECT
    category_id,
    'Smartphones & Tablets',
    'smartphones-tablets',
    'Mobile devices, iPhones, iPads, and Android tablets'
FROM categories
WHERE slug = 'electronics';

INSERT INTO categories (parent_category_id, category_name, slug, category_description)
SELECT
    category_id,
    'Kitchen Appliances',
    'kitchen-appliances',
    'Blenders, mixers, coffee makers, and smart ovens'
FROM categories
WHERE slug = 'home-kitchen';

WITH category_data AS (
    SELECT category_id, slug, category_name FROM categories
)
INSERT INTO products (category_id, sku, product_name, product_description, price, compare_at_price, cost_price, quantity_in_stock, weight_kg, is_published, attributes)
SELECT
    c.category_id,
    'SKU-' || UPPER(SUBSTRING(c.slug FROM 1 FOR 3)) || '-PROD-001',
    'Premium Model ' || UPPER(SUBSTRING(c.slug FROM 1 FOR 3)),
    'High-end premium option engineered for longevity and exceptional performance in ' || c.category_name,
    199.99,
    249.99,
    85.00,
    150,
    1.250,
    TRUE,
    '{"manufacturer": "Global Manufacturing Corp", "warranty_months": 24}'::jsonb
FROM category_data c
WHERE c.slug IN ('electronics', 'home-kitchen', 'apparel-fashion');

WITH parent_cat AS (
    SELECT category_id, category_name, slug FROM categories WHERE parent_category_id IS NOT NULL
)
INSERT INTO products (category_id, sku, product_name, product_description, price, compare_at_price, cost_price, quantity_in_stock, weight_kg, is_published, attributes)
SELECT
    p.category_id,
    'SKU-' || UPPER(REPLACE(p.slug, '-', '')) || '-099',
    'Special Edition ' || p.category_name,
    'Limited special edition product from the popular category ' || p.category_name || '. Built with state-of-the-art materials and packed with features.',
    499.99,
    599.99,
    210.00,
    45,
    3.800,
    TRUE,
    '{"limited_edition": true, "release_year": 2024, "designer": "Studio X"}'::jsonb
FROM parent_cat p;

INSERT INTO customers (first_name, last_name, email, phone, date_of_birth, is_active, metadata)
VALUES (
    'John',
    'Doe',
    'john.doe@example.com',
    '+15550192834',
    '1985-06-15'::date,
    TRUE,
    '{"onboarding_completed": true, "loyalty_tier": "gold", "preferences": {"newsletter": true, "theme": "dark"}}'::jsonb
);

INSERT INTO addresses (customer_id, address_type, street_address, extended_address, city, state_province, postal_code, country_code, is_default)
SELECT
    customer_id,
    'shipping',
    '123 Main Street',
    'Suite 404',
    'Metropolis',
    'NY',
    '10001',
    'USA',
    TRUE
FROM customers
WHERE email = 'john.doe@example.com';

INSERT INTO addresses (customer_id, address_type, street_address, extended_address, city, state_province, postal_code, country_code, is_default)
SELECT
    customer_id,
    'billing',
    '123 Main Street',
    'Suite 404',
    'Metropolis',
    'NY',
    '10001',
    'USA',
    FALSE
FROM customers
WHERE email = 'john.doe@example.com';

INSERT INTO orders (customer_id, shipping_address_id, billing_address_id, order_status, total_items_price, shipping_price, tax_price, total_price, promo_code, discount_amount, ip_address, user_agent)
SELECT
    c.customer_id,
    sa.address_id,
    ba.address_id,
    'completed',
    199.99,
    15.00,
    16.00,
    230.99,
    'WELCOME10',
    0.00,
    '192.0.2.1',
    'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36'
FROM customers c
JOIN addresses sa ON sa.customer_id = c.customer_id AND sa.address_type = 'shipping'
JOIN addresses ba ON ba.customer_id = c.customer_id AND ba.address_type = 'billing'
WHERE c.email = 'john.doe@example.com';

INSERT INTO order_items (order_id, product_id, sku, quantity, unit_price, discount_amount, total_price)
SELECT
    o.order_id,
    p.product_id,
    p.sku,
    1,
    199.99,
    0.00,
    199.99
FROM orders o
CROSS JOIN products p
WHERE o.total_items_price = 199.99 AND p.sku = 'SKU-ELE-PROD-001';

INSERT INTO customer_order_summaries (customer_id, total_spent, orders_count, average_order_value, last_order_date)
WITH raw_order_data AS (
    SELECT
        o.customer_id,
        COALESCE(SUM(o.total_price), 0.00) AS computed_total_spent,
        COUNT(o.order_id) AS computed_orders_count,
        MAX(o.created_at) AS computed_last_order_date
    FROM orders o
    GROUP BY o.customer_id
)
SELECT
    c.customer_id,
    COALESCE(rod.computed_total_spent, 0.00) AS total_spent,
    COALESCE(rod.computed_orders_count, 0) AS orders_count,
    CASE
        WHEN COALESCE(rod.computed_orders_count, 0) > 0 THEN
            ROUND(COALESCE(rod.computed_total_spent, 0.00) / COALESCE(rod.computed_orders_count, 1), 2)
        ELSE 0.00
    END AS average_order_value,
    rod.computed_last_order_date AS last_order_date
FROM customers c
LEFT JOIN raw_order_data rod ON c.customer_id = rod.customer_id;

REVOKE ALL ON ALL TABLES IN SCHEMA public FROM PUBLIC;
REVOKE ALL ON ALL SEQUENCES IN SCHEMA public FROM PUBLIC;

GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE customers TO migration_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE addresses TO migration_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE categories TO migration_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE products TO migration_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE orders TO migration_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE order_items TO migration_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE inventory_logs TO migration_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE payment_transactions TO migration_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE shipping_details TO migration_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE customer_reviews TO migration_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE customer_order_summaries TO migration_admin;

GRANT USAGE, SELECT, UPDATE ON SEQUENCE customers_customer_id_seq TO migration_admin;
GRANT USAGE, SELECT, UPDATE ON SEQUENCE addresses_address_id_seq TO migration_admin;
GRANT USAGE, SELECT, UPDATE ON SEQUENCE categories_category_id_seq TO migration_admin;
GRANT USAGE, SELECT, UPDATE ON SEQUENCE products_product_id_seq TO migration_admin;
GRANT USAGE, SELECT, UPDATE ON SEQUENCE orders_order_id_seq TO migration_admin;
GRANT USAGE, SELECT, UPDATE ON SEQUENCE order_items_order_item_id_seq TO migration_admin;
GRANT USAGE, SELECT, UPDATE ON SEQUENCE inventory_logs_log_id_seq TO migration_admin;
GRANT USAGE, SELECT, UPDATE ON SEQUENCE payment_transactions_transaction_id_seq TO migration_admin;
GRANT USAGE, SELECT, UPDATE ON SEQUENCE shipping_details_shipping_id_seq TO migration_admin;
GRANT USAGE, SELECT, UPDATE ON SEQUENCE customer_reviews_review_id_seq TO migration_admin;
GRANT USAGE, SELECT, UPDATE ON SEQUENCE customer_order_summaries_summary_id_seq TO migration_admin;

GRANT SELECT, INSERT, UPDATE ON TABLE customers TO migration_app;
GRANT SELECT, INSERT, UPDATE ON TABLE addresses TO migration_app;
GRANT SELECT ON TABLE categories TO migration_app;
GRANT SELECT, UPDATE ON TABLE products TO migration_app;
GRANT SELECT, INSERT, UPDATE ON TABLE orders TO migration_app;
GRANT SELECT, INSERT ON TABLE order_items TO migration_app;
GRANT SELECT, INSERT ON TABLE inventory_logs TO migration_app;
GRANT SELECT, INSERT ON TABLE payment_transactions TO migration_app;
GRANT SELECT, INSERT, UPDATE ON TABLE shipping_details TO migration_app;
GRANT SELECT, INSERT ON TABLE customer_reviews TO migration_app;
GRANT SELECT, INSERT, UPDATE ON TABLE customer_order_summaries TO migration_app;

GRANT USAGE, SELECT, UPDATE ON SEQUENCE customers_customer_id_seq TO migration_app;
GRANT USAGE, SELECT, UPDATE ON SEQUENCE addresses_address_id_seq TO migration_app;
GRANT USAGE, SELECT, UPDATE ON SEQUENCE orders_order_id_seq TO migration_app;
GRANT USAGE, SELECT, UPDATE ON SEQUENCE order_items_order_item_id_seq TO migration_app;
GRANT USAGE, SELECT, UPDATE ON SEQUENCE inventory_logs_log_id_seq TO migration_app;
GRANT USAGE, SELECT, UPDATE ON SEQUENCE payment_transactions_transaction_id_seq TO migration_app;
GRANT USAGE, SELECT, UPDATE ON SEQUENCE shipping_details_shipping_id_seq TO migration_app;
GRANT USAGE, SELECT, UPDATE ON SEQUENCE customer_reviews_review_id_seq TO migration_app;
GRANT USAGE, SELECT, UPDATE ON SEQUENCE customer_order_summaries_summary_id_seq TO migration_app;

GRANT SELECT ON TABLE customers TO migration_reporting;
GRANT SELECT ON TABLE addresses TO migration_reporting;
GRANT SELECT ON TABLE categories TO migration_reporting;
GRANT SELECT ON TABLE products TO migration_reporting;
GRANT SELECT ON TABLE orders TO migration_reporting;
GRANT SELECT ON TABLE order_items TO migration_reporting;
GRANT SELECT ON TABLE inventory_logs TO migration_reporting;
GRANT SELECT ON TABLE payment_transactions TO migration_reporting;
GRANT SELECT ON TABLE shipping_details TO migration_reporting;
GRANT SELECT ON TABLE customer_reviews TO migration_reporting;
GRANT SELECT ON TABLE customer_order_summaries TO migration_reporting;