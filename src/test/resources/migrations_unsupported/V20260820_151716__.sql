DROP VIEW IF EXISTS customer_account_summary;
DROP VIEW IF EXISTS monthly_revenue_summary;
DROP TABLE IF EXISTS audit_events;
DROP TABLE IF EXISTS payment_transactions;
DROP TABLE IF EXISTS invoices;
DROP TABLE IF EXISTS subscription_items;
DROP TABLE IF EXISTS subscriptions;
DROP TABLE IF EXISTS products;
DROP TABLE IF EXISTS customer_contacts;
DROP TABLE IF EXISTS customer_accounts;
DROP TABLE IF EXISTS organizations;
DROP TABLE IF EXISTS application_settings;
DROP ROLE IF EXISTS reporting_user;
DROP ROLE IF EXISTS application_user;
DROP ROLE IF EXISTS migration_user;
DROP ROLE IF EXISTS reporting_readonly;
DROP ROLE IF EXISTS application_service;

CREATE ROLE reporting_readonly NOLOGIN;
CREATE ROLE application_service NOLOGIN;
CREATE ROLE migration_user LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE application_user LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE reporting_user LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE application_settings (
    setting_id bigserial PRIMARY KEY,
    setting_key varchar(200) NOT NULL UNIQUE,
    setting_value text NOT NULL,
    value_type varchar(40) NOT NULL,
    is_sensitive boolean NOT NULL DEFAULT false,
    description text,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE organizations (
    organization_id bigserial PRIMARY KEY,
    organization_code varchar(80) NOT NULL UNIQUE,
    legal_name varchar(250) NOT NULL,
    display_name varchar(250) NOT NULL,
    billing_email varchar(320),
    phone_number varchar(50),
    country_code char(2) NOT NULL,
    timezone_name varchar(80) NOT NULL DEFAULT 'UTC',
    is_active boolean NOT NULL DEFAULT true,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE customer_accounts (
    customer_id bigserial PRIMARY KEY,
    organization_id bigint NOT NULL REFERENCES organizations (organization_id),
    external_reference varchar(150),
    account_number varchar(100) NOT NULL UNIQUE,
    first_name varchar(120) NOT NULL,
    last_name varchar(120) NOT NULL,
    email_address varchar(320) NOT NULL,
    phone_number varchar(50),
    preferred_language varchar(20) NOT NULL DEFAULT 'en',
    status varchar(30) NOT NULL DEFAULT 'active',
    credit_limit numeric(18,2) NOT NULL DEFAULT 0,
    marketing_opt_in boolean NOT NULL DEFAULT false,
    registered_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    last_seen_at timestamptz,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE customer_contacts (
    contact_id bigserial PRIMARY KEY,
    customer_id bigint NOT NULL REFERENCES customer_accounts (customer_id),
    contact_type varchar(40) NOT NULL,
    contact_value varchar(320) NOT NULL,
    contact_label varchar(120),
    is_primary boolean NOT NULL DEFAULT false,
    is_verified boolean NOT NULL DEFAULT false,
    verified_at timestamptz,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE products (
    product_id bigserial PRIMARY KEY,
    organization_id bigint NOT NULL REFERENCES organizations (organization_id),
    product_code varchar(100) NOT NULL,
    product_name varchar(250) NOT NULL,
    product_description text,
    billing_interval varchar(30) NOT NULL,
    unit_price numeric(18,2) NOT NULL,
    currency_code char(3) NOT NULL DEFAULT 'USD',
    tax_rate numeric(7,4) NOT NULL DEFAULT 0,
    is_taxable boolean NOT NULL DEFAULT true,
    is_active boolean NOT NULL DEFAULT true,
    available_from timestamptz,
    available_until timestamptz,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    UNIQUE (organization_id, product_code)
);

CREATE TABLE subscriptions (
    subscription_id bigserial PRIMARY KEY,
    customer_id bigint NOT NULL REFERENCES customer_accounts (customer_id),
    organization_id bigint NOT NULL REFERENCES organizations (organization_id),
    subscription_number varchar(100) NOT NULL UNIQUE,
    subscription_status varchar(30) NOT NULL DEFAULT 'trialing',
    started_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    trial_ends_at timestamptz,
    current_period_start timestamptz NOT NULL,
    current_period_end timestamptz NOT NULL,
    cancelled_at timestamptz,
    cancellation_reason text,
    renewal_count integer NOT NULL DEFAULT 0,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE subscription_items (
    subscription_item_id bigserial PRIMARY KEY,
    subscription_id bigint NOT NULL REFERENCES subscriptions (subscription_id),
    product_id bigint NOT NULL REFERENCES products (product_id),
    quantity numeric(14,4) NOT NULL DEFAULT 1,
    unit_price numeric(18,2) NOT NULL,
    discount_amount numeric(18,2) NOT NULL DEFAULT 0,
    tax_amount numeric(18,2) NOT NULL DEFAULT 0,
    effective_from timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    effective_until timestamptz,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE invoices (
    invoice_id bigserial PRIMARY KEY,
    customer_id bigint NOT NULL REFERENCES customer_accounts (customer_id),
    subscription_id bigint REFERENCES subscriptions (subscription_id),
    organization_id bigint NOT NULL REFERENCES organizations (organization_id),
    invoice_number varchar(100) NOT NULL UNIQUE,
    invoice_status varchar(30) NOT NULL DEFAULT 'draft',
    issued_at timestamptz,
    due_at timestamptz,
    paid_at timestamptz,
    subtotal_amount numeric(18,2) NOT NULL DEFAULT 0,
    discount_amount numeric(18,2) NOT NULL DEFAULT 0,
    tax_amount numeric(18,2) NOT NULL DEFAULT 0,
    total_amount numeric(18,2) NOT NULL DEFAULT 0,
    amount_paid numeric(18,2) NOT NULL DEFAULT 0,
    currency_code char(3) NOT NULL DEFAULT 'USD',
    billing_notes text,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE payment_transactions (
    payment_id bigserial PRIMARY KEY,
    invoice_id bigint NOT NULL REFERENCES invoices (invoice_id),
    customer_id bigint NOT NULL REFERENCES customer_accounts (customer_id),
    transaction_reference varchar(180) NOT NULL UNIQUE,
    payment_provider varchar(80) NOT NULL,
    payment_method varchar(50) NOT NULL,
    transaction_status varchar(30) NOT NULL DEFAULT 'pending',
    authorized_amount numeric(18,2) NOT NULL DEFAULT 0,
    captured_amount numeric(18,2) NOT NULL DEFAULT 0,
    refunded_amount numeric(18,2) NOT NULL DEFAULT 0,
    currency_code char(3) NOT NULL DEFAULT 'USD',
    provider_response text,
    processed_at timestamptz,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE audit_events (
    audit_event_id bigserial PRIMARY KEY,
    organization_id bigint REFERENCES organizations (organization_id),
    customer_id bigint REFERENCES customer_accounts (customer_id),
    actor_name varchar(200) NOT NULL,
    event_category varchar(80) NOT NULL,
    event_action varchar(120) NOT NULL,
    entity_type varchar(100) NOT NULL,
    entity_identifier varchar(200),
    event_summary text NOT NULL,
    event_details json,
    request_identifier varchar(160),
    source_address varchar(100),
    occurred_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE INDEX customer_accounts_organization_idx
    ON customer_accounts (organization_id, status, created_at);

CREATE INDEX customer_accounts_email_idx
    ON customer_accounts (lower(email_address));

CREATE INDEX customer_contacts_customer_idx
    ON customer_contacts (customer_id, contact_type, is_primary);

CREATE INDEX products_organization_active_idx
    ON products (organization_id, is_active, billing_interval);

CREATE INDEX subscriptions_customer_status_idx
    ON subscriptions (customer_id, subscription_status, current_period_end);

CREATE INDEX subscription_items_subscription_idx
    ON subscription_items (subscription_id, effective_from);

CREATE INDEX invoices_customer_status_idx
    ON invoices (customer_id, invoice_status, due_at);

CREATE INDEX invoices_organization_period_idx
    ON invoices (organization_id, issued_at, total_amount);

CREATE INDEX payment_transactions_invoice_status_idx
    ON payment_transactions (invoice_id, transaction_status, processed_at);

CREATE INDEX audit_events_organization_time_idx
    ON audit_events (organization_id, occurred_at, event_category);

CREATE VIEW customer_account_summary AS
SELECT
    c.customer_id,
    c.organization_id,
    o.display_name AS organization_name,
    c.account_number,
    c.first_name,
    c.last_name,
    c.email_address,
    c.status AS customer_status,
    COUNT(DISTINCT s.subscription_id) AS subscription_count,
    COUNT(DISTINCT i.invoice_id) AS invoice_count,
    COALESCE(SUM(i.total_amount), 0)::numeric(18,2) AS invoiced_amount,
    COALESCE(SUM(i.amount_paid), 0)::numeric(18,2) AS collected_amount,
    COALESCE(SUM(i.total_amount - i.amount_paid), 0)::numeric(18,2) AS outstanding_amount,
    MAX(s.current_period_end) AS latest_subscription_period_end,
    MAX(i.due_at) AS latest_invoice_due_at,
    c.created_at AS customer_created_at
FROM customer_accounts c
JOIN organizations o
    ON o.organization_id = c.organization_id
LEFT JOIN subscriptions s
    ON s.customer_id = c.customer_id
LEFT JOIN invoices i
    ON i.customer_id = c.customer_id
GROUP BY
    c.customer_id,
    c.organization_id,
    o.display_name,
    c.account_number,
    c.first_name,
    c.last_name,
    c.email_address,
    c.status,
    c.created_at;

CREATE VIEW monthly_revenue_summary AS
SELECT
    i.organization_id,
    o.display_name AS organization_name,
    date_trunc('month', COALESCE(i.paid_at, i.issued_at)) AS revenue_month,
    COUNT(i.invoice_id) AS invoice_count,
    COUNT(i.paid_at) AS paid_invoice_count,
    COALESCE(SUM(i.total_amount), 0)::numeric(18,2) AS invoiced_total,
    COALESCE(SUM(i.amount_paid), 0)::numeric(18,2) AS collected_total,
    COALESCE(SUM(i.total_amount - i.amount_paid), 0)::numeric(18,2) AS outstanding_total,
    COALESCE(AVG(i.total_amount), 0)::numeric(18,2) AS average_invoice_amount
FROM invoices i
JOIN organizations o
    ON o.organization_id = i.organization_id
GROUP BY
    i.organization_id,
    o.display_name,
    date_trunc('month', COALESCE(i.paid_at, i.issued_at));

REVOKE ALL ON TABLE application_settings FROM PUBLIC;
REVOKE ALL ON TABLE organizations FROM PUBLIC;
REVOKE ALL ON TABLE customer_accounts FROM PUBLIC;
REVOKE ALL ON TABLE customer_contacts FROM PUBLIC;
REVOKE ALL ON TABLE products FROM PUBLIC;
REVOKE ALL ON TABLE subscriptions FROM PUBLIC;
REVOKE ALL ON TABLE subscription_items FROM PUBLIC;
REVOKE ALL ON TABLE invoices FROM PUBLIC;
REVOKE ALL ON TABLE payment_transactions FROM PUBLIC;
REVOKE ALL ON TABLE audit_events FROM PUBLIC;
REVOKE ALL ON TABLE customer_account_summary FROM PUBLIC;
REVOKE ALL ON TABLE monthly_revenue_summary FROM PUBLIC;

GRANT USAGE ON SCHEMA public TO application_service;
GRANT USAGE ON SCHEMA public TO reporting_readonly;
GRANT SELECT ON TABLE organizations TO reporting_readonly;
GRANT SELECT ON TABLE customer_accounts TO reporting_readonly;
GRANT SELECT ON TABLE customer_contacts TO reporting_readonly;
GRANT SELECT ON TABLE products TO reporting_readonly;
GRANT SELECT ON TABLE subscriptions TO reporting_readonly;
GRANT SELECT ON TABLE subscription_items TO reporting_readonly;
GRANT SELECT ON TABLE invoices TO reporting_readonly;
GRANT SELECT ON TABLE payment_transactions TO reporting_readonly;
GRANT SELECT ON TABLE audit_events TO reporting_readonly;
GRANT SELECT ON TABLE customer_account_summary TO reporting_readonly;
GRANT SELECT ON TABLE monthly_revenue_summary TO reporting_readonly;

GRANT SELECT, INSERT, UPDATE ON TABLE organizations TO application_service;
GRANT SELECT, INSERT, UPDATE ON TABLE customer_accounts TO application_service;
GRANT SELECT, INSERT, UPDATE ON TABLE customer_contacts TO application_service;
GRANT SELECT, INSERT, UPDATE ON TABLE products TO application_service;
GRANT SELECT, INSERT, UPDATE ON TABLE subscriptions TO application_service;
GRANT SELECT, INSERT, UPDATE ON TABLE subscription_items TO application_service;
GRANT SELECT, INSERT, UPDATE ON TABLE invoices TO application_service;
GRANT SELECT, INSERT, UPDATE ON TABLE payment_transactions TO application_service;
GRANT SELECT, INSERT ON TABLE audit_events TO application_service;
GRANT SELECT ON TABLE customer_account_summary TO application_service;
GRANT SELECT ON TABLE monthly_revenue_summary TO application_service;

GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE application_settings TO migration_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE organizations TO migration_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE customer_accounts TO migration_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE customer_contacts TO migration_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE products TO migration_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE subscriptions TO migration_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE subscription_items TO migration_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE invoices TO migration_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE payment_transactions TO migration_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE audit_events TO migration_user;

GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO application_service;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO migration_user;

GRANT application_service TO application_user;
GRANT reporting_readonly TO reporting_user;
GRANT reporting_readonly TO application_user;

ALTER DEFAULT PRIVILEGES IN SCHEMA public
    GRANT SELECT ON TABLES TO reporting_readonly;

ALTER DEFAULT PRIVILEGES IN SCHEMA public
    GRANT SELECT, INSERT, UPDATE ON TABLES TO application_service;

ALTER DEFAULT PRIVILEGES IN SCHEMA public
    GRANT USAGE, SELECT ON SEQUENCES TO application_service;