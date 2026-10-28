DROP TABLE IF EXISTS public.audit_event;
DROP TABLE IF EXISTS public.invoice_line;
DROP TABLE IF EXISTS public.invoice;
DROP TABLE IF EXISTS public.product;
DROP TABLE IF EXISTS public.customer_address;
DROP TABLE IF EXISTS public.customer;
DROP SEQUENCE IF EXISTS public.audit_event_event_id_seq;
DROP SEQUENCE IF EXISTS public.invoice_line_invoice_line_id_seq;
DROP SEQUENCE IF EXISTS public.invoice_invoice_id_seq;
DROP SEQUENCE IF EXISTS public.product_product_id_seq;
DROP SEQUENCE IF EXISTS public.customer_address_address_id_seq;
DROP SEQUENCE IF EXISTS public.customer_customer_id_seq;
DROP ROLE IF EXISTS app_service;
DROP ROLE IF EXISTS app_writer;
DROP ROLE IF EXISTS app_readonly;
CREATE ROLE app_readonly
    LOGIN
    PASSWORD 'iAmAHighlySecure!Password!1'
    NOSUPERUSER
    NOCREATEDB
    NOCREATEROLE
    NOINHERIT
    NOREPLICATION;
CREATE ROLE app_writer
    LOGIN
    PASSWORD 'iAmAHighlySecure!Password!1'
    NOSUPERUSER
    NOCREATEDB
    NOCREATEROLE
    INHERIT
    NOREPLICATION;
CREATE ROLE app_service
    LOGIN
    PASSWORD 'iAmAHighlySecure!Password!1'
    NOSUPERUSER
    NOCREATEDB
    NOCREATEROLE
    INHERIT
    NOREPLICATION;
CREATE TABLE public.customer
(
    customer_id bigint NOT NULL,
    external_reference varchar(80) NOT NULL,
    first_name varchar(120) NOT NULL,
    last_name varchar(120) NOT NULL,
    email varchar(320) NOT NULL,
    phone_number varchar(40),
    date_of_birth date,
    status varchar(30) NOT NULL,
    marketing_consent boolean NOT NULL DEFAULT false,
    preferred_language varchar(12) NOT NULL DEFAULT 'en',
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    created_by varchar(120) NOT NULL,
    updated_by varchar(120) NOT NULL,
    CONSTRAINT customer_pkey PRIMARY KEY (customer_id),
    CONSTRAINT customer_external_reference_key UNIQUE (external_reference),
    CONSTRAINT customer_email_key UNIQUE (email),
    CONSTRAINT customer_status_value
        CHECK (status IN ('prospect', 'active', 'suspended', 'closed')),
    CONSTRAINT customer_language_value
        CHECK (preferred_language <> '')
);
CREATE TABLE public.customer_address
(
    address_id bigint NOT NULL,
    customer_id bigint NOT NULL,
    address_type varchar(30) NOT NULL,
    address_line_one varchar(200) NOT NULL,
    address_line_two varchar(200),
    city varchar(120) NOT NULL,
    region varchar(120),
    postal_code varchar(30) NOT NULL,
    country_code varchar(2) NOT NULL,
    is_primary boolean NOT NULL DEFAULT false,
    valid_from date NOT NULL DEFAULT CURRENT_DATE,
    valid_until date,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT customer_address_pkey PRIMARY KEY (address_id),
    CONSTRAINT customer_address_customer_fkey
        FOREIGN KEY (customer_id)
        REFERENCES public.customer (customer_id),
    CONSTRAINT customer_address_type_value
        CHECK (address_type IN ('billing', 'shipping', 'other')),
    CONSTRAINT customer_address_country_value
        CHECK (length(country_code) = 2),
    CONSTRAINT customer_address_date_range
        CHECK (valid_until IS NULL OR valid_until >= valid_from)
);
CREATE TABLE public.product
(
    product_id bigint NOT NULL,
    sku varchar(80) NOT NULL,
    product_name varchar(200) NOT NULL,
    product_description text,
    product_category varchar(100) NOT NULL,
    unit_price numeric(14,2) NOT NULL,
    currency_code varchar(3) NOT NULL DEFAULT 'USD',
    inventory_quantity integer NOT NULL DEFAULT 0,
    reorder_threshold integer NOT NULL DEFAULT 0,
    is_active boolean NOT NULL DEFAULT true,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT product_pkey PRIMARY KEY (product_id),
    CONSTRAINT product_sku_key UNIQUE (sku),
    CONSTRAINT product_unit_price_value CHECK (unit_price >= 0),
    CONSTRAINT product_inventory_value CHECK (inventory_quantity >= 0),
    CONSTRAINT product_reorder_value CHECK (reorder_threshold >= 0),
    CONSTRAINT product_currency_value CHECK (length(currency_code) = 3)
);
CREATE TABLE public.invoice
(
    invoice_id bigint NOT NULL,
    customer_id bigint NOT NULL,
    invoice_number varchar(60) NOT NULL,
    invoice_status varchar(30) NOT NULL,
    issued_at timestamptz,
    due_at timestamptz,
    paid_at timestamptz,
    subtotal numeric(14,2) NOT NULL DEFAULT 0,
    tax_amount numeric(14,2) NOT NULL DEFAULT 0,
    discount_amount numeric(14,2) NOT NULL DEFAULT 0,
    total_amount numeric(14,2) NOT NULL DEFAULT 0,
    currency_code varchar(3) NOT NULL DEFAULT 'USD',
    notes text,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT invoice_pkey PRIMARY KEY (invoice_id),
    CONSTRAINT invoice_customer_fkey
        FOREIGN KEY (customer_id)
        REFERENCES public.customer (customer_id),
    CONSTRAINT invoice_number_key UNIQUE (invoice_number),
    CONSTRAINT invoice_status_value
        CHECK (invoice_status IN ('draft', 'issued', 'partially_paid', 'paid', 'void')),
    CONSTRAINT invoice_subtotal_value CHECK (subtotal >= 0),
    CONSTRAINT invoice_tax_value CHECK (tax_amount >= 0),
    CONSTRAINT invoice_discount_value CHECK (discount_amount >= 0),
    CONSTRAINT invoice_total_value CHECK (total_amount >= 0),
    CONSTRAINT invoice_due_date_value
        CHECK (due_at IS NULL OR issued_at IS NULL OR due_at >= issued_at)
);
CREATE TABLE public.invoice_line
(
    invoice_line_id bigint NOT NULL,
    invoice_id bigint NOT NULL,
    product_id bigint NOT NULL,
    line_number integer NOT NULL,
    quantity numeric(12,3) NOT NULL,
    unit_price numeric(14,2) NOT NULL,
    discount_amount numeric(14,2) NOT NULL DEFAULT 0,
    tax_amount numeric(14,2) NOT NULL DEFAULT 0,
    line_total numeric(14,2) NOT NULL,
    description varchar(500),
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT invoice_line_pkey PRIMARY KEY (invoice_line_id),
    CONSTRAINT invoice_line_invoice_fkey
        FOREIGN KEY (invoice_id)
        REFERENCES public.invoice (invoice_id),
    CONSTRAINT invoice_line_product_fkey
        FOREIGN KEY (product_id)
        REFERENCES public.product (product_id),
    CONSTRAINT invoice_line_number_key UNIQUE (invoice_id, line_number),
    CONSTRAINT invoice_line_quantity_value CHECK (quantity > 0),
    CONSTRAINT invoice_line_unit_price_value CHECK (unit_price >= 0),
    CONSTRAINT invoice_line_discount_value CHECK (discount_amount >= 0),
    CONSTRAINT invoice_line_tax_value CHECK (tax_amount >= 0),
    CONSTRAINT invoice_line_total_value CHECK (line_total >= 0)
);
CREATE TABLE public.audit_event
(
    event_id bigint NOT NULL,
    event_time timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    actor_name varchar(160) NOT NULL,
    event_type varchar(80) NOT NULL,
    entity_name varchar(120) NOT NULL,
    entity_id varchar(160) NOT NULL,
    operation_status varchar(30) NOT NULL,
    request_identifier varchar(120),
    source_system varchar(120),
    event_message text,
    previous_value text,
    current_value text,
    CONSTRAINT audit_event_pkey PRIMARY KEY (event_id),
    CONSTRAINT audit_event_status_value
        CHECK (operation_status IN ('started', 'succeeded', 'failed', 'ignored')),
    CONSTRAINT audit_event_type_value
        CHECK (event_type <> ''),
    CONSTRAINT audit_event_entity_value
        CHECK (entity_name <> '' AND entity_id <> '')
);
CREATE SEQUENCE public.customer_customer_id_seq
    AS bigint
    START WITH 1000
    INCREMENT BY 1
    MINVALUE 1
    NO CYCLE;
CREATE SEQUENCE public.customer_address_address_id_seq
    AS bigint
    START WITH 1000
    INCREMENT BY 1
    MINVALUE 1
    NO CYCLE;
CREATE SEQUENCE public.product_product_id_seq
    AS bigint
    START WITH 1000
    INCREMENT BY 1
    MINVALUE 1
    NO CYCLE;
CREATE SEQUENCE public.invoice_invoice_id_seq
    AS bigint
    START WITH 1000
    INCREMENT BY 1
    MINVALUE 1
    NO CYCLE;
CREATE SEQUENCE public.invoice_line_invoice_line_id_seq
    AS bigint
    START WITH 1000
    INCREMENT BY 1
    MINVALUE 1
    NO CYCLE;
CREATE SEQUENCE public.audit_event_event_id_seq
    AS bigint
    START WITH 1000
    INCREMENT BY 1
    MINVALUE 1
    NO CYCLE;
ALTER SEQUENCE public.customer_customer_id_seq OWNED BY public.customer.customer_id;
ALTER SEQUENCE public.customer_address_address_id_seq OWNED BY public.customer_address.address_id;
ALTER SEQUENCE public.product_product_id_seq OWNED BY public.product.product_id;
ALTER SEQUENCE public.invoice_invoice_id_seq OWNED BY public.invoice.invoice_id;
ALTER SEQUENCE public.invoice_line_invoice_line_id_seq OWNED BY public.invoice_line.invoice_line_id;
ALTER SEQUENCE public.audit_event_event_id_seq OWNED BY public.audit_event.event_id;
ALTER TABLE public.customer
    ALTER COLUMN customer_id SET DEFAULT nextval('public.customer_customer_id_seq');
ALTER TABLE public.customer_address
    ALTER COLUMN address_id SET DEFAULT nextval('public.customer_address_address_id_seq');
ALTER TABLE public.product
    ALTER COLUMN product_id SET DEFAULT nextval('public.product_product_id_seq');
ALTER TABLE public.invoice
    ALTER COLUMN invoice_id SET DEFAULT nextval('public.invoice_invoice_id_seq');
ALTER TABLE public.invoice_line
    ALTER COLUMN invoice_line_id SET DEFAULT nextval('public.invoice_line_invoice_line_id_seq');
ALTER TABLE public.audit_event
    ALTER COLUMN event_id SET DEFAULT nextval('public.audit_event_event_id_seq');
CREATE INDEX customer_status_created_at_idx
    ON public.customer (status, created_at DESC);
CREATE INDEX customer_address_customer_type_idx
    ON public.customer_address (customer_id, address_type);
CREATE INDEX product_category_active_idx
    ON public.product (product_category, is_active);
CREATE INDEX product_name_search_idx
    ON public.product (lower(product_name));
CREATE INDEX invoice_customer_status_idx
    ON public.invoice (customer_id, invoice_status);
CREATE INDEX invoice_issued_at_idx
    ON public.invoice (issued_at DESC);
CREATE INDEX invoice_line_product_idx
    ON public.invoice_line (product_id);
CREATE INDEX audit_event_entity_time_idx
    ON public.audit_event (entity_name, entity_id, event_time DESC);
CREATE INDEX audit_event_actor_time_idx
    ON public.audit_event (actor_name, event_time DESC);
REVOKE ALL ON TABLE public.customer FROM PUBLIC;
REVOKE ALL ON TABLE public.customer_address FROM PUBLIC;
REVOKE ALL ON TABLE public.product FROM PUBLIC;
REVOKE ALL ON TABLE public.invoice FROM PUBLIC;
REVOKE ALL ON TABLE public.invoice_line FROM PUBLIC;
REVOKE ALL ON TABLE public.audit_event FROM PUBLIC;
REVOKE ALL ON SEQUENCE public.customer_customer_id_seq FROM PUBLIC;
REVOKE ALL ON SEQUENCE public.customer_address_address_id_seq FROM PUBLIC;
REVOKE ALL ON SEQUENCE public.product_product_id_seq FROM PUBLIC;
REVOKE ALL ON SEQUENCE public.invoice_invoice_id_seq FROM PUBLIC;
REVOKE ALL ON SEQUENCE public.invoice_line_invoice_line_id_seq FROM PUBLIC;
REVOKE ALL ON SEQUENCE public.audit_event_event_id_seq FROM PUBLIC;
GRANT USAGE ON SCHEMA public TO app_readonly;
GRANT USAGE ON SCHEMA public TO app_writer;
GRANT USAGE ON SCHEMA public TO app_service;
GRANT SELECT ON TABLE
    public.customer,
    public.customer_address,
    public.product,
    public.invoice,
    public.invoice_line,
    public.audit_event
TO app_readonly;
GRANT SELECT, INSERT, UPDATE ON TABLE
    public.customer,
    public.customer_address,
    public.product,
    public.invoice,
    public.invoice_line,
    public.audit_event
TO app_writer;
GRANT SELECT, INSERT, UPDATE ON TABLE
    public.customer,
    public.customer_address,
    public.product,
    public.invoice,
    public.invoice_line,
    public.audit_event
TO app_service;
GRANT USAGE, SELECT ON SEQUENCE
    public.customer_customer_id_seq,
    public.customer_address_address_id_seq,
    public.product_product_id_seq,
    public.invoice_invoice_id_seq,
    public.invoice_line_invoice_line_id_seq,
    public.audit_event_event_id_seq
TO app_writer;
GRANT USAGE, SELECT ON SEQUENCE
    public.customer_customer_id_seq,
    public.customer_address_address_id_seq,
    public.product_product_id_seq,
    public.invoice_invoice_id_seq,
    public.invoice_line_invoice_line_id_seq,
    public.audit_event_event_id_seq
TO app_service;
GRANT app_readonly TO app_service;
GRANT app_readonly TO app_writer;