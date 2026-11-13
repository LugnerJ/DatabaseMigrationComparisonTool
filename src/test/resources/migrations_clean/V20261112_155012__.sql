DROP VIEW IF EXISTS order_summary;
DROP TABLE IF EXISTS reviews, payments, order_items, orders, product_categories, products, categories, addresses, customers, audit_log;
DROP ROLE IF EXISTS app_reader;
DROP ROLE IF EXISTS app_writer;
DROP ROLE IF EXISTS app_admin;
CREATE ROLE app_admin LOGIN PASSWORD 'iAmAHighlySecure!Password!1' NOINHERIT CONNECTION LIMIT 10;
CREATE ROLE app_writer LOGIN PASSWORD 'iAmAHighlySecure!Password!1' NOINHERIT CONNECTION LIMIT 25;
CREATE ROLE app_reader LOGIN PASSWORD 'iAmAHighlySecure!Password!1' NOINHERIT CONNECTION LIMIT 50;
CREATE TABLE audit_log (
    id bigserial PRIMARY KEY,
    table_name varchar(128) NOT NULL,
    operation varchar(16) NOT NULL CHECK (operation IN ('INSERT', 'UPDATE', 'DELETE')),
    row_data jsonb NOT NULL DEFAULT '{}'::jsonb,
    performed_by varchar(128) NOT NULL DEFAULT current_user,
    performed_at timestamptz NOT NULL DEFAULT now()
);
CREATE TABLE customers (
    id bigserial PRIMARY KEY,
    email varchar(320) NOT NULL UNIQUE CHECK (position('@' IN email) > 1),
    full_name varchar(200) NOT NULL,
    phone varchar(32),
    status varchar(16) NOT NULL DEFAULT 'active' CHECK (status IN ('active', 'suspended', 'closed')),
    marketing_opt_in boolean NOT NULL DEFAULT false,
    created_at timestamptz NOT NULL DEFAULT now(),
    updated_at timestamptz NOT NULL DEFAULT now()
);
CREATE TABLE addresses (
    id bigserial PRIMARY KEY,
    customer_id bigint NOT NULL REFERENCES customers (id) ON DELETE CASCADE,
    label varchar(60) NOT NULL DEFAULT 'home',
    line1 varchar(200) NOT NULL,
    line2 varchar(200),
    city varchar(120) NOT NULL,
    postal_code varchar(20) NOT NULL,
    country_code char(2) NOT NULL CHECK (country_code = upper(country_code)),
    is_default boolean NOT NULL DEFAULT false,
    created_at timestamptz NOT NULL DEFAULT now()
);
CREATE TABLE categories (
    id bigserial PRIMARY KEY,
    parent_id bigint REFERENCES categories (id) ON DELETE CASCADE,
    name varchar(120) NOT NULL,
    slug varchar(140) NOT NULL UNIQUE CHECK (slug = lower(slug)),
    description text,
    created_at timestamptz NOT NULL DEFAULT now(),
    CONSTRAINT categories_name_per_parent UNIQUE (parent_id, name)
);
CREATE TABLE products (
    id bigserial PRIMARY KEY,
    sku varchar(64) NOT NULL UNIQUE,
    name varchar(200) NOT NULL,
    description text,
    unit_price numeric(12, 2) NOT NULL CHECK (unit_price >= 0),
    currency_code char(3) NOT NULL DEFAULT 'EUR',
    stock_quantity integer NOT NULL DEFAULT 0 CHECK (stock_quantity >= 0),
    attributes jsonb NOT NULL DEFAULT '{}'::jsonb,
    is_active boolean NOT NULL DEFAULT true,
    created_at timestamptz NOT NULL DEFAULT now(),
    updated_at timestamptz NOT NULL DEFAULT now()
);
CREATE TABLE product_categories (
    product_id bigint NOT NULL REFERENCES products (id) ON DELETE CASCADE,
    category_id bigint NOT NULL REFERENCES categories (id) ON DELETE CASCADE,
    is_primary boolean NOT NULL DEFAULT false,
    assigned_at timestamptz NOT NULL DEFAULT now(),
    PRIMARY KEY (product_id, category_id)
);
CREATE TABLE orders (
    id bigserial PRIMARY KEY,
    order_number varchar(32) NOT NULL UNIQUE,
    customer_id bigint NOT NULL REFERENCES customers (id) ON DELETE RESTRICT,
    shipping_address_id bigint REFERENCES addresses (id) ON DELETE RESTRICT,
    status varchar(20) NOT NULL DEFAULT 'pending' CHECK (status IN ('pending', 'paid', 'shipped', 'delivered', 'cancelled', 'refunded')),
    total_amount numeric(14, 2) NOT NULL DEFAULT 0 CHECK (total_amount >= 0),
    currency_code char(3) NOT NULL DEFAULT 'EUR',
    notes text,
    placed_at timestamptz NOT NULL DEFAULT now(),
    shipped_at timestamptz,
    CONSTRAINT orders_shipped_after_placed CHECK (shipped_at IS NULL OR shipped_at >= placed_at)
);
CREATE TABLE order_items (
    id bigserial PRIMARY KEY,
    order_id bigint NOT NULL REFERENCES orders (id) ON DELETE CASCADE,
    product_id bigint NOT NULL REFERENCES products (id) ON DELETE RESTRICT,
    quantity integer NOT NULL CHECK (quantity > 0),
    unit_price numeric(12, 2) NOT NULL CHECK (unit_price >= 0),
    line_total numeric(14, 2) NOT NULL CHECK (line_total >= 0),
    CONSTRAINT order_items_unique_product UNIQUE (order_id, product_id)
);
CREATE TABLE payments (
    id bigserial PRIMARY KEY,
    order_id bigint NOT NULL REFERENCES orders (id) ON DELETE CASCADE,
    provider varchar(40) NOT NULL,
    provider_reference varchar(120) UNIQUE,
    amount numeric(14, 2) NOT NULL CHECK (amount > 0),
    status varchar(20) NOT NULL DEFAULT 'initiated' CHECK (status IN ('initiated', 'authorized', 'captured', 'failed', 'refunded')),
    metadata jsonb NOT NULL DEFAULT '{}'::jsonb,
    created_at timestamptz NOT NULL DEFAULT now(),
    captured_at timestamptz
);
CREATE TABLE reviews (
    id bigserial PRIMARY KEY,
    product_id bigint NOT NULL REFERENCES products (id) ON DELETE CASCADE,
    customer_id bigint NOT NULL REFERENCES customers (id) ON DELETE CASCADE,
    rating smallint NOT NULL CHECK (rating BETWEEN 1 AND 5),
    body text,
    created_at timestamptz NOT NULL DEFAULT now(),
    CONSTRAINT reviews_one_per_customer UNIQUE (product_id, customer_id)
);
CREATE INDEX idx_addresses_customer_id ON addresses (customer_id);
CREATE INDEX idx_categories_parent_id ON categories (parent_id);
CREATE INDEX idx_product_categories_category_id ON product_categories (category_id);
CREATE INDEX idx_orders_customer_id ON orders (customer_id);
CREATE INDEX idx_orders_status_placed ON orders (status, placed_at);
CREATE INDEX idx_order_items_product_id ON order_items (product_id);
CREATE INDEX idx_payments_order_id ON payments (order_id);
CREATE INDEX idx_products_attributes ON products USING GIN (attributes);
CREATE INDEX idx_reviews_customer_id ON reviews (customer_id);
CREATE INDEX idx_audit_log_table_time ON audit_log (table_name, performed_at);
CREATE VIEW order_summary AS
SELECT
    o.id AS order_id,
    o.order_number,
    c.email AS customer_email,
    o.status,
    o.total_amount,
    o.currency_code,
    o.placed_at,
    COUNT(oi.id) AS item_count,
    COALESCE(SUM(oi.quantity), 0) AS units_total
FROM orders o
JOIN customers c ON c.id = o.customer_id
LEFT JOIN order_items oi ON oi.order_id = o.id
GROUP BY o.id, o.order_number, c.email, o.status, o.total_amount, o.currency_code, o.placed_at;
REVOKE CREATE ON SCHEMA public FROM PUBLIC;
REVOKE ALL ON ALL TABLES IN SCHEMA public FROM PUBLIC;
REVOKE ALL ON ALL SEQUENCES IN SCHEMA public FROM PUBLIC;
GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA public TO app_admin;
GRANT ALL PRIVILEGES ON ALL SEQUENCES IN SCHEMA public TO app_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON customers, addresses, categories, products, product_categories, orders, order_items, payments, reviews TO app_writer;
GRANT SELECT, INSERT ON audit_log TO app_writer;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO app_writer;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO app_reader;
GRANT SELECT ON order_summary TO app_reader;
REVOKE INSERT, UPDATE, DELETE, TRUNCATE ON audit_log FROM app_reader;
REVOKE UPDATE, DELETE, TRUNCATE ON audit_log FROM app_writer;
REVOKE TRUNCATE ON ALL TABLES IN SCHEMA public FROM app_writer;
REVOKE TRUNCATE ON ALL TABLES IN SCHEMA public FROM app_reader;