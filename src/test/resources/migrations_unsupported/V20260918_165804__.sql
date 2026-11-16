DROP ROLE IF EXISTS reporting_user;
DROP ROLE IF EXISTS application_user;
DROP ROLE IF EXISTS analytics_role;
DROP ROLE IF EXISTS support_role;

DROP TABLE IF EXISTS public.audit_event;
DROP TABLE IF EXISTS public.invoice_line;
DROP TABLE IF EXISTS public.invoice;
DROP TABLE IF EXISTS public.payment;
DROP TABLE IF EXISTS public.subscription;
DROP TABLE IF EXISTS public.product;
DROP TABLE IF EXISTS public.customer_address;
DROP TABLE IF EXISTS public.customer;
DROP TABLE IF EXISTS public.organization;

CREATE ROLE analytics_role
    NOLOGIN
    NOSUPERUSER
    NOCREATEDB
    NOCREATEROLE
    NOINHERIT;

CREATE ROLE support_role
    NOLOGIN
    NOSUPERUSER
    NOCREATEDB
    NOCREATEROLE
    NOINHERIT;

CREATE ROLE application_user
    LOGIN
    PASSWORD 'iAmAHighlySecure!Password!1'
    NOSUPERUSER
    NOCREATEDB
    NOCREATEROLE
    INHERIT;

CREATE ROLE reporting_user
    LOGIN
    PASSWORD 'iAmAHighlySecure!Password!1'
    NOSUPERUSER
    NOCREATEDB
    NOCREATEROLE
    INHERIT;

CREATE TABLE public.organization
(
    organization_id BIGSERIAL PRIMARY KEY,
    organization_code VARCHAR(40) NOT NULL UNIQUE,
    legal_name VARCHAR(240) NOT NULL,
    display_name VARCHAR(240) NOT NULL,
    tax_identifier VARCHAR(80),
    industry_name VARCHAR(120),
    country_code CHAR(2) NOT NULL,
    timezone_name VARCHAR(80) NOT NULL DEFAULT 'UTC',
    active BOOLEAN NOT NULL DEFAULT TRUE,
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE public.customer
(
    customer_id BIGSERIAL PRIMARY KEY,
    organization_id BIGINT NOT NULL
        REFERENCES public.organization (organization_id)
        ON UPDATE CASCADE
        ON DELETE RESTRICT,
    external_customer_code VARCHAR(80) NOT NULL,
    first_name VARCHAR(120) NOT NULL,
    last_name VARCHAR(120) NOT NULL,
    email_address VARCHAR(320) NOT NULL,
    phone_number VARCHAR(60),
    preferred_language VARCHAR(20) NOT NULL DEFAULT 'en',
    marketing_consent BOOLEAN NOT NULL DEFAULT FALSE,
    account_status VARCHAR(30) NOT NULL DEFAULT 'active',
    registered_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    last_seen_at TIMESTAMPTZ,
    UNIQUE (organization_id, external_customer_code),
    UNIQUE (organization_id, email_address)
);

CREATE TABLE public.customer_address
(
    customer_address_id BIGSERIAL PRIMARY KEY,
    customer_id BIGINT NOT NULL
        REFERENCES public.customer (customer_id)
        ON UPDATE CASCADE
        ON DELETE RESTRICT,
    address_label VARCHAR(40) NOT NULL,
    recipient_name VARCHAR(240) NOT NULL,
    address_line_1 VARCHAR(240) NOT NULL,
    address_line_2 VARCHAR(240),
    city_name VARCHAR(120) NOT NULL,
    region_name VARCHAR(120),
    postal_code VARCHAR(30) NOT NULL,
    country_code CHAR(2) NOT NULL,
    is_primary BOOLEAN NOT NULL DEFAULT FALSE,
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    UNIQUE (customer_id, address_label)
);

CREATE TABLE public.product
(
    product_id BIGSERIAL PRIMARY KEY,
    organization_id BIGINT NOT NULL
        REFERENCES public.organization (organization_id)
        ON UPDATE CASCADE
        ON DELETE RESTRICT,
    product_code VARCHAR(80) NOT NULL,
    product_name VARCHAR(240) NOT NULL,
    product_description TEXT,
    product_category VARCHAR(120) NOT NULL,
    unit_price NUMERIC(18, 4) NOT NULL,
    currency_code CHAR(3) NOT NULL DEFAULT 'USD',
    tax_rate NUMERIC(7, 4) NOT NULL DEFAULT 0,
    inventory_quantity NUMERIC(18, 4) NOT NULL DEFAULT 0,
    reorder_threshold NUMERIC(18, 4) NOT NULL DEFAULT 0,
    active BOOLEAN NOT NULL DEFAULT TRUE,
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    UNIQUE (organization_id, product_code)
);

CREATE TABLE public.subscription
(
    subscription_id BIGSERIAL PRIMARY KEY,
    customer_id BIGINT NOT NULL
        REFERENCES public.customer (customer_id)
        ON UPDATE CASCADE
        ON DELETE RESTRICT,
    subscription_code VARCHAR(80) NOT NULL UNIQUE,
    plan_name VARCHAR(120) NOT NULL,
    billing_interval VARCHAR(30) NOT NULL,
    monthly_amount NUMERIC(18, 4) NOT NULL,
    currency_code CHAR(3) NOT NULL DEFAULT 'USD',
    start_date DATE NOT NULL,
    end_date DATE,
    renewal_date DATE,
    subscription_status VARCHAR(30) NOT NULL DEFAULT 'active',
    cancellation_reason TEXT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE public.invoice
(
    invoice_id BIGSERIAL PRIMARY KEY,
    organization_id BIGINT NOT NULL
        REFERENCES public.organization (organization_id)
        ON UPDATE CASCADE
        ON DELETE RESTRICT,
    customer_id BIGINT NOT NULL
        REFERENCES public.customer (customer_id)
        ON UPDATE CASCADE
        ON DELETE RESTRICT,
    subscription_id BIGINT
        REFERENCES public.subscription (subscription_id)
        ON UPDATE CASCADE
        ON DELETE RESTRICT,
    invoice_number VARCHAR(80) NOT NULL,
    invoice_status VARCHAR(30) NOT NULL DEFAULT 'draft',
    issue_date DATE NOT NULL DEFAULT CURRENT_DATE,
    due_date DATE NOT NULL,
    subtotal_amount NUMERIC(18, 4) NOT NULL DEFAULT 0,
    discount_amount NUMERIC(18, 4) NOT NULL DEFAULT 0,
    tax_amount NUMERIC(18, 4) NOT NULL DEFAULT 0,
    total_amount NUMERIC(18, 4) NOT NULL DEFAULT 0,
    currency_code CHAR(3) NOT NULL DEFAULT 'USD',
    billing_email VARCHAR(320) NOT NULL,
    billing_notes TEXT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    UNIQUE (organization_id, invoice_number)
);

CREATE TABLE public.invoice_line
(
    invoice_line_id BIGSERIAL PRIMARY KEY,
    invoice_id BIGINT NOT NULL
        REFERENCES public.invoice (invoice_id)
        ON UPDATE CASCADE
        ON DELETE RESTRICT,
    product_id BIGINT
        REFERENCES public.product (product_id)
        ON UPDATE CASCADE
        ON DELETE RESTRICT,
    line_sequence INTEGER NOT NULL,
    description VARCHAR(500) NOT NULL,
    quantity NUMERIC(18, 4) NOT NULL,
    unit_price NUMERIC(18, 4) NOT NULL,
    discount_amount NUMERIC(18, 4) NOT NULL DEFAULT 0,
    tax_rate NUMERIC(7, 4) NOT NULL DEFAULT 0,
    tax_amount NUMERIC(18, 4) NOT NULL DEFAULT 0,
    line_total NUMERIC(18, 4) NOT NULL,
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    UNIQUE (invoice_id, line_sequence)
);

CREATE TABLE public.payment
(
    payment_id BIGSERIAL PRIMARY KEY,
    invoice_id BIGINT NOT NULL
        REFERENCES public.invoice (invoice_id)
        ON UPDATE CASCADE
        ON DELETE RESTRICT,
    customer_id BIGINT NOT NULL
        REFERENCES public.customer (customer_id)
        ON UPDATE CASCADE
        ON DELETE RESTRICT,
    payment_reference VARCHAR(120) NOT NULL UNIQUE,
    payment_provider VARCHAR(80) NOT NULL,
    payment_method VARCHAR(40) NOT NULL,
    payment_status VARCHAR(30) NOT NULL DEFAULT 'pending',
    amount NUMERIC(18, 4) NOT NULL,
    currency_code CHAR(3) NOT NULL DEFAULT 'USD',
    processed_at TIMESTAMPTZ,
    failure_reason TEXT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE public.audit_event
(
    audit_event_id BIGSERIAL PRIMARY KEY,
    organization_id BIGINT
        REFERENCES public.organization (organization_id)
        ON UPDATE CASCADE
        ON DELETE RESTRICT,
    customer_id BIGINT
        REFERENCES public.customer (customer_id)
        ON UPDATE CASCADE
        ON DELETE RESTRICT,
    actor_role VARCHAR(120) NOT NULL,
    event_type VARCHAR(100) NOT NULL,
    entity_name VARCHAR(120) NOT NULL,
    entity_identifier VARCHAR(160),
    event_description TEXT NOT NULL,
    request_identifier UUID,
    client_ip_address INET,
    event_payload TEXT,
    occurred_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE INDEX customer_organization_status_idx
    ON public.customer (organization_id, account_status);

CREATE INDEX customer_email_lower_idx
    ON public.customer (LOWER(email_address));

CREATE INDEX customer_address_customer_primary_idx
    ON public.customer_address (customer_id, is_primary);

CREATE INDEX product_organization_category_idx
    ON public.product (organization_id, product_category);

CREATE INDEX product_active_inventory_idx
    ON public.product (organization_id, active, inventory_quantity);

CREATE INDEX subscription_customer_status_idx
    ON public.subscription (customer_id, subscription_status);

CREATE INDEX subscription_renewal_date_idx
    ON public.subscription (renewal_date);

CREATE INDEX invoice_customer_issue_date_idx
    ON public.invoice (customer_id, issue_date DESC);

CREATE INDEX invoice_status_due_date_idx
    ON public.invoice (invoice_status, due_date);

CREATE INDEX invoice_line_product_idx
    ON public.invoice_line (product_id);

CREATE INDEX payment_invoice_status_idx
    ON public.payment (invoice_id, payment_status);

CREATE INDEX payment_processed_at_idx
    ON public.payment (processed_at);

CREATE INDEX audit_event_organization_time_idx
    ON public.audit_event (organization_id, occurred_at DESC);

CREATE INDEX audit_event_entity_lookup_idx
    ON public.audit_event (entity_name, entity_identifier);

REVOKE ALL ON TABLE public.organization FROM PUBLIC;
REVOKE ALL ON TABLE public.customer FROM PUBLIC;
REVOKE ALL ON TABLE public.customer_address FROM PUBLIC;
REVOKE ALL ON TABLE public.product FROM PUBLIC;
REVOKE ALL ON TABLE public.subscription FROM PUBLIC;
REVOKE ALL ON TABLE public.invoice FROM PUBLIC;
REVOKE ALL ON TABLE public.invoice_line FROM PUBLIC;
REVOKE ALL ON TABLE public.payment FROM PUBLIC;
REVOKE ALL ON TABLE public.audit_event FROM PUBLIC;

GRANT USAGE ON SCHEMA public TO application_user;
GRANT USAGE ON SCHEMA public TO reporting_user;
GRANT USAGE ON SCHEMA public TO analytics_role;
GRANT USAGE ON SCHEMA public TO support_role;

GRANT SELECT, INSERT, UPDATE ON TABLE public.organization TO application_user;
GRANT SELECT, INSERT, UPDATE ON TABLE public.customer TO application_user;
GRANT SELECT, INSERT, UPDATE ON TABLE public.customer_address TO application_user;
GRANT SELECT, INSERT, UPDATE ON TABLE public.product TO application_user;
GRANT SELECT, INSERT, UPDATE ON TABLE public.subscription TO application_user;
GRANT SELECT, INSERT, UPDATE ON TABLE public.invoice TO application_user;
GRANT SELECT, INSERT, UPDATE ON TABLE public.invoice_line TO application_user;
GRANT SELECT, INSERT, UPDATE ON TABLE public.payment TO application_user;
GRANT SELECT, INSERT ON TABLE public.audit_event TO application_user;

GRANT SELECT ON TABLE public.organization TO analytics_role;
GRANT SELECT ON TABLE public.customer TO analytics_role;
GRANT SELECT ON TABLE public.customer_address TO analytics_role;
GRANT SELECT ON TABLE public.product TO analytics_role;
GRANT SELECT ON TABLE public.subscription TO analytics_role;
GRANT SELECT ON TABLE public.invoice TO analytics_role;
GRANT SELECT ON TABLE public.invoice_line TO analytics_role;
GRANT SELECT ON TABLE public.payment TO analytics_role;
GRANT SELECT ON TABLE public.audit_event TO analytics_role;

GRANT SELECT ON TABLE public.organization TO support_role;
GRANT SELECT, INSERT, UPDATE ON TABLE public.customer TO support_role;
GRANT SELECT, INSERT, UPDATE ON TABLE public.customer_address TO support_role;
GRANT SELECT ON TABLE public.product TO support_role;
GRANT SELECT ON TABLE public.subscription TO support_role;
GRANT SELECT ON TABLE public.invoice TO support_role;
GRANT SELECT ON TABLE public.invoice_line TO support_role;
GRANT SELECT ON TABLE public.payment TO support_role;
GRANT SELECT, INSERT ON TABLE public.audit_event TO support_role;

GRANT SELECT ON ALL SEQUENCES IN SCHEMA public TO analytics_role;
GRANT SELECT, UPDATE ON ALL SEQUENCES IN SCHEMA public TO application_user;
GRANT SELECT, UPDATE ON ALL SEQUENCES IN SCHEMA public TO support_role;

GRANT analytics_role TO reporting_user;
GRANT support_role TO application_user;

ALTER DEFAULT PRIVILEGES IN SCHEMA public
    GRANT SELECT ON TABLES TO analytics_role;

ALTER DEFAULT PRIVILEGES IN SCHEMA public
    GRANT USAGE, SELECT, UPDATE ON SEQUENCES TO application_user;