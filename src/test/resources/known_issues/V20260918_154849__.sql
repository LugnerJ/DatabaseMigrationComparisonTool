DROP VIEW IF EXISTS public.v_customer_order_summary;
DROP TABLE IF EXISTS public.audit_event;
DROP TABLE IF EXISTS public.payment_transaction;
DROP TABLE IF EXISTS public.shipment;
DROP TABLE IF EXISTS public.order_item;
DROP TABLE IF EXISTS public.customer_order;
DROP TABLE IF EXISTS public.product;
DROP TABLE IF EXISTS public.category;
DROP TABLE IF EXISTS public.customer;
DROP SEQUENCE IF EXISTS public.audit_event_id_seq;
DROP SEQUENCE IF EXISTS public.payment_transaction_id_seq;
DROP SEQUENCE IF EXISTS public.shipment_id_seq;
DROP SEQUENCE IF EXISTS public.order_item_id_seq;
DROP SEQUENCE IF EXISTS public.customer_order_id_seq;
DROP SEQUENCE IF EXISTS public.product_id_seq;
DROP SEQUENCE IF EXISTS public.category_id_seq;
DROP SEQUENCE IF EXISTS public.customer_id_seq;
DROP ROLE IF EXISTS reporting_user;
DROP ROLE IF EXISTS application_user;
DROP ROLE IF EXISTS migration_owner;

CREATE ROLE migration_owner
    LOGIN
    PASSWORD 'iAmAHighlySecure!Password!1';

CREATE ROLE application_user
    LOGIN
    PASSWORD 'iAmAHighlySecure!Password!1';

CREATE ROLE reporting_user
    LOGIN
    PASSWORD 'iAmAHighlySecure!Password!1';

CREATE SEQUENCE public.customer_id_seq
    AS bigint
    START WITH 1
    INCREMENT BY 1
    MINVALUE 1
    NO MAXVALUE
    CACHE 50;

CREATE SEQUENCE public.category_id_seq
    AS bigint
    START WITH 1
    INCREMENT BY 1
    MINVALUE 1
    NO MAXVALUE
    CACHE 50;

CREATE SEQUENCE public.product_id_seq
    AS bigint
    START WITH 1
    INCREMENT BY 1
    MINVALUE 1
    NO MAXVALUE
    CACHE 50;

CREATE SEQUENCE public.customer_order_id_seq
    AS bigint
    START WITH 1
    INCREMENT BY 1
    MINVALUE 1
    NO MAXVALUE
    CACHE 50;

CREATE SEQUENCE public.order_item_id_seq
    AS bigint
    START WITH 1
    INCREMENT BY 1
    MINVALUE 1
    NO MAXVALUE
    CACHE 50;

CREATE SEQUENCE public.shipment_id_seq
    AS bigint
    START WITH 1
    INCREMENT BY 1
    MINVALUE 1
    NO MAXVALUE
    CACHE 50;

CREATE SEQUENCE public.payment_transaction_id_seq
    AS bigint
    START WITH 1
    INCREMENT BY 1
    MINVALUE 1
    NO MAXVALUE
    CACHE 50;

CREATE SEQUENCE public.audit_event_id_seq
    AS bigint
    START WITH 1
    INCREMENT BY 1
    MINVALUE 1
    NO MAXVALUE
    CACHE 50;

CREATE TABLE public.customer (
    customer_id bigint NOT NULL DEFAULT nextval('public.customer_id_seq'),
    external_reference character varying(80) NOT NULL,
    email_address character varying(320) NOT NULL,
    display_name character varying(160) NOT NULL,
    phone_number character varying(40),
    marketing_opt_in boolean NOT NULL DEFAULT false,
    account_status character varying(24) NOT NULL DEFAULT 'active',
    registered_at timestamp with time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
    last_login_at timestamp with time zone,
    profile_attributes json NOT NULL DEFAULT '{}'::json,
    CONSTRAINT customer_pkey PRIMARY KEY (customer_id),
    CONSTRAINT customer_external_reference_key UNIQUE (external_reference),
    CONSTRAINT customer_email_address_key UNIQUE (email_address)
);

CREATE TABLE public.category (
    category_id bigint NOT NULL DEFAULT nextval('public.category_id_seq'),
    parent_category_id bigint,
    category_code character varying(40) NOT NULL,
    category_name character varying(120) NOT NULL,
    description text,
    display_order integer NOT NULL DEFAULT 0,
    is_visible boolean NOT NULL DEFAULT true,
    created_at timestamp with time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT category_pkey PRIMARY KEY (category_id),
    CONSTRAINT category_category_code_key UNIQUE (category_code),
    CONSTRAINT category_parent_fkey FOREIGN KEY (parent_category_id)
        REFERENCES public.category (category_id)
        ON UPDATE RESTRICT
        ON DELETE RESTRICT
);

CREATE TABLE public.product (
    product_id bigint NOT NULL DEFAULT nextval('public.product_id_seq'),
    category_id bigint NOT NULL,
    stock_keeping_unit character varying(64) NOT NULL,
    product_name character varying(200) NOT NULL,
    product_description text,
    unit_price numeric(14,2) NOT NULL,
    currency_code character varying(3) NOT NULL DEFAULT 'USD',
    available_quantity integer NOT NULL DEFAULT 0,
    reorder_threshold integer NOT NULL DEFAULT 0,
    is_discontinued boolean NOT NULL DEFAULT false,
    attributes json NOT NULL DEFAULT '{}'::json,
    created_at timestamp with time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at timestamp with time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT product_pkey PRIMARY KEY (product_id),
    CONSTRAINT product_sku_key UNIQUE (stock_keeping_unit),
    CONSTRAINT product_category_fkey FOREIGN KEY (category_id)
        REFERENCES public.category (category_id)
        ON UPDATE RESTRICT
        ON DELETE RESTRICT
);

CREATE TABLE public.customer_order (
    order_id bigint NOT NULL DEFAULT nextval('public.customer_order_id_seq'),
    customer_id bigint NOT NULL,
    order_number character varying(48) NOT NULL,
    order_status character varying(32) NOT NULL DEFAULT 'pending',
    subtotal_amount numeric(14,2) NOT NULL DEFAULT 0,
    tax_amount numeric(14,2) NOT NULL DEFAULT 0,
    shipping_amount numeric(14,2) NOT NULL DEFAULT 0,
    discount_amount numeric(14,2) NOT NULL DEFAULT 0,
    total_amount numeric(14,2) NOT NULL DEFAULT 0,
    currency_code character varying(3) NOT NULL DEFAULT 'USD',
    billing_address json NOT NULL,
    shipping_address json NOT NULL,
    placed_at timestamp with time zone,
    created_at timestamp with time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at timestamp with time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT customer_order_pkey PRIMARY KEY (order_id),
    CONSTRAINT customer_order_number_key UNIQUE (order_number),
    CONSTRAINT customer_order_customer_fkey FOREIGN KEY (customer_id)
        REFERENCES public.customer (customer_id)
        ON UPDATE RESTRICT
        ON DELETE RESTRICT
);

CREATE TABLE public.order_item (
    order_item_id bigint NOT NULL DEFAULT nextval('public.order_item_id_seq'),
    order_id bigint NOT NULL,
    product_id bigint NOT NULL,
    quantity integer NOT NULL,
    unit_price numeric(14,2) NOT NULL,
    line_discount numeric(14,2) NOT NULL DEFAULT 0,
    line_total numeric(14,2) NOT NULL,
    item_metadata json NOT NULL DEFAULT '{}'::json,
    created_at timestamp with time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT order_item_pkey PRIMARY KEY (order_item_id),
    CONSTRAINT order_item_order_product_key UNIQUE (order_id, product_id),
    CONSTRAINT order_item_order_fkey FOREIGN KEY (order_id)
        REFERENCES public.customer_order (order_id)
        ON UPDATE RESTRICT
        ON DELETE RESTRICT,
    CONSTRAINT order_item_product_fkey FOREIGN KEY (product_id)
        REFERENCES public.product (product_id)
        ON UPDATE RESTRICT
        ON DELETE RESTRICT
);

CREATE TABLE public.shipment (
    shipment_id bigint NOT NULL DEFAULT nextval('public.shipment_id_seq'),
    order_id bigint NOT NULL,
    tracking_number character varying(120),
    carrier_name character varying(80),
    shipment_status character varying(32) NOT NULL DEFAULT 'created',
    shipping_address json NOT NULL,
    shipped_at timestamp with time zone,
    delivered_at timestamp with time zone,
    created_at timestamp with time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT shipment_pkey PRIMARY KEY (shipment_id),
    CONSTRAINT shipment_tracking_number_key UNIQUE (tracking_number),
    CONSTRAINT shipment_order_fkey FOREIGN KEY (order_id)
        REFERENCES public.customer_order (order_id)
        ON UPDATE RESTRICT
        ON DELETE RESTRICT
);

CREATE TABLE public.payment_transaction (
    payment_transaction_id bigint NOT NULL DEFAULT nextval('public.payment_transaction_id_seq'),
    order_id bigint NOT NULL,
    transaction_reference character varying(120) NOT NULL,
    payment_provider character varying(60) NOT NULL,
    transaction_status character varying(32) NOT NULL DEFAULT 'pending',
    amount numeric(14,2) NOT NULL,
    currency_code character varying(3) NOT NULL DEFAULT 'USD',
    provider_response json,
    processed_at timestamp with time zone,
    created_at timestamp with time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT payment_transaction_pkey PRIMARY KEY (payment_transaction_id),
    CONSTRAINT payment_transaction_reference_key UNIQUE (transaction_reference),
    CONSTRAINT payment_transaction_order_fkey FOREIGN KEY (order_id)
        REFERENCES public.customer_order (order_id)
        ON UPDATE RESTRICT
        ON DELETE RESTRICT
);

CREATE TABLE public.audit_event (
    audit_event_id bigint NOT NULL DEFAULT nextval('public.audit_event_id_seq'),
    entity_type character varying(80) NOT NULL,
    entity_identifier character varying(160) NOT NULL,
    event_action character varying(80) NOT NULL,
    actor_identifier character varying(160),
    event_payload json NOT NULL DEFAULT '{}'::json,
    occurred_at timestamp with time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT audit_event_pkey PRIMARY KEY (audit_event_id)
);

CREATE INDEX customer_account_status_idx
    ON public.customer (account_status);

CREATE INDEX customer_registered_at_idx
    ON public.customer (registered_at DESC);

CREATE INDEX category_parent_category_idx
    ON public.category (parent_category_id);

CREATE INDEX product_category_idx
    ON public.product (category_id);

CREATE INDEX product_available_quantity_idx
    ON public.product (available_quantity);

CREATE INDEX customer_order_customer_idx
    ON public.customer_order (customer_id);

CREATE INDEX customer_order_status_created_idx
    ON public.customer_order (order_status, created_at DESC);

CREATE INDEX order_item_product_idx
    ON public.order_item (product_id);

CREATE INDEX shipment_order_status_idx
    ON public.shipment (order_id, shipment_status);

CREATE INDEX payment_transaction_order_idx
    ON public.payment_transaction (order_id);

CREATE INDEX audit_event_entity_idx
    ON public.audit_event (entity_type, entity_identifier);

CREATE INDEX audit_event_occurred_at_idx
    ON public.audit_event (occurred_at DESC);

CREATE VIEW public.v_customer_order_summary AS
SELECT
    c.customer_id,
    c.external_reference,
    c.email_address,
    c.display_name,
    o.order_id,
    o.order_number,
    o.order_status,
    o.currency_code,
    o.total_amount,
    o.created_at,
    COUNT(oi.order_item_id) AS item_count,
    COALESCE(SUM(oi.quantity), 0) AS total_quantity
FROM public.customer AS c
JOIN public.customer_order AS o
    ON o.customer_id = c.customer_id
LEFT JOIN public.order_item AS oi
    ON oi.order_id = o.order_id
GROUP BY
    c.customer_id,
    c.external_reference,
    c.email_address,
    c.display_name,
    o.order_id,
    o.order_number,
    o.order_status,
    o.currency_code,
    o.total_amount,
    o.created_at;

REVOKE ALL ON TABLE public.customer FROM PUBLIC;
REVOKE ALL ON TABLE public.category FROM PUBLIC;
REVOKE ALL ON TABLE public.product FROM PUBLIC;
REVOKE ALL ON TABLE public.customer_order FROM PUBLIC;
REVOKE ALL ON TABLE public.order_item FROM PUBLIC;
REVOKE ALL ON TABLE public.shipment FROM PUBLIC;
REVOKE ALL ON TABLE public.payment_transaction FROM PUBLIC;
REVOKE ALL ON TABLE public.audit_event FROM PUBLIC;
REVOKE ALL ON TABLE public.v_customer_order_summary FROM PUBLIC;

GRANT USAGE ON SCHEMA public TO application_user;
GRANT USAGE ON SCHEMA public TO reporting_user;

GRANT SELECT, INSERT, UPDATE ON TABLE public.customer TO application_user;
GRANT SELECT, INSERT, UPDATE ON TABLE public.category TO application_user;
GRANT SELECT, INSERT, UPDATE ON TABLE public.product TO application_user;
GRANT SELECT, INSERT, UPDATE ON TABLE public.customer_order TO application_user;
GRANT SELECT, INSERT, UPDATE ON TABLE public.order_item TO application_user;
GRANT SELECT, INSERT, UPDATE ON TABLE public.shipment TO application_user;
GRANT SELECT, INSERT, UPDATE ON TABLE public.payment_transaction TO application_user;
GRANT SELECT, INSERT ON TABLE public.audit_event TO application_user;

GRANT SELECT ON TABLE public.customer TO reporting_user;
GRANT SELECT ON TABLE public.category TO reporting_user;
GRANT SELECT ON TABLE public.product TO reporting_user;
GRANT SELECT ON TABLE public.customer_order TO reporting_user;
GRANT SELECT ON TABLE public.order_item TO reporting_user;
GRANT SELECT ON TABLE public.shipment TO reporting_user;
GRANT SELECT ON TABLE public.payment_transaction TO reporting_user;
GRANT SELECT ON TABLE public.audit_event TO reporting_user;
GRANT SELECT ON TABLE public.v_customer_order_summary TO reporting_user;

GRANT USAGE, SELECT ON SEQUENCE public.customer_id_seq TO application_user;
GRANT USAGE, SELECT ON SEQUENCE public.category_id_seq TO application_user;
GRANT USAGE, SELECT ON SEQUENCE public.product_id_seq TO application_user;
GRANT USAGE, SELECT ON SEQUENCE public.customer_order_id_seq TO application_user;
GRANT USAGE, SELECT ON SEQUENCE public.order_item_id_seq TO application_user;
GRANT USAGE, SELECT ON SEQUENCE public.shipment_id_seq TO application_user;
GRANT USAGE, SELECT ON SEQUENCE public.payment_transaction_id_seq TO application_user;
GRANT USAGE, SELECT ON SEQUENCE public.audit_event_id_seq TO application_user;

GRANT ALL PRIVILEGES ON TABLE public.customer TO migration_owner;
GRANT ALL PRIVILEGES ON TABLE public.category TO migration_owner;
GRANT ALL PRIVILEGES ON TABLE public.product TO migration_owner;
GRANT ALL PRIVILEGES ON TABLE public.customer_order TO migration_owner;
GRANT ALL PRIVILEGES ON TABLE public.order_item TO migration_owner;
GRANT ALL PRIVILEGES ON TABLE public.shipment TO migration_owner;
GRANT ALL PRIVILEGES ON TABLE public.payment_transaction TO migration_owner;
GRANT ALL PRIVILEGES ON TABLE public.audit_event TO migration_owner;
GRANT ALL PRIVILEGES ON TABLE public.v_customer_order_summary TO migration_owner;

GRANT ALL PRIVILEGES ON SEQUENCE public.customer_id_seq TO migration_owner;
GRANT ALL PRIVILEGES ON SEQUENCE public.category_id_seq TO migration_owner;
GRANT ALL PRIVILEGES ON SEQUENCE public.product_id_seq TO migration_owner;
GRANT ALL PRIVILEGES ON SEQUENCE public.customer_order_id_seq TO migration_owner;
GRANT ALL PRIVILEGES ON SEQUENCE public.order_item_id_seq TO migration_owner;
GRANT ALL PRIVILEGES ON SEQUENCE public.shipment_id_seq TO migration_owner;
GRANT ALL PRIVILEGES ON SEQUENCE public.payment_transaction_id_seq TO migration_owner;
GRANT ALL PRIVILEGES ON SEQUENCE public.audit_event_id_seq TO migration_owner;