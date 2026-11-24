DROP FUNCTION IF EXISTS public.search_customer_activity(text, timestamptz, timestamptz);
DROP TABLE IF EXISTS public.audit_event;
DROP TABLE IF EXISTS public.invoice_line;
DROP TABLE IF EXISTS public.invoice;
DROP TABLE IF EXISTS public.subscription;
DROP TABLE IF EXISTS public.product;
DROP TABLE IF EXISTS public.customer_address;
DROP TABLE IF EXISTS public.customer;
DROP TABLE IF EXISTS public.account;
DROP SEQUENCE IF EXISTS public.audit_event_id_seq;
DROP SEQUENCE IF EXISTS public.invoice_line_id_seq;
DROP SEQUENCE IF EXISTS public.invoice_id_seq;
DROP SEQUENCE IF EXISTS public.subscription_id_seq;
DROP SEQUENCE IF EXISTS public.product_id_seq;
DROP SEQUENCE IF EXISTS public.customer_address_id_seq;
DROP SEQUENCE IF EXISTS public.customer_id_seq;
DROP SEQUENCE IF EXISTS public.account_id_seq;
DROP ROLE IF EXISTS app_reader;
DROP ROLE IF EXISTS app_writer;
DROP ROLE IF EXISTS app_owner;

CREATE ROLE app_owner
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

CREATE ROLE app_reader
    LOGIN
    NOSUPERUSER
    NOCREATEDB
    NOCREATEROLE
    INHERIT
    NOREPLICATION
    NOBYPASSRLS
    PASSWORD 'iAmAHighlySecure!Password!1';

GRANT app_reader TO app_writer;
GRANT USAGE ON SCHEMA public TO app_reader;
GRANT USAGE ON SCHEMA public TO app_writer;
GRANT USAGE ON SCHEMA public TO app_owner;

CREATE SEQUENCE public.account_id_seq
    AS bigint
    START WITH 1000
    INCREMENT BY 1
    MINVALUE 1
    NO MAXVALUE
    CACHE 50;

CREATE TABLE public.account
(
    account_id bigint NOT NULL DEFAULT nextval('public.account_id_seq'),
    external_key uuid NOT NULL,
    account_name varchar(180) NOT NULL,
    account_status varchar(32) NOT NULL,
    billing_email varchar(320),
    metadata jsonb,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT account_pkey PRIMARY KEY (account_id),
    CONSTRAINT account_external_key_key UNIQUE (external_key),
    CONSTRAINT account_name_key UNIQUE (account_name)
);

CREATE SEQUENCE public.customer_id_seq
    AS bigint
    START WITH 10000
    INCREMENT BY 1
    MINVALUE 1
    NO MAXVALUE
    CACHE 50;

CREATE TABLE public.customer
(
    customer_id bigint NOT NULL DEFAULT nextval('public.customer_id_seq'),
    account_id bigint NOT NULL,
    customer_key uuid NOT NULL,
    first_name varchar(120) NOT NULL,
    last_name varchar(120) NOT NULL,
    email varchar(320) NOT NULL,
    phone varchar(64),
    preferences jsonb,
    tags text[],
    active boolean NOT NULL DEFAULT true,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT customer_pkey PRIMARY KEY (customer_id),
    CONSTRAINT customer_account_fkey FOREIGN KEY (account_id)
        REFERENCES public.account(account_id)
        ON UPDATE CASCADE
        ON DELETE CASCADE,
    CONSTRAINT customer_key_key UNIQUE (customer_key),
    CONSTRAINT customer_account_email_key UNIQUE (account_id, email)
);

CREATE SEQUENCE public.customer_address_id_seq
    AS bigint
    START WITH 20000
    INCREMENT BY 1
    MINVALUE 1
    NO MAXVALUE
    CACHE 50;

CREATE TABLE public.customer_address
(
    customer_address_id bigint NOT NULL DEFAULT nextval('public.customer_address_id_seq'),
    customer_id bigint NOT NULL,
    address_type varchar(32) NOT NULL,
    address_line_one varchar(240) NOT NULL,
    address_line_two varchar(240),
    locality varchar(120) NOT NULL,
    region varchar(120),
    postal_code varchar(40) NOT NULL,
    country_code char(2) NOT NULL,
    is_primary boolean NOT NULL DEFAULT false,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT customer_address_pkey PRIMARY KEY (customer_address_id),
    CONSTRAINT customer_address_customer_fkey FOREIGN KEY (customer_id)
        REFERENCES public.customer(customer_id)
        ON UPDATE CASCADE
        ON DELETE CASCADE
);

CREATE SEQUENCE public.product_id_seq
    AS bigint
    START WITH 30000
    INCREMENT BY 1
    MINVALUE 1
    NO MAXVALUE
    CACHE 50;

CREATE TABLE public.product
(
    product_id bigint NOT NULL DEFAULT nextval('public.product_id_seq'),
    account_id bigint NOT NULL,
    product_code varchar(80) NOT NULL,
    product_name varchar(240) NOT NULL,
    description text,
    unit_price numeric(18,4) NOT NULL,
    currency_code char(3) NOT NULL,
    attributes jsonb,
    available boolean NOT NULL DEFAULT true,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT product_pkey PRIMARY KEY (product_id),
    CONSTRAINT product_account_fkey FOREIGN KEY (account_id)
        REFERENCES public.account(account_id)
        ON UPDATE CASCADE
        ON DELETE CASCADE,
    CONSTRAINT product_account_code_key UNIQUE (account_id, product_code)
);

CREATE SEQUENCE public.subscription_id_seq
    AS bigint
    START WITH 40000
    INCREMENT BY 1
    MINVALUE 1
    NO MAXVALUE
    CACHE 50;

CREATE TABLE public.subscription
(
    subscription_id bigint NOT NULL DEFAULT nextval('public.subscription_id_seq'),
    customer_id bigint NOT NULL,
    product_id bigint NOT NULL,
    subscription_key uuid NOT NULL,
    subscription_status varchar(32) NOT NULL,
    started_at timestamptz NOT NULL,
    ended_at timestamptz,
    renewal_count integer NOT NULL DEFAULT 0,
    recurring_amount numeric(18,4) NOT NULL,
    currency_code char(3) NOT NULL,
    notes text,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT subscription_pkey PRIMARY KEY (subscription_id),
    CONSTRAINT subscription_customer_fkey FOREIGN KEY (customer_id)
        REFERENCES public.customer(customer_id)
        ON UPDATE CASCADE
        ON DELETE CASCADE,
    CONSTRAINT subscription_product_fkey FOREIGN KEY (product_id)
        REFERENCES public.product(product_id)
        ON UPDATE CASCADE
        ON DELETE RESTRICT,
    CONSTRAINT subscription_key_key UNIQUE (subscription_key)
);

CREATE SEQUENCE public.invoice_id_seq
    AS bigint
    START WITH 50000
    INCREMENT BY 1
    MINVALUE 1
    NO MAXVALUE
    CACHE 50;

CREATE TABLE public.invoice
(
    invoice_id bigint NOT NULL DEFAULT nextval('public.invoice_id_seq'),
    account_id bigint NOT NULL,
    customer_id bigint NOT NULL,
    invoice_number varchar(80) NOT NULL,
    invoice_status varchar(32) NOT NULL,
    issued_at timestamptz NOT NULL,
    due_at timestamptz NOT NULL,
    paid_at timestamptz,
    subtotal numeric(18,4) NOT NULL,
    tax_amount numeric(18,4) NOT NULL DEFAULT 0,
    total_amount numeric(18,4) NOT NULL,
    currency_code char(3) NOT NULL,
    billing_snapshot jsonb NOT NULL,
    CONSTRAINT invoice_pkey PRIMARY KEY (invoice_id),
    CONSTRAINT invoice_account_fkey FOREIGN KEY (account_id)
        REFERENCES public.account(account_id)
        ON UPDATE CASCADE
        ON DELETE CASCADE,
    CONSTRAINT invoice_customer_fkey FOREIGN KEY (customer_id)
        REFERENCES public.customer(customer_id)
        ON UPDATE CASCADE
        ON DELETE RESTRICT,
    CONSTRAINT invoice_number_key UNIQUE (account_id, invoice_number)
);

CREATE SEQUENCE public.invoice_line_id_seq
    AS bigint
    START WITH 60000
    INCREMENT BY 1
    MINVALUE 1
    NO MAXVALUE
    CACHE 50;

CREATE TABLE public.invoice_line
(
    invoice_line_id bigint NOT NULL DEFAULT nextval('public.invoice_line_id_seq'),
    invoice_id bigint NOT NULL,
    product_id bigint,
    line_number integer NOT NULL,
    description varchar(500) NOT NULL,
    quantity numeric(18,6) NOT NULL,
    unit_price numeric(18,4) NOT NULL,
    discount_amount numeric(18,4) NOT NULL DEFAULT 0,
    tax_amount numeric(18,4) NOT NULL DEFAULT 0,
    line_total numeric(18,4) NOT NULL,
    attributes jsonb,
    CONSTRAINT invoice_line_pkey PRIMARY KEY (invoice_line_id),
    CONSTRAINT invoice_line_invoice_fkey FOREIGN KEY (invoice_id)
        REFERENCES public.invoice(invoice_id)
        ON UPDATE CASCADE
        ON DELETE CASCADE,
    CONSTRAINT invoice_line_product_fkey FOREIGN KEY (product_id)
        REFERENCES public.product(product_id)
        ON UPDATE CASCADE
        ON DELETE RESTRICT,
    CONSTRAINT invoice_line_number_key UNIQUE (invoice_id, line_number)
);

CREATE SEQUENCE public.audit_event_id_seq
    AS bigint
    START WITH 70000
    INCREMENT BY 1
    MINVALUE 1
    NO MAXVALUE
    CACHE 50;

CREATE TABLE public.audit_event
(
    audit_event_id bigint NOT NULL DEFAULT nextval('public.audit_event_id_seq'),
    account_id bigint,
    actor_name varchar(240) NOT NULL,
    event_type varchar(120) NOT NULL,
    entity_type varchar(120) NOT NULL,
    entity_key varchar(240),
    event_payload jsonb NOT NULL,
    request_identifier uuid,
    occurred_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT audit_event_pkey PRIMARY KEY (audit_event_id),
    CONSTRAINT audit_event_account_fkey FOREIGN KEY (account_id)
        REFERENCES public.account(account_id)
        ON UPDATE CASCADE
        ON DELETE RESTRICT
);

CREATE INDEX account_status_created_idx
    ON public.account (account_status, created_at DESC);

CREATE INDEX customer_account_name_idx
    ON public.customer (account_id, last_name, first_name);

CREATE INDEX customer_email_lower_idx
    ON public.customer (lower(email));

CREATE INDEX customer_address_customer_primary_idx
    ON public.customer_address (customer_id, is_primary DESC);

CREATE INDEX product_account_available_price_idx
    ON public.product (account_id, available, unit_price);

CREATE INDEX subscription_customer_status_idx
    ON public.subscription (customer_id, subscription_status, started_at DESC);

CREATE INDEX invoice_customer_issued_idx
    ON public.invoice (customer_id, issued_at DESC);

CREATE INDEX invoice_line_product_idx
    ON public.invoice_line (product_id);

CREATE INDEX audit_event_account_occurred_idx
    ON public.audit_event (account_id, occurred_at DESC);

CREATE INDEX audit_event_payload_gin_idx
    ON public.audit_event USING gin (event_payload);

CREATE FUNCTION public.search_customer_activity(
    p_email text,
    p_start_at timestamptz,
    p_end_at timestamptz
)
RETURNS TABLE
(
    customer_id bigint,
    account_id bigint,
    customer_email varchar,
    invoice_number varchar,
    invoice_status varchar,
    invoice_total numeric,
    issued_at timestamptz,
    subscription_status varchar,
    product_name varchar
)
LANGUAGE sql
STABLE
AS $function$
    SELECT
        c.customer_id,
        c.account_id,
        c.email,
        i.invoice_number,
        i.invoice_status,
        i.total_amount,
        i.issued_at,
        s.subscription_status,
        p.product_name
    FROM public.customer AS c
    LEFT JOIN public.invoice AS i
        ON i.customer_id = c.customer_id
    LEFT JOIN public.subscription AS s
        ON s.customer_id = c.customer_id
    LEFT JOIN public.product AS p
        ON p.product_id = s.product_id
    WHERE lower(c.email) = lower(p_email)
      AND i.issued_at >= p_start_at
      AND i.issued_at < p_end_at
    ORDER BY
        i.issued_at DESC NULLS LAST,
        c.customer_id,
        s.started_at DESC NULLS LAST
$function$;

GRANT SELECT ON ALL TABLES IN SCHEMA public TO app_reader;
GRANT SELECT ON ALL SEQUENCES IN SCHEMA public TO app_reader;
GRANT EXECUTE ON FUNCTION public.search_customer_activity(text, timestamptz, timestamptz) TO app_reader;

GRANT SELECT, INSERT, UPDATE ON public.account TO app_writer;
GRANT SELECT, INSERT, UPDATE ON public.customer TO app_writer;
GRANT SELECT, INSERT, UPDATE ON public.customer_address TO app_writer;
GRANT SELECT, INSERT, UPDATE ON public.product TO app_writer;
GRANT SELECT, INSERT, UPDATE ON public.subscription TO app_writer;
GRANT SELECT, INSERT, UPDATE ON public.invoice TO app_writer;
GRANT SELECT, INSERT, UPDATE ON public.invoice_line TO app_writer;
GRANT SELECT, INSERT ON public.audit_event TO app_writer;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO app_writer;
GRANT EXECUTE ON FUNCTION public.search_customer_activity(text, timestamptz, timestamptz) TO app_writer;

GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA public TO app_owner;
GRANT ALL PRIVILEGES ON ALL SEQUENCES IN SCHEMA public TO app_owner;
GRANT EXECUTE ON FUNCTION public.search_customer_activity(text, timestamptz, timestamptz) TO app_owner;

REVOKE ALL ON public.audit_event FROM app_reader;

GRANT SELECT
(
    audit_event_id,
    account_id,
    actor_name,
    event_type,
    entity_type,
    entity_key,
    occurred_at
)
ON public.audit_event
TO app_reader;