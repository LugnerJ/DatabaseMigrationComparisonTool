DROP VIEW IF EXISTS shop.v_order_summary;
DROP TABLE IF EXISTS shop.reviews;
DROP TABLE IF EXISTS shop.order_items;
DROP TABLE IF EXISTS shop.orders;
DROP TABLE IF EXISTS shop.products;
DROP TABLE IF EXISTS shop.categories;
DROP TABLE IF EXISTS shop.addresses;
DROP TABLE IF EXISTS shop.customers;
DROP SCHEMA IF EXISTS shop;
DROP ROLE IF EXISTS shop_app_user;
DROP ROLE IF EXISTS shop_writer;
DROP ROLE IF EXISTS shop_reader;
CREATE SCHEMA shop;
CREATE ROLE shop_reader NOLOGIN;
CREATE ROLE shop_writer NOLOGIN;
CREATE ROLE shop_app_user LOGIN PASSWORD 'iAmAHighlySecure!Password!1' IN ROLE shop_writer;
CREATE TABLE shop.customers (
    id BIGSERIAL PRIMARY KEY,
    public_id UUID NOT NULL DEFAULT gen_random_uuid() UNIQUE,
    email TEXT NOT NULL UNIQUE,
    full_name TEXT NOT NULL,
    phone VARCHAR(32),
    metadata JSONB NOT NULL DEFAULT '{}'::jsonb,
    created_at TIMESTAMPTZ NOT NULL DEFAULT now(),
    updated_at TIMESTAMPTZ NOT NULL DEFAULT now(),
    CONSTRAINT customers_email_format_chk CHECK (email LIKE '%_@_%._%'),
    CONSTRAINT customers_updated_after_created_chk CHECK (updated_at >= created_at)
);
CREATE TABLE shop.addresses (
    id BIGSERIAL PRIMARY KEY,
    customer_id BIGINT NOT NULL REFERENCES shop.customers (id) ON DELETE CASCADE,
    label VARCHAR(64) NOT NULL DEFAULT 'home',
    street_line_1 VARCHAR(200) NOT NULL,
    street_line_2 VARCHAR(200),
    city VARCHAR(120) NOT NULL,
    postal_code VARCHAR(20) NOT NULL,
    country_code CHAR(2) NOT NULL,
    is_default BOOLEAN NOT NULL DEFAULT FALSE,
    created_at TIMESTAMPTZ NOT NULL DEFAULT now(),
    CONSTRAINT addresses_country_upper_chk CHECK (country_code = upper(country_code)),
    CONSTRAINT addresses_label_not_blank_chk CHECK (length(btrim(label)) > 0),
    CONSTRAINT addresses_customer_label_uq UNIQUE (customer_id, label)
);
CREATE TABLE shop.categories (
    id BIGSERIAL PRIMARY KEY,
    parent_id BIGINT REFERENCES shop.categories (id) ON DELETE RESTRICT,
    name VARCHAR(150) NOT NULL,
    slug VARCHAR(150) NOT NULL UNIQUE,
    sort_order INTEGER NOT NULL DEFAULT 0,
    created_at TIMESTAMPTZ NOT NULL DEFAULT now(),
    CONSTRAINT categories_not_own_parent_chk CHECK (parent_id IS NULL OR parent_id <> id),
    CONSTRAINT categories_slug_format_chk CHECK (slug = lower(slug) AND slug !~ '\s')
);
CREATE TABLE shop.products (
    id BIGSERIAL PRIMARY KEY,
    sku VARCHAR(64) NOT NULL UNIQUE,
    category_id BIGINT NOT NULL REFERENCES shop.categories (id) ON DELETE RESTRICT,
    name VARCHAR(255) NOT NULL,
    description TEXT,
    unit_price NUMERIC(12, 2) NOT NULL,
    stock_quantity INTEGER NOT NULL DEFAULT 0,
    weight_grams INTEGER,
    is_active BOOLEAN NOT NULL DEFAULT TRUE,
    created_at TIMESTAMPTZ NOT NULL DEFAULT now(),
    updated_at TIMESTAMPTZ NOT NULL DEFAULT now(),
    CONSTRAINT products_unit_price_chk CHECK (unit_price >= 0),
    CONSTRAINT products_stock_chk CHECK (stock_quantity >= 0),
    CONSTRAINT products_weight_chk CHECK (weight_grams IS NULL OR weight_grams > 0),
    CONSTRAINT products_sku_format_chk CHECK (sku = upper(sku) AND length(sku) >= 3)
);
CREATE TABLE shop.orders (
    id BIGSERIAL PRIMARY KEY,
    order_number VARCHAR(40) NOT NULL UNIQUE,
    customer_id BIGINT NOT NULL REFERENCES shop.customers (id) ON DELETE RESTRICT,
    shipping_address_id BIGINT NOT NULL REFERENCES shop.addresses (id) ON DELETE RESTRICT,
    status VARCHAR(20) NOT NULL DEFAULT 'pending',
    currency CHAR(3) NOT NULL DEFAULT 'EUR',
    total_amount NUMERIC(12, 2) NOT NULL DEFAULT 0,
    placed_at TIMESTAMPTZ NOT NULL DEFAULT now(),
    shipped_at TIMESTAMPTZ,
    CONSTRAINT orders_status_chk CHECK (status IN ('pending', 'paid', 'shipped', 'delivered', 'completed', 'cancelled')),
    CONSTRAINT orders_total_chk CHECK (total_amount >= 0),
    CONSTRAINT orders_currency_upper_chk CHECK (currency = upper(currency)),
    CONSTRAINT orders_shipping_order_chk CHECK (shipped_at IS NULL OR shipped_at >= placed_at)
);
CREATE TABLE shop.order_items (
    id BIGSERIAL PRIMARY KEY,
    order_id BIGINT NOT NULL REFERENCES shop.orders (id) ON DELETE CASCADE,
    product_id BIGINT NOT NULL REFERENCES shop.products (id) ON DELETE RESTRICT,
    quantity INTEGER NOT NULL,
    unit_price NUMERIC(12, 2) NOT NULL,
    line_total NUMERIC(14, 2) NOT NULL,
    CONSTRAINT order_items_quantity_chk CHECK (quantity > 0),
    CONSTRAINT order_items_unit_price_chk CHECK (unit_price >= 0),
    CONSTRAINT order_items_line_total_chk CHECK (line_total = quantity * unit_price),
    CONSTRAINT order_items_order_product_uq UNIQUE (order_id, product_id)
);
CREATE TABLE shop.reviews (
    id BIGSERIAL PRIMARY KEY,
    product_id BIGINT NOT NULL REFERENCES shop.products (id) ON DELETE CASCADE,
    customer_id BIGINT NOT NULL REFERENCES shop.customers (id) ON DELETE CASCADE,
    rating SMALLINT NOT NULL,
    title VARCHAR(200),
    body TEXT,
    is_verified BOOLEAN NOT NULL DEFAULT FALSE,
    created_at TIMESTAMPTZ NOT NULL DEFAULT now(),
    CONSTRAINT reviews_rating_chk CHECK (rating BETWEEN 1 AND 5),
    CONSTRAINT reviews_product_customer_uq UNIQUE (product_id, customer_id)
);
CREATE INDEX idx_addresses_customer ON shop.addresses (customer_id);
CREATE INDEX idx_products_category_active ON shop.products (category_id) WHERE is_active;
CREATE INDEX idx_orders_customer_placed ON shop.orders (customer_id, placed_at DESC);
CREATE INDEX idx_orders_status_placed ON shop.orders (status, placed_at DESC) WHERE status <> 'completed';
CREATE INDEX idx_order_items_product ON shop.order_items (product_id);
CREATE INDEX idx_reviews_product_rating ON shop.reviews (product_id, rating);
CREATE VIEW shop.v_order_summary AS
SELECT
    o.id AS order_id,
    o.order_number,
    c.email AS customer_email,
    COALESCE(NULLIF(btrim(c.full_name), ''), 'anonymous') AS customer_name,
    o.status,
    o.currency,
    o.placed_at,
    o.shipped_at,
    COUNT(oi.id) AS item_count,
    COALESCE(SUM(oi.quantity), 0) AS total_units,
    COALESCE(SUM(oi.line_total), 0.00) AS computed_total,
    CASE
        WHEN o.status IN ('delivered', 'completed') THEN 'closed'
        WHEN o.status = 'cancelled' THEN 'void'
        WHEN o.status = 'shipped' THEN 'in_transit'
        ELSE 'open'
    END AS lifecycle_bucket,
    ROUND(EXTRACT(EPOCH FROM (COALESCE(o.shipped_at, now()) - o.placed_at)) / 3600.0, 2) AS hours_to_ship
FROM shop.orders o
JOIN shop.customers c ON c.id = o.customer_id
LEFT JOIN shop.order_items oi ON oi.order_id = o.id
GROUP BY o.id, o.order_number, c.email, c.full_name, o.status, o.currency, o.placed_at, o.shipped_at;
GRANT USAGE ON SCHEMA shop TO shop_reader, shop_writer;
GRANT SELECT ON ALL TABLES IN SCHEMA shop TO shop_reader;
GRANT SELECT ON shop.v_order_summary TO shop_reader;
GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA shop TO shop_writer;
REVOKE DELETE ON shop.orders FROM shop_writer;
REVOKE DELETE ON shop.customers FROM shop_writer;
GRANT USAGE, SELECT, UPDATE ON ALL SEQUENCES IN SCHEMA shop TO shop_writer;
GRANT SELECT ON shop.v_order_summary TO shop_writer;