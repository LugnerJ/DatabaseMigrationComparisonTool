DROP VIEW IF EXISTS public.customer_order_summary;
DROP VIEW IF EXISTS public.product_inventory_summary;

DROP TABLE IF EXISTS public.audit_events;
DROP TABLE IF EXISTS public.payment_transactions;
DROP TABLE IF EXISTS public.shipments;
DROP TABLE IF EXISTS public.order_items;
DROP TABLE IF EXISTS public.orders;
DROP TABLE IF EXISTS public.products;
DROP TABLE IF EXISTS public.customers;
DROP TABLE IF EXISTS public.warehouses;

DROP ROLE IF EXISTS migration_app;
DROP ROLE IF EXISTS migration_reporter;
DROP ROLE IF EXISTS migration_readonly;

CREATE ROLE migration_readonly NOLOGIN;

CREATE USER migration_app
    LOGIN
    PASSWORD 'iAmAHighlySecure!Password!1'
    IN ROLE migration_readonly;

CREATE USER migration_reporter
    LOGIN
    PASSWORD 'iAmAHighlySecure!Password!1'
    IN ROLE migration_readonly;

CREATE TABLE public.customers (
    customer_id BIGSERIAL PRIMARY KEY,
    external_reference VARCHAR(80) NOT NULL UNIQUE,
    first_name VARCHAR(120) NOT NULL,
    last_name VARCHAR(120) NOT NULL,
    email_address VARCHAR(320) NOT NULL UNIQUE,
    phone_number VARCHAR(40),
    preferred_language VARCHAR(20) NOT NULL DEFAULT 'en',
    marketing_opt_in BOOLEAN NOT NULL DEFAULT FALSE,
    account_status VARCHAR(30) NOT NULL DEFAULT 'active',
    registered_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE public.products (
    product_id BIGSERIAL PRIMARY KEY,
    sku VARCHAR(80) NOT NULL UNIQUE,
    product_name VARCHAR(240) NOT NULL,
    product_description TEXT,
    unit_price NUMERIC(14,2) NOT NULL,
    currency_code CHAR(3) NOT NULL DEFAULT 'USD',
    product_status VARCHAR(30) NOT NULL DEFAULT 'active',
    inventory_tracking_enabled BOOLEAN NOT NULL DEFAULT TRUE,
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE public.warehouses (
    warehouse_id BIGSERIAL PRIMARY KEY,
    warehouse_code VARCHAR(40) NOT NULL UNIQUE,
    warehouse_name VARCHAR(180) NOT NULL,
    address_line_one VARCHAR(240) NOT NULL,
    address_line_two VARCHAR(240),
    city VARCHAR(120) NOT NULL,
    region_name VARCHAR(120),
    postal_code VARCHAR(30) NOT NULL,
    country_code CHAR(2) NOT NULL,
    capacity_units BIGINT NOT NULL DEFAULT 0,
    warehouse_status VARCHAR(30) NOT NULL DEFAULT 'operational',
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE public.orders (
    order_id BIGSERIAL PRIMARY KEY,
    order_number VARCHAR(60) NOT NULL UNIQUE,
    customer_id BIGINT NOT NULL
        REFERENCES public.customers(customer_id)
        ON UPDATE CASCADE
        ON DELETE RESTRICT,
    billing_email VARCHAR(320) NOT NULL,
    currency_code CHAR(3) NOT NULL DEFAULT 'USD',
    order_status VARCHAR(40) NOT NULL DEFAULT 'pending',
    subtotal_amount NUMERIC(14,2) NOT NULL DEFAULT 0.00,
    discount_amount NUMERIC(14,2) NOT NULL DEFAULT 0.00,
    tax_amount NUMERIC(14,2) NOT NULL DEFAULT 0.00,
    shipping_amount NUMERIC(14,2) NOT NULL DEFAULT 0.00,
    total_amount NUMERIC(14,2) NOT NULL DEFAULT 0.00,
    placed_at TIMESTAMPTZ,
    fulfilled_at TIMESTAMPTZ,
    cancelled_at TIMESTAMPTZ,
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE public.order_items (
    order_item_id BIGSERIAL PRIMARY KEY,
    order_id BIGINT NOT NULL
        REFERENCES public.orders(order_id)
        ON UPDATE CASCADE
        ON DELETE CASCADE,
    product_id BIGINT NOT NULL
        REFERENCES public.products(product_id)
        ON UPDATE CASCADE
        ON DELETE RESTRICT,
    warehouse_id BIGINT
        REFERENCES public.warehouses(warehouse_id)
        ON UPDATE CASCADE
        ON DELETE RESTRICT,
    item_sequence INTEGER NOT NULL,
    quantity INTEGER NOT NULL,
    unit_price NUMERIC(14,2) NOT NULL,
    discount_amount NUMERIC(14,2) NOT NULL DEFAULT 0.00,
    tax_amount NUMERIC(14,2) NOT NULL DEFAULT 0.00,
    line_total NUMERIC(14,2) NOT NULL,
    item_status VARCHAR(30) NOT NULL DEFAULT 'allocated',
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    UNIQUE (order_id, item_sequence)
);

CREATE TABLE public.shipments (
    shipment_id BIGSERIAL PRIMARY KEY,
    order_id BIGINT NOT NULL
        REFERENCES public.orders(order_id)
        ON UPDATE CASCADE
        ON DELETE CASCADE,
    warehouse_id BIGINT NOT NULL
        REFERENCES public.warehouses(warehouse_id)
        ON UPDATE CASCADE
        ON DELETE RESTRICT,
    tracking_number VARCHAR(120) UNIQUE,
    carrier_name VARCHAR(100),
    service_level VARCHAR(80),
    shipment_status VARCHAR(40) NOT NULL DEFAULT 'preparing',
    shipping_address_line_one VARCHAR(240) NOT NULL,
    shipping_address_line_two VARCHAR(240),
    shipping_city VARCHAR(120) NOT NULL,
    shipping_region VARCHAR(120),
    shipping_postal_code VARCHAR(30) NOT NULL,
    shipping_country_code CHAR(2) NOT NULL,
    shipped_at TIMESTAMPTZ,
    delivered_at TIMESTAMPTZ,
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE public.payment_transactions (
    payment_transaction_id BIGSERIAL PRIMARY KEY,
    order_id BIGINT NOT NULL
        REFERENCES public.orders(order_id)
        ON UPDATE CASCADE
        ON DELETE CASCADE,
    transaction_reference VARCHAR(160) NOT NULL UNIQUE,
    provider_name VARCHAR(100) NOT NULL,
    payment_method_type VARCHAR(60) NOT NULL,
    transaction_status VARCHAR(40) NOT NULL DEFAULT 'authorized',
    amount NUMERIC(14,2) NOT NULL,
    currency_code CHAR(3) NOT NULL DEFAULT 'USD',
    provider_response_code VARCHAR(80),
    provider_response_message TEXT,
    authorized_at TIMESTAMPTZ,
    captured_at TIMESTAMPTZ,
    refunded_at TIMESTAMPTZ,
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE public.audit_events (
    audit_event_id BIGSERIAL PRIMARY KEY,
    event_uuid UUID NOT NULL UNIQUE DEFAULT gen_random_uuid(),
    actor_identifier VARCHAR(160),
    event_type VARCHAR(100) NOT NULL,
    entity_type VARCHAR(100) NOT NULL,
    entity_identifier VARCHAR(160),
    request_identifier VARCHAR(160),
    event_description TEXT NOT NULL,
    client_address INET,
    event_occurred_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    metadata_text TEXT
);

CREATE INDEX customers_status_idx
    ON public.customers (account_status, registered_at);

CREATE INDEX products_status_idx
    ON public.products (product_status, product_name);

CREATE INDEX orders_customer_status_idx
    ON public.orders (customer_id, order_status, created_at);

CREATE INDEX orders_placed_at_idx
    ON public.orders (placed_at, order_status);

CREATE INDEX order_items_product_idx
    ON public.order_items (product_id, item_status);

CREATE INDEX shipments_order_status_idx
    ON public.shipments (order_id, shipment_status);

CREATE INDEX shipments_tracking_number_idx
    ON public.shipments (tracking_number);

CREATE INDEX payment_transactions_order_idx
    ON public.payment_transactions (order_id, transaction_status);

CREATE INDEX audit_events_entity_idx
    ON public.audit_events (entity_type, entity_identifier, event_occurred_at);

CREATE INDEX audit_events_actor_idx
    ON public.audit_events (actor_identifier, event_occurred_at);

CREATE VIEW public.customer_order_summary AS
SELECT
    c.customer_id,
    c.external_reference,
    c.first_name,
    c.last_name,
    c.email_address,
    COUNT(o.order_id) AS order_count,
    COALESCE(SUM(o.total_amount), 0.00) AS lifetime_order_value,
    MAX(o.placed_at) AS most_recent_order_at,
    MIN(o.placed_at) AS earliest_order_at
FROM public.customers AS c
LEFT JOIN public.orders AS o
    ON o.customer_id = c.customer_id
GROUP BY
    c.customer_id,
    c.external_reference,
    c.first_name,
    c.last_name,
    c.email_address;

CREATE VIEW public.product_inventory_summary AS
SELECT
    p.product_id,
    p.sku,
    p.product_name,
    p.product_status,
    COUNT(oi.order_item_id) AS ordered_line_count,
    COALESCE(SUM(oi.quantity), 0) AS ordered_quantity,
    COALESCE(SUM(oi.line_total), 0.00) AS ordered_revenue
FROM public.products AS p
LEFT JOIN public.order_items AS oi
    ON oi.product_id = p.product_id
GROUP BY
    p.product_id,
    p.sku,
    p.product_name,
    p.product_status;

REVOKE ALL ON SCHEMA public FROM migration_readonly;
REVOKE ALL ON SCHEMA public FROM migration_app;
REVOKE ALL ON SCHEMA public FROM migration_reporter;

GRANT USAGE ON SCHEMA public TO migration_readonly;
GRANT USAGE ON SCHEMA public TO migration_app;
GRANT USAGE ON SCHEMA public TO migration_reporter;

REVOKE ALL ON ALL TABLES IN SCHEMA public FROM migration_readonly;
REVOKE ALL ON ALL TABLES IN SCHEMA public FROM migration_app;
REVOKE ALL ON ALL TABLES IN SCHEMA public FROM migration_reporter;

GRANT SELECT ON
    public.customers,
    public.products,
    public.warehouses,
    public.orders,
    public.order_items,
    public.shipments,
    public.payment_transactions,
    public.audit_events
TO migration_readonly;

GRANT SELECT ON
    public.customer_order_summary,
    public.product_inventory_summary
TO migration_readonly;

GRANT SELECT, INSERT, UPDATE ON
    public.customers,
    public.products,
    public.warehouses,
    public.orders,
    public.order_items,
    public.shipments,
    public.payment_transactions,
    public.audit_events
TO migration_app;

GRANT SELECT, INSERT, UPDATE ON
    public.customer_order_summary,
    public.product_inventory_summary
TO migration_app;

GRANT SELECT ON
    public.customer_order_summary,
    public.product_inventory_summary,
    public.orders,
    public.order_items,
    public.products,
    public.customers,
    public.shipments,
    public.payment_transactions
TO migration_reporter;

GRANT USAGE, SELECT ON SEQUENCE
    public.customers_customer_id_seq,
    public.products_product_id_seq,
    public.warehouses_warehouse_id_seq,
    public.orders_order_id_seq,
    public.order_items_order_item_id_seq,
    public.shipments_shipment_id_seq,
    public.payment_transactions_payment_transaction_id_seq,
    public.audit_events_audit_event_id_seq
TO migration_app;

REVOKE INSERT, UPDATE, DELETE, TRUNCATE, REFERENCES, TRIGGER
ON ALL TABLES IN SCHEMA public
FROM migration_readonly;

REVOKE INSERT, UPDATE, DELETE, TRUNCATE, REFERENCES, TRIGGER
ON public.customer_order_summary
FROM migration_reporter;

GRANT SELECT, INSERT ON public.audit_events TO migration_reporter;

GRANT USAGE, SELECT ON SEQUENCE
    public.audit_events_audit_event_id_seq
TO migration_reporter;

REVOKE ALL ON ALL SEQUENCES IN SCHEMA public FROM migration_readonly;
GRANT USAGE ON ALL SEQUENCES IN SCHEMA public TO migration_readonly;