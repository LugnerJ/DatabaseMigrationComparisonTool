DROP TABLE IF EXISTS public.audit_events;
DROP TABLE IF EXISTS public.webhook_deliveries;
DROP TABLE IF EXISTS public.invoice_items;
DROP TABLE IF EXISTS public.invoices;
DROP TABLE IF EXISTS public.payment_transactions;
DROP TABLE IF EXISTS public.subscription_features;
DROP TABLE IF EXISTS public.subscriptions;
DROP TABLE IF EXISTS public.customer_addresses;
DROP TABLE IF EXISTS public.customers;
DROP TABLE IF EXISTS public.products;
DROP TABLE IF EXISTS public.organizations;

DROP ROLE IF EXISTS billing_readonly;
DROP ROLE IF EXISTS billing_service;
DROP ROLE IF EXISTS billing_admin;

CREATE ROLE billing_admin
    LOGIN
    PASSWORD 'iAmAHighlySecure!Password!1'
    NOSUPERUSER
    NOCREATEDB
    NOCREATEROLE
    NOINHERIT
    NOREPLICATION
    NOBYPASSRLS;

CREATE ROLE billing_service
    LOGIN
    PASSWORD 'iAmAHighlySecure!Password!1'
    NOSUPERUSER
    NOCREATEDB
    NOCREATEROLE
    INHERIT
    NOREPLICATION
    NOBYPASSRLS;

CREATE ROLE billing_readonly
    LOGIN
    PASSWORD 'iAmAHighlySecure!Password!1'
    NOSUPERUSER
    NOCREATEDB
    NOCREATEROLE
    INHERIT
    NOREPLICATION
    NOBYPASSRLS;

CREATE TABLE public.organizations (
    organization_id BIGSERIAL PRIMARY KEY,
    organization_code VARCHAR(64) NOT NULL UNIQUE,
    legal_name VARCHAR(255) NOT NULL,
    display_name VARCHAR(255) NOT NULL,
    tax_identifier VARCHAR(128),
    billing_email VARCHAR(320) NOT NULL,
    preferred_currency CHAR(3) NOT NULL DEFAULT 'USD',
    timezone_name VARCHAR(128) NOT NULL DEFAULT 'UTC',
    is_active BOOLEAN NOT NULL DEFAULT TRUE,
    settings JSON NOT NULL DEFAULT '{}'::json,
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT organizations_currency_length
        CHECK (char_length(preferred_currency) = 3),
    CONSTRAINT organizations_email_not_blank
        CHECK (char_length(btrim(billing_email)) > 3)
);

CREATE TABLE public.customers (
    customer_id BIGSERIAL PRIMARY KEY,
    organization_id BIGINT NOT NULL
        REFERENCES public.organizations (organization_id),
    external_customer_key VARCHAR(160) NOT NULL,
    first_name VARCHAR(120) NOT NULL,
    last_name VARCHAR(120) NOT NULL,
    company_name VARCHAR(255),
    email_address VARCHAR(320) NOT NULL,
    phone_number VARCHAR(64),
    status VARCHAR(32) NOT NULL DEFAULT 'active',
    risk_rating NUMERIC(5,2) NOT NULL DEFAULT 0.00,
    metadata JSON NOT NULL DEFAULT '{}'::json,
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT customers_external_key_unique
        UNIQUE (organization_id, external_customer_key),
    CONSTRAINT customers_status_allowed
        CHECK (status IN ('active', 'inactive', 'suspended', 'prospect')),
    CONSTRAINT customers_risk_rating_valid
        CHECK (risk_rating >= 0.00 AND risk_rating <= 100.00)
);

CREATE TABLE public.customer_addresses (
    address_id BIGSERIAL PRIMARY KEY,
    customer_id BIGINT NOT NULL
        REFERENCES public.customers (customer_id),
    address_type VARCHAR(32) NOT NULL,
    address_line_1 VARCHAR(255) NOT NULL,
    address_line_2 VARCHAR(255),
    city VARCHAR(160) NOT NULL,
    region_code VARCHAR(80),
    postal_code VARCHAR(40) NOT NULL,
    country_code CHAR(2) NOT NULL,
    is_primary BOOLEAN NOT NULL DEFAULT FALSE,
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT customer_addresses_type_allowed
        CHECK (address_type IN ('billing', 'shipping', 'registered', 'other')),
    CONSTRAINT customer_addresses_country_length
        CHECK (char_length(country_code) = 2)
);

CREATE TABLE public.products (
    product_id BIGSERIAL PRIMARY KEY,
    organization_id BIGINT NOT NULL
        REFERENCES public.organizations (organization_id),
    product_code VARCHAR(100) NOT NULL,
    product_name VARCHAR(255) NOT NULL,
    description TEXT,
    product_category VARCHAR(120) NOT NULL,
    billing_interval VARCHAR(32) NOT NULL,
    unit_price NUMERIC(18,4) NOT NULL,
    currency_code CHAR(3) NOT NULL DEFAULT 'USD',
    tax_rate NUMERIC(7,4) NOT NULL DEFAULT 0.0000,
    is_taxable BOOLEAN NOT NULL DEFAULT TRUE,
    is_active BOOLEAN NOT NULL DEFAULT TRUE,
    attributes JSON NOT NULL DEFAULT '{}'::json,
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT products_code_unique
        UNIQUE (organization_id, product_code),
    CONSTRAINT products_interval_allowed
        CHECK (billing_interval IN ('one_time', 'weekly', 'monthly', 'quarterly', 'annual')),
    CONSTRAINT products_price_nonnegative
        CHECK (unit_price >= 0.0000),
    CONSTRAINT products_tax_rate_valid
        CHECK (tax_rate >= 0.0000 AND tax_rate <= 100.0000)
);

CREATE TABLE public.subscriptions (
    subscription_id BIGSERIAL PRIMARY KEY,
    organization_id BIGINT NOT NULL
        REFERENCES public.organizations (organization_id),
    customer_id BIGINT NOT NULL
        REFERENCES public.customers (customer_id),
    subscription_code VARCHAR(120) NOT NULL,
    status VARCHAR(32) NOT NULL DEFAULT 'trialing',
    started_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    trial_ends_at TIMESTAMPTZ,
    current_period_start TIMESTAMPTZ NOT NULL,
    current_period_end TIMESTAMPTZ NOT NULL,
    canceled_at TIMESTAMPTZ,
    cancellation_reason TEXT,
    renewal_count INTEGER NOT NULL DEFAULT 0,
    billing_anchor_day SMALLINT NOT NULL DEFAULT 1,
    metadata JSON NOT NULL DEFAULT '{}'::json,
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT subscriptions_code_unique
        UNIQUE (organization_id, subscription_code),
    CONSTRAINT subscriptions_status_allowed
        CHECK (status IN ('trialing', 'active', 'paused', 'past_due', 'canceled', 'expired')),
    CONSTRAINT subscriptions_period_valid
        CHECK (current_period_end > current_period_start),
    CONSTRAINT subscriptions_anchor_day_valid
        CHECK (billing_anchor_day BETWEEN 1 AND 31),
    CONSTRAINT subscriptions_renewal_count_valid
        CHECK (renewal_count >= 0)
);

CREATE TABLE public.subscription_features (
    subscription_feature_id BIGSERIAL PRIMARY KEY,
    subscription_id BIGINT NOT NULL
        REFERENCES public.subscriptions (subscription_id),
    feature_code VARCHAR(120) NOT NULL,
    feature_name VARCHAR(255) NOT NULL,
    quantity_limit NUMERIC(18,4),
    quantity_used NUMERIC(18,4) NOT NULL DEFAULT 0.0000,
    overage_price NUMERIC(18,4) NOT NULL DEFAULT 0.0000,
    is_enabled BOOLEAN NOT NULL DEFAULT TRUE,
    effective_from TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    effective_until TIMESTAMPTZ,
    configuration JSON NOT NULL DEFAULT '{}'::json,
    CONSTRAINT subscription_features_unique
        UNIQUE (subscription_id, feature_code),
    CONSTRAINT subscription_features_quantities_valid
        CHECK (
            quantity_used >= 0.0000
            AND (quantity_limit IS NULL OR quantity_limit >= 0.0000)
            AND overage_price >= 0.0000
        ),
    CONSTRAINT subscription_features_dates_valid
        CHECK (
            effective_until IS NULL
            OR effective_until > effective_from
        )
);

CREATE TABLE public.payment_transactions (
    payment_transaction_id BIGSERIAL PRIMARY KEY,
    organization_id BIGINT NOT NULL
        REFERENCES public.organizations (organization_id),
    customer_id BIGINT NOT NULL
        REFERENCES public.customers (customer_id),
    subscription_id BIGINT
        REFERENCES public.subscriptions (subscription_id),
    provider_name VARCHAR(80) NOT NULL,
    provider_transaction_id VARCHAR(255) NOT NULL,
    transaction_type VARCHAR(32) NOT NULL,
    transaction_status VARCHAR(32) NOT NULL,
    amount NUMERIC(18,4) NOT NULL,
    fee_amount NUMERIC(18,4) NOT NULL DEFAULT 0.0000,
    currency_code CHAR(3) NOT NULL DEFAULT 'USD',
    processed_at TIMESTAMPTZ,
    failure_code VARCHAR(120),
    failure_message TEXT,
    provider_payload JSON NOT NULL DEFAULT '{}'::json,
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT payment_transactions_provider_unique
        UNIQUE (provider_name, provider_transaction_id),
    CONSTRAINT payment_transactions_type_allowed
        CHECK (transaction_type IN ('authorization', 'capture', 'refund', 'void', 'chargeback')),
    CONSTRAINT payment_transactions_status_allowed
        CHECK (transaction_status IN ('pending', 'succeeded', 'failed', 'reversed')),
    CONSTRAINT payment_transactions_amount_valid
        CHECK (amount >= 0.0000 AND fee_amount >= 0.0000)
);

CREATE TABLE public.invoices (
    invoice_id BIGSERIAL PRIMARY KEY,
    organization_id BIGINT NOT NULL
        REFERENCES public.organizations (organization_id),
    customer_id BIGINT NOT NULL
        REFERENCES public.customers (customer_id),
    subscription_id BIGINT
        REFERENCES public.subscriptions (subscription_id),
    invoice_number VARCHAR(120) NOT NULL,
    invoice_status VARCHAR(32) NOT NULL DEFAULT 'draft',
    issue_date DATE NOT NULL DEFAULT CURRENT_DATE,
    due_date DATE NOT NULL,
    subtotal_amount NUMERIC(18,4) NOT NULL DEFAULT 0.0000,
    discount_amount NUMERIC(18,4) NOT NULL DEFAULT 0.0000,
    tax_amount NUMERIC(18,4) NOT NULL DEFAULT 0.0000,
    total_amount NUMERIC(18,4) NOT NULL DEFAULT 0.0000,
    amount_paid NUMERIC(18,4) NOT NULL DEFAULT 0.0000,
    amount_due NUMERIC(18,4) NOT NULL DEFAULT 0.0000,
    currency_code CHAR(3) NOT NULL DEFAULT 'USD',
    notes TEXT,
    issued_at TIMESTAMPTZ,
    paid_at TIMESTAMPTZ,
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT invoices_number_unique
        UNIQUE (organization_id, invoice_number),
    CONSTRAINT invoices_status_allowed
        CHECK (invoice_status IN ('draft', 'issued', 'partially_paid', 'paid', 'void', 'uncollectible')),
    CONSTRAINT invoices_dates_valid
        CHECK (due_date >= issue_date),
    CONSTRAINT invoices_amounts_valid
        CHECK (
            subtotal_amount >= 0.0000
            AND discount_amount >= 0.0000
            AND tax_amount >= 0.0000
            AND total_amount >= 0.0000
            AND amount_paid >= 0.0000
            AND amount_due >= 0.0000
        )
);

CREATE TABLE public.invoice_items (
    invoice_item_id BIGSERIAL PRIMARY KEY,
    invoice_id BIGINT NOT NULL
        REFERENCES public.invoices (invoice_id),
    product_id BIGINT
        REFERENCES public.products (product_id),
    line_number INTEGER NOT NULL,
    description VARCHAR(500) NOT NULL,
    quantity NUMERIC(18,4) NOT NULL,
    unit_price NUMERIC(18,4) NOT NULL,
    discount_amount NUMERIC(18,4) NOT NULL DEFAULT 0.0000,
    tax_amount NUMERIC(18,4) NOT NULL DEFAULT 0.0000,
    line_total NUMERIC(18,4) NOT NULL,
    service_period_start DATE,
    service_period_end DATE,
    metadata JSON NOT NULL DEFAULT '{}'::json,
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT invoice_items_line_unique
        UNIQUE (invoice_id, line_number),
    CONSTRAINT invoice_items_values_valid
        CHECK (
            quantity > 0.0000
            AND unit_price >= 0.0000
            AND discount_amount >= 0.0000
            AND tax_amount >= 0.0000
            AND line_total >= 0.0000
        ),
    CONSTRAINT invoice_items_service_dates_valid
        CHECK (
            service_period_end IS NULL
            OR service_period_start IS NULL
            OR service_period_end >= service_period_start
        )
);

CREATE TABLE public.webhook_deliveries (
    webhook_delivery_id BIGSERIAL PRIMARY KEY,
    organization_id BIGINT NOT NULL
        REFERENCES public.organizations (organization_id),
    event_key VARCHAR(180) NOT NULL,
    endpoint_url VARCHAR(2048) NOT NULL,
    delivery_status VARCHAR(32) NOT NULL DEFAULT 'pending',
    attempt_number INTEGER NOT NULL DEFAULT 0,
    response_status INTEGER,
    response_body TEXT,
    request_headers JSON NOT NULL DEFAULT '{}'::json,
    request_body JSON NOT NULL DEFAULT '{}'::json,
    scheduled_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    delivered_at TIMESTAMPTZ,
    next_attempt_at TIMESTAMPTZ,
    last_error TEXT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT webhook_deliveries_status_allowed
        CHECK (delivery_status IN ('pending', 'delivering', 'delivered', 'failed', 'disabled')),
    CONSTRAINT webhook_deliveries_attempt_valid
        CHECK (attempt_number >= 0),
    CONSTRAINT webhook_deliveries_response_valid
        CHECK (response_status IS NULL OR response_status BETWEEN 100 AND 599)
);

CREATE TABLE public.audit_events (
    audit_event_id BIGSERIAL PRIMARY KEY,
    organization_id BIGINT
        REFERENCES public.organizations (organization_id),
    actor_role VARCHAR(120),
    actor_identifier VARCHAR(255),
    event_type VARCHAR(160) NOT NULL,
    entity_type VARCHAR(120) NOT NULL,
    entity_identifier VARCHAR(255),
    event_description TEXT NOT NULL,
    before_state JSON,
    after_state JSON,
    correlation_identifier VARCHAR(255),
    source_ip_text VARCHAR(80),
    occurred_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT audit_events_description_not_blank
        CHECK (char_length(btrim(event_description)) > 0)
);

CREATE INDEX customers_organization_status_idx
    ON public.customers (organization_id, status);

CREATE INDEX customer_addresses_customer_type_idx
    ON public.customer_addresses (customer_id, address_type);

CREATE INDEX products_organization_active_idx
    ON public.products (organization_id, is_active);

CREATE INDEX subscriptions_customer_status_idx
    ON public.subscriptions (customer_id, status);

CREATE INDEX subscriptions_period_end_idx
    ON public.subscriptions (current_period_end);

CREATE INDEX payment_transactions_customer_created_idx
    ON public.payment_transactions (customer_id, created_at);

CREATE INDEX invoices_customer_status_due_idx
    ON public.invoices (customer_id, invoice_status, due_date);

CREATE INDEX invoice_items_invoice_line_idx
    ON public.invoice_items (invoice_id, line_number);

CREATE INDEX webhook_deliveries_status_schedule_idx
    ON public.webhook_deliveries (delivery_status, next_attempt_at);

CREATE INDEX audit_events_organization_occurred_idx
    ON public.audit_events (organization_id, occurred_at);

GRANT USAGE ON SCHEMA public TO billing_admin;
GRANT USAGE ON SCHEMA public TO billing_service;
GRANT USAGE ON SCHEMA public TO billing_readonly;

GRANT ALL PRIVILEGES ON TABLE
    public.organizations,
    public.customers,
    public.customer_addresses,
    public.products,
    public.subscriptions,
    public.subscription_features,
    public.payment_transactions,
    public.invoices,
    public.invoice_items,
    public.webhook_deliveries,
    public.audit_events
TO billing_admin;

GRANT SELECT, INSERT, UPDATE ON TABLE
    public.customers,
    public.customer_addresses,
    public.subscriptions,
    public.subscription_features,
    public.payment_transactions,
    public.invoices,
    public.invoice_items,
    public.webhook_deliveries,
    public.audit_events
TO billing_service;

GRANT SELECT ON TABLE
    public.organizations,
    public.customers,
    public.customer_addresses,
    public.products,
    public.subscriptions,
    public.subscription_features,
    public.payment_transactions,
    public.invoices,
    public.invoice_items,
    public.webhook_deliveries,
    public.audit_events
TO billing_readonly;

GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO billing_admin;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO billing_service;
GRANT SELECT ON ALL SEQUENCES IN SCHEMA public TO billing_readonly;

REVOKE INSERT, UPDATE, DELETE ON TABLE
    public.organizations,
    public.products
FROM billing_service;

REVOKE INSERT, UPDATE, DELETE ON TABLE
    public.organizations,
    public.products,
    public.audit_events
FROM billing_readonly;