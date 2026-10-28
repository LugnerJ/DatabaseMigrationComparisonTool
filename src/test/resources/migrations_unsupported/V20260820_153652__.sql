DROP FUNCTION IF EXISTS public.customer_lifetime_value(bigint);
DROP TABLE IF EXISTS public.invoice_items;
DROP TABLE IF EXISTS public.invoices;
DROP TABLE IF EXISTS public.product_tags;
DROP TABLE IF EXISTS public.tags;
DROP TABLE IF EXISTS public.products;
DROP TABLE IF EXISTS public.customer_addresses;
DROP TABLE IF EXISTS public.addresses;
DROP TABLE IF EXISTS public.customers;
DROP TABLE IF EXISTS public.audit_events;
DROP TABLE IF EXISTS public.organizations;
DROP ROLE IF EXISTS app_reader;
DROP ROLE IF EXISTS app_writer;
DROP ROLE IF EXISTS app_owner;

CREATE ROLE app_owner
    LOGIN
    PASSWORD 'iAmAHighlySecure!Password!1'
    NOSUPERUSER
    CREATEDB
    NOCREATEROLE
    INHERIT;

CREATE ROLE app_writer
    LOGIN
    PASSWORD 'iAmAHighlySecure!Password!1'
    NOSUPERUSER
    NOCREATEDB
    NOCREATEROLE
    INHERIT;

CREATE ROLE app_reader
    NOLOGIN
    NOSUPERUSER
    NOCREATEDB
    NOCREATEROLE
    INHERIT;

CREATE TABLE public.organizations
(
    organization_id bigserial PRIMARY KEY,
    organization_code varchar(40) NOT NULL UNIQUE,
    organization_name varchar(200) NOT NULL,
    legal_name varchar(300),
    industry varchar(120),
    country_code char(2) NOT NULL,
    tax_identifier varchar(80),
    active boolean NOT NULL DEFAULT true,
    settings jsonb NOT NULL DEFAULT '{}'::jsonb,
    created_at timestamp with time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at timestamp with time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT organizations_country_code_length
        CHECK (length(country_code) = 2),
    CONSTRAINT organizations_name_not_blank
        CHECK (length(btrim(organization_name)) > 0)
);

CREATE TABLE public.customers
(
    customer_id bigserial PRIMARY KEY,
    organization_id bigint NOT NULL,
    external_reference varchar(120),
    first_name varchar(120) NOT NULL,
    last_name varchar(120) NOT NULL,
    email varchar(320) NOT NULL,
    phone_number varchar(40),
    status varchar(30) NOT NULL DEFAULT 'active',
    credit_limit numeric(14,2) NOT NULL DEFAULT 0.00,
    marketing_allowed boolean NOT NULL DEFAULT false,
    profile_data jsonb NOT NULL DEFAULT '{}'::jsonb,
    registered_at timestamp with time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
    last_contacted_at timestamp with time zone,
    CONSTRAINT customers_organization_fk
        FOREIGN KEY (organization_id)
        REFERENCES public.organizations (organization_id)
        ON DELETE CASCADE,
    CONSTRAINT customers_status_valid
        CHECK (status IN ('active', 'inactive', 'suspended', 'prospect')),
    CONSTRAINT customers_credit_limit_valid
        CHECK (credit_limit >= 0),
    CONSTRAINT customers_email_not_blank
        CHECK (length(btrim(email)) > 3),
    CONSTRAINT customers_name_not_blank
        CHECK (
            length(btrim(first_name)) > 0
            AND length(btrim(last_name)) > 0
        )
);

CREATE TABLE public.addresses
(
    address_id bigserial PRIMARY KEY,
    customer_id bigint NOT NULL,
    address_type varchar(20) NOT NULL DEFAULT 'billing',
    address_line_one varchar(240) NOT NULL,
    address_line_two varchar(240),
    city varchar(120) NOT NULL,
    state_region varchar(120),
    postal_code varchar(30) NOT NULL,
    country_code char(2) NOT NULL,
    is_primary boolean NOT NULL DEFAULT false,
    created_at timestamp with time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT addresses_customer_fk
        FOREIGN KEY (customer_id)
        REFERENCES public.customers (customer_id)
        ON DELETE CASCADE,
    CONSTRAINT addresses_type_valid
        CHECK (address_type IN ('billing', 'shipping', 'other')),
    CONSTRAINT addresses_country_code_length
        CHECK (length(country_code) = 2)
);

CREATE TABLE public.customer_addresses
(
    customer_id bigint NOT NULL,
    address_id bigint NOT NULL,
    assigned_at timestamp with time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
    assignment_label varchar(80),
    PRIMARY KEY (customer_id, address_id),
    CONSTRAINT customer_addresses_customer_fk
        FOREIGN KEY (customer_id)
        REFERENCES public.customers (customer_id)
        ON DELETE CASCADE,
    CONSTRAINT customer_addresses_address_fk
        FOREIGN KEY (address_id)
        REFERENCES public.addresses (address_id)
        ON DELETE CASCADE
);

CREATE TABLE public.products
(
    product_id bigserial PRIMARY KEY,
    organization_id bigint NOT NULL,
    sku varchar(80) NOT NULL,
    product_name varchar(240) NOT NULL,
    description text,
    product_category varchar(120),
    unit_price numeric(14,2) NOT NULL,
    currency_code char(3) NOT NULL DEFAULT 'USD',
    available_quantity integer NOT NULL DEFAULT 0,
    reorder_level integer NOT NULL DEFAULT 0,
    active boolean NOT NULL DEFAULT true,
    attributes jsonb NOT NULL DEFAULT '{}'::jsonb,
    created_at timestamp with time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at timestamp with time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT products_organization_fk
        FOREIGN KEY (organization_id)
        REFERENCES public.organizations (organization_id)
        ON DELETE CASCADE,
    CONSTRAINT products_sku_unique
        UNIQUE (organization_id, sku),
    CONSTRAINT products_price_valid
        CHECK (unit_price >= 0),
    CONSTRAINT products_quantity_valid
        CHECK (available_quantity >= 0 AND reorder_level >= 0),
    CONSTRAINT products_currency_length
        CHECK (length(currency_code) = 3)
);

CREATE TABLE public.tags
(
    tag_id bigserial PRIMARY KEY,
    organization_id bigint NOT NULL,
    tag_name varchar(80) NOT NULL,
    tag_color varchar(20),
    created_at timestamp with time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT tags_organization_fk
        FOREIGN KEY (organization_id)
        REFERENCES public.organizations (organization_id)
        ON DELETE CASCADE,
    CONSTRAINT tags_name_unique
        UNIQUE (organization_id, tag_name)
);

CREATE TABLE public.product_tags
(
    product_id bigint NOT NULL,
    tag_id bigint NOT NULL,
    tagged_at timestamp with time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (product_id, tag_id),
    CONSTRAINT product_tags_product_fk
        FOREIGN KEY (product_id)
        REFERENCES public.products (product_id)
        ON DELETE CASCADE,
    CONSTRAINT product_tags_tag_fk
        FOREIGN KEY (tag_id)
        REFERENCES public.tags (tag_id)
        ON DELETE CASCADE
);

CREATE TABLE public.invoices
(
    invoice_id bigserial PRIMARY KEY,
    organization_id bigint NOT NULL,
    customer_id bigint NOT NULL,
    invoice_number varchar(60) NOT NULL,
    invoice_status varchar(30) NOT NULL DEFAULT 'draft',
    issued_on date,
    due_on date,
    subtotal numeric(14,2) NOT NULL DEFAULT 0.00,
    tax_amount numeric(14,2) NOT NULL DEFAULT 0.00,
    discount_amount numeric(14,2) NOT NULL DEFAULT 0.00,
    total_amount numeric(14,2) NOT NULL DEFAULT 0.00,
    currency_code char(3) NOT NULL DEFAULT 'USD',
    notes text,
    metadata jsonb NOT NULL DEFAULT '{}'::jsonb,
    created_at timestamp with time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT invoices_organization_fk
        FOREIGN KEY (organization_id)
        REFERENCES public.organizations (organization_id)
        ON DELETE CASCADE,
    CONSTRAINT invoices_customer_fk
        FOREIGN KEY (customer_id)
        REFERENCES public.customers (customer_id)
        ON DELETE RESTRICT,
    CONSTRAINT invoices_number_unique
        UNIQUE (organization_id, invoice_number),
    CONSTRAINT invoices_status_valid
        CHECK (invoice_status IN ('draft', 'issued', 'paid', 'void', 'overdue')),
    CONSTRAINT invoices_amounts_valid
        CHECK (
            subtotal >= 0
            AND tax_amount >= 0
            AND discount_amount >= 0
            AND total_amount >= 0
        ),
    CONSTRAINT invoices_dates_valid
        CHECK (due_on IS NULL OR issued_on IS NULL OR due_on >= issued_on)
);

CREATE TABLE public.invoice_items
(
    invoice_item_id bigserial PRIMARY KEY,
    invoice_id bigint NOT NULL,
    product_id bigint,
    item_description varchar(300) NOT NULL,
    quantity numeric(12,3) NOT NULL,
    unit_price numeric(14,2) NOT NULL,
    tax_rate numeric(6,3) NOT NULL DEFAULT 0.000,
    line_total numeric(14,2) NOT NULL,
    item_metadata jsonb NOT NULL DEFAULT '{}'::jsonb,
    CONSTRAINT invoice_items_invoice_fk
        FOREIGN KEY (invoice_id)
        REFERENCES public.invoices (invoice_id)
        ON DELETE CASCADE,
    CONSTRAINT invoice_items_product_fk
        FOREIGN KEY (product_id)
        REFERENCES public.products (product_id)
        ON DELETE RESTRICT,
    CONSTRAINT invoice_items_quantity_valid
        CHECK (quantity > 0),
    CONSTRAINT invoice_items_price_valid
        CHECK (unit_price >= 0 AND line_total >= 0),
    CONSTRAINT invoice_items_tax_rate_valid
        CHECK (tax_rate >= 0 AND tax_rate <= 100)
);

CREATE TABLE public.audit_events
(
    audit_event_id bigserial PRIMARY KEY,
    organization_id bigint,
    actor_role varchar(120) NOT NULL,
    event_type varchar(100) NOT NULL,
    entity_name varchar(120) NOT NULL,
    entity_id bigint,
    event_payload jsonb NOT NULL DEFAULT '{}'::jsonb,
    occurred_at timestamp with time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
    request_identifier varchar(120),
    CONSTRAINT audit_events_organization_fk
        FOREIGN KEY (organization_id)
        REFERENCES public.organizations (organization_id)
        ON DELETE RESTRICT
);

CREATE INDEX customers_organization_idx
    ON public.customers (organization_id);

CREATE INDEX customers_email_idx
    ON public.customers (lower(email));

CREATE INDEX addresses_customer_primary_idx
    ON public.addresses (customer_id, is_primary);

CREATE INDEX products_organization_active_idx
    ON public.products (organization_id, active);

CREATE INDEX products_name_search_idx
    ON public.products (lower(product_name));

CREATE INDEX invoices_customer_status_idx
    ON public.invoices (customer_id, invoice_status);

CREATE INDEX invoices_due_date_idx
    ON public.invoices (due_on)
    WHERE invoice_status IN ('issued', 'overdue');

CREATE INDEX invoice_items_invoice_idx
    ON public.invoice_items (invoice_id);

CREATE INDEX audit_events_entity_idx
    ON public.audit_events (entity_name, entity_id, occurred_at);

CREATE FUNCTION public.customer_lifetime_value(p_customer_id bigint)
RETURNS numeric
LANGUAGE sql
STABLE
AS $function$
    SELECT COALESCE(
        SUM(
            CASE
                WHEN i.invoice_status IN ('issued', 'paid', 'overdue')
                THEN i.total_amount
                ELSE 0
            END
        ),
        0.00
    )
    FROM public.invoices AS i
    WHERE i.customer_id = p_customer_id;
$function$;

GRANT USAGE ON SCHEMA public TO app_reader;
GRANT USAGE ON SCHEMA public TO app_writer;
GRANT USAGE ON SCHEMA public TO app_owner;

GRANT SELECT ON
    public.organizations,
    public.customers,
    public.addresses,
    public.customer_addresses,
    public.products,
    public.tags,
    public.product_tags,
    public.invoices,
    public.invoice_items,
    public.audit_events
TO app_reader;

GRANT SELECT, INSERT, UPDATE ON
    public.customers,
    public.addresses,
    public.customer_addresses,
    public.products,
    public.tags,
    public.product_tags,
    public.invoices,
    public.invoice_items,
    public.audit_events
TO app_writer;

GRANT SELECT, INSERT, UPDATE, DELETE ON
    public.organizations,
    public.customers,
    public.addresses,
    public.customer_addresses,
    public.products,
    public.tags,
    public.product_tags,
    public.invoices,
    public.invoice_items,
    public.audit_events
TO app_owner;

GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO app_writer;

GRANT USAGE, SELECT, UPDATE ON ALL SEQUENCES IN SCHEMA public TO app_owner;

GRANT EXECUTE
ON FUNCTION public.customer_lifetime_value(bigint)
TO app_reader, app_writer, app_owner;

REVOKE INSERT, UPDATE, DELETE
ON public.organizations
FROM app_reader, app_writer;

REVOKE UPDATE, DELETE
ON public.audit_events
FROM app_writer;

REVOKE ALL
ON FUNCTION public.customer_lifetime_value(bigint)
FROM PUBLIC;

GRANT EXECUTE
ON FUNCTION public.customer_lifetime_value(bigint)
TO app_reader, app_writer, app_owner;