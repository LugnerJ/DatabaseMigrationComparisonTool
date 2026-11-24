DROP VIEW IF EXISTS reporting.customer_revenue_summary;
DROP VIEW IF EXISTS reporting.order_fulfillment_summary;
DROP VIEW IF EXISTS reporting.product_inventory_summary;
DROP TABLE IF EXISTS commerce.order_items;
DROP TABLE IF EXISTS commerce.shipments;
DROP TABLE IF EXISTS commerce.orders;
DROP TABLE IF EXISTS commerce.products;
DROP TABLE IF EXISTS commerce.customers;
DROP TABLE IF EXISTS commerce.addresses;
DROP TABLE IF EXISTS commerce.warehouses;
DROP TABLE IF EXISTS commerce.audit_events;
DROP SEQUENCE IF EXISTS commerce.order_items_id_seq;
DROP SEQUENCE IF EXISTS commerce.shipments_id_seq;
DROP SEQUENCE IF EXISTS commerce.orders_id_seq;
DROP SEQUENCE IF EXISTS commerce.products_id_seq;
DROP SEQUENCE IF EXISTS commerce.customers_id_seq;
DROP SEQUENCE IF EXISTS commerce.addresses_id_seq;
DROP SEQUENCE IF EXISTS commerce.warehouses_id_seq;
DROP SEQUENCE IF EXISTS commerce.audit_events_id_seq;
DROP ROLE IF EXISTS commerce_app;
DROP ROLE IF EXISTS commerce_reporting;

CREATE SCHEMA IF NOT EXISTS commerce;
CREATE SCHEMA IF NOT EXISTS reporting;

CREATE SEQUENCE commerce.audit_events_id_seq
    AS bigint
    START WITH 1
    INCREMENT BY 1
    MINVALUE 1
    NO MAXVALUE
    CACHE 50;

CREATE SEQUENCE commerce.warehouses_id_seq
    AS bigint
    START WITH 1
    INCREMENT BY 1
    MINVALUE 1
    NO MAXVALUE
    CACHE 20;

CREATE SEQUENCE commerce.addresses_id_seq
    AS bigint
    START WITH 1
    INCREMENT BY 1
    MINVALUE 1
    NO MAXVALUE
    CACHE 50;

CREATE SEQUENCE commerce.customers_id_seq
    AS bigint
    START WITH 1
    INCREMENT BY 1
    MINVALUE 1
    NO MAXVALUE
    CACHE 50;

CREATE SEQUENCE commerce.products_id_seq
    AS bigint
    START WITH 1
    INCREMENT BY 1
    MINVALUE 1
    NO MAXVALUE
    CACHE 50;

CREATE SEQUENCE commerce.orders_id_seq
    AS bigint
    START WITH 1
    INCREMENT BY 1
    MINVALUE 1
    NO MAXVALUE
    CACHE 100;

CREATE SEQUENCE commerce.shipments_id_seq
    AS bigint
    START WITH 1
    INCREMENT BY 1
    MINVALUE 1
    NO MAXVALUE
    CACHE 50;

CREATE SEQUENCE commerce.order_items_id_seq
    AS bigint
    START WITH 1
    INCREMENT BY 1
    MINVALUE 1
    NO MAXVALUE
    CACHE 100;

CREATE TABLE commerce.audit_events
(
    id bigint NOT NULL DEFAULT nextval('commerce.audit_events_id_seq'),
    event_uuid uuid NOT NULL DEFAULT gen_random_uuid(),
    actor_identifier varchar(255),
    event_type varchar(120) NOT NULL,
    entity_name varchar(120),
    entity_identifier varchar(255),
    event_payload json,
    occurred_at timestamptz NOT NULL DEFAULT clock_timestamp(),
    source_ip varchar(64),
    correlation_identifier varchar(255),
    CONSTRAINT audit_events_pkey PRIMARY KEY (id),
    CONSTRAINT audit_events_event_uuid_key UNIQUE (event_uuid)
);

CREATE TABLE commerce.warehouses
(
    id bigint NOT NULL DEFAULT nextval('commerce.warehouses_id_seq'),
    warehouse_code varchar(40) NOT NULL,
    warehouse_name varchar(180) NOT NULL,
    street_address varchar(255) NOT NULL,
    city varchar(120) NOT NULL,
    region varchar(120),
    postal_code varchar(30) NOT NULL,
    country_code char(2) NOT NULL,
    timezone_name varchar(80) NOT NULL DEFAULT 'UTC',
    capacity_units integer NOT NULL DEFAULT 0,
    active boolean NOT NULL DEFAULT true,
    opened_at date,
    created_at timestamptz NOT NULL DEFAULT clock_timestamp(),
    CONSTRAINT warehouses_pkey PRIMARY KEY (id),
    CONSTRAINT warehouses_code_key UNIQUE (warehouse_code)
);

CREATE TABLE commerce.addresses
(
    id bigint NOT NULL DEFAULT nextval('commerce.addresses_id_seq'),
    address_label varchar(80),
    recipient_name varchar(180) NOT NULL,
    street_line_one varchar(255) NOT NULL,
    street_line_two varchar(255),
    city varchar(120) NOT NULL,
    region varchar(120),
    postal_code varchar(30) NOT NULL,
    country_code char(2) NOT NULL,
    created_at timestamptz NOT NULL DEFAULT clock_timestamp(),
    CONSTRAINT addresses_pkey PRIMARY KEY (id)
);

CREATE TABLE commerce.customers
(
    id bigint NOT NULL DEFAULT nextval('commerce.customers_id_seq'),
    external_reference varchar(120) NOT NULL,
    email_address varchar(320) NOT NULL,
    display_name varchar(180) NOT NULL,
    billing_address_id bigint,
    default_shipping_address_id bigint,
    customer_status varchar(30) NOT NULL DEFAULT 'active',
    marketing_opt_in boolean NOT NULL DEFAULT false,
    lifetime_value numeric(18,2) NOT NULL DEFAULT 0.00,
    registered_at timestamptz NOT NULL DEFAULT clock_timestamp(),
    last_activity_at timestamptz,
    attributes json,
    CONSTRAINT customers_pkey PRIMARY KEY (id),
    CONSTRAINT customers_external_reference_key UNIQUE (external_reference),
    CONSTRAINT customers_email_address_key UNIQUE (email_address),
    CONSTRAINT customers_billing_address_fkey
        FOREIGN KEY (billing_address_id)
        REFERENCES commerce.addresses (id)
        ON UPDATE CASCADE
        ON DELETE RESTRICT,
    CONSTRAINT customers_shipping_address_fkey
        FOREIGN KEY (default_shipping_address_id)
        REFERENCES commerce.addresses (id)
        ON UPDATE CASCADE
        ON DELETE RESTRICT
);

CREATE TABLE commerce.products
(
    id bigint NOT NULL DEFAULT nextval('commerce.products_id_seq'),
    sku varchar(80) NOT NULL,
    product_name varchar(255) NOT NULL,
    product_description text,
    category_name varchar(120) NOT NULL,
    unit_price numeric(18,2) NOT NULL,
    cost_price numeric(18,2) NOT NULL,
    currency_code char(3) NOT NULL DEFAULT 'USD',
    weight_grams numeric(12,3),
    active boolean NOT NULL DEFAULT true,
    discontinued_at timestamptz,
    product_attributes json,
    created_at timestamptz NOT NULL DEFAULT clock_timestamp(),
    updated_at timestamptz NOT NULL DEFAULT clock_timestamp(),
    CONSTRAINT products_pkey PRIMARY KEY (id),
    CONSTRAINT products_sku_key UNIQUE (sku)
);

CREATE TABLE commerce.orders
(
    id bigint NOT NULL DEFAULT nextval('commerce.orders_id_seq'),
    order_number varchar(80) NOT NULL,
    customer_id bigint NOT NULL,
    shipping_address_id bigint NOT NULL,
    billing_address_id bigint NOT NULL,
    warehouse_id bigint,
    order_status varchar(40) NOT NULL DEFAULT 'pending',
    payment_status varchar(40) NOT NULL DEFAULT 'unpaid',
    fulfillment_status varchar(40) NOT NULL DEFAULT 'unfulfilled',
    subtotal_amount numeric(18,2) NOT NULL DEFAULT 0.00,
    discount_amount numeric(18,2) NOT NULL DEFAULT 0.00,
    tax_amount numeric(18,2) NOT NULL DEFAULT 0.00,
    shipping_amount numeric(18,2) NOT NULL DEFAULT 0.00,
    total_amount numeric(18,2) NOT NULL DEFAULT 0.00,
    currency_code char(3) NOT NULL DEFAULT 'USD',
    placed_at timestamptz,
    created_at timestamptz NOT NULL DEFAULT clock_timestamp(),
    updated_at timestamptz NOT NULL DEFAULT clock_timestamp(),
    CONSTRAINT orders_pkey PRIMARY KEY (id),
    CONSTRAINT orders_order_number_key UNIQUE (order_number),
    CONSTRAINT orders_customer_fkey
        FOREIGN KEY (customer_id)
        REFERENCES commerce.customers (id)
        ON UPDATE CASCADE
        ON DELETE RESTRICT,
    CONSTRAINT orders_shipping_address_fkey
        FOREIGN KEY (shipping_address_id)
        REFERENCES commerce.addresses (id)
        ON UPDATE CASCADE
        ON DELETE RESTRICT,
    CONSTRAINT orders_billing_address_fkey
        FOREIGN KEY (billing_address_id)
        REFERENCES commerce.addresses (id)
        ON UPDATE CASCADE
        ON DELETE RESTRICT,
    CONSTRAINT orders_warehouse_fkey
        FOREIGN KEY (warehouse_id)
        REFERENCES commerce.warehouses (id)
        ON UPDATE CASCADE
        ON DELETE RESTRICT
);

CREATE TABLE commerce.order_items
(
    id bigint NOT NULL DEFAULT nextval('commerce.order_items_id_seq'),
    order_id bigint NOT NULL,
    product_id bigint NOT NULL,
    quantity integer NOT NULL,
    unit_price numeric(18,2) NOT NULL,
    discount_amount numeric(18,2) NOT NULL DEFAULT 0.00,
    tax_amount numeric(18,2) NOT NULL DEFAULT 0.00,
    line_total numeric(18,2) NOT NULL,
    created_at timestamptz NOT NULL DEFAULT clock_timestamp(),
    CONSTRAINT order_items_pkey PRIMARY KEY (id),
    CONSTRAINT order_items_order_product_key UNIQUE (order_id, product_id),
    CONSTRAINT order_items_order_fkey
        FOREIGN KEY (order_id)
        REFERENCES commerce.orders (id)
        ON UPDATE CASCADE
        ON DELETE CASCADE,
    CONSTRAINT order_items_product_fkey
        FOREIGN KEY (product_id)
        REFERENCES commerce.products (id)
        ON UPDATE CASCADE
        ON DELETE RESTRICT
);

CREATE TABLE commerce.shipments
(
    id bigint NOT NULL DEFAULT nextval('commerce.shipments_id_seq'),
    order_id bigint NOT NULL,
    warehouse_id bigint NOT NULL,
    tracking_number varchar(160),
    carrier_name varchar(120),
    shipment_status varchar(40) NOT NULL DEFAULT 'queued',
    shipped_at timestamptz,
    delivered_at timestamptz,
    estimated_delivery_at timestamptz,
    package_count integer NOT NULL DEFAULT 1,
    total_weight_grams numeric(14,3),
    created_at timestamptz NOT NULL DEFAULT clock_timestamp(),
    updated_at timestamptz NOT NULL DEFAULT clock_timestamp(),
    CONSTRAINT shipments_pkey PRIMARY KEY (id),
    CONSTRAINT shipments_tracking_number_key UNIQUE (tracking_number),
    CONSTRAINT shipments_order_fkey
        FOREIGN KEY (order_id)
        REFERENCES commerce.orders (id)
        ON UPDATE CASCADE
        ON DELETE CASCADE,
    CONSTRAINT shipments_warehouse_fkey
        FOREIGN KEY (warehouse_id)
        REFERENCES commerce.warehouses (id)
        ON UPDATE CASCADE
        ON DELETE RESTRICT
);

CREATE INDEX customers_status_activity_idx
    ON commerce.customers (customer_status, last_activity_at DESC);

CREATE INDEX products_category_active_idx
    ON commerce.products (category_name, active, product_name);

CREATE INDEX orders_customer_created_idx
    ON commerce.orders (customer_id, created_at DESC);

CREATE INDEX orders_status_created_idx
    ON commerce.orders (order_status, created_at DESC);

CREATE INDEX order_items_product_idx
    ON commerce.order_items (product_id);

CREATE INDEX shipments_status_delivery_idx
    ON commerce.shipments (shipment_status, estimated_delivery_at);

CREATE INDEX audit_events_entity_occurred_idx
    ON commerce.audit_events (entity_name, entity_identifier, occurred_at DESC);

CREATE VIEW reporting.product_inventory_summary AS
SELECT
    p.id AS product_id,
    p.sku,
    p.product_name,
    p.category_name,
    p.unit_price,
    p.active,
    count(DISTINCT oi.order_id) AS order_count,
    coalesce(sum(oi.quantity), 0)::bigint AS units_ordered,
    coalesce(sum(oi.line_total), 0.00)::numeric(18,2) AS gross_sales,
    max(o.created_at) AS last_ordered_at
FROM commerce.products AS p
LEFT JOIN commerce.order_items AS oi
    ON oi.product_id = p.id
LEFT JOIN commerce.orders AS o
    ON o.id = oi.order_id
GROUP BY
    p.id,
    p.sku,
    p.product_name,
    p.category_name,
    p.unit_price,
    p.active;

CREATE VIEW reporting.order_fulfillment_summary AS
SELECT
    o.id AS order_id,
    o.order_number,
    o.customer_id,
    c.email_address,
    c.display_name,
    o.order_status,
    o.payment_status,
    o.fulfillment_status,
    o.total_amount,
    count(DISTINCT oi.id) AS line_count,
    coalesce(sum(oi.quantity), 0)::bigint AS total_units,
    count(DISTINCT s.id) AS shipment_count,
    max(s.delivered_at) AS latest_delivery_at,
    o.created_at,
    o.updated_at
FROM commerce.orders AS o
JOIN commerce.customers AS c
    ON c.id = o.customer_id
LEFT JOIN commerce.order_items AS oi
    ON oi.order_id = o.id
LEFT JOIN commerce.shipments AS s
    ON s.order_id = o.id
GROUP BY
    o.id,
    o.order_number,
    o.customer_id,
    c.email_address,
    c.display_name,
    o.order_status,
    o.payment_status,
    o.fulfillment_status,
    o.total_amount,
    o.created_at,
    o.updated_at;

CREATE VIEW reporting.customer_revenue_summary AS
SELECT
    c.id AS customer_id,
    c.external_reference,
    c.email_address,
    c.display_name,
    c.customer_status,
    count(o.id) AS order_count,
    count(o.id) FILTER (WHERE o.order_status = 'completed') AS completed_order_count,
    coalesce(sum(o.total_amount), 0.00)::numeric(18,2) AS total_order_value,
    coalesce(
        sum(o.total_amount) FILTER (WHERE o.order_status = 'completed'),
        0.00
    )::numeric(18,2) AS completed_order_value,
    coalesce(avg(o.total_amount), 0.00)::numeric(18,2) AS average_order_value,
    min(o.created_at) AS first_order_at,
    max(o.created_at) AS most_recent_order_at
FROM commerce.customers AS c
LEFT JOIN commerce.orders AS o
    ON o.customer_id = c.id
GROUP BY
    c.id,
    c.external_reference,
    c.email_address,
    c.display_name,
    c.customer_status;

CREATE ROLE commerce_app
    LOGIN
    PASSWORD 'iAmAHighlySecure!Password!1'
    NOSUPERUSER
    NOCREATEDB
    NOCREATEROLE
    NOINHERIT
    NOREPLICATION;

CREATE ROLE commerce_reporting
    LOGIN
    PASSWORD 'iAmAHighlySecure!Password!1'
    NOSUPERUSER
    NOCREATEDB
    NOCREATEROLE
    NOINHERIT
    NOREPLICATION;

REVOKE ALL ON SCHEMA commerce FROM PUBLIC;
REVOKE ALL ON SCHEMA reporting FROM PUBLIC;
REVOKE ALL ON ALL TABLES IN SCHEMA commerce FROM PUBLIC;
REVOKE ALL ON ALL TABLES IN SCHEMA reporting FROM PUBLIC;
REVOKE ALL ON ALL SEQUENCES IN SCHEMA commerce FROM PUBLIC;

GRANT USAGE ON SCHEMA commerce TO commerce_app;
GRANT USAGE ON SCHEMA reporting TO commerce_app;
GRANT SELECT, INSERT, UPDATE ON commerce.customers TO commerce_app;
GRANT SELECT, INSERT, UPDATE ON commerce.addresses TO commerce_app;
GRANT SELECT, INSERT, UPDATE ON commerce.products TO commerce_app;
GRANT SELECT, INSERT, UPDATE ON commerce.orders TO commerce_app;
GRANT SELECT, INSERT, UPDATE ON commerce.order_items TO commerce_app;
GRANT SELECT, INSERT, UPDATE ON commerce.shipments TO commerce_app;
GRANT INSERT ON commerce.audit_events TO commerce_app;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA commerce TO commerce_app;
GRANT SELECT ON reporting.product_inventory_summary TO commerce_app;
GRANT SELECT ON reporting.order_fulfillment_summary TO commerce_app;
GRANT SELECT ON reporting.customer_revenue_summary TO commerce_app;

GRANT USAGE ON SCHEMA commerce TO commerce_reporting;
GRANT USAGE ON SCHEMA reporting TO commerce_reporting;
GRANT SELECT ON reporting.product_inventory_summary TO commerce_reporting;
GRANT SELECT ON reporting.order_fulfillment_summary TO commerce_reporting;
GRANT SELECT ON reporting.customer_revenue_summary TO commerce_reporting;
GRANT SELECT ON commerce.products TO commerce_reporting;
GRANT SELECT ON commerce.orders TO commerce_reporting;
GRANT SELECT ON commerce.order_items TO commerce_reporting;
GRANT SELECT ON commerce.shipments TO commerce_reporting;
GRANT SELECT ON commerce.customers TO commerce_reporting;

ALTER SEQUENCE commerce.audit_events_id_seq OWNED BY commerce.audit_events.id;
ALTER SEQUENCE commerce.warehouses_id_seq OWNED BY commerce.warehouses.id;
ALTER SEQUENCE commerce.addresses_id_seq OWNED BY commerce.addresses.id;
ALTER SEQUENCE commerce.customers_id_seq OWNED BY commerce.customers.id;
ALTER SEQUENCE commerce.products_id_seq OWNED BY commerce.products.id;
ALTER SEQUENCE commerce.orders_id_seq OWNED BY commerce.orders.id;
ALTER SEQUENCE commerce.shipments_id_seq OWNED BY commerce.shipments.id;
ALTER SEQUENCE commerce.order_items_id_seq OWNED BY commerce.order_items.id;