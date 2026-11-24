DROP TABLE IF EXISTS public.audit_events;
DROP TABLE IF EXISTS public.invoice_lines;
DROP TABLE IF EXISTS public.invoices;
DROP TABLE IF EXISTS public.product_prices;
DROP TABLE IF EXISTS public.products;
DROP TABLE IF EXISTS public.customers;
DROP TABLE IF EXISTS public.addresses;
DROP TABLE IF EXISTS public.organizations;

DROP SEQUENCE IF EXISTS public.audit_events_id_seq;
DROP SEQUENCE IF EXISTS public.invoice_lines_id_seq;
DROP SEQUENCE IF EXISTS public.invoices_id_seq;
DROP SEQUENCE IF EXISTS public.product_prices_id_seq;
DROP SEQUENCE IF EXISTS public.products_id_seq;
DROP SEQUENCE IF EXISTS public.customers_id_seq;
DROP SEQUENCE IF EXISTS public.addresses_id_seq;
DROP SEQUENCE IF EXISTS public.organizations_id_seq;

DROP ROLE IF EXISTS app_reporting;
DROP ROLE IF EXISTS app_runtime;
DROP ROLE IF EXISTS app_owner;

CREATE ROLE app_owner NOLOGIN;
CREATE ROLE app_runtime LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE app_reporting LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

GRANT app_owner TO app_runtime;
GRANT app_owner TO app_reporting;

CREATE SEQUENCE public.organizations_id_seq
    AS bigint
    START WITH 1
    INCREMENT BY 1
    MINVALUE 1
    NO MAXVALUE
    CACHE 50;

CREATE TABLE public.organizations (
    organization_id bigint NOT NULL DEFAULT nextval('public.organizations_id_seq'),
    organization_code varchar(40) NOT NULL,
    legal_name varchar(240) NOT NULL,
    display_name varchar(160) NOT NULL,
    industry varchar(120),
    country_code char(2) NOT NULL,
    active boolean NOT NULL DEFAULT true,
    metadata json,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT organizations_pkey PRIMARY KEY (organization_id),
    CONSTRAINT organizations_code_key UNIQUE (organization_code),
    CONSTRAINT organizations_country_code_key UNIQUE (organization_id, country_code)
);

CREATE SEQUENCE public.addresses_id_seq
    AS bigint
    START WITH 1
    INCREMENT BY 1
    MINVALUE 1
    NO MAXVALUE
    CACHE 50;

CREATE TABLE public.addresses (
    address_id bigint NOT NULL DEFAULT nextval('public.addresses_id_seq'),
    organization_id bigint NOT NULL,
    address_type varchar(30) NOT NULL,
    address_line_one varchar(200) NOT NULL,
    address_line_two varchar(200),
    city varchar(120) NOT NULL,
    region varchar(120),
    postal_code varchar(30),
    country_code char(2) NOT NULL,
    is_primary boolean NOT NULL DEFAULT false,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT addresses_pkey PRIMARY KEY (address_id),
    CONSTRAINT addresses_organization_fkey
        FOREIGN KEY (organization_id)
        REFERENCES public.organizations (organization_id)
        ON DELETE CASCADE
);

CREATE SEQUENCE public.customers_id_seq
    AS bigint
    START WITH 1000
    INCREMENT BY 1
    MINVALUE 1000
    NO MAXVALUE
    CACHE 50;

CREATE TABLE public.customers (
    customer_id bigint NOT NULL DEFAULT nextval('public.customers_id_seq'),
    organization_id bigint NOT NULL,
    external_reference varchar(100) NOT NULL,
    email varchar(320) NOT NULL,
    first_name varchar(100) NOT NULL,
    last_name varchar(100) NOT NULL,
    phone_number varchar(40),
    preferred_language varchar(20) NOT NULL DEFAULT 'en',
    marketing_consent boolean NOT NULL DEFAULT false,
    status varchar(30) NOT NULL DEFAULT 'active',
    registered_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    last_seen_at timestamptz,
    attributes json,
    CONSTRAINT customers_pkey PRIMARY KEY (customer_id),
    CONSTRAINT customers_organization_external_key
        UNIQUE (organization_id, external_reference),
    CONSTRAINT customers_organization_fkey
        FOREIGN KEY (organization_id)
        REFERENCES public.organizations (organization_id)
        ON DELETE CASCADE
);

CREATE SEQUENCE public.products_id_seq
    AS bigint
    START WITH 1
    INCREMENT BY 1
    MINVALUE 1
    NO MAXVALUE
    CACHE 50;

CREATE TABLE public.products (
    product_id bigint NOT NULL DEFAULT nextval('public.products_id_seq'),
    organization_id bigint NOT NULL,
    sku varchar(80) NOT NULL,
    product_name varchar(220) NOT NULL,
    description text,
    category varchar(120),
    unit_of_measure varchar(30) NOT NULL DEFAULT 'unit',
    taxable boolean NOT NULL DEFAULT true,
    active boolean NOT NULL DEFAULT true,
    attributes json,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    archived_at timestamptz,
    CONSTRAINT products_pkey PRIMARY KEY (product_id),
    CONSTRAINT products_organization_sku_key
        UNIQUE (organization_id, sku),
    CONSTRAINT products_organization_fkey
        FOREIGN KEY (organization_id)
        REFERENCES public.organizations (organization_id)
        ON DELETE CASCADE
);

CREATE SEQUENCE public.product_prices_id_seq
    AS bigint
    START WITH 1
    INCREMENT BY 1
    MINVALUE 1
    NO MAXVALUE
    CACHE 50;

CREATE TABLE public.product_prices (
    product_price_id bigint NOT NULL DEFAULT nextval('public.product_prices_id_seq'),
    product_id bigint NOT NULL,
    currency_code char(3) NOT NULL,
    amount numeric(19,4) NOT NULL,
    minimum_quantity numeric(19,4) NOT NULL DEFAULT 1,
    effective_from timestamptz NOT NULL,
    effective_until timestamptz,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT product_prices_pkey PRIMARY KEY (product_price_id),
    CONSTRAINT product_prices_product_currency_start_key
        UNIQUE (product_id, currency_code, effective_from),
    CONSTRAINT product_prices_product_fkey
        FOREIGN KEY (product_id)
        REFERENCES public.products (product_id)
        ON DELETE CASCADE
);

CREATE SEQUENCE public.invoices_id_seq
    AS bigint
    START WITH 5000
    INCREMENT BY 1
    MINVALUE 5000
    NO MAXVALUE
    CACHE 50;

CREATE TABLE public.invoices (
    invoice_id bigint NOT NULL DEFAULT nextval('public.invoices_id_seq'),
    organization_id bigint NOT NULL,
    customer_id bigint NOT NULL,
    invoice_number varchar(80) NOT NULL,
    currency_code char(3) NOT NULL,
    invoice_status varchar(30) NOT NULL DEFAULT 'draft',
    issued_at timestamptz,
    due_at timestamptz,
    paid_at timestamptz,
    subtotal numeric(19,4) NOT NULL DEFAULT 0,
    tax_total numeric(19,4) NOT NULL DEFAULT 0,
    discount_total numeric(19,4) NOT NULL DEFAULT 0,
    grand_total numeric(19,4) NOT NULL DEFAULT 0,
    notes text,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT invoices_pkey PRIMARY KEY (invoice_id),
    CONSTRAINT invoices_organization_number_key
        UNIQUE (organization_id, invoice_number),
    CONSTRAINT invoices_organization_fkey
        FOREIGN KEY (organization_id)
        REFERENCES public.organizations (organization_id)
        ON DELETE CASCADE,
    CONSTRAINT invoices_customer_fkey
        FOREIGN KEY (customer_id)
        REFERENCES public.customers (customer_id)
);

CREATE SEQUENCE public.invoice_lines_id_seq
    AS bigint
    START WITH 1
    INCREMENT BY 1
    MINVALUE 1
    NO MAXVALUE
    CACHE 50;

CREATE TABLE public.invoice_lines (
    invoice_line_id bigint NOT NULL DEFAULT nextval('public.invoice_lines_id_seq'),
    invoice_id bigint NOT NULL,
    product_id bigint,
    line_number integer NOT NULL,
    description varchar(500) NOT NULL,
    quantity numeric(19,4) NOT NULL,
    unit_price numeric(19,4) NOT NULL,
    discount_amount numeric(19,4) NOT NULL DEFAULT 0,
    tax_amount numeric(19,4) NOT NULL DEFAULT 0,
    line_total numeric(19,4) NOT NULL,
    attributes json,
    CONSTRAINT invoice_lines_pkey PRIMARY KEY (invoice_line_id),
    CONSTRAINT invoice_lines_invoice_line_key
        UNIQUE (invoice_id, line_number),
    CONSTRAINT invoice_lines_invoice_fkey
        FOREIGN KEY (invoice_id)
        REFERENCES public.invoices (invoice_id)
        ON DELETE CASCADE,
    CONSTRAINT invoice_lines_product_fkey
        FOREIGN KEY (product_id)
        REFERENCES public.products (product_id)
);

CREATE SEQUENCE public.audit_events_id_seq
    AS bigint
    START WITH 1
    INCREMENT BY 1
    MINVALUE 1
    NO MAXVALUE
    CACHE 100;

CREATE TABLE public.audit_events (
    audit_event_id bigint NOT NULL DEFAULT nextval('public.audit_events_id_seq'),
    organization_id bigint,
    actor_customer_id bigint,
    event_type varchar(100) NOT NULL,
    entity_type varchar(100) NOT NULL,
    entity_id bigint,
    request_identifier varchar(120),
    event_payload json NOT NULL,
    occurred_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT audit_events_pkey PRIMARY KEY (audit_event_id),
    CONSTRAINT audit_events_organization_fkey
        FOREIGN KEY (organization_id)
        REFERENCES public.organizations (organization_id),
    CONSTRAINT audit_events_customer_fkey
        FOREIGN KEY (actor_customer_id)
        REFERENCES public.customers (customer_id)
);

CREATE INDEX organizations_active_name_idx
    ON public.organizations (active, display_name);

CREATE INDEX addresses_organization_type_idx
    ON public.addresses (organization_id, address_type);

CREATE INDEX customers_organization_status_idx
    ON public.customers (organization_id, status);

CREATE INDEX customers_email_idx
    ON public.customers (lower(email));

CREATE INDEX products_organization_active_idx
    ON public.products (organization_id, active);

CREATE INDEX products_category_idx
    ON public.products (category);

CREATE INDEX product_prices_product_effective_idx
    ON public.product_prices (product_id, effective_from, effective_until);

CREATE INDEX invoices_customer_status_idx
    ON public.invoices (customer_id, invoice_status);

CREATE INDEX invoices_organization_issued_idx
    ON public.invoices (organization_id, issued_at);

CREATE INDEX invoice_lines_invoice_product_idx
    ON public.invoice_lines (invoice_id, product_id);

CREATE INDEX audit_events_organization_time_idx
    ON public.audit_events (organization_id, occurred_at);

CREATE INDEX audit_events_entity_lookup_idx
    ON public.audit_events (entity_type, entity_id, occurred_at);

REVOKE ALL ON TABLE public.organizations FROM PUBLIC;
REVOKE ALL ON TABLE public.addresses FROM PUBLIC;
REVOKE ALL ON TABLE public.customers FROM PUBLIC;
REVOKE ALL ON TABLE public.products FROM PUBLIC;
REVOKE ALL ON TABLE public.product_prices FROM PUBLIC;
REVOKE ALL ON TABLE public.invoices FROM PUBLIC;
REVOKE ALL ON TABLE public.invoice_lines FROM PUBLIC;
REVOKE ALL ON TABLE public.audit_events FROM PUBLIC;

REVOKE ALL ON SEQUENCE public.organizations_id_seq FROM PUBLIC;
REVOKE ALL ON SEQUENCE public.addresses_id_seq FROM PUBLIC;
REVOKE ALL ON SEQUENCE public.customers_id_seq FROM PUBLIC;
REVOKE ALL ON SEQUENCE public.products_id_seq FROM PUBLIC;
REVOKE ALL ON SEQUENCE public.product_prices_id_seq FROM PUBLIC;
REVOKE ALL ON SEQUENCE public.invoices_id_seq FROM PUBLIC;
REVOKE ALL ON SEQUENCE public.invoice_lines_id_seq FROM PUBLIC;
REVOKE ALL ON SEQUENCE public.audit_events_id_seq FROM PUBLIC;

GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE public.organizations TO app_runtime;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE public.addresses TO app_runtime;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE public.customers TO app_runtime;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE public.products TO app_runtime;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE public.product_prices TO app_runtime;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE public.invoices TO app_runtime;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE public.invoice_lines TO app_runtime;
GRANT SELECT, INSERT ON TABLE public.audit_events TO app_runtime;

GRANT SELECT ON TABLE public.organizations TO app_reporting;
GRANT SELECT ON TABLE public.addresses TO app_reporting;
GRANT SELECT ON TABLE public.customers TO app_reporting;
GRANT SELECT ON TABLE public.products TO app_reporting;
GRANT SELECT ON TABLE public.product_prices TO app_reporting;
GRANT SELECT ON TABLE public.invoices TO app_reporting;
GRANT SELECT ON TABLE public.invoice_lines TO app_reporting;
GRANT SELECT ON TABLE public.audit_events TO app_reporting;

GRANT USAGE, SELECT ON SEQUENCE public.organizations_id_seq TO app_runtime;
GRANT USAGE, SELECT ON SEQUENCE public.addresses_id_seq TO app_runtime;
GRANT USAGE, SELECT ON SEQUENCE public.customers_id_seq TO app_runtime;
GRANT USAGE, SELECT ON SEQUENCE public.products_id_seq TO app_runtime;
GRANT USAGE, SELECT ON SEQUENCE public.product_prices_id_seq TO app_runtime;
GRANT USAGE, SELECT ON SEQUENCE public.invoices_id_seq TO app_runtime;
GRANT USAGE, SELECT ON SEQUENCE public.invoice_lines_id_seq TO app_runtime;
GRANT USAGE, SELECT ON SEQUENCE public.audit_events_id_seq TO app_runtime;

GRANT USAGE ON SCHEMA public TO app_runtime;
GRANT USAGE ON SCHEMA public TO app_reporting;
GRANT CREATE ON SCHEMA public TO app_owner;
GRANT app_owner TO app_runtime;
GRANT app_owner TO app_reporting;