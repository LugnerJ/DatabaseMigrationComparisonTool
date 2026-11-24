DROP TABLE IF EXISTS audit_events;
DROP TABLE IF EXISTS invoice_items;
DROP TABLE IF EXISTS invoices;
DROP TABLE IF EXISTS payments;
DROP TABLE IF EXISTS subscription_features;
DROP TABLE IF EXISTS subscriptions;
DROP TABLE IF EXISTS features;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS memberships;
DROP TABLE IF EXISTS accounts;
DROP TABLE IF EXISTS organizations;
DROP TABLE IF EXISTS currencies;
DROP ROLE IF EXISTS app_readonly;
DROP ROLE IF EXISTS app_writer;
DROP ROLE IF EXISTS app_owner;

CREATE ROLE app_owner
    LOGIN
    PASSWORD 'iAmAHighlySecure!Password!1'
    NOSUPERUSER
    CREATEDB
    NOCREATEROLE
    INHERIT
    NOREPLICATION;

CREATE ROLE app_writer
    LOGIN
    PASSWORD 'iAmAHighlySecure!Password!1'
    NOSUPERUSER
    NOCREATEDB
    NOCREATEROLE
    INHERIT
    NOREPLICATION;

CREATE ROLE app_readonly
    LOGIN
    PASSWORD 'iAmAHighlySecure!Password!1'
    NOSUPERUSER
    NOCREATEDB
    NOCREATEROLE
    INHERIT
    NOREPLICATION;

CREATE TABLE currencies (
    currency_code varchar(3) PRIMARY KEY,
    currency_name varchar(100) NOT NULL,
    symbol varchar(8) NOT NULL,
    decimal_places smallint NOT NULL DEFAULT 2,
    active boolean NOT NULL DEFAULT true,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT currencies_decimal_places_valid CHECK (decimal_places BETWEEN 0 AND 6)
);

CREATE TABLE organizations (
    organization_id bigserial PRIMARY KEY,
    organization_name varchar(200) NOT NULL,
    legal_name varchar(250),
    external_reference varchar(120),
    default_currency_code varchar(3) NOT NULL,
    status varchar(30) NOT NULL DEFAULT 'active',
    metadata json,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT organizations_status_valid CHECK (status IN ('active', 'suspended', 'archived')),
    CONSTRAINT organizations_name_not_blank CHECK (length(btrim(organization_name)) > 0),
    CONSTRAINT organizations_currency_fk
        FOREIGN KEY (default_currency_code)
        REFERENCES currencies (currency_code)
);

CREATE TABLE accounts (
    account_id bigserial PRIMARY KEY,
    organization_id bigint NOT NULL,
    email varchar(320) NOT NULL,
    display_name varchar(200) NOT NULL,
    password_digest varchar(255),
    account_status varchar(30) NOT NULL DEFAULT 'pending',
    last_login_at timestamptz,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT accounts_status_valid CHECK (account_status IN ('pending', 'active', 'locked', 'disabled')),
    CONSTRAINT accounts_email_not_blank CHECK (length(btrim(email)) > 3),
    CONSTRAINT accounts_organization_fk
        FOREIGN KEY (organization_id)
        REFERENCES organizations (organization_id)
        ON DELETE CASCADE
);

CREATE TABLE memberships (
    membership_id bigserial PRIMARY KEY,
    organization_id bigint NOT NULL,
    account_id bigint NOT NULL,
    membership_role varchar(40) NOT NULL DEFAULT 'member',
    invitation_token varchar(180),
    invitation_expires_at timestamptz,
    accepted_at timestamptz,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT memberships_role_valid CHECK (membership_role IN ('owner', 'administrator', 'billing', 'member', 'viewer')),
    CONSTRAINT memberships_organization_fk
        FOREIGN KEY (organization_id)
        REFERENCES organizations (organization_id)
        ON DELETE CASCADE,
    CONSTRAINT memberships_account_fk
        FOREIGN KEY (account_id)
        REFERENCES accounts (account_id)
        ON DELETE CASCADE,
    CONSTRAINT memberships_unique_account_organization
        UNIQUE (organization_id, account_id)
);

CREATE TABLE projects (
    project_id bigserial PRIMARY KEY,
    organization_id bigint NOT NULL,
    project_key varchar(40) NOT NULL,
    project_name varchar(180) NOT NULL,
    description text,
    project_status varchar(30) NOT NULL DEFAULT 'active',
    budget_amount numeric(18,2) NOT NULL DEFAULT 0,
    budget_currency_code varchar(3) NOT NULL,
    starts_on date,
    ends_on date,
    created_by bigint,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT projects_status_valid CHECK (project_status IN ('planned', 'active', 'paused', 'completed', 'cancelled')),
    CONSTRAINT projects_budget_nonnegative CHECK (budget_amount >= 0),
    CONSTRAINT projects_dates_valid CHECK (ends_on IS NULL OR starts_on IS NULL OR ends_on >= starts_on),
    CONSTRAINT projects_organization_fk
        FOREIGN KEY (organization_id)
        REFERENCES organizations (organization_id)
        ON DELETE CASCADE,
    CONSTRAINT projects_currency_fk
        FOREIGN KEY (budget_currency_code)
        REFERENCES currencies (currency_code),
    CONSTRAINT projects_creator_fk
        FOREIGN KEY (created_by)
        REFERENCES accounts (account_id)
);

CREATE TABLE features (
    feature_id bigserial PRIMARY KEY,
    feature_code varchar(80) NOT NULL,
    feature_name varchar(160) NOT NULL,
    description text,
    monthly_price numeric(14,2) NOT NULL DEFAULT 0,
    annual_price numeric(14,2) NOT NULL DEFAULT 0,
    active boolean NOT NULL DEFAULT true,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT features_monthly_price_valid CHECK (monthly_price >= 0),
    CONSTRAINT features_annual_price_valid CHECK (annual_price >= 0),
    CONSTRAINT features_code_unique UNIQUE (feature_code)
);

CREATE TABLE subscriptions (
    subscription_id bigserial PRIMARY KEY,
    organization_id bigint NOT NULL,
    plan_name varchar(100) NOT NULL,
    billing_currency_code varchar(3) NOT NULL,
    billing_interval varchar(20) NOT NULL DEFAULT 'monthly',
    subscription_status varchar(30) NOT NULL DEFAULT 'trialing',
    quantity integer NOT NULL DEFAULT 1,
    unit_price numeric(14,2) NOT NULL DEFAULT 0,
    trial_ends_at timestamptz,
    current_period_start timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    current_period_end timestamptz NOT NULL,
    cancelled_at timestamptz,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT subscriptions_interval_valid CHECK (billing_interval IN ('monthly', 'quarterly', 'annual')),
    CONSTRAINT subscriptions_status_valid CHECK (subscription_status IN ('trialing', 'active', 'past_due', 'paused', 'cancelled')),
    CONSTRAINT subscriptions_quantity_valid CHECK (quantity > 0),
    CONSTRAINT subscriptions_unit_price_valid CHECK (unit_price >= 0),
    CONSTRAINT subscriptions_period_valid CHECK (current_period_end > current_period_start),
    CONSTRAINT subscriptions_organization_fk
        FOREIGN KEY (organization_id)
        REFERENCES organizations (organization_id)
        ON DELETE CASCADE,
    CONSTRAINT subscriptions_currency_fk
        FOREIGN KEY (billing_currency_code)
        REFERENCES currencies (currency_code)
);

CREATE TABLE subscription_features (
    subscription_id bigint NOT NULL,
    feature_id bigint NOT NULL,
    enabled boolean NOT NULL DEFAULT true,
    allocation_limit integer,
    configuration json,
    activated_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (subscription_id, feature_id),
    CONSTRAINT subscription_features_limit_valid CHECK (allocation_limit IS NULL OR allocation_limit >= 0),
    CONSTRAINT subscription_features_subscription_fk
        FOREIGN KEY (subscription_id)
        REFERENCES subscriptions (subscription_id)
        ON DELETE CASCADE,
    CONSTRAINT subscription_features_feature_fk
        FOREIGN KEY (feature_id)
        REFERENCES features (feature_id)
        ON DELETE CASCADE
);

CREATE TABLE invoices (
    invoice_id bigserial PRIMARY KEY,
    organization_id bigint NOT NULL,
    subscription_id bigint,
    invoice_number varchar(80) NOT NULL,
    invoice_status varchar(30) NOT NULL DEFAULT 'draft',
    currency_code varchar(3) NOT NULL,
    subtotal numeric(18,2) NOT NULL DEFAULT 0,
    tax_amount numeric(18,2) NOT NULL DEFAULT 0,
    discount_amount numeric(18,2) NOT NULL DEFAULT 0,
    total_amount numeric(18,2) NOT NULL DEFAULT 0,
    issued_at timestamptz,
    due_at timestamptz,
    paid_at timestamptz,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT invoices_status_valid CHECK (invoice_status IN ('draft', 'issued', 'partially_paid', 'paid', 'void', 'uncollectible')),
    CONSTRAINT invoices_amounts_valid CHECK (subtotal >= 0 AND tax_amount >= 0 AND discount_amount >= 0 AND total_amount >= 0),
    CONSTRAINT invoices_number_unique UNIQUE (invoice_number),
    CONSTRAINT invoices_organization_fk
        FOREIGN KEY (organization_id)
        REFERENCES organizations (organization_id)
        ON DELETE CASCADE,
    CONSTRAINT invoices_subscription_fk
        FOREIGN KEY (subscription_id)
        REFERENCES subscriptions (subscription_id),
    CONSTRAINT invoices_currency_fk
        FOREIGN KEY (currency_code)
        REFERENCES currencies (currency_code)
);

CREATE TABLE invoice_items (
    invoice_item_id bigserial PRIMARY KEY,
    invoice_id bigint NOT NULL,
    feature_id bigint,
    item_description varchar(250) NOT NULL,
    quantity numeric(12,3) NOT NULL DEFAULT 1,
    unit_price numeric(18,2) NOT NULL DEFAULT 0,
    line_total numeric(18,2) NOT NULL DEFAULT 0,
    metadata json,
    CONSTRAINT invoice_items_quantity_valid CHECK (quantity > 0),
    CONSTRAINT invoice_items_prices_valid CHECK (unit_price >= 0 AND line_total >= 0),
    CONSTRAINT invoice_items_invoice_fk
        FOREIGN KEY (invoice_id)
        REFERENCES invoices (invoice_id)
        ON DELETE CASCADE,
    CONSTRAINT invoice_items_feature_fk
        FOREIGN KEY (feature_id)
        REFERENCES features (feature_id)
);

CREATE TABLE payments (
    payment_id bigserial PRIMARY KEY,
    invoice_id bigint NOT NULL,
    organization_id bigint NOT NULL,
    payment_reference varchar(180),
    payment_provider varchar(60) NOT NULL,
    payment_status varchar(30) NOT NULL DEFAULT 'pending',
    amount numeric(18,2) NOT NULL,
    currency_code varchar(3) NOT NULL,
    provider_payload json,
    received_at timestamptz,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT payments_status_valid CHECK (payment_status IN ('pending', 'authorized', 'captured', 'failed', 'refunded')),
    CONSTRAINT payments_amount_valid CHECK (amount > 0),
    CONSTRAINT payments_invoice_fk
        FOREIGN KEY (invoice_id)
        REFERENCES invoices (invoice_id)
        ON DELETE CASCADE,
    CONSTRAINT payments_organization_fk
        FOREIGN KEY (organization_id)
        REFERENCES organizations (organization_id)
        ON DELETE CASCADE,
    CONSTRAINT payments_currency_fk
        FOREIGN KEY (currency_code)
        REFERENCES currencies (currency_code)
);

CREATE TABLE audit_events (
    audit_event_id bigserial PRIMARY KEY,
    organization_id bigint,
    account_id bigint,
    event_type varchar(100) NOT NULL,
    entity_type varchar(80),
    entity_id bigint,
    request_id varchar(120),
    ip_address varchar(64),
    event_payload json,
    occurred_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT audit_events_organization_fk
        FOREIGN KEY (organization_id)
        REFERENCES organizations (organization_id),
    CONSTRAINT audit_events_account_fk
        FOREIGN KEY (account_id)
        REFERENCES accounts (account_id)
);

CREATE UNIQUE INDEX organizations_external_reference_uidx
    ON organizations (external_reference)
    WHERE external_reference IS NOT NULL;

CREATE UNIQUE INDEX accounts_organization_email_uidx
    ON accounts (organization_id, lower(email));

CREATE INDEX memberships_account_idx
    ON memberships (account_id);

CREATE INDEX projects_organization_status_idx
    ON projects (organization_id, project_status);

CREATE INDEX subscriptions_organization_status_idx
    ON subscriptions (organization_id, subscription_status);

CREATE INDEX invoices_organization_created_idx
    ON invoices (organization_id, created_at DESC);

CREATE INDEX payments_invoice_status_idx
    ON payments (invoice_id, payment_status);

CREATE INDEX audit_events_organization_occurred_idx
    ON audit_events (organization_id, occurred_at DESC);

REVOKE ALL ON TABLE currencies FROM PUBLIC;
REVOKE ALL ON TABLE organizations FROM PUBLIC;
REVOKE ALL ON TABLE accounts FROM PUBLIC;
REVOKE ALL ON TABLE memberships FROM PUBLIC;
REVOKE ALL ON TABLE projects FROM PUBLIC;
REVOKE ALL ON TABLE features FROM PUBLIC;
REVOKE ALL ON TABLE subscriptions FROM PUBLIC;
REVOKE ALL ON TABLE subscription_features FROM PUBLIC;
REVOKE ALL ON TABLE invoices FROM PUBLIC;
REVOKE ALL ON TABLE invoice_items FROM PUBLIC;
REVOKE ALL ON TABLE payments FROM PUBLIC;
REVOKE ALL ON TABLE audit_events FROM PUBLIC;

GRANT USAGE ON SCHEMA public TO app_owner;
GRANT USAGE ON SCHEMA public TO app_writer;
GRANT USAGE ON SCHEMA public TO app_readonly;

GRANT ALL PRIVILEGES ON TABLE currencies TO app_owner;
GRANT ALL PRIVILEGES ON TABLE organizations TO app_owner;
GRANT ALL PRIVILEGES ON TABLE accounts TO app_owner;
GRANT ALL PRIVILEGES ON TABLE memberships TO app_owner;
GRANT ALL PRIVILEGES ON TABLE projects TO app_owner;
GRANT ALL PRIVILEGES ON TABLE features TO app_owner;
GRANT ALL PRIVILEGES ON TABLE subscriptions TO app_owner;
GRANT ALL PRIVILEGES ON TABLE subscription_features TO app_owner;
GRANT ALL PRIVILEGES ON TABLE invoices TO app_owner;
GRANT ALL PRIVILEGES ON TABLE invoice_items TO app_owner;
GRANT ALL PRIVILEGES ON TABLE payments TO app_owner;
GRANT ALL PRIVILEGES ON TABLE audit_events TO app_owner;

GRANT SELECT, INSERT, UPDATE ON TABLE organizations TO app_writer;
GRANT SELECT, INSERT, UPDATE ON TABLE accounts TO app_writer;
GRANT SELECT, INSERT, UPDATE ON TABLE memberships TO app_writer;
GRANT SELECT, INSERT, UPDATE ON TABLE projects TO app_writer;
GRANT SELECT, INSERT, UPDATE ON TABLE subscriptions TO app_writer;
GRANT SELECT, INSERT, UPDATE ON TABLE subscription_features TO app_writer;
GRANT SELECT, INSERT, UPDATE ON TABLE invoices TO app_writer;
GRANT SELECT, INSERT, UPDATE ON TABLE invoice_items TO app_writer;
GRANT SELECT, INSERT, UPDATE ON TABLE payments TO app_writer;
GRANT SELECT, INSERT ON TABLE audit_events TO app_writer;
GRANT SELECT ON TABLE currencies TO app_writer;
GRANT SELECT ON TABLE features TO app_writer;

GRANT SELECT ON TABLE currencies TO app_readonly;
GRANT SELECT ON TABLE organizations TO app_readonly;
GRANT SELECT ON TABLE accounts TO app_readonly;
GRANT SELECT ON TABLE memberships TO app_readonly;
GRANT SELECT ON TABLE projects TO app_readonly;
GRANT SELECT ON TABLE features TO app_readonly;
GRANT SELECT ON TABLE subscriptions TO app_readonly;
GRANT SELECT ON TABLE subscription_features TO app_readonly;
GRANT SELECT ON TABLE invoices TO app_readonly;
GRANT SELECT ON TABLE invoice_items TO app_readonly;
GRANT SELECT ON TABLE payments TO app_readonly;
GRANT SELECT ON TABLE audit_events TO app_readonly;

GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO app_owner;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO app_writer;