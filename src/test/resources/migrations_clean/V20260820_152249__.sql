DROP VIEW IF EXISTS public.v_customer_order_summary;
DROP VIEW IF EXISTS public.v_product_inventory;
DROP TABLE IF EXISTS public.order_items;
DROP TABLE IF EXISTS public.orders;
DROP TABLE IF EXISTS public.account_preferences;
DROP TABLE IF EXISTS public.audit_events;
DROP TABLE IF EXISTS public.products;
DROP TABLE IF EXISTS public.customers;
DROP ROLE IF EXISTS reporting_reader;
DROP ROLE IF EXISTS application_writer;
DROP ROLE IF EXISTS migration_owner;

CREATE ROLE migration_owner
    LOGIN
    PASSWORD 'iAmAHighlySecure!Password!1'
    NOSUPERUSER
    NOCREATEDB
    NOCREATEROLE
    INHERIT
    NOREPLICATION;

CREATE ROLE application_writer
    LOGIN
    PASSWORD 'iAmAHighlySecure!Password!1'
    NOSUPERUSER
    NOCREATEDB
    NOCREATEROLE
    INHERIT
    NOREPLICATION;

CREATE ROLE reporting_reader
    LOGIN
    PASSWORD 'iAmAHighlySecure!Password!1'
    NOSUPERUSER
    NOCREATEDB
    NOCREATEROLE
    INHERIT
    NOREPLICATION;

CREATE TABLE public.customers
(
    customer_id bigserial PRIMARY KEY,
    external_reference varchar(80) NOT NULL UNIQUE,
    first_name varchar(120) NOT NULL,
    last_name varchar(120) NOT NULL,
    email_address varchar(320) NOT NULL UNIQUE,
    phone_number varchar(40),
    status varchar(24) NOT NULL DEFAULT 'active',
    marketing_opt_in boolean NOT NULL DEFAULT false,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT customers_status_allowed
        CHECK (status IN ('active', 'inactive', 'suspended')),
    CONSTRAINT customers_email_nonempty
        CHECK (length(btrim(email_address)) > 3)
);

CREATE TABLE public.products
(
    product_id bigserial PRIMARY KEY,
    sku varchar(64) NOT NULL UNIQUE,
    product_name varchar(240) NOT NULL,
    description text,
    unit_price numeric(14, 2) NOT NULL,
    currency_code char(3) NOT NULL DEFAULT 'USD',
    inventory_quantity integer NOT NULL DEFAULT 0,
    reorder_threshold integer NOT NULL DEFAULT 0,
    is_active boolean NOT NULL DEFAULT true,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT products_unit_price_positive
        CHECK (unit_price >= 0),
    CONSTRAINT products_inventory_nonnegative
        CHECK (inventory_quantity >= 0),
    CONSTRAINT products_reorder_nonnegative
        CHECK (reorder_threshold >= 0),
    CONSTRAINT products_currency_valid
        CHECK (currency_code ~ '^[A-Z]{3}$')
);

CREATE TABLE public.orders
(
    order_id bigserial PRIMARY KEY,
    customer_id bigint NOT NULL
        REFERENCES public.customers(customer_id),
    order_number varchar(48) NOT NULL UNIQUE,
    order_status varchar(32) NOT NULL DEFAULT 'pending',
    payment_status varchar(32) NOT NULL DEFAULT 'unpaid',
    shipping_address text NOT NULL,
    billing_address text NOT NULL,
    subtotal_amount numeric(14, 2) NOT NULL DEFAULT 0,
    tax_amount numeric(14, 2) NOT NULL DEFAULT 0,
    shipping_amount numeric(14, 2) NOT NULL DEFAULT 0,
    total_amount numeric(14, 2) NOT NULL DEFAULT 0,
    placed_at timestamptz,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT orders_status_allowed
        CHECK (order_status IN
            ('pending', 'confirmed', 'processing', 'shipped', 'completed', 'cancelled')),
    CONSTRAINT orders_payment_status_allowed
        CHECK (payment_status IN
            ('unpaid', 'authorized', 'paid', 'refunded', 'failed')),
    CONSTRAINT orders_subtotal_nonnegative
        CHECK (subtotal_amount >= 0),
    CONSTRAINT orders_tax_nonnegative
        CHECK (tax_amount >= 0),
    CONSTRAINT orders_shipping_nonnegative
        CHECK (shipping_amount >= 0),
    CONSTRAINT orders_total_nonnegative
        CHECK (total_amount >= 0)
);

CREATE TABLE public.order_items
(
    order_item_id bigserial PRIMARY KEY,
    order_id bigint NOT NULL
        REFERENCES public.orders(order_id)
        ON DELETE CASCADE,
    product_id bigint NOT NULL
        REFERENCES public.products(product_id),
    quantity integer NOT NULL,
    unit_price numeric(14, 2) NOT NULL,
    discount_amount numeric(14, 2) NOT NULL DEFAULT 0,
    line_total numeric(14, 2) NOT NULL,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT order_items_quantity_positive
        CHECK (quantity > 0),
    CONSTRAINT order_items_unit_price_nonnegative
        CHECK (unit_price >= 0),
    CONSTRAINT order_items_discount_nonnegative
        CHECK (discount_amount >= 0),
    CONSTRAINT order_items_line_total_nonnegative
        CHECK (line_total >= 0),
    CONSTRAINT order_items_order_product_unique
        UNIQUE (order_id, product_id)
);

CREATE TABLE public.audit_events
(
    audit_event_id bigserial PRIMARY KEY,
    event_identifier uuid NOT NULL UNIQUE,
    actor_role varchar(128) NOT NULL,
    event_type varchar(80) NOT NULL,
    entity_name varchar(128) NOT NULL,
    entity_identifier varchar(128) NOT NULL,
    event_payload text,
    request_identifier varchar(128),
    occurred_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    success boolean NOT NULL DEFAULT true,
    CONSTRAINT audit_events_event_type_nonempty
        CHECK (length(btrim(event_type)) > 0),
    CONSTRAINT audit_events_entity_name_nonempty
        CHECK (length(btrim(entity_name)) > 0)
);

CREATE TABLE public.account_preferences
(
    preference_id bigserial PRIMARY KEY,
    customer_id bigint NOT NULL UNIQUE
        REFERENCES public.customers(customer_id),
    preferred_language varchar(12) NOT NULL DEFAULT 'en',
    preferred_timezone varchar(80) NOT NULL DEFAULT 'UTC',
    invoice_delivery varchar(24) NOT NULL DEFAULT 'email',
    notification_enabled boolean NOT NULL DEFAULT true,
    preferences_text text,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT account_preferences_delivery_allowed
        CHECK (invoice_delivery IN ('email', 'postal', 'portal')),
    CONSTRAINT account_preferences_language_nonempty
        CHECK (length(btrim(preferred_language)) > 0),
    CONSTRAINT account_preferences_timezone_nonempty
        CHECK (length(btrim(preferred_timezone)) > 0)
);

CREATE INDEX customers_status_created_idx
    ON public.customers (status, created_at DESC);

CREATE INDEX customers_last_name_first_name_idx
    ON public.customers (last_name, first_name);

CREATE INDEX products_active_name_idx
    ON public.products (is_active, product_name);

CREATE INDEX products_inventory_reorder_idx
    ON public.products (inventory_quantity, reorder_threshold);

CREATE INDEX orders_customer_created_idx
    ON public.orders (customer_id, created_at DESC);

CREATE INDEX orders_status_placed_idx
    ON public.orders (order_status, placed_at DESC);

CREATE INDEX order_items_product_idx
    ON public.order_items (product_id);

CREATE INDEX audit_events_entity_time_idx
    ON public.audit_events (entity_name, entity_identifier, occurred_at DESC);

CREATE INDEX audit_events_actor_time_idx
    ON public.audit_events (actor_role, occurred_at DESC);

CREATE INDEX account_preferences_language_idx
    ON public.account_preferences (preferred_language);

CREATE VIEW public.v_customer_order_summary AS
SELECT
    c.customer_id,
    c.external_reference,
    c.first_name,
    c.last_name,
    c.email_address,
    c.status AS customer_status,
    count(DISTINCT o.order_id) AS order_count,
    count(oi.order_item_id) AS item_count,
    COALESCE(sum(oi.line_total), 0::numeric) AS item_value,
    COALESCE(sum(o.total_amount), 0::numeric) AS order_value,
    max(o.created_at) AS most_recent_order_at
FROM public.customers AS c
LEFT JOIN public.orders AS o
    ON o.customer_id = c.customer_id
LEFT JOIN public.order_items AS oi
    ON oi.order_id = o.order_id
GROUP BY
    c.customer_id,
    c.external_reference,
    c.first_name,
    c.last_name,
    c.email_address,
    c.status;

CREATE VIEW public.v_product_inventory AS
SELECT
    p.product_id,
    p.sku,
    p.product_name,
    p.inventory_quantity,
    p.reorder_threshold,
    p.is_active,
    CASE
        WHEN p.inventory_quantity = 0 THEN 'out_of_stock'
        WHEN p.inventory_quantity <= p.reorder_threshold THEN 'reorder_required'
        ELSE 'in_stock'
    END AS inventory_state,
    CASE
        WHEN p.inventory_quantity = 0 THEN true
        WHEN p.inventory_quantity <= p.reorder_threshold THEN true
        ELSE false
    END AS requires_attention
FROM public.products AS p;

GRANT USAGE ON SCHEMA public TO application_writer;
GRANT USAGE ON SCHEMA public TO reporting_reader;

GRANT SELECT, INSERT, UPDATE
    ON public.customers
    TO application_writer;

GRANT SELECT, INSERT, UPDATE
    ON public.products
    TO application_writer;

GRANT SELECT, INSERT, UPDATE
    ON public.orders
    TO application_writer;

GRANT SELECT, INSERT, UPDATE
    ON public.order_items
    TO application_writer;

GRANT SELECT, INSERT
    ON public.audit_events
    TO application_writer;

GRANT SELECT, INSERT, UPDATE
    ON public.account_preferences
    TO application_writer;

GRANT SELECT
    ON public.customers
    TO reporting_reader;

GRANT SELECT
    ON public.products
    TO reporting_reader;

GRANT SELECT
    ON public.orders
    TO reporting_reader;

GRANT SELECT
    ON public.order_items
    TO reporting_reader;

GRANT SELECT
    ON public.audit_events
    TO reporting_reader;

GRANT SELECT
    ON public.account_preferences
    TO reporting_reader;

GRANT SELECT
    ON public.v_customer_order_summary
    TO reporting_reader;

GRANT SELECT
    ON public.v_product_inventory
    TO reporting_reader;

GRANT USAGE, SELECT
    ON SEQUENCE public.customers_customer_id_seq
    TO application_writer;

GRANT USAGE, SELECT
    ON SEQUENCE public.products_product_id_seq
    TO application_writer;

GRANT USAGE, SELECT
    ON SEQUENCE public.orders_order_id_seq
    TO application_writer;

GRANT USAGE, SELECT
    ON SEQUENCE public.order_items_order_item_id_seq
    TO application_writer;

GRANT USAGE, SELECT
    ON SEQUENCE public.audit_events_audit_event_id_seq
    TO application_writer;

GRANT USAGE, SELECT
    ON SEQUENCE public.account_preferences_preference_id_seq
    TO application_writer;

REVOKE ALL PRIVILEGES
    ON public.v_customer_order_summary
    FROM application_writer;

REVOKE ALL PRIVILEGES
    ON public.v_product_inventory
    FROM application_writer;

GRANT ALL PRIVILEGES
    ON public.customers,
       public.products,
       public.orders,
       public.order_items,
       public.audit_events,
       public.account_preferences
    TO migration_owner;

GRANT ALL PRIVILEGES
    ON public.v_customer_order_summary,
       public.v_product_inventory
    TO migration_owner;