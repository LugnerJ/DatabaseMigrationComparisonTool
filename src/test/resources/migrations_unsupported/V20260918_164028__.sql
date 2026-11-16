DROP VIEW IF EXISTS public.customer_order_summary;
DROP VIEW IF EXISTS public.account_activity_report;

DROP TABLE IF EXISTS public.audit_events;
DROP TABLE IF EXISTS public.order_items;
DROP TABLE IF EXISTS public.orders;
DROP TABLE IF EXISTS public.products;
DROP TABLE IF EXISTS public.categories;
DROP TABLE IF EXISTS public.customer_addresses;
DROP TABLE IF EXISTS public.customers;
DROP TABLE IF EXISTS public.accounts;

DROP SEQUENCE IF EXISTS public.audit_events_id_seq;
DROP SEQUENCE IF EXISTS public.order_items_id_seq;
DROP SEQUENCE IF EXISTS public.orders_id_seq;
DROP SEQUENCE IF EXISTS public.products_id_seq;
DROP SEQUENCE IF EXISTS public.categories_id_seq;
DROP SEQUENCE IF EXISTS public.customer_addresses_id_seq;
DROP SEQUENCE IF EXISTS public.customers_id_seq;
DROP SEQUENCE IF EXISTS public.accounts_id_seq;

DROP ROLE IF EXISTS reporting_user;
DROP ROLE IF EXISTS application_user;
DROP ROLE IF EXISTS migration_owner;

CREATE ROLE migration_owner
    LOGIN
    PASSWORD 'iAmAHighlySecure!Password!1'
    NOSUPERUSER
    NOCREATEDB
    NOCREATEROLE
    INHERIT
    NOREPLICATION
    NOBYPASSRLS;

CREATE ROLE application_user
    LOGIN
    PASSWORD 'iAmAHighlySecure!Password!1'
    NOSUPERUSER
    NOCREATEDB
    NOCREATEROLE
    INHERIT
    NOREPLICATION
    NOBYPASSRLS;

CREATE ROLE reporting_user
    LOGIN
    PASSWORD 'iAmAHighlySecure!Password!1'
    NOSUPERUSER
    NOCREATEDB
    NOCREATEROLE
    INHERIT
    NOREPLICATION
    NOBYPASSRLS;

CREATE SEQUENCE public.accounts_id_seq
    AS bigint
    START WITH 1000
    INCREMENT BY 1
    MINVALUE 1
    NO MAXVALUE
    CACHE 50;

CREATE SEQUENCE public.customers_id_seq
    AS bigint
    START WITH 1000
    INCREMENT BY 1
    MINVALUE 1
    NO MAXVALUE
    CACHE 50;

CREATE SEQUENCE public.customer_addresses_id_seq
    AS bigint
    START WITH 1000
    INCREMENT BY 1
    MINVALUE 1
    NO MAXVALUE
    CACHE 50;

CREATE SEQUENCE public.categories_id_seq
    AS bigint
    START WITH 1000
    INCREMENT BY 1
    MINVALUE 1
    NO MAXVALUE
    CACHE 50;

CREATE SEQUENCE public.products_id_seq
    AS bigint
    START WITH 1000
    INCREMENT BY 1
    MINVALUE 1
    NO MAXVALUE
    CACHE 50;

CREATE SEQUENCE public.orders_id_seq
    AS bigint
    START WITH 1000
    INCREMENT BY 1
    MINVALUE 1
    NO MAXVALUE
    CACHE 50;

CREATE SEQUENCE public.order_items_id_seq
    AS bigint
    START WITH 1000
    INCREMENT BY 1
    MINVALUE 1
    NO MAXVALUE
    CACHE 50;

CREATE SEQUENCE public.audit_events_id_seq
    AS bigint
    START WITH 1000
    INCREMENT BY 1
    MINVALUE 1
    NO MAXVALUE
    CACHE 50;

CREATE TABLE public.accounts (
    account_id bigint NOT NULL DEFAULT nextval('public.accounts_id_seq'),
    account_code character varying(40) NOT NULL,
    account_name character varying(160) NOT NULL,
    account_status character varying(24) NOT NULL DEFAULT 'active',
    billing_email character varying(320),
    timezone_name character varying(80) NOT NULL DEFAULT 'UTC',
    metadata_text text,
    created_at timestamp with time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at timestamp with time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT accounts_pkey PRIMARY KEY (account_id),
    CONSTRAINT accounts_account_code_key UNIQUE (account_code),
    CONSTRAINT accounts_status_check CHECK (account_status IN ('active', 'suspended', 'closed')),
    CONSTRAINT accounts_name_check CHECK (length(btrim(account_name)) BETWEEN 2 AND 160),
    CONSTRAINT accounts_timezone_check CHECK (length(btrim(timezone_name)) BETWEEN 1 AND 80)
);

CREATE TABLE public.customers (
    customer_id bigint NOT NULL DEFAULT nextval('public.customers_id_seq'),
    account_id bigint NOT NULL,
    external_reference character varying(100),
    first_name character varying(100) NOT NULL,
    last_name character varying(100) NOT NULL,
    email_address character varying(320) NOT NULL,
    phone_number character varying(40),
    customer_status character varying(24) NOT NULL DEFAULT 'active',
    marketing_opt_in boolean NOT NULL DEFAULT false,
    registered_at timestamp with time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
    last_seen_at timestamp with time zone,
    CONSTRAINT customers_pkey PRIMARY KEY (customer_id),
    CONSTRAINT customers_account_reference_key UNIQUE (account_id, external_reference),
    CONSTRAINT customers_account_fk FOREIGN KEY (account_id) REFERENCES public.accounts(account_id),
    CONSTRAINT customers_status_check CHECK (customer_status IN ('active', 'inactive', 'blocked')),
    CONSTRAINT customers_email_check CHECK (position('@' IN email_address) > 1),
    CONSTRAINT customers_name_check CHECK (length(btrim(first_name)) > 0 AND length(btrim(last_name)) > 0)
);

CREATE TABLE public.customer_addresses (
    address_id bigint NOT NULL DEFAULT nextval('public.customer_addresses_id_seq'),
    customer_id bigint NOT NULL,
    address_label character varying(40) NOT NULL DEFAULT 'primary',
    recipient_name character varying(200) NOT NULL,
    address_line_one character varying(200) NOT NULL,
    address_line_two character varying(200),
    city_name character varying(100) NOT NULL,
    region_name character varying(100),
    postal_code character varying(30) NOT NULL,
    country_code character(2) NOT NULL,
    is_default boolean NOT NULL DEFAULT false,
    created_at timestamp with time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT customer_addresses_pkey PRIMARY KEY (address_id),
    CONSTRAINT customer_addresses_customer_fk FOREIGN KEY (customer_id) REFERENCES public.customers(customer_id),
    CONSTRAINT customer_addresses_country_check CHECK (country_code = upper(country_code)),
    CONSTRAINT customer_addresses_label_check CHECK (length(btrim(address_label)) > 0)
);

CREATE TABLE public.categories (
    category_id bigint NOT NULL DEFAULT nextval('public.categories_id_seq'),
    category_code character varying(50) NOT NULL,
    category_name character varying(140) NOT NULL,
    parent_category_id bigint,
    category_description text,
    display_order integer NOT NULL DEFAULT 0,
    is_visible boolean NOT NULL DEFAULT true,
    created_at timestamp with time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT categories_pkey PRIMARY KEY (category_id),
    CONSTRAINT categories_code_key UNIQUE (category_code),
    CONSTRAINT categories_name_key UNIQUE (category_name),
    CONSTRAINT categories_parent_fk FOREIGN KEY (parent_category_id) REFERENCES public.categories(category_id),
    CONSTRAINT categories_order_check CHECK (display_order >= 0)
);

CREATE TABLE public.products (
    product_id bigint NOT NULL DEFAULT nextval('public.products_id_seq'),
    category_id bigint NOT NULL,
    product_sku character varying(80) NOT NULL,
    product_name character varying(200) NOT NULL,
    product_description text,
    unit_price numeric(14,2) NOT NULL,
    currency_code character(3) NOT NULL DEFAULT 'USD',
    available_quantity integer NOT NULL DEFAULT 0,
    reorder_threshold integer NOT NULL DEFAULT 0,
    product_status character varying(24) NOT NULL DEFAULT 'available',
    launched_at timestamp with time zone,
    discontinued_at timestamp with time zone,
    created_at timestamp with time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at timestamp with time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT products_pkey PRIMARY KEY (product_id),
    CONSTRAINT products_sku_key UNIQUE (product_sku),
    CONSTRAINT products_category_fk FOREIGN KEY (category_id) REFERENCES public.categories(category_id),
    CONSTRAINT products_price_check CHECK (unit_price >= 0),
    CONSTRAINT products_quantity_check CHECK (available_quantity >= 0 AND reorder_threshold >= 0),
    CONSTRAINT products_status_check CHECK (product_status IN ('available', 'hidden', 'discontinued')),
    CONSTRAINT products_dates_check CHECK (discontinued_at IS NULL OR launched_at IS NULL OR discontinued_at >= launched_at)
);

CREATE TABLE public.orders (
    order_id bigint NOT NULL DEFAULT nextval('public.orders_id_seq'),
    account_id bigint NOT NULL,
    customer_id bigint NOT NULL,
    shipping_address_id bigint,
    order_number character varying(40) NOT NULL,
    order_status character varying(24) NOT NULL DEFAULT 'pending',
    subtotal_amount numeric(14,2) NOT NULL DEFAULT 0,
    discount_amount numeric(14,2) NOT NULL DEFAULT 0,
    tax_amount numeric(14,2) NOT NULL DEFAULT 0,
    shipping_amount numeric(14,2) NOT NULL DEFAULT 0,
    total_amount numeric(14,2) NOT NULL DEFAULT 0,
    currency_code character(3) NOT NULL DEFAULT 'USD',
    placed_at timestamp with time zone,
    fulfilled_at timestamp with time zone,
    cancelled_at timestamp with time zone,
    created_at timestamp with time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at timestamp with time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT orders_pkey PRIMARY KEY (order_id),
    CONSTRAINT orders_number_key UNIQUE (order_number),
    CONSTRAINT orders_account_fk FOREIGN KEY (account_id) REFERENCES public.accounts(account_id),
    CONSTRAINT orders_customer_fk FOREIGN KEY (customer_id) REFERENCES public.customers(customer_id),
    CONSTRAINT orders_address_fk FOREIGN KEY (shipping_address_id) REFERENCES public.customer_addresses(address_id),
    CONSTRAINT orders_amounts_check CHECK (subtotal_amount >= 0 AND discount_amount >= 0 AND tax_amount >= 0 AND shipping_amount >= 0 AND total_amount >= 0),
    CONSTRAINT orders_total_check CHECK (total_amount = subtotal_amount - discount_amount + tax_amount + shipping_amount),
    CONSTRAINT orders_status_check CHECK (order_status IN ('pending', 'paid', 'fulfilled', 'cancelled', 'refunded'))
);

CREATE TABLE public.order_items (
    order_item_id bigint NOT NULL DEFAULT nextval('public.order_items_id_seq'),
    order_id bigint NOT NULL,
    product_id bigint NOT NULL,
    quantity integer NOT NULL,
    unit_price numeric(14,2) NOT NULL,
    discount_amount numeric(14,2) NOT NULL DEFAULT 0,
    line_total numeric(14,2) NOT NULL,
    item_notes text,
    created_at timestamp with time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT order_items_pkey PRIMARY KEY (order_item_id),
    CONSTRAINT order_items_order_fk FOREIGN KEY (order_id) REFERENCES public.orders(order_id),
    CONSTRAINT order_items_product_fk FOREIGN KEY (product_id) REFERENCES public.products(product_id),
    CONSTRAINT order_items_quantity_check CHECK (quantity > 0),
    CONSTRAINT order_items_price_check CHECK (unit_price >= 0 AND discount_amount >= 0 AND line_total >= 0),
    CONSTRAINT order_items_total_check CHECK (line_total = (quantity * unit_price) - discount_amount)
);

CREATE TABLE public.audit_events (
    audit_event_id bigint NOT NULL DEFAULT nextval('public.audit_events_id_seq'),
    account_id bigint,
    actor_name character varying(160) NOT NULL,
    event_type character varying(80) NOT NULL,
    entity_type character varying(80) NOT NULL,
    entity_identifier character varying(120),
    event_message text NOT NULL,
    source_ip_text character varying(64),
    event_details text,
    occurred_at timestamp with time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT audit_events_pkey PRIMARY KEY (audit_event_id),
    CONSTRAINT audit_events_account_fk FOREIGN KEY (account_id) REFERENCES public.accounts(account_id),
    CONSTRAINT audit_events_message_check CHECK (length(btrim(event_message)) > 0),
    CONSTRAINT audit_events_type_check CHECK (length(btrim(event_type)) > 0 AND length(btrim(entity_type)) > 0)
);

CREATE INDEX customers_account_id_idx
    ON public.customers (account_id);

CREATE INDEX customers_email_address_idx
    ON public.customers (lower(email_address));

CREATE INDEX customer_addresses_customer_id_idx
    ON public.customer_addresses (customer_id, is_default);

CREATE INDEX categories_parent_category_id_idx
    ON public.categories (parent_category_id);

CREATE INDEX products_category_status_idx
    ON public.products (category_id, product_status);

CREATE INDEX products_name_search_idx
    ON public.products (lower(product_name));

CREATE INDEX orders_account_status_created_idx
    ON public.orders (account_id, order_status, created_at DESC);

CREATE INDEX orders_customer_created_idx
    ON public.orders (customer_id, created_at DESC);

CREATE INDEX order_items_order_id_idx
    ON public.order_items (order_id);

CREATE INDEX order_items_product_id_idx
    ON public.order_items (product_id);

CREATE INDEX audit_events_account_occurred_idx
    ON public.audit_events (account_id, occurred_at DESC);

CREATE INDEX audit_events_entity_lookup_idx
    ON public.audit_events (entity_type, entity_identifier, occurred_at DESC);

CREATE VIEW public.customer_order_summary AS
SELECT
    c.customer_id,
    c.account_id,
    c.first_name,
    c.last_name,
    c.email_address,
    count(DISTINCT o.order_id) AS order_count,
    COALESCE(sum(o.total_amount) FILTER (WHERE o.order_status <> 'cancelled'), 0::numeric) AS lifetime_value,
    max(o.created_at) AS last_order_at
FROM public.customers AS c
LEFT JOIN public.orders AS o
    ON o.customer_id = c.customer_id
GROUP BY
    c.customer_id,
    c.account_id,
    c.first_name,
    c.last_name,
    c.email_address;

CREATE VIEW public.account_activity_report AS
SELECT
    a.account_id,
    a.account_code,
    a.account_name,
    count(DISTINCT c.customer_id) AS customer_count,
    count(DISTINCT o.order_id) AS order_count,
    COALESCE(sum(o.total_amount) FILTER (WHERE o.order_status IN ('paid', 'fulfilled')), 0::numeric) AS realized_revenue,
    max(GREATEST(a.updated_at, c.registered_at, o.updated_at)) AS most_recent_activity
FROM public.accounts AS a
LEFT JOIN public.customers AS c
    ON c.account_id = a.account_id
LEFT JOIN public.orders AS o
    ON o.account_id = a.account_id
GROUP BY
    a.account_id,
    a.account_code,
    a.account_name;

REVOKE ALL ON TABLE public.accounts FROM PUBLIC;
REVOKE ALL ON TABLE public.customers FROM PUBLIC;
REVOKE ALL ON TABLE public.customer_addresses FROM PUBLIC;
REVOKE ALL ON TABLE public.categories FROM PUBLIC;
REVOKE ALL ON TABLE public.products FROM PUBLIC;
REVOKE ALL ON TABLE public.orders FROM PUBLIC;
REVOKE ALL ON TABLE public.order_items FROM PUBLIC;
REVOKE ALL ON TABLE public.audit_events FROM PUBLIC;
REVOKE ALL ON TABLE public.customer_order_summary FROM PUBLIC;
REVOKE ALL ON TABLE public.account_activity_report FROM PUBLIC;

GRANT USAGE ON SCHEMA public TO application_user;
GRANT USAGE ON SCHEMA public TO reporting_user;

GRANT SELECT, INSERT, UPDATE ON public.accounts TO application_user;
GRANT SELECT, INSERT, UPDATE ON public.customers TO application_user;
GRANT SELECT, INSERT, UPDATE ON public.customer_addresses TO application_user;
GRANT SELECT, INSERT, UPDATE ON public.categories TO application_user;
GRANT SELECT, INSERT, UPDATE ON public.products TO application_user;
GRANT SELECT, INSERT, UPDATE ON public.orders TO application_user;
GRANT SELECT, INSERT, UPDATE ON public.order_items TO application_user;
GRANT INSERT ON public.audit_events TO application_user;

GRANT SELECT ON public.accounts TO reporting_user;
GRANT SELECT ON public.customers TO reporting_user;
GRANT SELECT ON public.customer_addresses TO reporting_user;
GRANT SELECT ON public.categories TO reporting_user;
GRANT SELECT ON public.products TO reporting_user;
GRANT SELECT ON public.orders TO reporting_user;
GRANT SELECT ON public.order_items TO reporting_user;
GRANT SELECT ON public.audit_events TO reporting_user;
GRANT SELECT ON public.customer_order_summary TO reporting_user;
GRANT SELECT ON public.account_activity_report TO reporting_user;

GRANT USAGE, SELECT ON SEQUENCE public.accounts_id_seq TO application_user;
GRANT USAGE, SELECT ON SEQUENCE public.customers_id_seq TO application_user;
GRANT USAGE, SELECT ON SEQUENCE public.customer_addresses_id_seq TO application_user;
GRANT USAGE, SELECT ON SEQUENCE public.categories_id_seq TO application_user;
GRANT USAGE, SELECT ON SEQUENCE public.products_id_seq TO application_user;
GRANT USAGE, SELECT ON SEQUENCE public.orders_id_seq TO application_user;
GRANT USAGE, SELECT ON SEQUENCE public.order_items_id_seq TO application_user;
GRANT USAGE, SELECT ON SEQUENCE public.audit_events_id_seq TO application_user;

GRANT SELECT ON ALL TABLES IN SCHEMA public TO migration_owner;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO migration_owner;

ALTER TABLE public.accounts OWNER TO migration_owner;
ALTER TABLE public.customers OWNER TO migration_owner;
ALTER TABLE public.customer_addresses OWNER TO migration_owner;
ALTER TABLE public.categories OWNER TO migration_owner;
ALTER TABLE public.products OWNER TO migration_owner;
ALTER TABLE public.orders OWNER TO migration_owner;
ALTER TABLE public.order_items OWNER TO migration_owner;
ALTER TABLE public.audit_events OWNER TO migration_owner;
ALTER TABLE public.customer_order_summary OWNER TO migration_owner;
ALTER TABLE public.account_activity_report OWNER TO migration_owner;