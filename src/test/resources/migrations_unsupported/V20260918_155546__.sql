DROP TABLE IF EXISTS public.audit_event;
DROP TABLE IF EXISTS public.invoice_line;
DROP TABLE IF EXISTS public.invoice;
DROP TABLE IF EXISTS public.product;
DROP TABLE IF EXISTS public.customer_address;
DROP TABLE IF EXISTS public.customer;
DROP TABLE IF EXISTS public.organization;

DROP INDEX IF EXISTS public.idx_audit_event_actor_created;
DROP INDEX IF EXISTS public.idx_invoice_customer_status;
DROP INDEX IF EXISTS public.idx_invoice_line_invoice_product;
DROP INDEX IF EXISTS public.idx_product_organization_sku;
DROP INDEX IF EXISTS public.idx_customer_email;

DROP ROLE IF EXISTS reporting_user;
DROP ROLE IF EXISTS application_user;
DROP ROLE IF EXISTS application_readonly;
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

CREATE ROLE application_readonly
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

CREATE TABLE public.organization
(
    organization_id BIGSERIAL PRIMARY KEY,
    organization_code VARCHAR(40) NOT NULL UNIQUE,
    legal_name VARCHAR(255) NOT NULL,
    display_name VARCHAR(255) NOT NULL,
    tax_identifier VARCHAR(100) UNIQUE,
    industry VARCHAR(100),
    headquarters_country CHAR(2) NOT NULL,
    active BOOLEAN NOT NULL DEFAULT TRUE,
    metadata JSON,
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT organization_code_format
        CHECK (organization_code = upper(organization_code)),
    CONSTRAINT organization_country_format
        CHECK (headquarters_country = upper(headquarters_country))
);

CREATE TABLE public.customer
(
    customer_id BIGSERIAL PRIMARY KEY,
    organization_id BIGINT NOT NULL,
    external_reference VARCHAR(100) NOT NULL,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) NOT NULL,
    phone_number VARCHAR(50),
    date_of_birth DATE,
    customer_status VARCHAR(20) NOT NULL DEFAULT 'active',
    marketing_consent BOOLEAN NOT NULL DEFAULT FALSE,
    preferred_currency CHAR(3) NOT NULL DEFAULT 'USD',
    risk_score NUMERIC(5,2),
    notes TEXT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT customer_organization_fk
        FOREIGN KEY (organization_id)
        REFERENCES public.organization (organization_id),
    CONSTRAINT customer_external_reference_uq
        UNIQUE (organization_id, external_reference),
    CONSTRAINT customer_status_value
        CHECK (customer_status IN ('active', 'inactive', 'suspended', 'prospect')),
    CONSTRAINT customer_risk_score_value
        CHECK (risk_score IS NULL OR risk_score BETWEEN 0 AND 100),
    CONSTRAINT customer_email_format
        CHECK (position('@' IN email) > 1)
);

CREATE TABLE public.customer_address
(
    customer_address_id BIGSERIAL PRIMARY KEY,
    customer_id BIGINT NOT NULL,
    address_type VARCHAR(20) NOT NULL,
    address_line_one VARCHAR(255) NOT NULL,
    address_line_two VARCHAR(255),
    city VARCHAR(100) NOT NULL,
    state_or_region VARCHAR(100),
    postal_code VARCHAR(30) NOT NULL,
    country_code CHAR(2) NOT NULL,
    is_primary BOOLEAN NOT NULL DEFAULT FALSE,
    valid_from DATE NOT NULL DEFAULT CURRENT_DATE,
    valid_until DATE,
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT customer_address_customer_fk
        FOREIGN KEY (customer_id)
        REFERENCES public.customer (customer_id),
    CONSTRAINT customer_address_type_value
        CHECK (address_type IN ('billing', 'shipping', 'residential', 'business')),
    CONSTRAINT customer_address_dates_value
        CHECK (valid_until IS NULL OR valid_until >= valid_from),
    CONSTRAINT customer_address_country_format
        CHECK (country_code = upper(country_code))
);

CREATE TABLE public.product
(
    product_id BIGSERIAL PRIMARY KEY,
    organization_id BIGINT NOT NULL,
    sku VARCHAR(100) NOT NULL,
    product_name VARCHAR(255) NOT NULL,
    description TEXT,
    product_category VARCHAR(100) NOT NULL,
    unit_price NUMERIC(12,2) NOT NULL,
    currency_code CHAR(3) NOT NULL DEFAULT 'USD',
    inventory_quantity INTEGER NOT NULL DEFAULT 0,
    reorder_threshold INTEGER NOT NULL DEFAULT 0,
    active BOOLEAN NOT NULL DEFAULT TRUE,
    attributes JSON,
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT product_organization_fk
        FOREIGN KEY (organization_id)
        REFERENCES public.organization (organization_id),
    CONSTRAINT product_organization_sku_uq
        UNIQUE (organization_id, sku),
    CONSTRAINT product_price_value
        CHECK (unit_price >= 0),
    CONSTRAINT product_inventory_value
        CHECK (inventory_quantity >= 0),
    CONSTRAINT product_reorder_value
        CHECK (reorder_threshold >= 0),
    CONSTRAINT product_currency_format
        CHECK (currency_code = upper(currency_code))
);

CREATE TABLE public.invoice
(
    invoice_id BIGSERIAL PRIMARY KEY,
    organization_id BIGINT NOT NULL,
    customer_id BIGINT NOT NULL,
    invoice_number VARCHAR(100) NOT NULL,
    invoice_status VARCHAR(20) NOT NULL DEFAULT 'draft',
    issued_on DATE NOT NULL DEFAULT CURRENT_DATE,
    due_on DATE,
    paid_on DATE,
    subtotal NUMERIC(14,2) NOT NULL DEFAULT 0,
    discount_total NUMERIC(14,2) NOT NULL DEFAULT 0,
    tax_total NUMERIC(14,2) NOT NULL DEFAULT 0,
    grand_total NUMERIC(14,2) NOT NULL DEFAULT 0,
    currency_code CHAR(3) NOT NULL DEFAULT 'USD',
    billing_email VARCHAR(255) NOT NULL,
    memo TEXT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT invoice_organization_fk
        FOREIGN KEY (organization_id)
        REFERENCES public.organization (organization_id),
    CONSTRAINT invoice_customer_fk
        FOREIGN KEY (customer_id)
        REFERENCES public.customer (customer_id),
    CONSTRAINT invoice_number_uq
        UNIQUE (organization_id, invoice_number),
    CONSTRAINT invoice_status_value
        CHECK (invoice_status IN ('draft', 'issued', 'partially_paid', 'paid', 'void', 'overdue')),
    CONSTRAINT invoice_due_date_value
        CHECK (due_on IS NULL OR due_on >= issued_on),
    CONSTRAINT invoice_paid_date_value
        CHECK (paid_on IS NULL OR paid_on >= issued_on),
    CONSTRAINT invoice_subtotal_value
        CHECK (subtotal >= 0),
    CONSTRAINT invoice_discount_value
        CHECK (discount_total >= 0),
    CONSTRAINT invoice_tax_value
        CHECK (tax_total >= 0),
    CONSTRAINT invoice_grand_total_value
        CHECK (grand_total = subtotal - discount_total + tax_total),
    CONSTRAINT invoice_currency_format
        CHECK (currency_code = upper(currency_code))
);

CREATE TABLE public.invoice_line
(
    invoice_line_id BIGSERIAL PRIMARY KEY,
    invoice_id BIGINT NOT NULL,
    product_id BIGINT NOT NULL,
    line_number INTEGER NOT NULL,
    quantity NUMERIC(12,3) NOT NULL,
    unit_price NUMERIC(12,2) NOT NULL,
    discount_amount NUMERIC(12,2) NOT NULL DEFAULT 0,
    tax_amount NUMERIC(12,2) NOT NULL DEFAULT 0,
    line_total NUMERIC(14,2) NOT NULL,
    description TEXT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT invoice_line_invoice_fk
        FOREIGN KEY (invoice_id)
        REFERENCES public.invoice (invoice_id),
    CONSTRAINT invoice_line_product_fk
        FOREIGN KEY (product_id)
        REFERENCES public.product (product_id),
    CONSTRAINT invoice_line_number_uq
        UNIQUE (invoice_id, line_number),
    CONSTRAINT invoice_line_quantity_value
        CHECK (quantity > 0),
    CONSTRAINT invoice_line_unit_price_value
        CHECK (unit_price >= 0),
    CONSTRAINT invoice_line_discount_value
        CHECK (discount_amount >= 0),
    CONSTRAINT invoice_line_tax_value
        CHECK (tax_amount >= 0),
    CONSTRAINT invoice_line_total_value
        CHECK (
            line_total = round(
                (quantity * unit_price) - discount_amount + tax_amount,
                2
            )
        )
);

CREATE TABLE public.audit_event
(
    audit_event_id BIGSERIAL PRIMARY KEY,
    organization_id BIGINT,
    actor_identifier VARCHAR(255) NOT NULL,
    event_type VARCHAR(100) NOT NULL,
    entity_name VARCHAR(100) NOT NULL,
    entity_identifier VARCHAR(100),
    event_payload JSON,
    request_identifier UUID,
    source_ip_address TEXT,
    occurred_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT audit_event_organization_fk
        FOREIGN KEY (organization_id)
        REFERENCES public.organization (organization_id)
);

CREATE INDEX idx_customer_email
    ON public.customer (lower(email));

CREATE INDEX idx_product_organization_sku
    ON public.product (organization_id, sku);

CREATE INDEX idx_invoice_customer_status
    ON public.invoice (customer_id, invoice_status, issued_on DESC);

CREATE INDEX idx_invoice_line_invoice_product
    ON public.invoice_line (invoice_id, product_id);

CREATE INDEX idx_audit_event_actor_created
    ON public.audit_event (actor_identifier, occurred_at DESC);

REVOKE ALL PRIVILEGES ON TABLE
    public.organization,
    public.customer,
    public.customer_address,
    public.product,
    public.invoice,
    public.invoice_line,
    public.audit_event
FROM PUBLIC;

REVOKE ALL PRIVILEGES ON SEQUENCE
    public.organization_organization_id_seq,
    public.customer_customer_id_seq,
    public.customer_address_customer_address_id_seq,
    public.product_product_id_seq,
    public.invoice_invoice_id_seq,
    public.invoice_line_invoice_line_id_seq,
    public.audit_event_audit_event_id_seq
FROM PUBLIC;

GRANT USAGE ON SCHEMA public
TO application_user;

GRANT USAGE ON SCHEMA public
TO application_readonly;

GRANT USAGE ON SCHEMA public
TO reporting_user;

GRANT USAGE ON SCHEMA public
TO migration_owner;

GRANT SELECT, INSERT, UPDATE, DELETE
ON TABLE
    public.organization,
    public.customer,
    public.customer_address,
    public.product,
    public.invoice,
    public.invoice_line,
    public.audit_event
TO application_user;

GRANT USAGE, SELECT
ON SEQUENCE
    public.organization_organization_id_seq,
    public.customer_customer_id_seq,
    public.customer_address_customer_address_id_seq,
    public.product_product_id_seq,
    public.invoice_invoice_id_seq,
    public.invoice_line_invoice_line_id_seq,
    public.audit_event_audit_event_id_seq
TO application_user;

GRANT SELECT
ON TABLE
    public.organization,
    public.customer,
    public.customer_address,
    public.product,
    public.invoice,
    public.invoice_line,
    public.audit_event
TO application_readonly;

GRANT SELECT
ON TABLE
    public.organization,
    public.customer,
    public.customer_address,
    public.product,
    public.invoice,
    public.invoice_line,
    public.audit_event
TO reporting_user;

GRANT USAGE, SELECT
ON SEQUENCE
    public.organization_organization_id_seq,
    public.customer_customer_id_seq,
    public.customer_address_customer_address_id_seq,
    public.product_product_id_seq,
    public.invoice_invoice_id_seq,
    public.invoice_line_invoice_line_id_seq,
    public.audit_event_audit_event_id_seq
TO reporting_user;

GRANT application_readonly
TO reporting_user;

GRANT SELECT, INSERT, UPDATE, DELETE
ON ALL TABLES
IN SCHEMA public
TO migration_owner;

GRANT USAGE, SELECT, UPDATE
ON ALL SEQUENCES
IN SCHEMA public
TO migration_owner;

REVOKE CREATE
ON SCHEMA public
FROM PUBLIC;