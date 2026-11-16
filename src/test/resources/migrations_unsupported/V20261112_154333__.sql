DROP VIEW IF EXISTS v_order_summary;
DROP VIEW IF EXISTS v_customer_overview;
DROP TABLE IF EXISTS payments;
DROP TABLE IF EXISTS order_items;
DROP TABLE IF EXISTS orders;
DROP TABLE IF EXISTS addresses;
DROP TABLE IF EXISTS products;
DROP TABLE IF EXISTS customers;
DROP TABLE IF EXISTS categories;
DROP TABLE IF EXISTS audit_log;
DROP ROLE IF EXISTS app_writer;
DROP ROLE IF EXISTS report_reader;
CREATE ROLE app_writer LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE report_reader LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE categories (
    category_id BIGSERIAL PRIMARY KEY,
    parent_id BIGINT REFERENCES categories (category_id) ON DELETE CASCADE,
    slug VARCHAR(120) NOT NULL UNIQUE,
    display_name VARCHAR(200) NOT NULL,
    description TEXT,
    sort_order INTEGER NOT NULL DEFAULT 0,
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT chk_categories_slug_format CHECK (slug ~ '^[a-z0-9-]+$'),
    CONSTRAINT chk_categories_not_self_parent CHECK (parent_id IS NULL OR parent_id <> category_id)
);
CREATE TABLE customers (
    customer_id BIGSERIAL PRIMARY KEY,
    public_id UUID NOT NULL DEFAULT gen_random_uuid() UNIQUE,
    email VARCHAR(320) NOT NULL UNIQUE,
    full_name VARCHAR(200) NOT NULL,
    phone VARCHAR(32),
    loyalty_tier VARCHAR(16) NOT NULL DEFAULT 'bronze',
    is_active BOOLEAN NOT NULL DEFAULT TRUE,
    metadata JSONB NOT NULL DEFAULT '{}'::jsonb,
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT chk_customers_tier CHECK (loyalty_tier IN ('bronze', 'silver', 'gold', 'platinum')),
    CONSTRAINT chk_customers_email_format CHECK (position('@' IN email) > 1)
);
CREATE TABLE addresses (
    address_id BIGSERIAL PRIMARY KEY,
    customer_id BIGINT NOT NULL REFERENCES customers (customer_id) ON DELETE CASCADE,
    address_kind VARCHAR(16) NOT NULL DEFAULT 'shipping',
    street_line_1 VARCHAR(255) NOT NULL,
    street_line_2 VARCHAR(255),
    city VARCHAR(120) NOT NULL,
    postal_code VARCHAR(20) NOT NULL,
    country_code CHAR(2) NOT NULL,
    is_default BOOLEAN NOT NULL DEFAULT FALSE,
    CONSTRAINT chk_addresses_kind CHECK (address_kind IN ('shipping', 'billing')),
    CONSTRAINT chk_addresses_country CHECK (country_code ~ '^[A-Z]{2}$')
);
CREATE TABLE products (
    product_id BIGSERIAL PRIMARY KEY,
    category_id BIGINT NOT NULL REFERENCES categories (category_id) ON DELETE RESTRICT,
    sku VARCHAR(64) NOT NULL UNIQUE,
    product_name VARCHAR(250) NOT NULL,
    unit_price NUMERIC(12, 2) NOT NULL,
    stock_quantity INTEGER NOT NULL DEFAULT 0,
    weight_grams INTEGER,
    attributes JSONB NOT NULL DEFAULT '{}'::jsonb,
    is_published BOOLEAN NOT NULL DEFAULT FALSE,
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT chk_products_price CHECK (unit_price >= 0),
    CONSTRAINT chk_products_stock CHECK (stock_quantity >= 0),
    CONSTRAINT chk_products_weight CHECK (weight_grams IS NULL OR weight_grams > 0)
);
CREATE TABLE orders (
    order_id BIGSERIAL PRIMARY KEY,
    order_reference UUID NOT NULL DEFAULT gen_random_uuid() UNIQUE,
    customer_id BIGINT NOT NULL REFERENCES customers (customer_id) ON DELETE RESTRICT,
    shipping_address_id BIGINT REFERENCES addresses (address_id) ON DELETE RESTRICT,
    order_status VARCHAR(20) NOT NULL DEFAULT 'pending',
    currency_code CHAR(3) NOT NULL DEFAULT 'EUR',
    subtotal_amount NUMERIC(14, 2) NOT NULL DEFAULT 0,
    tax_amount NUMERIC(14, 2) NOT NULL DEFAULT 0,
    total_amount NUMERIC(14, 2) NOT NULL DEFAULT 0,
    placed_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    shipped_at TIMESTAMPTZ,
    CONSTRAINT chk_orders_status CHECK (order_status IN ('pending', 'paid', 'shipped', 'delivered', 'cancelled', 'refunded')),
    CONSTRAINT chk_orders_amounts CHECK (total_amount = subtotal_amount + tax_amount AND total_amount >= 0),
    CONSTRAINT chk_orders_shipping_time CHECK (shipped_at IS NULL OR shipped_at >= placed_at)
);
CREATE TABLE order_items (
    order_item_id BIGSERIAL PRIMARY KEY,
    order_id BIGINT NOT NULL REFERENCES orders (order_id) ON DELETE CASCADE,
    product_id BIGINT NOT NULL REFERENCES products (product_id) ON DELETE RESTRICT,
    quantity INTEGER NOT NULL,
    unit_price NUMERIC(12, 2) NOT NULL,
    line_total NUMERIC(14, 2) NOT NULL,
    CONSTRAINT uq_order_items_order_product UNIQUE (order_id, product_id),
    CONSTRAINT chk_order_items_quantity CHECK (quantity > 0),
    CONSTRAINT chk_order_items_line_total CHECK (line_total = quantity * unit_price)
);
CREATE TABLE payments (
    payment_id BIGSERIAL PRIMARY KEY,
    order_id BIGINT NOT NULL REFERENCES orders (order_id) ON DELETE CASCADE,
    provider VARCHAR(32) NOT NULL,
    provider_reference VARCHAR(128) NOT NULL UNIQUE,
    amount NUMERIC(14, 2) NOT NULL,
    payment_state VARCHAR(16) NOT NULL DEFAULT 'initiated',
    captured_at TIMESTAMPTZ,
    CONSTRAINT chk_payments_state CHECK (payment_state IN ('initiated', 'authorized', 'captured', 'failed', 'refunded')),
    CONSTRAINT chk_payments_amount CHECK (amount > 0)
);
CREATE TABLE audit_log (
    audit_id BIGSERIAL PRIMARY KEY,
    table_name VARCHAR(63) NOT NULL,
    record_key TEXT NOT NULL,
    action_type VARCHAR(10) NOT NULL,
    changed_by VARCHAR(63) NOT NULL DEFAULT CURRENT_USER,
    change_payload JSONB,
    changed_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT chk_audit_action CHECK (action_type IN ('INSERT', 'UPDATE', 'DELETE'))
);
CREATE INDEX idx_customers_tier_active ON customers (loyalty_tier, is_active);
CREATE INDEX idx_addresses_customer_kind ON addresses (customer_id, address_kind);
CREATE INDEX idx_products_category_published ON products (category_id) WHERE is_published;
CREATE INDEX idx_products_attributes_gin ON products USING GIN (attributes);
CREATE INDEX idx_orders_customer_placed ON orders (customer_id, placed_at DESC);
CREATE INDEX idx_orders_status ON orders (order_status);
CREATE INDEX idx_payments_order ON payments (order_id);
CREATE INDEX idx_audit_table_time ON audit_log (table_name, changed_at DESC);
INSERT INTO categories (slug, display_name, description, sort_order) VALUES
    ('electronics', 'Electronics', 'Consumer electronics and accessories', 1),
    ('books', 'Books', 'Printed and digital books', 2),
    ('home-garden', 'Home and Garden', 'Furniture, tools and garden supplies', 3);
INSERT INTO categories (parent_id, slug, display_name, description, sort_order)
SELECT c.category_id, 'audio', 'Audio', 'Headphones, speakers and amplifiers', 1
FROM categories c
WHERE c.slug = 'electronics';
INSERT INTO customers (email, full_name, phone, loyalty_tier, metadata) VALUES
    ('anna.schmidt@example.com', 'Anna Schmidt', '+49 30 1234567', 'gold', '{"newsletter": true, "locale": "de-DE"}'::jsonb),
    ('lucas.martin@example.com', 'Lucas Martin', '+33 1 445566', 'silver', '{"newsletter": false, "locale": "fr-FR"}'::jsonb);
INSERT INTO addresses (customer_id, address_kind, street_line_1, city, postal_code, country_code, is_default)
SELECT c.customer_id, 'shipping', 'Unter den Linden 1', 'Berlin', '10117', 'DE', TRUE
FROM customers c
WHERE c.email = 'anna.schmidt@example.com';
INSERT INTO products (category_id, sku, product_name, unit_price, stock_quantity, weight_grams, attributes, is_published)
SELECT c.category_id, 'SKU-AUD-0001', 'Wireless Over-Ear Headphones', 129.90, 45, 310,
       '{"color": "black", "bluetooth": "5.3", "battery_hours": 30}'::jsonb, TRUE
FROM categories c
WHERE c.slug = 'audio';
CREATE VIEW v_order_summary AS
SELECT
    o.order_id,
    o.order_reference,
    c.email AS customer_email,
    c.full_name AS customer_name,
    o.order_status,
    o.currency_code,
    o.total_amount,
    o.placed_at,
    (SELECT COUNT(*) FROM order_items oi WHERE oi.order_id = o.order_id) AS item_count,
    (SELECT COALESCE(SUM(p.amount), 0) FROM payments p WHERE p.order_id = o.order_id AND p.payment_state = 'captured') AS captured_amount
FROM orders o
JOIN customers c ON c.customer_id = o.customer_id;
CREATE VIEW v_customer_overview AS
SELECT
    c.customer_id,
    c.public_id,
    c.email,
    c.full_name,
    c.loyalty_tier,
    c.is_active,
    (SELECT COUNT(*) FROM addresses a WHERE a.customer_id = c.customer_id) AS address_count,
    (SELECT COUNT(*) FROM orders o WHERE o.customer_id = c.customer_id) AS order_count,
    (SELECT COALESCE(SUM(o.total_amount), 0) FROM orders o WHERE o.customer_id = c.customer_id AND o.order_status NOT IN ('cancelled', 'refunded')) AS lifetime_value,
    c.created_at
FROM customers c;
GRANT USAGE, SELECT, UPDATE ON ALL SEQUENCES IN SCHEMA public TO app_writer;
GRANT SELECT, INSERT, UPDATE, DELETE ON categories, customers, addresses, products, orders, order_items, payments TO app_writer;
GRANT SELECT, INSERT ON audit_log TO app_writer;
GRANT SELECT ON categories, customers, addresses, products, orders, order_items, payments, audit_log TO report_reader;
GRANT SELECT ON v_order_summary, v_customer_overview TO report_reader;
GRANT SELECT ON v_order_summary, v_customer_overview TO app_writer;