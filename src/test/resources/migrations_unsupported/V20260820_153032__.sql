DROP VIEW IF EXISTS customer_order_summary;
DROP VIEW IF EXISTS account_activity_summary;
DROP TABLE IF EXISTS shipment_events;
DROP TABLE IF EXISTS order_items;
DROP TABLE IF EXISTS orders;
DROP TABLE IF EXISTS products;
DROP TABLE IF EXISTS customer_addresses;
DROP TABLE IF EXISTS customers;
DROP TABLE IF EXISTS audit_events;
DROP TABLE IF EXISTS application_settings;
DROP ROLE IF EXISTS app_reader;
DROP ROLE IF EXISTS app_writer;
DROP ROLE IF EXISTS app_owner;

CREATE ROLE app_owner NOLOGIN;
CREATE ROLE app_reader LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE app_writer LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE application_settings (
    setting_id BIGSERIAL PRIMARY KEY,
    setting_key VARCHAR(150) NOT NULL UNIQUE,
    setting_value TEXT NOT NULL,
    description TEXT,
    is_sensitive BOOLEAN NOT NULL DEFAULT FALSE,
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT application_settings_key_nonempty
        CHECK (length(btrim(setting_key)) > 0),
    CONSTRAINT application_settings_value_nonempty
        CHECK (length(btrim(setting_value)) > 0)
);

CREATE TABLE customers (
    customer_id BIGSERIAL PRIMARY KEY,
    external_reference VARCHAR(100) NOT NULL UNIQUE,
    first_name VARCHAR(120) NOT NULL,
    last_name VARCHAR(120) NOT NULL,
    email VARCHAR(320) NOT NULL UNIQUE,
    phone_number VARCHAR(40),
    status VARCHAR(30) NOT NULL DEFAULT 'active',
    credit_limit NUMERIC(14,2) NOT NULL DEFAULT 0.00,
    marketing_consent BOOLEAN NOT NULL DEFAULT FALSE,
    registered_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    last_login_at TIMESTAMPTZ,
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT customers_first_name_nonempty
        CHECK (length(btrim(first_name)) > 0),
    CONSTRAINT customers_last_name_nonempty
        CHECK (length(btrim(last_name)) > 0),
    CONSTRAINT customers_email_nonempty
        CHECK (length(btrim(email)) > 3),
    CONSTRAINT customers_status_valid
        CHECK (status IN ('active', 'inactive', 'suspended', 'prospect')),
    CONSTRAINT customers_credit_limit_nonnegative
        CHECK (credit_limit >= 0)
);

CREATE TABLE customer_addresses (
    address_id BIGSERIAL PRIMARY KEY,
    customer_id BIGINT NOT NULL,
    address_type VARCHAR(30) NOT NULL,
    address_line_1 VARCHAR(200) NOT NULL,
    address_line_2 VARCHAR(200),
    city VARCHAR(120) NOT NULL,
    region VARCHAR(120),
    postal_code VARCHAR(30) NOT NULL,
    country_code CHAR(2) NOT NULL,
    is_default BOOLEAN NOT NULL DEFAULT FALSE,
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT customer_addresses_customer_fk
        FOREIGN KEY (customer_id) REFERENCES customers(customer_id) ON DELETE CASCADE,
    CONSTRAINT customer_addresses_type_valid
        CHECK (address_type IN ('billing', 'shipping', 'other')),
    CONSTRAINT customer_addresses_country_valid
        CHECK (country_code ~ '^[A-Z]{2}$'),
    CONSTRAINT customer_addresses_line_nonempty
        CHECK (length(btrim(address_line_1)) > 0)
);

CREATE TABLE products (
    product_id BIGSERIAL PRIMARY KEY,
    sku VARCHAR(80) NOT NULL UNIQUE,
    product_name VARCHAR(200) NOT NULL,
    product_description TEXT,
    unit_price NUMERIC(14,2) NOT NULL,
    available_quantity INTEGER NOT NULL DEFAULT 0,
    reorder_threshold INTEGER NOT NULL DEFAULT 0,
    is_active BOOLEAN NOT NULL DEFAULT TRUE,
    category_name VARCHAR(120),
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT products_sku_nonempty
        CHECK (length(btrim(sku)) > 0),
    CONSTRAINT products_name_nonempty
        CHECK (length(btrim(product_name)) > 0),
    CONSTRAINT products_price_nonnegative
        CHECK (unit_price >= 0),
    CONSTRAINT products_quantity_nonnegative
        CHECK (available_quantity >= 0),
    CONSTRAINT products_reorder_nonnegative
        CHECK (reorder_threshold >= 0)
);

CREATE TABLE orders (
    order_id BIGSERIAL PRIMARY KEY,
    order_number VARCHAR(50) NOT NULL UNIQUE,
    customer_id BIGINT NOT NULL,
    billing_address_id BIGINT,
    shipping_address_id BIGINT,
    order_status VARCHAR(30) NOT NULL DEFAULT 'pending',
    payment_status VARCHAR(30) NOT NULL DEFAULT 'unpaid',
    currency_code CHAR(3) NOT NULL DEFAULT 'USD',
    subtotal NUMERIC(14,2) NOT NULL DEFAULT 0.00,
    tax_amount NUMERIC(14,2) NOT NULL DEFAULT 0.00,
    shipping_amount NUMERIC(14,2) NOT NULL DEFAULT 0.00,
    discount_amount NUMERIC(14,2) NOT NULL DEFAULT 0.00,
    total_amount NUMERIC(14,2) NOT NULL DEFAULT 0.00,
    placed_at TIMESTAMPTZ,
    fulfilled_at TIMESTAMPTZ,
    cancelled_at TIMESTAMPTZ,
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT orders_customer_fk
        FOREIGN KEY (customer_id) REFERENCES customers(customer_id),
    CONSTRAINT orders_billing_address_fk
        FOREIGN KEY (billing_address_id) REFERENCES customer_addresses(address_id),
    CONSTRAINT orders_shipping_address_fk
        FOREIGN KEY (shipping_address_id) REFERENCES customer_addresses(address_id),
    CONSTRAINT orders_status_valid
        CHECK (order_status IN ('pending', 'confirmed', 'processing', 'shipped', 'completed', 'cancelled')),
    CONSTRAINT orders_payment_status_valid
        CHECK (payment_status IN ('unpaid', 'authorized', 'paid', 'refunded', 'failed')),
    CONSTRAINT orders_currency_valid
        CHECK (currency_code ~ '^[A-Z]{3}$'),
    CONSTRAINT orders_subtotal_nonnegative
        CHECK (subtotal >= 0),
    CONSTRAINT orders_tax_nonnegative
        CHECK (tax_amount >= 0),
    CONSTRAINT orders_shipping_nonnegative
        CHECK (shipping_amount >= 0),
    CONSTRAINT orders_discount_nonnegative
        CHECK (discount_amount >= 0),
    CONSTRAINT orders_total_nonnegative
        CHECK (total_amount >= 0),
    CONSTRAINT orders_total_consistent
        CHECK (total_amount = subtotal + tax_amount + shipping_amount - discount_amount)
);

CREATE TABLE order_items (
    order_item_id BIGSERIAL PRIMARY KEY,
    order_id BIGINT NOT NULL,
    product_id BIGINT NOT NULL,
    quantity INTEGER NOT NULL,
    unit_price NUMERIC(14,2) NOT NULL,
    line_discount NUMERIC(14,2) NOT NULL DEFAULT 0.00,
    line_total NUMERIC(14,2) NOT NULL,
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT order_items_order_fk
        FOREIGN KEY (order_id) REFERENCES orders(order_id) ON DELETE CASCADE,
    CONSTRAINT order_items_product_fk
        FOREIGN KEY (product_id) REFERENCES products(product_id),
    CONSTRAINT order_items_quantity_positive
        CHECK (quantity > 0),
    CONSTRAINT order_items_unit_price_nonnegative
        CHECK (unit_price >= 0),
    CONSTRAINT order_items_discount_nonnegative
        CHECK (line_discount >= 0),
    CONSTRAINT order_items_total_nonnegative
        CHECK (line_total >= 0),
    CONSTRAINT order_items_total_consistent
        CHECK (line_total = (quantity * unit_price) - line_discount)
);

CREATE TABLE shipment_events (
    shipment_event_id BIGSERIAL PRIMARY KEY,
    order_id BIGINT NOT NULL,
    event_code VARCHAR(50) NOT NULL,
    event_description TEXT,
    event_location VARCHAR(200),
    occurred_at TIMESTAMPTZ NOT NULL,
    recorded_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT shipment_events_order_fk
        FOREIGN KEY (order_id) REFERENCES orders(order_id) ON DELETE CASCADE,
    CONSTRAINT shipment_events_code_nonempty
        CHECK (length(btrim(event_code)) > 0)
);

CREATE TABLE audit_events (
    audit_event_id BIGSERIAL PRIMARY KEY,
    entity_name VARCHAR(120) NOT NULL,
    entity_identifier VARCHAR(120) NOT NULL,
    action_name VARCHAR(50) NOT NULL,
    actor_name VARCHAR(150) NOT NULL,
    request_identifier VARCHAR(120),
    event_details TEXT,
    occurred_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT audit_events_entity_nonempty
        CHECK (length(btrim(entity_name)) > 0),
    CONSTRAINT audit_events_identifier_nonempty
        CHECK (length(btrim(entity_identifier)) > 0),
    CONSTRAINT audit_events_action_nonempty
        CHECK (length(btrim(action_name)) > 0)
);

CREATE INDEX customers_status_idx
    ON customers (status);

CREATE INDEX customers_registered_at_idx
    ON customers (registered_at DESC);

CREATE INDEX customer_addresses_customer_idx
    ON customer_addresses (customer_id);

CREATE UNIQUE INDEX customer_addresses_default_type_idx
    ON customer_addresses (customer_id, address_type)
    WHERE is_default = TRUE;

CREATE INDEX products_category_active_idx
    ON products (category_name, is_active);

CREATE INDEX products_available_quantity_idx
    ON products (available_quantity);

CREATE INDEX orders_customer_created_idx
    ON orders (customer_id, created_at DESC);

CREATE INDEX orders_status_created_idx
    ON orders (order_status, created_at DESC);

CREATE INDEX orders_payment_status_idx
    ON orders (payment_status);

CREATE INDEX order_items_order_idx
    ON order_items (order_id);

CREATE INDEX order_items_product_idx
    ON order_items (product_id);

CREATE INDEX shipment_events_order_occurred_idx
    ON shipment_events (order_id, occurred_at DESC);

CREATE INDEX audit_events_entity_occurred_idx
    ON audit_events (entity_name, entity_identifier, occurred_at DESC);

CREATE VIEW account_activity_summary AS
SELECT
    c.customer_id,
    c.external_reference,
    c.first_name,
    c.last_name,
    c.email,
    c.status,
    COUNT(DISTINCT o.order_id) AS order_count,
    COALESCE(SUM(o.total_amount), 0.00) AS lifetime_order_value,
    MAX(o.created_at) AS latest_order_at,
    COUNT(DISTINCT a.address_id) AS address_count
FROM customers AS c
LEFT JOIN orders AS o
    ON o.customer_id = c.customer_id
LEFT JOIN customer_addresses AS a
    ON a.customer_id = c.customer_id
GROUP BY
    c.customer_id,
    c.external_reference,
    c.first_name,
    c.last_name,
    c.email,
    c.status;

CREATE VIEW customer_order_summary AS
SELECT
    o.order_id,
    o.order_number,
    o.customer_id,
    c.email AS customer_email,
    o.order_status,
    o.payment_status,
    o.currency_code,
    o.subtotal,
    o.tax_amount,
    o.shipping_amount,
    o.discount_amount,
    o.total_amount,
    COUNT(oi.order_item_id) AS item_line_count,
    COALESCE(SUM(oi.quantity), 0) AS total_item_quantity,
    o.created_at,
    o.placed_at,
    o.fulfilled_at
FROM orders AS o
JOIN customers AS c
    ON c.customer_id = o.customer_id
LEFT JOIN order_items AS oi
    ON oi.order_id = o.order_id
GROUP BY
    o.order_id,
    o.order_number,
    o.customer_id,
    c.email,
    o.order_status,
    o.payment_status,
    o.currency_code,
    o.subtotal,
    o.tax_amount,
    o.shipping_amount,
    o.discount_amount,
    o.total_amount,
    o.created_at,
    o.placed_at,
    o.fulfilled_at;

GRANT USAGE ON SCHEMA public TO app_reader;
GRANT USAGE ON SCHEMA public TO app_writer;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO app_reader;
GRANT SELECT ON account_activity_summary TO app_reader;
GRANT SELECT ON customer_order_summary TO app_reader;
GRANT SELECT, INSERT, UPDATE ON customers TO app_writer;
GRANT SELECT, INSERT, UPDATE ON customer_addresses TO app_writer;
GRANT SELECT, INSERT, UPDATE ON products TO app_writer;
GRANT SELECT, INSERT, UPDATE ON orders TO app_writer;
GRANT SELECT, INSERT, UPDATE ON order_items TO app_writer;
GRANT SELECT, INSERT ON shipment_events TO app_writer;
GRANT SELECT, INSERT ON audit_events TO app_writer;
GRANT SELECT, INSERT, UPDATE, DELETE ON application_settings TO app_writer;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO app_writer;
GRANT SELECT, INSERT, UPDATE, DELETE ON application_settings TO app_owner;
GRANT SELECT, INSERT, UPDATE, DELETE ON customers TO app_owner;
GRANT SELECT, INSERT, UPDATE, DELETE ON customer_addresses TO app_owner;
GRANT SELECT, INSERT, UPDATE, DELETE ON products TO app_owner;
GRANT SELECT, INSERT, UPDATE, DELETE ON orders TO app_owner;
GRANT SELECT, INSERT, UPDATE, DELETE ON order_items TO app_owner;
GRANT SELECT, INSERT, UPDATE, DELETE ON shipment_events TO app_owner;
GRANT SELECT, INSERT, UPDATE, DELETE ON audit_events TO app_owner;
GRANT SELECT ON account_activity_summary TO app_owner;
GRANT SELECT ON customer_order_summary TO app_owner;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO app_owner;