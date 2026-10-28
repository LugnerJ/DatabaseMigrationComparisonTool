DROP VIEW IF EXISTS public.customer_account_summary;
DROP FUNCTION IF EXISTS public.calculate_invoice_total(bigint);
DROP TABLE IF EXISTS public.audit_events;
DROP TABLE IF EXISTS public.invoice_items;
DROP TABLE IF EXISTS public.payments;
DROP TABLE IF EXISTS public.invoices;
DROP TABLE IF EXISTS public.products;
DROP TABLE IF EXISTS public.customers;
DROP TABLE IF EXISTS public.app_users;
DROP TABLE IF EXISTS public.tenants;
DROP ROLE IF EXISTS migration_reader;
DROP ROLE IF EXISTS migration_writer;
DROP ROLE IF EXISTS migration_owner;

CREATE ROLE migration_owner
    LOGIN
    PASSWORD 'iAmAHighlySecure!Password!1'
    NOSUPERUSER
    CREATEDB
    NOCREATEROLE
    INHERIT
    NOREPLICATION
    NOBYPASSRLS;

CREATE ROLE migration_writer
    LOGIN
    PASSWORD 'iAmAHighlySecure!Password!1'
    NOSUPERUSER
    NOCREATEDB
    NOCREATEROLE
    INHERIT
    NOREPLICATION
    NOBYPASSRLS;

CREATE ROLE migration_reader
    LOGIN
    PASSWORD 'iAmAHighlySecure!Password!1'
    NOSUPERUSER
    NOCREATEDB
    NOCREATEROLE
    INHERIT
    NOREPLICATION
    NOBYPASSRLS;

REVOKE ALL PRIVILEGES ON SCHEMA public FROM PUBLIC;
GRANT USAGE ON SCHEMA public TO migration_reader;
GRANT USAGE ON SCHEMA public TO migration_writer;
GRANT USAGE, CREATE ON SCHEMA public TO migration_owner;

CREATE TABLE public.tenants (
    tenant_id bigint GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    tenant_code varchar(64) NOT NULL UNIQUE,
    tenant_name varchar(255) NOT NULL,
    billing_email varchar(320) NOT NULL,
    is_active boolean NOT NULL DEFAULT true,
    settings json NOT NULL DEFAULT '{}'::json,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT tenants_code_nonempty CHECK (length(btrim(tenant_code)) > 0),
    CONSTRAINT tenants_name_nonempty CHECK (length(btrim(tenant_name)) > 0),
    CONSTRAINT tenants_email_nonempty CHECK (length(btrim(billing_email)) > 3)
);

CREATE TABLE public.app_users (
    user_id bigint GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    tenant_id bigint NOT NULL,
    external_subject varchar(255) NOT NULL,
    email varchar(320) NOT NULL,
    display_name varchar(255) NOT NULL,
    user_status varchar(32) NOT NULL DEFAULT 'active',
    last_login_at timestamptz,
    preferences json NOT NULL DEFAULT '{}'::json,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT app_users_tenant_fk
        FOREIGN KEY (tenant_id)
        REFERENCES public.tenants (tenant_id)
        ON UPDATE RESTRICT
        ON DELETE RESTRICT,
    CONSTRAINT app_users_status_valid
        CHECK (user_status IN ('active', 'invited', 'suspended', 'disabled')),
    CONSTRAINT app_users_email_nonempty
        CHECK (length(btrim(email)) > 3),
    CONSTRAINT app_users_subject_unique
        UNIQUE (tenant_id, external_subject)
);

CREATE TABLE public.customers (
    customer_id bigint GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    tenant_id bigint NOT NULL,
    customer_number varchar(64) NOT NULL,
    legal_name varchar(255) NOT NULL,
    contact_email varchar(320),
    phone_number varchar(64),
    tax_identifier varchar(128),
    customer_status varchar(32) NOT NULL DEFAULT 'prospect',
    metadata json NOT NULL DEFAULT '{}'::json,
    created_by bigint,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT customers_tenant_fk
        FOREIGN KEY (tenant_id)
        REFERENCES public.tenants (tenant_id)
        ON UPDATE RESTRICT
        ON DELETE RESTRICT,
    CONSTRAINT customers_created_by_fk
        FOREIGN KEY (created_by)
        REFERENCES public.app_users (user_id)
        ON UPDATE RESTRICT
        ON DELETE RESTRICT,
    CONSTRAINT customers_status_valid
        CHECK (customer_status IN ('prospect', 'active', 'inactive', 'blocked')),
    CONSTRAINT customers_number_unique
        UNIQUE (tenant_id, customer_number)
);

CREATE TABLE public.products (
    product_id bigint GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    tenant_id bigint NOT NULL,
    sku varchar(96) NOT NULL,
    product_name varchar(255) NOT NULL,
    product_description text,
    unit_price numeric(18, 4) NOT NULL DEFAULT 0,
    currency_code char(3) NOT NULL DEFAULT 'USD',
    is_taxable boolean NOT NULL DEFAULT true,
    is_active boolean NOT NULL DEFAULT true,
    attributes json NOT NULL DEFAULT '{}'::json,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT products_tenant_fk
        FOREIGN KEY (tenant_id)
        REFERENCES public.tenants (tenant_id)
        ON UPDATE RESTRICT
        ON DELETE RESTRICT,
    CONSTRAINT products_sku_unique
        UNIQUE (tenant_id, sku),
    CONSTRAINT products_price_nonnegative
        CHECK (unit_price >= 0),
    CONSTRAINT products_currency_valid
        CHECK (currency_code ~ '^[A-Z]{3}$')
);

CREATE TABLE public.invoices (
    invoice_id bigint GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    tenant_id bigint NOT NULL,
    customer_id bigint NOT NULL,
    invoice_number varchar(96) NOT NULL,
    invoice_status varchar(32) NOT NULL DEFAULT 'draft',
    issued_on date,
    due_on date,
    subtotal numeric(18, 4) NOT NULL DEFAULT 0,
    tax_total numeric(18, 4) NOT NULL DEFAULT 0,
    discount_total numeric(18, 4) NOT NULL DEFAULT 0,
    grand_total numeric(18, 4) NOT NULL DEFAULT 0,
    currency_code char(3) NOT NULL DEFAULT 'USD',
    notes text,
    created_by bigint,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT invoices_tenant_fk
        FOREIGN KEY (tenant_id)
        REFERENCES public.tenants (tenant_id)
        ON UPDATE RESTRICT
        ON DELETE RESTRICT,
    CONSTRAINT invoices_customer_fk
        FOREIGN KEY (customer_id)
        REFERENCES public.customers (customer_id)
        ON UPDATE RESTRICT
        ON DELETE RESTRICT,
    CONSTRAINT invoices_created_by_fk
        FOREIGN KEY (created_by)
        REFERENCES public.app_users (user_id)
        ON UPDATE RESTRICT
        ON DELETE RESTRICT,
    CONSTRAINT invoices_number_unique
        UNIQUE (tenant_id, invoice_number),
    CONSTRAINT invoices_status_valid
        CHECK (invoice_status IN ('draft', 'issued', 'partially_paid', 'paid', 'void')),
    CONSTRAINT invoices_amounts_nonnegative
        CHECK (subtotal >= 0 AND tax_total >= 0 AND discount_total >= 0 AND grand_total >= 0),
    CONSTRAINT invoices_dates_valid
        CHECK (due_on IS NULL OR issued_on IS NULL OR due_on >= issued_on)
);

CREATE TABLE public.invoice_items (
    invoice_item_id bigint GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    invoice_id bigint NOT NULL,
    product_id bigint,
    line_number integer NOT NULL,
    description varchar(500) NOT NULL,
    quantity numeric(18, 4) NOT NULL,
    unit_price numeric(18, 4) NOT NULL,
    tax_rate numeric(9, 6) NOT NULL DEFAULT 0,
    discount_amount numeric(18, 4) NOT NULL DEFAULT 0,
    line_total numeric(18, 4) NOT NULL,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT invoice_items_invoice_fk
        FOREIGN KEY (invoice_id)
        REFERENCES public.invoices (invoice_id)
        ON UPDATE RESTRICT
        ON DELETE RESTRICT,
    CONSTRAINT invoice_items_product_fk
        FOREIGN KEY (product_id)
        REFERENCES public.products (product_id)
        ON UPDATE RESTRICT
        ON DELETE RESTRICT,
    CONSTRAINT invoice_items_line_unique
        UNIQUE (invoice_id, line_number),
    CONSTRAINT invoice_items_quantity_positive
        CHECK (quantity > 0),
    CONSTRAINT invoice_items_price_nonnegative
        CHECK (unit_price >= 0),
    CONSTRAINT invoice_items_tax_valid
        CHECK (tax_rate >= 0 AND tax_rate <= 100),
    CONSTRAINT invoice_items_discount_nonnegative
        CHECK (discount_amount >= 0),
    CONSTRAINT invoice_items_total_nonnegative
        CHECK (line_total >= 0)
);

CREATE TABLE public.payments (
    payment_id bigint GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    tenant_id bigint NOT NULL,
    invoice_id bigint NOT NULL,
    payment_reference varchar(128) NOT NULL,
    payment_method varchar(32) NOT NULL,
    payment_status varchar(32) NOT NULL DEFAULT 'pending',
    amount numeric(18, 4) NOT NULL,
    currency_code char(3) NOT NULL DEFAULT 'USD',
    received_at timestamptz,
    processor_response json,
    created_by bigint,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT payments_tenant_fk
        FOREIGN KEY (tenant_id)
        REFERENCES public.tenants (tenant_id)
        ON UPDATE RESTRICT
        ON DELETE RESTRICT,
    CONSTRAINT payments_invoice_fk
        FOREIGN KEY (invoice_id)
        REFERENCES public.invoices (invoice_id)
        ON UPDATE RESTRICT
        ON DELETE RESTRICT,
    CONSTRAINT payments_created_by_fk
        FOREIGN KEY (created_by)
        REFERENCES public.app_users (user_id)
        ON UPDATE RESTRICT
        ON DELETE RESTRICT,
    CONSTRAINT payments_reference_unique
        UNIQUE (tenant_id, payment_reference),
    CONSTRAINT payments_method_valid
        CHECK (payment_method IN ('card', 'bank_transfer', 'cash', 'credit', 'other')),
    CONSTRAINT payments_status_valid
        CHECK (payment_status IN ('pending', 'authorized', 'settled', 'failed', 'refunded')),
    CONSTRAINT payments_amount_positive
        CHECK (amount > 0),
    CONSTRAINT payments_currency_valid
        CHECK (currency_code ~ '^[A-Z]{3}$')
);

CREATE TABLE public.audit_events (
    event_id bigint GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    tenant_id bigint,
    actor_user_id bigint,
    event_type varchar(128) NOT NULL,
    entity_type varchar(128) NOT NULL,
    entity_id bigint,
    event_payload json NOT NULL DEFAULT '{}'::json,
    request_id uuid,
    occurred_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT audit_events_tenant_fk
        FOREIGN KEY (tenant_id)
        REFERENCES public.tenants (tenant_id)
        ON UPDATE RESTRICT
        ON DELETE RESTRICT,
    CONSTRAINT audit_events_actor_fk
        FOREIGN KEY (actor_user_id)
        REFERENCES public.app_users (user_id)
        ON UPDATE RESTRICT
        ON DELETE RESTRICT,
    CONSTRAINT audit_events_type_nonempty
        CHECK (length(btrim(event_type)) > 0),
    CONSTRAINT audit_events_entity_nonempty
        CHECK (length(btrim(entity_type)) > 0)
);

CREATE INDEX tenants_active_idx
    ON public.tenants (is_active, tenant_id);

CREATE INDEX app_users_tenant_status_idx
    ON public.app_users (tenant_id, user_status, email);

CREATE INDEX customers_tenant_status_idx
    ON public.customers (tenant_id, customer_status, legal_name);

CREATE INDEX products_tenant_active_idx
    ON public.products (tenant_id, is_active, product_name);

CREATE INDEX invoices_customer_status_idx
    ON public.invoices (customer_id, invoice_status, due_on);

CREATE INDEX invoices_tenant_date_idx
    ON public.invoices (tenant_id, issued_on DESC, invoice_id DESC);

CREATE INDEX invoice_items_product_idx
    ON public.invoice_items (product_id, invoice_id);

CREATE INDEX payments_invoice_status_idx
    ON public.payments (invoice_id, payment_status, received_at);

CREATE INDEX audit_events_tenant_time_idx
    ON public.audit_events (tenant_id, occurred_at DESC, event_id DESC);

CREATE OR REPLACE FUNCTION public.calculate_invoice_total(p_invoice_id bigint)
RETURNS numeric
LANGUAGE sql
STABLE
AS $function$
    SELECT COALESCE(
        SUM(
            ROUND(
                (ii.quantity * ii.unit_price)
                - ii.discount_amount
                + ((ii.quantity * ii.unit_price - ii.discount_amount) * ii.tax_rate / 100),
                4
            )
        ),
        0
    )::numeric(18,4)
    FROM public.invoice_items AS ii
    WHERE ii.invoice_id = p_invoice_id
$function$;

CREATE VIEW public.customer_account_summary AS
SELECT
    c.tenant_id,
    c.customer_id,
    c.customer_number,
    c.legal_name,
    c.customer_status,
    COUNT(DISTINCT i.invoice_id)::bigint AS invoice_count,
    COALESCE(SUM(i.grand_total) FILTER (WHERE i.invoice_status <> 'void'), 0)::numeric(18,4) AS invoiced_total,
    COALESCE(SUM(p.amount) FILTER (WHERE p.payment_status = 'settled'), 0)::numeric(18,4) AS settled_total,
    (
        COALESCE(SUM(i.grand_total) FILTER (WHERE i.invoice_status <> 'void'), 0)
        - COALESCE(SUM(p.amount) FILTER (WHERE p.payment_status = 'settled'), 0)
    )::numeric(18,4) AS outstanding_total,
    MAX(i.issued_on) AS most_recent_invoice_date
FROM public.customers AS c
LEFT JOIN public.invoices AS i
    ON i.customer_id = c.customer_id
LEFT JOIN public.payments AS p
    ON p.invoice_id = i.invoice_id
GROUP BY
    c.tenant_id,
    c.customer_id,
    c.customer_number,
    c.legal_name,
    c.customer_status;

REVOKE ALL PRIVILEGES ON ALL TABLES IN SCHEMA public FROM PUBLIC;
REVOKE ALL PRIVILEGES ON ALL SEQUENCES IN SCHEMA public FROM PUBLIC;
REVOKE ALL PRIVILEGES ON ALL FUNCTIONS IN SCHEMA public FROM PUBLIC;

GRANT SELECT ON public.tenants TO migration_reader;
GRANT SELECT ON public.app_users TO migration_reader;
GRANT SELECT ON public.customers TO migration_reader;
GRANT SELECT ON public.products TO migration_reader;
GRANT SELECT ON public.invoices TO migration_reader;
GRANT SELECT ON public.invoice_items TO migration_reader;
GRANT SELECT ON public.payments TO migration_reader;
GRANT SELECT ON public.audit_events TO migration_reader;
GRANT SELECT ON public.customer_account_summary TO migration_reader;

GRANT SELECT, INSERT, UPDATE ON public.tenants TO migration_writer;
GRANT SELECT, INSERT, UPDATE ON public.app_users TO migration_writer;
GRANT SELECT, INSERT, UPDATE ON public.customers TO migration_writer;
GRANT SELECT, INSERT, UPDATE ON public.products TO migration_writer;
GRANT SELECT, INSERT, UPDATE ON public.invoices TO migration_writer;
GRANT SELECT, INSERT, UPDATE ON public.invoice_items TO migration_writer;
GRANT SELECT, INSERT, UPDATE ON public.payments TO migration_writer;
GRANT SELECT, INSERT ON public.audit_events TO migration_writer;
GRANT SELECT ON public.customer_account_summary TO migration_writer;
GRANT EXECUTE ON FUNCTION public.calculate_invoice_total(bigint) TO migration_writer;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO migration_writer;

GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA public TO migration_owner;
GRANT ALL PRIVILEGES ON ALL SEQUENCES IN SCHEMA public TO migration_owner;
GRANT EXECUTE ON ALL FUNCTIONS IN SCHEMA public TO migration_owner;

GRANT migration_reader TO migration_writer;
GRANT migration_writer TO migration_owner;

ALTER DEFAULT PRIVILEGES IN SCHEMA public
    GRANT SELECT ON TABLES TO migration_reader;

ALTER DEFAULT PRIVILEGES IN SCHEMA public
    GRANT SELECT, INSERT, UPDATE ON TABLES TO migration_writer;

ALTER DEFAULT PRIVILEGES IN SCHEMA public
    GRANT USAGE, SELECT ON SEQUENCES TO migration_writer;

ALTER DEFAULT PRIVILEGES IN SCHEMA public
    GRANT EXECUTE ON FUNCTIONS TO migration_writer;