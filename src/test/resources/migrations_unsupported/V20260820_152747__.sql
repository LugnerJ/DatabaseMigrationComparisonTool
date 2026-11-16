DROP VIEW IF EXISTS app_core.v_customer_order_summary;
DROP VIEW IF EXISTS app_core.v_order_payment_status;
DROP VIEW IF EXISTS app_core.v_product_inventory;
DROP INDEX IF EXISTS app_core.idx_audit_events_created_at;
DROP INDEX IF EXISTS app_core.idx_payments_order_id;
DROP INDEX IF EXISTS app_core.idx_orders_customer_id;
DROP INDEX IF EXISTS app_core.idx_order_items_product_id;
DROP INDEX IF EXISTS app_core.idx_products_category_id;
DROP INDEX IF EXISTS app_core.idx_inventory_product_id;
DROP INDEX IF EXISTS app_core.idx_customers_email;
DROP TABLE IF EXISTS app_core.audit_events;
DROP TABLE IF EXISTS app_core.payments;
DROP TABLE IF EXISTS app_core.shipments;
DROP TABLE IF EXISTS app_core.order_items;
DROP TABLE IF EXISTS app_core.orders;
DROP TABLE IF EXISTS app_core.inventory;
DROP TABLE IF EXISTS app_core.products;
DROP TABLE IF EXISTS app_core.categories;
DROP TABLE IF EXISTS app_core.customers;
DROP TABLE IF EXISTS app_core.addresses;
DROP ROLE IF EXISTS app_reporting;
DROP ROLE IF EXISTS app_service;
DROP ROLE IF EXISTS app_readonly;
DROP ROLE IF EXISTS app_owner;
CREATE SCHEMA IF NOT EXISTS app_core;
CREATE ROLE app_owner NOLOGIN;
CREATE ROLE app_readonly NOLOGIN;
CREATE ROLE app_service LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE app_reporting LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE app_core.addresses (
    address_id bigserial PRIMARY KEY,
    address_line_1 varchar(200) NOT NULL,
    address_line_2 varchar(200),
    city varchar(120) NOT NULL,
    state_region varchar(120),
    postal_code varchar(30) NOT NULL,
    country_code char(2) NOT NULL,
    is_verified boolean NOT NULL DEFAULT false,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE app_core.customers (
    customer_id bigserial PRIMARY KEY,
    external_reference varchar(100) NOT NULL UNIQUE,
    email varchar(320) NOT NULL UNIQUE,
    first_name varchar(120) NOT NULL,
    last_name varchar(120) NOT NULL,
    phone_number varchar(40),
    billing_address_id bigint REFERENCES app_core.addresses(address_id),
    shipping_address_id bigint REFERENCES app_core.addresses(address_id),
    customer_status varchar(30) NOT NULL DEFAULT 'active',
    marketing_opt_in boolean NOT NULL DEFAULT false,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE app_core.categories (
    category_id bigserial PRIMARY KEY,
    parent_category_id bigint REFERENCES app_core.categories(category_id),
    category_code varchar(80) NOT NULL UNIQUE,
    category_name varchar(160) NOT NULL,
    description text,
    is_active boolean NOT NULL DEFAULT true,
    display_order integer NOT NULL DEFAULT 0,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE app_core.products (
    product_id bigserial PRIMARY KEY,
    category_id bigint NOT NULL REFERENCES app_core.categories(category_id),
    sku varchar(100) NOT NULL UNIQUE,
    product_name varchar(240) NOT NULL,
    product_description text,
    unit_price numeric(14,2) NOT NULL,
    currency_code char(3) NOT NULL DEFAULT 'USD',
    tax_rate numeric(7,4) NOT NULL DEFAULT 0,
    is_active boolean NOT NULL DEFAULT true,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE app_core.inventory (
    inventory_id bigserial PRIMARY KEY,
    product_id bigint NOT NULL UNIQUE REFERENCES app_core.products(product_id),
    warehouse_code varchar(40) NOT NULL,
    quantity_on_hand integer NOT NULL DEFAULT 0,
    quantity_reserved integer NOT NULL DEFAULT 0,
    reorder_threshold integer NOT NULL DEFAULT 0,
    last_counted_at timestamptz,
    updated_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE app_core.orders (
    order_id bigserial PRIMARY KEY,
    customer_id bigint NOT NULL REFERENCES app_core.customers(customer_id),
    billing_address_id bigint REFERENCES app_core.addresses(address_id),
    shipping_address_id bigint REFERENCES app_core.addresses(address_id),
    order_number varchar(80) NOT NULL UNIQUE,
    order_status varchar(40) NOT NULL DEFAULT 'pending',
    subtotal_amount numeric(14,2) NOT NULL DEFAULT 0,
    discount_amount numeric(14,2) NOT NULL DEFAULT 0,
    tax_amount numeric(14,2) NOT NULL DEFAULT 0,
    shipping_amount numeric(14,2) NOT NULL DEFAULT 0,
    total_amount numeric(14,2) NOT NULL DEFAULT 0,
    currency_code char(3) NOT NULL DEFAULT 'USD',
    placed_at timestamptz,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE app_core.order_items (
    order_item_id bigserial PRIMARY KEY,
    order_id bigint NOT NULL REFERENCES app_core.orders(order_id),
    product_id bigint NOT NULL REFERENCES app_core.products(product_id),
    quantity integer NOT NULL,
    unit_price numeric(14,2) NOT NULL,
    discount_amount numeric(14,2) NOT NULL DEFAULT 0,
    tax_amount numeric(14,2) NOT NULL DEFAULT 0,
    line_total numeric(14,2) NOT NULL,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    UNIQUE (order_id, product_id)
);
CREATE TABLE app_core.shipments (
    shipment_id bigserial PRIMARY KEY,
    order_id bigint NOT NULL REFERENCES app_core.orders(order_id),
    shipping_address_id bigint REFERENCES app_core.addresses(address_id),
    carrier_name varchar(120),
    tracking_number varchar(160),
    shipment_status varchar(40) NOT NULL DEFAULT 'queued',
    shipped_at timestamptz,
    delivered_at timestamptz,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE app_core.payments (
    payment_id bigserial PRIMARY KEY,
    order_id bigint NOT NULL REFERENCES app_core.orders(order_id),
    payment_reference varchar(160) NOT NULL UNIQUE,
    payment_provider varchar(80) NOT NULL,
    payment_method varchar(50) NOT NULL,
    payment_status varchar(40) NOT NULL DEFAULT 'authorized',
    amount numeric(14,2) NOT NULL,
    currency_code char(3) NOT NULL DEFAULT 'USD',
    processed_at timestamptz,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE app_core.audit_events (
    audit_event_id bigserial PRIMARY KEY,
    actor_name varchar(160) NOT NULL,
    event_type varchar(100) NOT NULL,
    entity_name varchar(120) NOT NULL,
    entity_id varchar(120),
    event_payload text,
    request_reference varchar(160),
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP
);
CREATE INDEX idx_customers_email
    ON app_core.customers (lower(email));
CREATE INDEX idx_products_category_id
    ON app_core.products (category_id, is_active);
CREATE INDEX idx_inventory_product_id
    ON app_core.inventory (product_id, warehouse_code);
CREATE INDEX idx_order_items_product_id
    ON app_core.order_items (product_id);
CREATE INDEX idx_orders_customer_id
    ON app_core.orders (customer_id, created_at DESC);
CREATE INDEX idx_payments_order_id
    ON app_core.payments (order_id, payment_status);
CREATE INDEX idx_audit_events_created_at
    ON app_core.audit_events (created_at DESC);
CREATE VIEW app_core.v_product_inventory AS
SELECT
    p.product_id,
    p.sku,
    p.product_name,
    c.category_name,
    i.warehouse_code,
    i.quantity_on_hand,
    i.quantity_reserved,
    i.quantity_on_hand - i.quantity_reserved AS quantity_available,
    i.reorder_threshold,
    p.unit_price,
    p.currency_code
FROM app_core.products AS p
JOIN app_core.categories AS c
    ON c.category_id = p.category_id
JOIN app_core.inventory AS i
    ON i.product_id = p.product_id;
CREATE VIEW app_core.v_order_payment_status AS
SELECT
    o.order_id,
    o.order_number,
    o.customer_id,
    o.order_status,
    o.total_amount,
    o.currency_code,
    COALESCE(sum(p.amount), 0::numeric) AS amount_paid,
    count(p.payment_id) AS payment_count,
    max(p.processed_at) AS last_payment_at
FROM app_core.orders AS o
LEFT JOIN app_core.payments AS p
    ON p.order_id = o.order_id
    AND p.payment_status IN ('authorized', 'captured', 'settled')
GROUP BY
    o.order_id,
    o.order_number,
    o.customer_id,
    o.order_status,
    o.total_amount,
    o.currency_code;
CREATE VIEW app_core.v_customer_order_summary AS
SELECT
    c.customer_id,
    c.external_reference,
    c.email,
    c.first_name,
    c.last_name,
    count(o.order_id) AS order_count,
    COALESCE(sum(o.total_amount), 0::numeric) AS lifetime_value,
    max(o.created_at) AS latest_order_at
FROM app_core.customers AS c
LEFT JOIN app_core.orders AS o
    ON o.customer_id = c.customer_id
GROUP BY
    c.customer_id,
    c.external_reference,
    c.email,
    c.first_name,
    c.last_name;
GRANT USAGE ON SCHEMA app_core TO app_readonly;
GRANT USAGE ON SCHEMA app_core TO app_service;
GRANT USAGE ON SCHEMA app_core TO app_reporting;
GRANT SELECT ON ALL TABLES IN SCHEMA app_core TO app_readonly;
GRANT SELECT ON ALL SEQUENCES IN SCHEMA app_core TO app_readonly;
GRANT SELECT, INSERT, UPDATE ON app_core.customers TO app_service;
GRANT SELECT, INSERT, UPDATE ON app_core.addresses TO app_service;
GRANT SELECT, INSERT, UPDATE ON app_core.orders TO app_service;
GRANT SELECT, INSERT, UPDATE ON app_core.order_items TO app_service;
GRANT SELECT, INSERT, UPDATE ON app_core.payments TO app_service;
GRANT SELECT, INSERT, UPDATE ON app_core.shipments TO app_service;
GRANT SELECT ON app_core.products TO app_service;
GRANT SELECT ON app_core.categories TO app_service;
GRANT SELECT, UPDATE ON app_core.inventory TO app_service;
GRANT INSERT ON app_core.audit_events TO app_service;
GRANT SELECT ON app_core.v_customer_order_summary TO app_reporting;
GRANT SELECT ON app_core.v_order_payment_status TO app_reporting;
GRANT SELECT ON app_core.v_product_inventory TO app_reporting;
GRANT SELECT ON app_core.orders TO app_reporting;
GRANT SELECT ON app_core.payments TO app_reporting;
GRANT SELECT ON app_core.customers TO app_reporting;
GRANT SELECT ON app_core.products TO app_reporting;
GRANT SELECT ON app_core.categories TO app_reporting;
GRANT SELECT ON app_core.inventory TO app_reporting;
GRANT SELECT ON app_core.order_items TO app_reporting;
GRANT SELECT ON app_core.shipments TO app_reporting;
GRANT SELECT ON app_core.addresses TO app_reporting;
GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA app_core TO app_owner;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA app_core TO app_owner;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA app_core TO app_service;
GRANT app_readonly TO app_reporting;
GRANT app_readonly TO app_service;
GRANT app_owner TO app_service;
REVOKE DELETE ON app_core.customers FROM app_service;
REVOKE DELETE ON app_core.orders FROM app_service;
REVOKE DELETE ON app_core.order_items FROM app_service;
REVOKE DELETE ON app_core.payments FROM app_service;
REVOKE DELETE ON app_core.shipments FROM app_service;
REVOKE ALL ON app_core.audit_events FROM app_readonly;
REVOKE ALL ON app_core.audit_events FROM app_reporting;
GRANT SELECT ON app_core.audit_events TO app_owner;
GRANT INSERT ON app_core.audit_events TO app_service;