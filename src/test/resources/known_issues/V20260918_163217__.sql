DROP VIEW IF EXISTS customer_order_summary;
DROP VIEW IF EXISTS active_product_catalog;
DROP TABLE IF EXISTS shipment_events;
DROP TABLE IF EXISTS shipments;
DROP TABLE IF EXISTS order_items;
DROP TABLE IF EXISTS orders;
DROP TABLE IF EXISTS product_categories;
DROP TABLE IF EXISTS products;
DROP TABLE IF EXISTS customers;
DROP TABLE IF EXISTS audit_events;
DROP ROLE IF EXISTS app_reporting;
DROP ROLE IF EXISTS app_writer;
DROP ROLE IF EXISTS app_reader;
DROP ROLE IF EXISTS app_owner;

CREATE ROLE app_owner
    LOGIN
    PASSWORD 'iAmAHighlySecure!Password!1'
    NOSUPERUSER
    NOCREATEDB
    NOCREATEROLE
    NOINHERIT
    NOREPLICATION;

CREATE ROLE app_writer
    LOGIN
    PASSWORD 'iAmAHighlySecure!Password!1'
    NOSUPERUSER
    NOCREATEDB
    NOCREATEROLE
    INHERIT
    NOREPLICATION;

CREATE ROLE app_reader
    LOGIN
    PASSWORD 'iAmAHighlySecure!Password!1'
    NOSUPERUSER
    NOCREATEDB
    NOCREATEROLE
    INHERIT
    NOREPLICATION;

CREATE ROLE app_reporting
    LOGIN
    PASSWORD 'iAmAHighlySecure!Password!1'
    NOSUPERUSER
    NOCREATEDB
    NOCREATEROLE
    INHERIT
    NOREPLICATION;

CREATE TABLE customers (
    customer_id BIGSERIAL PRIMARY KEY,
    external_reference VARCHAR(120) NOT NULL UNIQUE,
    email VARCHAR(320) NOT NULL UNIQUE,
    full_name VARCHAR(240) NOT NULL,
    phone_number VARCHAR(40),
    status VARCHAR(24) NOT NULL DEFAULT 'active',
    marketing_opt_in BOOLEAN NOT NULL DEFAULT FALSE,
    registered_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    last_activity_at TIMESTAMPTZ,
    profile_data JSON,
    CONSTRAINT customers_status_valid
        CHECK (status IN ('active', 'inactive', 'suspended', 'pending')),
    CONSTRAINT customers_email_nonempty
        CHECK (length(btrim(email)) > 3),
    CONSTRAINT customers_name_nonempty
        CHECK (length(btrim(full_name)) > 0)
);

CREATE TABLE product_categories (
    category_id BIGSERIAL PRIMARY KEY,
    parent_category_id BIGINT REFERENCES product_categories(category_id),
    category_code VARCHAR(80) NOT NULL UNIQUE,
    category_name VARCHAR(180) NOT NULL,
    description TEXT,
    sort_order INTEGER NOT NULL DEFAULT 0,
    is_visible BOOLEAN NOT NULL DEFAULT TRUE,
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT product_categories_sort_order_valid
        CHECK (sort_order >= 0),
    CONSTRAINT product_categories_name_nonempty
        CHECK (length(btrim(category_name)) > 0)
);

CREATE TABLE products (
    product_id BIGSERIAL PRIMARY KEY,
    category_id BIGINT NOT NULL REFERENCES product_categories(category_id),
    sku VARCHAR(100) NOT NULL UNIQUE,
    product_name VARCHAR(240) NOT NULL,
    product_description TEXT,
    unit_price NUMERIC(14,2) NOT NULL,
    currency_code CHAR(3) NOT NULL DEFAULT 'USD',
    inventory_quantity INTEGER NOT NULL DEFAULT 0,
    reorder_threshold INTEGER NOT NULL DEFAULT 0,
    is_active BOOLEAN NOT NULL DEFAULT TRUE,
    attributes JSON,
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT products_unit_price_valid
        CHECK (unit_price >= 0),
    CONSTRAINT products_inventory_valid
        CHECK (inventory_quantity >= 0),
    CONSTRAINT products_reorder_threshold_valid
        CHECK (reorder_threshold >= 0),
    CONSTRAINT products_currency_valid
        CHECK (currency_code ~ '^[A-Z]{3}$'),
    CONSTRAINT products_name_nonempty
        CHECK (length(btrim(product_name)) > 0)
);

CREATE TABLE orders (
    order_id BIGSERIAL PRIMARY KEY,
    customer_id BIGINT NOT NULL REFERENCES customers(customer_id),
    order_number VARCHAR(80) NOT NULL UNIQUE,
    order_status VARCHAR(32) NOT NULL DEFAULT 'pending',
    payment_status VARCHAR(32) NOT NULL DEFAULT 'unpaid',
    shipping_status VARCHAR(32) NOT NULL DEFAULT 'unfulfilled',
    subtotal_amount NUMERIC(14,2) NOT NULL DEFAULT 0,
    discount_amount NUMERIC(14,2) NOT NULL DEFAULT 0,
    tax_amount NUMERIC(14,2) NOT NULL DEFAULT 0,
    shipping_amount NUMERIC(14,2) NOT NULL DEFAULT 0,
    total_amount NUMERIC(14,2) NOT NULL DEFAULT 0,
    currency_code CHAR(3) NOT NULL DEFAULT 'USD',
    shipping_address JSON NOT NULL,
    billing_address JSON NOT NULL,
    placed_at TIMESTAMPTZ,
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT orders_status_valid
        CHECK (order_status IN ('pending', 'confirmed', 'processing', 'completed', 'cancelled')),
    CONSTRAINT orders_payment_status_valid
        CHECK (payment_status IN ('unpaid', 'authorized', 'paid', 'refunded', 'failed')),
    CONSTRAINT orders_shipping_status_valid
        CHECK (shipping_status IN ('unfulfilled', 'partial', 'fulfilled', 'returned')),
    CONSTRAINT orders_amounts_nonnegative
        CHECK (
            subtotal_amount >= 0
            AND discount_amount >= 0
            AND tax_amount >= 0
            AND shipping_amount >= 0
            AND total_amount >= 0
        ),
    CONSTRAINT orders_currency_valid
        CHECK (currency_code ~ '^[A-Z]{3}$')
);

CREATE TABLE order_items (
    order_item_id BIGSERIAL PRIMARY KEY,
    order_id BIGINT NOT NULL REFERENCES orders(order_id),
    product_id BIGINT NOT NULL REFERENCES products(product_id),
    sku_snapshot VARCHAR(100) NOT NULL,
    product_name_snapshot VARCHAR(240) NOT NULL,
    quantity INTEGER NOT NULL,
    unit_price NUMERIC(14,2) NOT NULL,
    discount_amount NUMERIC(14,2) NOT NULL DEFAULT 0,
    tax_amount NUMERIC(14,2) NOT NULL DEFAULT 0,
    line_total NUMERIC(14,2) NOT NULL,
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT order_items_quantity_valid
        CHECK (quantity > 0),
    CONSTRAINT order_items_unit_price_valid
        CHECK (unit_price >= 0),
    CONSTRAINT order_items_discount_valid
        CHECK (discount_amount >= 0),
    CONSTRAINT order_items_tax_valid
        CHECK (tax_amount >= 0),
    CONSTRAINT order_items_line_total_valid
        CHECK (line_total >= 0),
    CONSTRAINT order_items_order_product_unique
        UNIQUE (order_id, product_id)
);

CREATE TABLE shipments (
    shipment_id BIGSERIAL PRIMARY KEY,
    order_id BIGINT NOT NULL REFERENCES orders(order_id),
    tracking_number VARCHAR(180) UNIQUE,
    carrier_name VARCHAR(120),
    shipment_status VARCHAR(32) NOT NULL DEFAULT 'label_created',
    shipped_at TIMESTAMPTZ,
    delivered_at TIMESTAMPTZ,
    estimated_delivery_at TIMESTAMPTZ,
    destination_address JSON NOT NULL,
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT shipments_status_valid
        CHECK (shipment_status IN ('label_created', 'in_transit', 'delivered', 'delayed', 'returned')),
    CONSTRAINT shipments_delivery_sequence_valid
        CHECK (
            delivered_at IS NULL
            OR shipped_at IS NULL
            OR delivered_at >= shipped_at
        )
);

CREATE TABLE shipment_events (
    shipment_event_id BIGSERIAL PRIMARY KEY,
    shipment_id BIGINT NOT NULL REFERENCES shipments(shipment_id),
    event_code VARCHAR(64) NOT NULL,
    event_description TEXT NOT NULL,
    event_location VARCHAR(240),
    occurred_at TIMESTAMPTZ NOT NULL,
    event_payload JSON,
    recorded_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT shipment_events_code_nonempty
        CHECK (length(btrim(event_code)) > 0)
);

CREATE TABLE audit_events (
    audit_event_id BIGSERIAL PRIMARY KEY,
    actor_name VARCHAR(160) NOT NULL,
    action_name VARCHAR(120) NOT NULL,
    entity_type VARCHAR(100) NOT NULL,
    entity_identifier VARCHAR(160),
    request_identifier UUID,
    event_timestamp TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    source_ip_address INET,
    event_details JSON,
    CONSTRAINT audit_events_actor_nonempty
        CHECK (length(btrim(actor_name)) > 0),
    CONSTRAINT audit_events_action_nonempty
        CHECK (length(btrim(action_name)) > 0)
);

CREATE INDEX customers_status_activity_idx
    ON customers (status, last_activity_at DESC NULLS LAST);

CREATE INDEX product_categories_parent_visible_idx
    ON product_categories (parent_category_id, is_visible, sort_order);

CREATE INDEX products_category_active_price_idx
    ON products (category_id, is_active, unit_price);

CREATE INDEX products_name_search_idx
    ON products (lower(product_name));

CREATE INDEX orders_customer_created_idx
    ON orders (customer_id, created_at DESC);

CREATE INDEX orders_status_created_idx
    ON orders (order_status, created_at DESC);

CREATE INDEX order_items_product_idx
    ON order_items (product_id);

CREATE INDEX shipments_order_status_idx
    ON shipments (order_id, shipment_status);

CREATE INDEX shipment_events_shipment_occurred_idx
    ON shipment_events (shipment_id, occurred_at DESC);

CREATE INDEX audit_events_entity_timestamp_idx
    ON audit_events (entity_type, entity_identifier, event_timestamp DESC);

CREATE VIEW active_product_catalog AS
SELECT
    p.product_id,
    p.sku,
    p.product_name,
    p.product_description,
    p.unit_price,
    p.currency_code,
    p.inventory_quantity,
    pc.category_id,
    pc.category_code,
    pc.category_name,
    CASE
        WHEN p.inventory_quantity = 0 THEN 'out_of_stock'
        WHEN p.inventory_quantity <= p.reorder_threshold THEN 'reorder_required'
        ELSE 'available'
    END AS inventory_state,
    p.attributes,
    p.created_at,
    p.updated_at
FROM products AS p
INNER JOIN product_categories AS pc
    ON pc.category_id = p.category_id
WHERE p.is_active = TRUE
  AND pc.is_visible = TRUE;

CREATE VIEW customer_order_summary AS
SELECT
    c.customer_id,
    c.external_reference,
    c.email,
    c.full_name,
    c.status AS customer_status,
    COUNT(DISTINCT o.order_id) AS order_count,
    COUNT(oi.order_item_id) AS item_count,
    COALESCE(SUM(oi.quantity), 0) AS total_units,
    COALESCE(SUM(o.total_amount), 0.00) AS gross_order_value,
    COALESCE(SUM(o.discount_amount), 0.00) AS total_discount_value,
    MAX(o.created_at) AS most_recent_order_at,
    COUNT(
        DISTINCT CASE
            WHEN o.order_status IN ('pending', 'confirmed', 'processing')
            THEN o.order_id
            ELSE NULL
        END
    ) AS open_order_count
FROM customers AS c
LEFT JOIN orders AS o
    ON o.customer_id = c.customer_id
LEFT JOIN order_items AS oi
    ON oi.order_id = o.order_id
GROUP BY
    c.customer_id,
    c.external_reference,
    c.email,
    c.full_name,
    c.status;

GRANT USAGE ON SCHEMA public TO app_owner;
GRANT USAGE ON SCHEMA public TO app_writer;
GRANT USAGE ON SCHEMA public TO app_reader;
GRANT USAGE ON SCHEMA public TO app_reporting;

GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA public TO app_owner;
GRANT ALL PRIVILEGES ON ALL SEQUENCES IN SCHEMA public TO app_owner;

GRANT SELECT, INSERT, UPDATE ON customers TO app_writer;
GRANT SELECT, INSERT, UPDATE ON product_categories TO app_writer;
GRANT SELECT, INSERT, UPDATE ON products TO app_writer;
GRANT SELECT, INSERT, UPDATE ON orders TO app_writer;
GRANT SELECT, INSERT, UPDATE ON order_items TO app_writer;
GRANT SELECT, INSERT, UPDATE ON shipments TO app_writer;
GRANT SELECT, INSERT, UPDATE ON shipment_events TO app_writer;
GRANT INSERT ON audit_events TO app_writer;

GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO app_writer;

GRANT SELECT ON customers TO app_reader;
GRANT SELECT ON product_categories TO app_reader;
GRANT SELECT ON products TO app_reader;
GRANT SELECT ON orders TO app_reader;
GRANT SELECT ON order_items TO app_reader;
GRANT SELECT ON shipments TO app_reader;
GRANT SELECT ON shipment_events TO app_reader;
GRANT SELECT ON audit_events TO app_reader;
GRANT SELECT ON active_product_catalog TO app_reader;
GRANT SELECT ON customer_order_summary TO app_reader;

GRANT SELECT ON active_product_catalog TO app_reporting;
GRANT SELECT ON customer_order_summary TO app_reporting;
GRANT SELECT ON products TO app_reporting;
GRANT SELECT ON product_categories TO app_reporting;
GRANT SELECT ON orders TO app_reporting;
GRANT SELECT ON order_items TO app_reporting;
GRANT SELECT ON shipments TO app_reporting;

GRANT app_reader TO app_reporting;
GRANT app_reader TO app_writer;

REVOKE ALL PRIVILEGES ON audit_events FROM app_reader;
REVOKE ALL PRIVILEGES ON audit_events FROM app_reporting;
REVOKE INSERT, UPDATE, DELETE, TRUNCATE ON audit_events FROM app_reader;
REVOKE INSERT, UPDATE, DELETE, TRUNCATE ON audit_events FROM app_reporting;