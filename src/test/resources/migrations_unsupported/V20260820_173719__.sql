DROP VIEW IF EXISTS public.customer_order_summary;
DROP VIEW IF EXISTS public.account_activity_summary;
DROP TABLE IF EXISTS public.order_items;
DROP TABLE IF EXISTS public.orders;
DROP TABLE IF EXISTS public.products;
DROP TABLE IF EXISTS public.customers;
DROP TABLE IF EXISTS public.accounts;
DROP TABLE IF EXISTS public.audit_events;
DROP SEQUENCE IF EXISTS public.order_items_id_seq;
DROP SEQUENCE IF EXISTS public.orders_id_seq;
DROP SEQUENCE IF EXISTS public.products_id_seq;
DROP SEQUENCE IF EXISTS public.customers_id_seq;
DROP SEQUENCE IF EXISTS public.accounts_id_seq;
DROP SEQUENCE IF EXISTS public.audit_events_id_seq;
DROP ROLE IF EXISTS app_readonly;
DROP ROLE IF EXISTS app_writer;
DROP ROLE IF EXISTS app_service;

CREATE ROLE app_readonly NOLOGIN;
CREATE ROLE app_writer NOLOGIN;
CREATE ROLE app_service LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

CREATE SEQUENCE public.accounts_id_seq
    AS bigint
    START WITH 1000
    INCREMENT BY 1
    MINVALUE 1
    NO MAXVALUE
    CACHE 20;

CREATE SEQUENCE public.customers_id_seq
    AS bigint
    START WITH 1000
    INCREMENT BY 1
    MINVALUE 1
    NO MAXVALUE
    CACHE 20;

CREATE SEQUENCE public.products_id_seq
    AS bigint
    START WITH 1000
    INCREMENT BY 1
    MINVALUE 1
    NO MAXVALUE
    CACHE 20;

CREATE SEQUENCE public.orders_id_seq
    AS bigint
    START WITH 1000
    INCREMENT BY 1
    MINVALUE 1
    NO MAXVALUE
    CACHE 20;

CREATE SEQUENCE public.order_items_id_seq
    AS bigint
    START WITH 1000
    INCREMENT BY 1
    MINVALUE 1
    NO MAXVALUE
    CACHE 20;

CREATE SEQUENCE public.audit_events_id_seq
    AS bigint
    START WITH 1000
    INCREMENT BY 1
    MINVALUE 1
    NO MAXVALUE
    CACHE 20;

CREATE TABLE public.accounts (
    account_id bigint NOT NULL DEFAULT nextval('public.accounts_id_seq'),
    account_code character varying(40) NOT NULL,
    account_name character varying(160) NOT NULL,
    billing_email character varying(320) NOT NULL,
    status character varying(24) NOT NULL DEFAULT 'active',
    credit_limit numeric(14,2) NOT NULL DEFAULT 0.00,
    preferences text NOT NULL DEFAULT '{}',
    created_at timestamp with time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at timestamp with time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT accounts_pkey PRIMARY KEY (account_id),
    CONSTRAINT accounts_code_key UNIQUE (account_code),
    CONSTRAINT accounts_email_key UNIQUE (billing_email),
    CONSTRAINT accounts_status_check CHECK (status IN ('active', 'suspended', 'closed')),
    CONSTRAINT accounts_credit_limit_check CHECK (credit_limit >= 0),
    CONSTRAINT accounts_name_check CHECK (length(btrim(account_name)) >= 2)
);

CREATE TABLE public.customers (
    customer_id bigint NOT NULL DEFAULT nextval('public.customers_id_seq'),
    account_id bigint NOT NULL,
    external_reference character varying(80) NOT NULL,
    first_name character varying(100) NOT NULL,
    last_name character varying(100) NOT NULL,
    email character varying(320) NOT NULL,
    phone_number character varying(40),
    customer_status character varying(24) NOT NULL DEFAULT 'prospect',
    registered_at timestamp with time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
    last_contacted_at timestamp with time zone,
    CONSTRAINT customers_pkey PRIMARY KEY (customer_id),
    CONSTRAINT customers_account_reference_key UNIQUE (account_id, external_reference),
    CONSTRAINT customers_email_key UNIQUE (email),
    CONSTRAINT customers_status_check CHECK (customer_status IN ('prospect', 'active', 'inactive')),
    CONSTRAINT customers_name_check CHECK (
        length(btrim(first_name)) > 0
        AND length(btrim(last_name)) > 0
    ),
    CONSTRAINT customers_contact_date_check CHECK (
        last_contacted_at IS NULL
        OR last_contacted_at >= registered_at
    ),
    CONSTRAINT customers_account_fkey
        FOREIGN KEY (account_id)
        REFERENCES public.accounts (account_id)
        ON UPDATE CASCADE
        ON DELETE CASCADE
);

CREATE TABLE public.products (
    product_id bigint NOT NULL DEFAULT nextval('public.products_id_seq'),
    product_code character varying(50) NOT NULL,
    product_name character varying(200) NOT NULL,
    description text,
    unit_price numeric(14,2) NOT NULL,
    tax_rate numeric(6,3) NOT NULL DEFAULT 0.000,
    inventory_quantity integer NOT NULL DEFAULT 0,
    product_status character varying(24) NOT NULL DEFAULT 'available',
    metadata text NOT NULL DEFAULT '{}',
    created_at timestamp with time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT products_pkey PRIMARY KEY (product_id),
    CONSTRAINT products_code_key UNIQUE (product_code),
    CONSTRAINT products_price_check CHECK (unit_price >= 0),
    CONSTRAINT products_tax_rate_check CHECK (tax_rate >= 0 AND tax_rate <= 100),
    CONSTRAINT products_inventory_check CHECK (inventory_quantity >= 0),
    CONSTRAINT products_status_check CHECK (product_status IN ('available', 'discontinued', 'archived')),
    CONSTRAINT products_name_check CHECK (length(btrim(product_name)) >= 2)
);

CREATE TABLE public.orders (
    order_id bigint NOT NULL DEFAULT nextval('public.orders_id_seq'),
    account_id bigint NOT NULL,
    customer_id bigint NOT NULL,
    order_number character varying(50) NOT NULL,
    order_status character varying(24) NOT NULL DEFAULT 'draft',
    currency_code character varying(3) NOT NULL DEFAULT 'USD',
    subtotal numeric(14,2) NOT NULL DEFAULT 0.00,
    tax_total numeric(14,2) NOT NULL DEFAULT 0.00,
    discount_total numeric(14,2) NOT NULL DEFAULT 0.00,
    grand_total numeric(14,2) NOT NULL DEFAULT 0.00,
    placed_at timestamp with time zone,
    fulfilled_at timestamp with time zone,
    created_at timestamp with time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT orders_pkey PRIMARY KEY (order_id),
    CONSTRAINT orders_number_key UNIQUE (order_number),
    CONSTRAINT orders_status_check CHECK (order_status IN ('draft', 'placed', 'paid', 'fulfilled', 'cancelled')),
    CONSTRAINT orders_currency_check CHECK (currency_code ~ '^[A-Z]{3}$'),
    CONSTRAINT orders_subtotal_check CHECK (subtotal >= 0),
    CONSTRAINT orders_tax_check CHECK (tax_total >= 0),
    CONSTRAINT orders_discount_check CHECK (discount_total >= 0),
    CONSTRAINT orders_total_check CHECK (grand_total = subtotal + tax_total - discount_total),
    CONSTRAINT orders_dates_check CHECK (
        fulfilled_at IS NULL
        OR placed_at IS NOT NULL
        AND fulfilled_at >= placed_at
    ),
    CONSTRAINT orders_account_fkey
        FOREIGN KEY (account_id)
        REFERENCES public.accounts (account_id)
        ON UPDATE CASCADE
        ON DELETE CASCADE,
    CONSTRAINT orders_customer_fkey
        FOREIGN KEY (customer_id)
        REFERENCES public.customers (customer_id)
        ON UPDATE CASCADE
        ON DELETE CASCADE
);

CREATE TABLE public.order_items (
    order_item_id bigint NOT NULL DEFAULT nextval('public.order_items_id_seq'),
    order_id bigint NOT NULL,
    product_id bigint NOT NULL,
    quantity integer NOT NULL,
    unit_price numeric(14,2) NOT NULL,
    discount_amount numeric(14,2) NOT NULL DEFAULT 0.00,
    line_total numeric(14,2) NOT NULL,
    notes text,
    CONSTRAINT order_items_pkey PRIMARY KEY (order_item_id),
    CONSTRAINT order_items_order_product_key UNIQUE (order_id, product_id),
    CONSTRAINT order_items_quantity_check CHECK (quantity > 0),
    CONSTRAINT order_items_price_check CHECK (unit_price >= 0),
    CONSTRAINT order_items_discount_check CHECK (discount_amount >= 0),
    CONSTRAINT order_items_total_check CHECK (
        line_total = (quantity::numeric * unit_price) - discount_amount
        AND line_total >= 0
    ),
    CONSTRAINT order_items_order_fkey
        FOREIGN KEY (order_id)
        REFERENCES public.orders (order_id)
        ON UPDATE CASCADE
        ON DELETE CASCADE,
    CONSTRAINT order_items_product_fkey
        FOREIGN KEY (product_id)
        REFERENCES public.products (product_id)
        ON UPDATE CASCADE
        ON DELETE RESTRICT
);

CREATE TABLE public.audit_events (
    audit_event_id bigint NOT NULL DEFAULT nextval('public.audit_events_id_seq'),
    account_id bigint,
    event_type character varying(80) NOT NULL,
    entity_name character varying(80) NOT NULL,
    entity_identifier character varying(120) NOT NULL,
    event_payload text NOT NULL DEFAULT '{}',
    actor_name character varying(160) NOT NULL DEFAULT CURRENT_USER,
    occurred_at timestamp with time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT audit_events_pkey PRIMARY KEY (audit_event_id),
    CONSTRAINT audit_events_type_check CHECK (length(btrim(event_type)) > 0),
    CONSTRAINT audit_events_entity_check CHECK (length(btrim(entity_name)) > 0),
    CONSTRAINT audit_events_account_fkey
        FOREIGN KEY (account_id)
        REFERENCES public.accounts (account_id)
        ON UPDATE CASCADE
        ON DELETE SET NULL
);

CREATE INDEX accounts_status_created_idx
    ON public.accounts (status, created_at DESC);

CREATE INDEX customers_account_status_idx
    ON public.customers (account_id, customer_status);

CREATE INDEX customers_last_contact_idx
    ON public.customers (last_contacted_at DESC NULLS LAST);

CREATE INDEX products_status_name_idx
    ON public.products (product_status, product_name);

CREATE INDEX orders_account_status_date_idx
    ON public.orders (account_id, order_status, created_at DESC);

CREATE INDEX orders_customer_date_idx
    ON public.orders (customer_id, created_at DESC);

CREATE INDEX order_items_product_idx
    ON public.order_items (product_id);

CREATE INDEX audit_events_account_time_idx
    ON public.audit_events (account_id, occurred_at DESC);

CREATE INDEX audit_events_entity_lookup_idx
    ON public.audit_events (entity_name, entity_identifier, occurred_at DESC);

CREATE VIEW public.customer_order_summary AS
SELECT
    c.customer_id,
    c.account_id,
    c.external_reference,
    c.first_name,
    c.last_name,
    c.email,
    c.customer_status,
    count(o.order_id)::bigint AS order_count,
    count(o.order_id) FILTER (WHERE o.order_status = 'fulfilled')::bigint AS fulfilled_order_count,
    coalesce(sum(o.grand_total) FILTER (WHERE o.order_status <> 'cancelled'), 0.00)::numeric(14,2) AS lifetime_value,
    max(o.placed_at) AS last_order_placed_at,
    coalesce(
        round(
            (
                coalesce(sum(o.grand_total) FILTER (WHERE o.order_status <> 'cancelled'), 0.00)
                / NULLIF(count(o.order_id) FILTER (WHERE o.order_status <> 'cancelled'), 0)
            )::numeric,
            2
        ),
        0.00
    )::numeric(14,2) AS average_order_value
FROM public.customers AS c
LEFT JOIN public.orders AS o
    ON o.customer_id = c.customer_id
GROUP BY
    c.customer_id,
    c.account_id,
    c.external_reference,
    c.first_name,
    c.last_name,
    c.email,
    c.customer_status;

CREATE VIEW public.account_activity_summary AS
SELECT
    a.account_id,
    a.account_code,
    a.account_name,
    a.status,
    count(DISTINCT c.customer_id)::bigint AS customer_count,
    count(DISTINCT o.order_id)::bigint AS order_count,
    coalesce(sum(o.grand_total) FILTER (WHERE o.order_status IN ('paid', 'fulfilled')), 0.00)::numeric(14,2) AS realized_revenue,
    coalesce(sum(o.grand_total) FILTER (WHERE o.order_status = 'draft'), 0.00)::numeric(14,2) AS draft_value,
    max(o.created_at) AS latest_order_at,
    max(ae.occurred_at) AS latest_audit_event_at
FROM public.accounts AS a
LEFT JOIN public.customers AS c
    ON c.account_id = a.account_id
LEFT JOIN public.orders AS o
    ON o.account_id = a.account_id
LEFT JOIN public.audit_events AS ae
    ON ae.account_id = a.account_id
GROUP BY
    a.account_id,
    a.account_code,
    a.account_name,
    a.status;

REVOKE ALL ON TABLE public.accounts FROM PUBLIC;
REVOKE ALL ON TABLE public.customers FROM PUBLIC;
REVOKE ALL ON TABLE public.products FROM PUBLIC;
REVOKE ALL ON TABLE public.orders FROM PUBLIC;
REVOKE ALL ON TABLE public.order_items FROM PUBLIC;
REVOKE ALL ON TABLE public.audit_events FROM PUBLIC;
REVOKE ALL ON TABLE public.customer_order_summary FROM PUBLIC;
REVOKE ALL ON TABLE public.account_activity_summary FROM PUBLIC;

GRANT USAGE ON SCHEMA public TO app_readonly;
GRANT USAGE ON SCHEMA public TO app_writer;
GRANT USAGE ON SCHEMA public TO app_service;

GRANT SELECT ON TABLE public.accounts TO app_readonly;
GRANT SELECT ON TABLE public.customers TO app_readonly;
GRANT SELECT ON TABLE public.products TO app_readonly;
GRANT SELECT ON TABLE public.orders TO app_readonly;
GRANT SELECT ON TABLE public.order_items TO app_readonly;
GRANT SELECT ON TABLE public.audit_events TO app_readonly;
GRANT SELECT ON TABLE public.customer_order_summary TO app_readonly;
GRANT SELECT ON TABLE public.account_activity_summary TO app_readonly;

GRANT SELECT, INSERT, UPDATE ON TABLE public.accounts TO app_writer;
GRANT SELECT, INSERT, UPDATE ON TABLE public.customers TO app_writer;
GRANT SELECT, INSERT, UPDATE ON TABLE public.products TO app_writer;
GRANT SELECT, INSERT, UPDATE ON TABLE public.orders TO app_writer;
GRANT SELECT, INSERT, UPDATE ON TABLE public.order_items TO app_writer;
GRANT SELECT, INSERT ON TABLE public.audit_events TO app_writer;

GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE public.accounts TO app_service;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE public.customers TO app_service;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE public.products TO app_service;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE public.orders TO app_service;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE public.order_items TO app_service;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE public.audit_events TO app_service;
GRANT SELECT ON TABLE public.customer_order_summary TO app_service;
GRANT SELECT ON TABLE public.account_activity_summary TO app_service;

GRANT USAGE, SELECT ON SEQUENCE public.accounts_id_seq TO app_writer;
GRANT USAGE, SELECT ON SEQUENCE public.customers_id_seq TO app_writer;
GRANT USAGE, SELECT ON SEQUENCE public.products_id_seq TO app_writer;
GRANT USAGE, SELECT ON SEQUENCE public.orders_id_seq TO app_writer;
GRANT USAGE, SELECT ON SEQUENCE public.order_items_id_seq TO app_writer;
GRANT USAGE, SELECT ON SEQUENCE public.audit_events_id_seq TO app_writer;

GRANT USAGE, SELECT ON SEQUENCE public.accounts_id_seq TO app_service;
GRANT USAGE, SELECT ON SEQUENCE public.customers_id_seq TO app_service;
GRANT USAGE, SELECT ON SEQUENCE public.products_id_seq TO app_service;
GRANT USAGE, SELECT ON SEQUENCE public.orders_id_seq TO app_service;
GRANT USAGE, SELECT ON SEQUENCE public.order_items_id_seq TO app_service;
GRANT USAGE, SELECT ON SEQUENCE public.audit_events_id_seq TO app_service;

ALTER SEQUENCE public.accounts_id_seq OWNED BY public.accounts.account_id;
ALTER SEQUENCE public.customers_id_seq OWNED BY public.customers.customer_id;
ALTER SEQUENCE public.products_id_seq OWNED BY public.products.product_id;
ALTER SEQUENCE public.orders_id_seq OWNED BY public.orders.order_id;
ALTER SEQUENCE public.order_items_id_seq OWNED BY public.order_items.order_item_id;
ALTER SEQUENCE public.audit_events_id_seq OWNED BY public.audit_events.audit_event_id;