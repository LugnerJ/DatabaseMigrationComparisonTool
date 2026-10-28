DROP TABLE IF EXISTS public.audit_events;
DROP TABLE IF EXISTS public.shipments;
DROP TABLE IF EXISTS public.payments;
DROP TABLE IF EXISTS public.order_items;
DROP TABLE IF EXISTS public.orders;
DROP TABLE IF EXISTS public.products;
DROP TABLE IF EXISTS public.customer_addresses;
DROP TABLE IF EXISTS public.customers;

DROP ROLE IF EXISTS app_reporting;
DROP ROLE IF EXISTS app_writer;
DROP ROLE IF EXISTS app_reader;

CREATE ROLE app_reader
    LOGIN
    NOSUPERUSER
    NOCREATEDB
    NOCREATEROLE
    NOINHERIT
    NOREPLICATION
    NOBYPASSRLS
    PASSWORD 'iAmAHighlySecure!Password!1';

CREATE ROLE app_writer
    LOGIN
    NOSUPERUSER
    NOCREATEDB
    NOCREATEROLE
    INHERIT
    NOREPLICATION
    NOBYPASSRLS
    PASSWORD 'iAmAHighlySecure!Password!1';

CREATE ROLE app_reporting
    LOGIN
    NOSUPERUSER
    NOCREATEDB
    NOCREATEROLE
    NOINHERIT
    NOREPLICATION
    NOBYPASSRLS
    PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE public.customers
(
    customer_id bigint PRIMARY KEY,
    external_reference varchar(128) NOT NULL UNIQUE,
    first_name varchar(120) NOT NULL,
    last_name varchar(120) NOT NULL,
    email varchar(320) NOT NULL UNIQUE,
    phone_number varchar(64),
    preferred_locale varchar(16) NOT NULL DEFAULT 'en-US',
    marketing_consent boolean NOT NULL DEFAULT false,
    account_status varchar(32) NOT NULL DEFAULT 'active',
    registered_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    last_login_at timestamptz,
    profile_metadata json
);

CREATE TABLE public.customer_addresses
(
    address_id bigint PRIMARY KEY,
    customer_id bigint NOT NULL
        REFERENCES public.customers(customer_id),
    address_type varchar(32) NOT NULL,
    recipient_name varchar(240) NOT NULL,
    address_line_one varchar(240) NOT NULL,
    address_line_two varchar(240),
    city varchar(160) NOT NULL,
    region varchar(160),
    postal_code varchar(32) NOT NULL,
    country_code char(2) NOT NULL,
    is_default boolean NOT NULL DEFAULT false,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    UNIQUE (customer_id, address_type, address_line_one, postal_code)
);

CREATE TABLE public.products
(
    product_id bigint PRIMARY KEY,
    sku varchar(80) NOT NULL UNIQUE,
    product_name varchar(240) NOT NULL,
    product_description text,
    category_name varchar(160) NOT NULL,
    unit_price numeric(14,2) NOT NULL,
    currency_code char(3) NOT NULL DEFAULT 'USD',
    available_quantity integer NOT NULL DEFAULT 0,
    reserved_quantity integer NOT NULL DEFAULT 0,
    reorder_threshold integer NOT NULL DEFAULT 0,
    is_active boolean NOT NULL DEFAULT true,
    attributes json,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE public.orders
(
    order_id bigint PRIMARY KEY,
    customer_id bigint NOT NULL
        REFERENCES public.customers(customer_id),
    shipping_address_id bigint
        REFERENCES public.customer_addresses(address_id),
    billing_address_id bigint
        REFERENCES public.customer_addresses(address_id),
    order_number varchar(64) NOT NULL UNIQUE,
    order_status varchar(32) NOT NULL DEFAULT 'pending',
    currency_code char(3) NOT NULL DEFAULT 'USD',
    subtotal_amount numeric(14,2) NOT NULL DEFAULT 0,
    discount_amount numeric(14,2) NOT NULL DEFAULT 0,
    tax_amount numeric(14,2) NOT NULL DEFAULT 0,
    shipping_amount numeric(14,2) NOT NULL DEFAULT 0,
    total_amount numeric(14,2) NOT NULL DEFAULT 0,
    customer_note text,
    placed_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    fulfilled_at timestamptz,
    cancelled_at timestamptz,
    metadata json
);

CREATE TABLE public.order_items
(
    order_item_id bigint PRIMARY KEY,
    order_id bigint NOT NULL
        REFERENCES public.orders(order_id),
    product_id bigint NOT NULL
        REFERENCES public.products(product_id),
    item_sequence integer NOT NULL,
    product_sku varchar(80) NOT NULL,
    product_name varchar(240) NOT NULL,
    quantity integer NOT NULL,
    unit_price numeric(14,2) NOT NULL,
    line_discount numeric(14,2) NOT NULL DEFAULT 0,
    line_tax numeric(14,2) NOT NULL DEFAULT 0,
    line_total numeric(14,2) NOT NULL,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    UNIQUE (order_id, item_sequence)
);

CREATE TABLE public.payments
(
    payment_id bigint PRIMARY KEY,
    order_id bigint NOT NULL
        REFERENCES public.orders(order_id),
    payment_reference varchar(128) NOT NULL UNIQUE,
    provider_name varchar(80) NOT NULL,
    provider_transaction_id varchar(160),
    payment_method varchar(48) NOT NULL,
    payment_status varchar(32) NOT NULL DEFAULT 'pending',
    amount numeric(14,2) NOT NULL,
    currency_code char(3) NOT NULL DEFAULT 'USD',
    authorized_at timestamptz,
    captured_at timestamptz,
    refunded_at timestamptz,
    failure_reason text,
    provider_response json,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE public.shipments
(
    shipment_id bigint PRIMARY KEY,
    order_id bigint NOT NULL
        REFERENCES public.orders(order_id),
    shipping_address_id bigint
        REFERENCES public.customer_addresses(address_id),
    carrier_name varchar(96),
    service_level varchar(96),
    tracking_number varchar(160) UNIQUE,
    shipment_status varchar(32) NOT NULL DEFAULT 'awaiting_fulfillment',
    package_count integer NOT NULL DEFAULT 1,
    weight_grams integer,
    shipped_at timestamptz,
    estimated_delivery_at timestamptz,
    delivered_at timestamptz,
    shipment_metadata json,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE public.audit_events
(
    audit_event_id bigint PRIMARY KEY,
    event_uuid uuid NOT NULL UNIQUE,
    actor_customer_id bigint
        REFERENCES public.customers(customer_id),
    actor_role varchar(96),
    event_type varchar(128) NOT NULL,
    entity_type varchar(128) NOT NULL,
    entity_id bigint,
    request_id varchar(160),
    source_ip_text varchar(64),
    user_agent text,
    event_payload json,
    occurred_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE INDEX IF NOT EXISTS customers_account_status_idx
    ON public.customers (account_status);

CREATE INDEX IF NOT EXISTS customers_registered_at_idx
    ON public.customers (registered_at);

CREATE INDEX IF NOT EXISTS customer_addresses_customer_id_idx
    ON public.customer_addresses (customer_id);

CREATE INDEX IF NOT EXISTS customer_addresses_country_code_idx
    ON public.customer_addresses (country_code);

CREATE INDEX IF NOT EXISTS products_category_name_idx
    ON public.products (category_name);

CREATE INDEX IF NOT EXISTS products_active_quantity_idx
    ON public.products (is_active, available_quantity);

CREATE INDEX IF NOT EXISTS orders_customer_id_idx
    ON public.orders (customer_id);

CREATE INDEX IF NOT EXISTS orders_status_placed_at_idx
    ON public.orders (order_status, placed_at);

CREATE INDEX IF NOT EXISTS orders_fulfillment_idx
    ON public.orders (order_status, fulfilled_at);

CREATE INDEX IF NOT EXISTS order_items_order_id_idx
    ON public.order_items (order_id);

CREATE INDEX IF NOT EXISTS order_items_product_id_idx
    ON public.order_items (product_id);

CREATE INDEX IF NOT EXISTS payments_order_id_idx
    ON public.payments (order_id);

CREATE INDEX IF NOT EXISTS payments_status_created_at_idx
    ON public.payments (payment_status, created_at);

CREATE INDEX IF NOT EXISTS shipments_order_id_idx
    ON public.shipments (order_id);

CREATE INDEX IF NOT EXISTS shipments_status_idx
    ON public.shipments (shipment_status);

CREATE INDEX IF NOT EXISTS audit_events_entity_idx
    ON public.audit_events (entity_type, entity_id);

CREATE INDEX IF NOT EXISTS audit_events_occurred_at_idx
    ON public.audit_events (occurred_at);

CREATE INDEX IF NOT EXISTS audit_events_actor_idx
    ON public.audit_events (actor_customer_id, occurred_at);

REVOKE ALL ON TABLE public.customers FROM PUBLIC;
REVOKE ALL ON TABLE public.customer_addresses FROM PUBLIC;
REVOKE ALL ON TABLE public.products FROM PUBLIC;
REVOKE ALL ON TABLE public.orders FROM PUBLIC;
REVOKE ALL ON TABLE public.order_items FROM PUBLIC;
REVOKE ALL ON TABLE public.payments FROM PUBLIC;
REVOKE ALL ON TABLE public.shipments FROM PUBLIC;
REVOKE ALL ON TABLE public.audit_events FROM PUBLIC;

GRANT USAGE ON SCHEMA public TO app_reader;
GRANT USAGE ON SCHEMA public TO app_writer;
GRANT USAGE ON SCHEMA public TO app_reporting;

GRANT SELECT ON TABLE public.customers TO app_reader;
GRANT SELECT ON TABLE public.customer_addresses TO app_reader;
GRANT SELECT ON TABLE public.products TO app_reader;
GRANT SELECT ON TABLE public.orders TO app_reader;
GRANT SELECT ON TABLE public.order_items TO app_reader;
GRANT SELECT ON TABLE public.payments TO app_reader;
GRANT SELECT ON TABLE public.shipments TO app_reader;
GRANT SELECT ON TABLE public.audit_events TO app_reader;

GRANT SELECT, INSERT, UPDATE ON TABLE public.customers TO app_writer;
GRANT SELECT, INSERT, UPDATE ON TABLE public.customer_addresses TO app_writer;
GRANT SELECT, INSERT, UPDATE ON TABLE public.products TO app_writer;
GRANT SELECT, INSERT, UPDATE ON TABLE public.orders TO app_writer;
GRANT SELECT, INSERT, UPDATE ON TABLE public.order_items TO app_writer;
GRANT SELECT, INSERT, UPDATE ON TABLE public.payments TO app_writer;
GRANT SELECT, INSERT, UPDATE ON TABLE public.shipments TO app_writer;
GRANT SELECT, INSERT ON TABLE public.audit_events TO app_writer;

GRANT SELECT ON TABLE public.customers TO app_reporting;
GRANT SELECT ON TABLE public.customer_addresses TO app_reporting;
GRANT SELECT ON TABLE public.products TO app_reporting;
GRANT SELECT ON TABLE public.orders TO app_reporting;
GRANT SELECT ON TABLE public.order_items TO app_reporting;
GRANT SELECT ON TABLE public.payments TO app_reporting;
GRANT SELECT ON TABLE public.shipments TO app_reporting;
GRANT SELECT ON TABLE public.audit_events TO app_reporting;

GRANT SELECT
ON TABLE public.orders, public.order_items, public.payments, public.shipments
TO app_reporting;

REVOKE INSERT, UPDATE, DELETE
ON TABLE public.customers, public.customer_addresses, public.products
FROM app_reader;

REVOKE INSERT, UPDATE, DELETE
ON TABLE public.orders, public.order_items, public.payments, public.shipments, public.audit_events
FROM app_reader;

REVOKE INSERT, UPDATE, DELETE
ON TABLE public.customers, public.customer_addresses, public.products, public.orders, public.order_items, public.payments, public.shipments, public.audit_events
FROM app_reporting;