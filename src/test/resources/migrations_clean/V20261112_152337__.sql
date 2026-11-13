DROP VIEW IF EXISTS v_order_summary;
DROP TABLE IF EXISTS order_items;
DROP TABLE IF EXISTS reviews;
DROP TABLE IF EXISTS orders;
DROP TABLE IF EXISTS addresses;
DROP TABLE IF EXISTS products;
DROP TABLE IF EXISTS categories;
DROP TABLE IF EXISTS customers;
DROP TABLE IF EXISTS audit_log;
DROP ROLE IF EXISTS shop_reader;
DROP ROLE IF EXISTS shop_writer;
DROP ROLE IF EXISTS shop_read_group;
DROP ROLE IF EXISTS shop_write_group;
CREATE ROLE shop_read_group NOLOGIN;
CREATE ROLE shop_write_group NOLOGIN;
CREATE ROLE shop_reader LOGIN PASSWORD 'iAmAHighlySecure!Password!1' IN ROLE shop_read_group;
CREATE ROLE shop_writer LOGIN PASSWORD 'iAmAHighlySecure!Password!1' IN ROLE shop_write_group;
CREATE TABLE customers (
    id BIGSERIAL PRIMARY KEY,
    email VARCHAR(320) NOT NULL UNIQUE,
    full_name VARCHAR(200) NOT NULL,
    phone VARCHAR(32),
    is_active BOOLEAN NOT NULL DEFAULT TRUE,
    loyalty_points INTEGER NOT NULL DEFAULT 0 CHECK (loyalty_points >= 0),
    metadata JSONB NOT NULL DEFAULT '{}'::jsonb,
    created_at TIMESTAMPTZ NOT NULL DEFAULT now(),
    updated_at TIMESTAMPTZ NOT NULL DEFAULT now()
);
CREATE TABLE addresses (
    id BIGSERIAL PRIMARY KEY,
    customer_id BIGINT NOT NULL REFERENCES customers (id) ON DELETE CASCADE,
    label VARCHAR(50) NOT NULL DEFAULT 'home',
    street VARCHAR(255) NOT NULL,
    city VARCHAR(120) NOT NULL,
    postal_code VARCHAR(20) NOT NULL,
    country_code CHAR(2) NOT NULL CHECK (country_code ~ '^[A-Z]{2}$'),
    is_default BOOLEAN NOT NULL DEFAULT FALSE,
    created_at TIMESTAMPTZ NOT NULL DEFAULT now()
);
CREATE TABLE categories (
    id BIGSERIAL PRIMARY KEY,
    parent_id BIGINT REFERENCES categories (id),
    name VARCHAR(150) NOT NULL UNIQUE,
    slug VARCHAR(160) NOT NULL UNIQUE CHECK (slug ~ '^[a-z0-9-]+$'),
    description TEXT,
    sort_order INTEGER NOT NULL DEFAULT 0,
    created_at TIMESTAMPTZ NOT NULL DEFAULT now()
);
CREATE TABLE products (
    id BIGSERIAL PRIMARY KEY,
    category_id BIGINT NOT NULL REFERENCES categories (id),
    sku VARCHAR(64) NOT NULL UNIQUE,
    name VARCHAR(255) NOT NULL,
    description TEXT,
    price_cents INTEGER NOT NULL CHECK (price_cents >= 0),
    currency_code CHAR(3) NOT NULL DEFAULT 'EUR',
    stock_quantity INTEGER NOT NULL DEFAULT 0 CHECK (stock_quantity >= 0),
    is_published BOOLEAN NOT NULL DEFAULT FALSE,
    tags TEXT[] NOT NULL DEFAULT '{}',
    created_at TIMESTAMPTZ NOT NULL DEFAULT now(),
    updated_at TIMESTAMPTZ NOT NULL DEFAULT now()
);
CREATE TABLE orders (
    id BIGSERIAL PRIMARY KEY,
    customer_id BIGINT NOT NULL REFERENCES customers (id),
    shipping_address_id BIGINT REFERENCES addresses (id),
    status VARCHAR(20) NOT NULL DEFAULT 'pending' CHECK (status IN ('pending', 'paid', 'shipped', 'delivered', 'cancelled')),
    total_cents INTEGER NOT NULL DEFAULT 0 CHECK (total_cents >= 0),
    currency_code CHAR(3) NOT NULL DEFAULT 'EUR',
    placed_at TIMESTAMPTZ NOT NULL DEFAULT now(),
    shipped_at TIMESTAMPTZ
);
CREATE TABLE order_items (
    id BIGSERIAL PRIMARY KEY,
    order_id BIGINT NOT NULL REFERENCES orders (id) ON DELETE CASCADE,
    product_id BIGINT NOT NULL REFERENCES products (id),
    quantity INTEGER NOT NULL CHECK (quantity > 0),
    unit_price_cents INTEGER NOT NULL CHECK (unit_price_cents >= 0),
    CONSTRAINT uq_order_items_order_product UNIQUE (order_id, product_id)
);
CREATE TABLE reviews (
    id BIGSERIAL PRIMARY KEY,
    product_id BIGINT NOT NULL REFERENCES products (id) ON DELETE CASCADE,
    customer_id BIGINT NOT NULL REFERENCES customers (id) ON DELETE CASCADE,
    rating SMALLINT NOT NULL CHECK (rating BETWEEN 1 AND 5),
    title VARCHAR(150),
    body TEXT,
    is_verified BOOLEAN NOT NULL DEFAULT FALSE,
    created_at TIMESTAMPTZ NOT NULL DEFAULT now(),
    CONSTRAINT uq_reviews_product_customer UNIQUE (product_id, customer_id)
);
CREATE TABLE audit_log (
    id BIGSERIAL PRIMARY KEY,
    table_name VARCHAR(63) NOT NULL,
    operation VARCHAR(10) NOT NULL CHECK (operation IN ('INSERT', 'UPDATE', 'DELETE')),
    record_id BIGINT NOT NULL,
    payload JSONB NOT NULL DEFAULT '{}'::jsonb,
    performed_by VARCHAR(63) NOT NULL DEFAULT current_user,
    performed_at TIMESTAMPTZ NOT NULL DEFAULT now()
);
ALTER TABLE customers ALTER COLUMN created_at SET DEFAULT clock_timestamp();
ALTER TABLE products ALTER COLUMN updated_at SET DEFAULT clock_timestamp();
ALTER TABLE orders ALTER COLUMN placed_at SET DEFAULT clock_timestamp();
ALTER TABLE reviews ALTER COLUMN is_verified SET DEFAULT FALSE;
CREATE INDEX idx_addresses_customer ON addresses (customer_id);
CREATE INDEX idx_categories_parent ON categories (parent_id);
CREATE INDEX idx_products_category ON products (category_id);
CREATE INDEX idx_products_published ON products (is_published) WHERE is_published = TRUE;
CREATE INDEX idx_products_tags ON products USING GIN (tags);
CREATE INDEX idx_orders_customer ON orders (customer_id);
CREATE INDEX idx_orders_status_placed ON orders (status, placed_at DESC);
CREATE INDEX idx_order_items_product ON order_items (product_id);
CREATE INDEX idx_reviews_product_rating ON reviews (product_id, rating);
CREATE INDEX idx_audit_log_table_record ON audit_log (table_name, record_id);
CREATE VIEW v_order_summary AS
SELECT
    o.id AS order_id,
    c.email AS customer_email,
    o.status AS order_status,
    COUNT(oi.id) AS item_count,
    COALESCE(SUM(oi.quantity * oi.unit_price_cents), 0) AS computed_total_cents,
    o.placed_at
FROM orders o
JOIN customers c ON c.id = o.customer_id
LEFT JOIN order_items oi ON oi.order_id = o.id
GROUP BY o.id, c.email, o.status, o.placed_at;
REVOKE ALL ON audit_log FROM PUBLIC;
REVOKE ALL ON customers FROM PUBLIC;
GRANT SELECT ON customers, addresses, categories, products, orders, order_items, reviews, v_order_summary TO shop_read_group;
GRANT SELECT, INSERT, UPDATE, DELETE ON customers, addresses, categories, products, orders, order_items, reviews TO shop_write_group;
GRANT SELECT, INSERT ON audit_log TO shop_write_group;
GRANT USAGE, SELECT ON SEQUENCE customers_id_seq, addresses_id_seq, categories_id_seq, products_id_seq, orders_id_seq, order_items_id_seq, reviews_id_seq, audit_log_id_seq TO shop_write_group;
GRANT SELECT ON audit_log TO shop_read_group;
ALTER TABLE audit_log OWNER TO CURRENT_USER;
ALTER TABLE customers OWNER TO CURRENT_USER;
ALTER TABLE addresses OWNER TO CURRENT_USER;
ALTER TABLE categories OWNER TO CURRENT_USER;
ALTER TABLE products OWNER TO CURRENT_USER;
ALTER TABLE orders OWNER TO CURRENT_USER;
ALTER TABLE order_items OWNER TO CURRENT_USER;
ALTER TABLE reviews OWNER TO CURRENT_USER