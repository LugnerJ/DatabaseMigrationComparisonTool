DROP VIEW IF EXISTS shop.v_order_totals;
DROP TABLE IF EXISTS shop.audit_log;
DROP TABLE IF EXISTS shop.product_reviews;
DROP TABLE IF EXISTS shop.order_items;
DROP TABLE IF EXISTS shop.orders;
DROP TABLE IF EXISTS shop.addresses;
DROP TABLE IF EXISTS shop.products;
DROP TABLE IF EXISTS shop.categories;
DROP TABLE IF EXISTS shop.customers;
DROP SCHEMA IF EXISTS shop;
DROP ROLE IF EXISTS shop_readonly;
DROP ROLE IF EXISTS shop_app;
CREATE SCHEMA shop;
CREATE TABLE shop.customers (
    customer_id BIGSERIAL PRIMARY KEY,
    email VARCHAR(320) NOT NULL UNIQUE,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    phone VARCHAR(32),
    is_active BOOLEAN NOT NULL DEFAULT TRUE,
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT customers_email_format_chk CHECK (email ~* '^[A-Za-z0-9._%+-]+@[A-Za-z0-9.-]+\.[A-Za-z]{2,}$'),
    CONSTRAINT customers_updated_after_created_chk CHECK (updated_at >= created_at)
);
CREATE TABLE shop.addresses (
    address_id BIGSERIAL PRIMARY KEY,
    customer_id BIGINT NOT NULL REFERENCES shop.customers (customer_id),
    address_type VARCHAR(20) NOT NULL,
    street_line VARCHAR(200) NOT NULL,
    city VARCHAR(120) NOT NULL,
    postal_code VARCHAR(20) NOT NULL,
    country_code CHAR(2) NOT NULL,
    is_default BOOLEAN NOT NULL DEFAULT FALSE,
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT addresses_type_chk CHECK (address_type IN ('billing', 'shipping')),
    CONSTRAINT addresses_country_chk CHECK (country_code ~ '^[A-Z]{2}$')
);
CREATE TABLE shop.categories (
    category_id BIGSERIAL PRIMARY KEY,
    parent_category_id BIGINT REFERENCES shop.categories (category_id),
    name VARCHAR(120) NOT NULL,
    slug VARCHAR(140) NOT NULL UNIQUE,
    description TEXT,
    is_visible BOOLEAN NOT NULL DEFAULT TRUE,
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT categories_not_own_parent_chk CHECK (parent_category_id IS NULL OR parent_category_id <> category_id)
);
CREATE TABLE shop.products (
    product_id BIGSERIAL PRIMARY KEY,
    category_id BIGINT NOT NULL REFERENCES shop.categories (category_id),
    sku VARCHAR(64) NOT NULL UNIQUE,
    product_name VARCHAR(200) NOT NULL,
    description TEXT,
    price NUMERIC(12, 2) NOT NULL,
    stock_quantity INTEGER NOT NULL DEFAULT 0,
    weight_grams NUMERIC(10, 2),
    is_published BOOLEAN NOT NULL DEFAULT FALSE,
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT products_price_chk CHECK (price >= 0 AND price < 10000000000),
    CONSTRAINT products_stock_chk CHECK (stock_quantity >= 0),
    CONSTRAINT products_weight_chk CHECK (weight_grams IS NULL OR weight_grams > 0)
);
CREATE TABLE shop.orders (
    order_id BIGSERIAL PRIMARY KEY,
    customer_id BIGINT NOT NULL REFERENCES shop.customers (customer_id),
    shipping_address_id BIGINT REFERENCES shop.addresses (address_id),
    billing_address_id BIGINT REFERENCES shop.addresses (address_id),
    order_number UUID NOT NULL DEFAULT gen_random_uuid() UNIQUE,
    status VARCHAR(20) NOT NULL DEFAULT 'pending',
    currency_code CHAR(3) NOT NULL DEFAULT 'EUR',
    subtotal NUMERIC(12, 2) NOT NULL DEFAULT 0,
    tax_amount NUMERIC(12, 2) NOT NULL DEFAULT 0,
    shipping_fee NUMERIC(12, 2) NOT NULL DEFAULT 0,
    total_amount NUMERIC(12, 2) NOT NULL DEFAULT 0,
    placed_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT orders_status_chk CHECK (status IN ('pending', 'paid', 'shipped', 'delivered', 'cancelled')),
    CONSTRAINT orders_amounts_chk CHECK (subtotal >= 0 AND tax_amount >= 0 AND shipping_fee >= 0),
    CONSTRAINT orders_total_chk CHECK (total_amount = ROUND(subtotal + tax_amount + shipping_fee, 2))
);
CREATE TABLE shop.order_items (
    order_item_id BIGSERIAL PRIMARY KEY,
    order_id BIGINT NOT NULL REFERENCES shop.orders (order_id),
    product_id BIGINT NOT NULL REFERENCES shop.products (product_id),
    quantity INTEGER NOT NULL,
    unit_price NUMERIC(12, 2) NOT NULL,
    line_total NUMERIC(12, 2) NOT NULL,
    CONSTRAINT order_items_quantity_chk CHECK (quantity > 0),
    CONSTRAINT order_items_unit_price_chk CHECK (unit_price >= 0),
    CONSTRAINT order_items_line_total_chk CHECK (line_total = ROUND(quantity * unit_price, 2)),
    CONSTRAINT order_items_unique_product_per_order UNIQUE (order_id, product_id)
);
CREATE TABLE shop.product_reviews (
    review_id BIGSERIAL PRIMARY KEY,
    product_id BIGINT NOT NULL REFERENCES shop.products (product_id),
    customer_id BIGINT NOT NULL REFERENCES shop.customers (customer_id),
    rating SMALLINT NOT NULL,
    title VARCHAR(150),
    body TEXT,
    verified_purchase BOOLEAN NOT NULL DEFAULT FALSE,
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT product_reviews_rating_chk CHECK (rating BETWEEN 1 AND 5),
    CONSTRAINT product_reviews_one_per_customer UNIQUE (product_id, customer_id)
);
CREATE TABLE shop.audit_log (
    audit_id BIGSERIAL PRIMARY KEY,
    table_name VARCHAR(63) NOT NULL,
    record_key TEXT NOT NULL,
    action VARCHAR(10) NOT NULL,
    changed_by VARCHAR(63) NOT NULL DEFAULT CURRENT_USER,
    changed_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    change_payload TEXT,
    CONSTRAINT audit_log_action_chk CHECK (action IN ('INSERT', 'UPDATE', 'DELETE'))
);
CREATE INDEX idx_addresses_customer ON shop.addresses (customer_id, address_type);
CREATE INDEX idx_categories_parent ON shop.categories (parent_category_id);
CREATE INDEX idx_products_category ON shop.products (category_id, is_published);
CREATE INDEX idx_orders_customer_placed ON shop.orders (customer_id, placed_at DESC);
CREATE INDEX idx_orders_status ON shop.orders (status) WHERE status <> 'delivered';
CREATE INDEX idx_order_items_product ON shop.order_items (product_id);
CREATE INDEX idx_reviews_product_rating ON shop.product_reviews (product_id, rating DESC);
CREATE INDEX idx_audit_table_time ON shop.audit_log (table_name, changed_at DESC);
CREATE VIEW shop.v_order_totals AS
SELECT
    o.order_id,
    o.order_number,
    c.email AS customer_email,
    o.status,
    o.placed_at,
    COUNT(oi.order_item_id) AS item_count,
    COALESCE(SUM(oi.quantity), 0) AS total_units,
    COALESCE(SUM(oi.line_total), 0) AS items_total,
    o.total_amount,
    CASE
        WHEN o.status IN ('paid', 'shipped', 'delivered') THEN 'settled'
        WHEN o.status = 'cancelled' THEN 'void'
        ELSE 'open'
    END AS accounting_state
FROM shop.orders o
JOIN shop.customers c ON c.customer_id = o.customer_id
LEFT JOIN shop.order_items oi ON oi.order_id = o.order_id
GROUP BY o.order_id, o.order_number, c.email, o.status, o.placed_at, o.total_amount;
CREATE ROLE shop_app LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE shop_readonly LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
GRANT USAGE ON SCHEMA shop TO shop_app, shop_readonly;
GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA shop TO shop_app;
GRANT USAGE, SELECT, UPDATE ON ALL SEQUENCES IN SCHEMA shop TO shop_app;
REVOKE UPDATE, DELETE ON shop.audit_log FROM shop_app;
GRANT SELECT ON ALL TABLES IN SCHEMA shop TO shop_readonly;
GRANT SELECT ON shop.v_order_totals TO shop_app, shop_readonly;