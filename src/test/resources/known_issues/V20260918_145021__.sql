DROP TABLE IF EXISTS audit_events;
DROP TABLE IF EXISTS invoice_line_items;
DROP TABLE IF EXISTS invoices;
DROP TABLE IF EXISTS payment_transactions;
DROP TABLE IF EXISTS subscriptions;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS organization_members;
DROP TABLE IF EXISTS organizations;
DROP TABLE IF EXISTS accounts;
DROP ROLE IF EXISTS migration_app;
DROP ROLE IF EXISTS reporting_user;
DROP ROLE IF EXISTS billing_user;
DROP ROLE IF EXISTS application_user;
DROP ROLE IF EXISTS platform_reader;
DROP ROLE IF EXISTS platform_writer;
DROP ROLE IF EXISTS platform_admin;

CREATE ROLE platform_admin
    NOLOGIN
    NOSUPERUSER
    NOCREATEDB
    NOCREATEROLE
    NOINHERIT
    NOREPLICATION;

CREATE ROLE platform_writer
    NOLOGIN
    NOSUPERUSER
    NOCREATEDB
    NOCREATEROLE
    NOINHERIT
    NOREPLICATION;

CREATE ROLE platform_reader
    NOLOGIN
    NOSUPERUSER
    NOCREATEDB
    NOCREATEROLE
    NOINHERIT
    NOREPLICATION;

CREATE ROLE application_user
    LOGIN
    NOSUPERUSER
    NOCREATEDB
    NOCREATEROLE
    INHERIT
    NOREPLICATION
    PASSWORD 'iAmAHighlySecure!Password!1';

CREATE ROLE billing_user
    LOGIN
    NOSUPERUSER
    NOCREATEDB
    NOCREATEROLE
    INHERIT
    NOREPLICATION
    PASSWORD 'iAmAHighlySecure!Password!1';

CREATE ROLE reporting_user
    LOGIN
    NOSUPERUSER
    NOCREATEDB
    NOCREATEROLE
    INHERIT
    NOREPLICATION
    PASSWORD 'iAmAHighlySecure!Password!1';

CREATE ROLE migration_app
    LOGIN
    NOSUPERUSER
    NOCREATEDB
    NOCREATEROLE
    INHERIT
    NOREPLICATION
    PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE accounts (
    account_id BIGSERIAL PRIMARY KEY,
    external_reference VARCHAR(120) NOT NULL UNIQUE,
    display_name VARCHAR(200) NOT NULL,
    contact_email VARCHAR(320) NOT NULL UNIQUE,
    account_status VARCHAR(30) NOT NULL DEFAULT 'active',
    preferences JSONB NOT NULL DEFAULT '{}'::jsonb,
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT accounts_status_valid
        CHECK (account_status IN ('active', 'suspended', 'closed')),
    CONSTRAINT accounts_display_name_valid
        CHECK (length(btrim(display_name)) >= 2),
    CONSTRAINT accounts_email_valid
        CHECK (position('@' IN contact_email) > 1)
);

CREATE TABLE organizations (
    organization_id BIGSERIAL PRIMARY KEY,
    account_id BIGINT NOT NULL REFERENCES accounts(account_id),
    organization_code VARCHAR(60) NOT NULL UNIQUE,
    legal_name VARCHAR(240) NOT NULL,
    country_code CHAR(2) NOT NULL,
    tax_identifier VARCHAR(100),
    is_active BOOLEAN NOT NULL DEFAULT true,
    metadata JSONB NOT NULL DEFAULT '{}'::jsonb,
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT organizations_country_code_valid
        CHECK (country_code ~ '^[A-Z]{2}$'),
    CONSTRAINT organizations_legal_name_valid
        CHECK (length(btrim(legal_name)) >= 2),
    CONSTRAINT organizations_code_valid
        CHECK (organization_code ~ '^[A-Za-z0-9_-]{3,60}$'),
    CONSTRAINT organizations_account_code_unique
        UNIQUE (account_id, organization_code)
);

CREATE TABLE organization_members (
    organization_id BIGINT NOT NULL REFERENCES organizations(organization_id),
    account_id BIGINT NOT NULL REFERENCES accounts(account_id),
    member_role VARCHAR(30) NOT NULL DEFAULT 'member',
    invitation_status VARCHAR(30) NOT NULL DEFAULT 'accepted',
    invited_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    accepted_at TIMESTAMPTZ,
    PRIMARY KEY (organization_id, account_id),
    CONSTRAINT organization_members_role_valid
        CHECK (member_role IN ('owner', 'administrator', 'member', 'viewer')),
    CONSTRAINT organization_members_invitation_valid
        CHECK (invitation_status IN ('pending', 'accepted', 'declined', 'revoked')),
    CONSTRAINT organization_members_acceptance_valid
        CHECK (
            (invitation_status = 'accepted' AND accepted_at IS NOT NULL)
            OR
            (invitation_status <> 'accepted')
        )
);

CREATE TABLE projects (
    project_id BIGSERIAL PRIMARY KEY,
    organization_id BIGINT NOT NULL REFERENCES organizations(organization_id),
    project_key VARCHAR(40) NOT NULL,
    project_name VARCHAR(180) NOT NULL,
    project_status VARCHAR(30) NOT NULL DEFAULT 'planned',
    budget_amount NUMERIC(18,2) NOT NULL DEFAULT 0,
    currency_code CHAR(3) NOT NULL DEFAULT 'USD',
    start_date DATE,
    target_date DATE,
    created_by BIGINT NOT NULL REFERENCES accounts(account_id),
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT projects_status_valid
        CHECK (project_status IN ('planned', 'active', 'paused', 'completed', 'archived')),
    CONSTRAINT projects_budget_valid
        CHECK (budget_amount >= 0),
    CONSTRAINT projects_currency_valid
        CHECK (currency_code ~ '^[A-Z]{3}$'),
    CONSTRAINT projects_dates_valid
        CHECK (target_date IS NULL OR start_date IS NULL OR target_date >= start_date),
    CONSTRAINT projects_organization_key_unique
        UNIQUE (organization_id, project_key)
);

CREATE TABLE project_members (
    project_id BIGINT NOT NULL REFERENCES projects(project_id),
    account_id BIGINT NOT NULL REFERENCES accounts(account_id),
    access_level VARCHAR(30) NOT NULL DEFAULT 'contributor',
    allocation_percent NUMERIC(5,2) NOT NULL DEFAULT 100.00,
    joined_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (project_id, account_id),
    CONSTRAINT project_members_access_level_valid
        CHECK (access_level IN ('manager', 'contributor', 'reviewer', 'observer')),
    CONSTRAINT project_members_allocation_valid
        CHECK (allocation_percent > 0 AND allocation_percent <= 100)
);

CREATE TABLE subscriptions (
    subscription_id BIGSERIAL PRIMARY KEY,
    account_id BIGINT NOT NULL REFERENCES accounts(account_id),
    organization_id BIGINT NOT NULL REFERENCES organizations(organization_id),
    plan_code VARCHAR(50) NOT NULL,
    subscription_status VARCHAR(30) NOT NULL DEFAULT 'trialing',
    quantity INTEGER NOT NULL DEFAULT 1,
    unit_price NUMERIC(18,2) NOT NULL DEFAULT 0,
    currency_code CHAR(3) NOT NULL DEFAULT 'USD',
    trial_ends_at TIMESTAMPTZ,
    current_period_start TIMESTAMPTZ NOT NULL,
    current_period_end TIMESTAMPTZ NOT NULL,
    canceled_at TIMESTAMPTZ,
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT subscriptions_status_valid
        CHECK (subscription_status IN ('trialing', 'active', 'past_due', 'canceled', 'expired')),
    CONSTRAINT subscriptions_quantity_valid
        CHECK (quantity > 0),
    CONSTRAINT subscriptions_price_valid
        CHECK (unit_price >= 0),
    CONSTRAINT subscriptions_period_valid
        CHECK (current_period_end > current_period_start),
    CONSTRAINT subscriptions_currency_valid
        CHECK (currency_code ~ '^[A-Z]{3}$')
);

CREATE TABLE invoices (
    invoice_id BIGSERIAL PRIMARY KEY,
    subscription_id BIGINT REFERENCES subscriptions(subscription_id),
    account_id BIGINT NOT NULL REFERENCES accounts(account_id),
    invoice_number VARCHAR(80) NOT NULL UNIQUE,
    invoice_status VARCHAR(30) NOT NULL DEFAULT 'draft',
    subtotal_amount NUMERIC(18,2) NOT NULL DEFAULT 0,
    tax_amount NUMERIC(18,2) NOT NULL DEFAULT 0,
    total_amount NUMERIC(18,2) NOT NULL DEFAULT 0,
    amount_due NUMERIC(18,2) NOT NULL DEFAULT 0,
    currency_code CHAR(3) NOT NULL DEFAULT 'USD',
    issued_at TIMESTAMPTZ,
    due_at TIMESTAMPTZ,
    paid_at TIMESTAMPTZ,
    notes TEXT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT invoices_status_valid
        CHECK (invoice_status IN ('draft', 'issued', 'partially_paid', 'paid', 'void', 'uncollectible')),
    CONSTRAINT invoices_amounts_valid
        CHECK (
            subtotal_amount >= 0
            AND tax_amount >= 0
            AND total_amount >= 0
            AND amount_due >= 0
            AND total_amount = subtotal_amount + tax_amount
        ),
    CONSTRAINT invoices_currency_valid
        CHECK (currency_code ~ '^[A-Z]{3}$'),
    CONSTRAINT invoices_due_date_valid
        CHECK (due_at IS NULL OR issued_at IS NULL OR due_at >= issued_at)
);

CREATE TABLE invoice_line_items (
    invoice_line_item_id BIGSERIAL PRIMARY KEY,
    invoice_id BIGINT NOT NULL REFERENCES invoices(invoice_id),
    line_sequence INTEGER NOT NULL,
    description TEXT NOT NULL,
    quantity NUMERIC(14,3) NOT NULL,
    unit_amount NUMERIC(18,2) NOT NULL,
    tax_rate NUMERIC(7,4) NOT NULL DEFAULT 0,
    line_subtotal NUMERIC(18,2) NOT NULL,
    line_tax NUMERIC(18,2) NOT NULL DEFAULT 0,
    line_total NUMERIC(18,2) NOT NULL,
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT invoice_line_items_sequence_unique
        UNIQUE (invoice_id, line_sequence),
    CONSTRAINT invoice_line_items_values_valid
        CHECK (
            quantity > 0
            AND unit_amount >= 0
            AND tax_rate >= 0
            AND line_subtotal >= 0
            AND line_tax >= 0
            AND line_total = line_subtotal + line_tax
        )
);

CREATE TABLE payment_transactions (
    payment_transaction_id BIGSERIAL PRIMARY KEY,
    invoice_id BIGINT NOT NULL REFERENCES invoices(invoice_id),
    account_id BIGINT NOT NULL REFERENCES accounts(account_id),
    provider_name VARCHAR(80) NOT NULL,
    provider_transaction_id VARCHAR(160) NOT NULL,
    transaction_status VARCHAR(30) NOT NULL DEFAULT 'pending',
    payment_method_type VARCHAR(40) NOT NULL,
    amount NUMERIC(18,2) NOT NULL,
    currency_code CHAR(3) NOT NULL DEFAULT 'USD',
    processed_at TIMESTAMPTZ,
    failure_reason TEXT,
    provider_payload JSONB NOT NULL DEFAULT '{}'::jsonb,
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT payment_transactions_provider_unique
        UNIQUE (provider_name, provider_transaction_id),
    CONSTRAINT payment_transactions_status_valid
        CHECK (transaction_status IN ('pending', 'authorized', 'captured', 'failed', 'refunded')),
    CONSTRAINT payment_transactions_amount_valid
        CHECK (amount > 0),
    CONSTRAINT payment_transactions_currency_valid
        CHECK (currency_code ~ '^[A-Z]{3}$')
);

CREATE TABLE audit_events (
    audit_event_id BIGSERIAL PRIMARY KEY,
    account_id BIGINT REFERENCES accounts(account_id),
    organization_id BIGINT REFERENCES organizations(organization_id),
    actor_identifier VARCHAR(160) NOT NULL,
    event_name VARCHAR(120) NOT NULL,
    entity_type VARCHAR(80) NOT NULL,
    entity_identifier VARCHAR(160),
    event_timestamp TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    request_identifier VARCHAR(120),
    source_ip_address INET,
    event_payload JSONB NOT NULL DEFAULT '{}'::jsonb,
    CONSTRAINT audit_events_event_name_valid
        CHECK (length(btrim(event_name)) >= 3),
    CONSTRAINT audit_events_entity_type_valid
        CHECK (length(btrim(entity_type)) >= 2)
);

CREATE INDEX accounts_status_created_at_idx
    ON accounts (account_status, created_at);

CREATE INDEX organizations_account_active_idx
    ON organizations (account_id, is_active);

CREATE INDEX organization_members_account_role_idx
    ON organization_members (account_id, member_role);

CREATE INDEX projects_organization_status_idx
    ON projects (organization_id, project_status);

CREATE INDEX project_members_account_access_idx
    ON project_members (account_id, access_level);

CREATE INDEX subscriptions_account_status_idx
    ON subscriptions (account_id, subscription_status);

CREATE INDEX invoices_account_status_due_idx
    ON invoices (account_id, invoice_status, due_at);

CREATE INDEX invoice_line_items_invoice_sequence_idx
    ON invoice_line_items (invoice_id, line_sequence);

CREATE INDEX payment_transactions_invoice_status_idx
    ON payment_transactions (invoice_id, transaction_status);

CREATE INDEX audit_events_organization_timestamp_idx
    ON audit_events (organization_id, event_timestamp);

GRANT platform_reader TO reporting_user;
GRANT platform_writer TO application_user;
GRANT platform_writer TO billing_user;
GRANT platform_admin TO migration_app;

GRANT USAGE ON SCHEMA public TO platform_reader;
GRANT USAGE ON SCHEMA public TO platform_writer;
GRANT USAGE ON SCHEMA public TO platform_admin;

GRANT SELECT ON accounts TO platform_reader;
GRANT SELECT ON organizations TO platform_reader;
GRANT SELECT ON organization_members TO platform_reader;
GRANT SELECT ON projects TO platform_reader;
GRANT SELECT ON project_members TO platform_reader;
GRANT SELECT ON subscriptions TO platform_reader;
GRANT SELECT ON invoices TO platform_reader;
GRANT SELECT ON invoice_line_items TO platform_reader;
GRANT SELECT ON payment_transactions TO platform_reader;
GRANT SELECT ON audit_events TO platform_reader;

GRANT SELECT, INSERT, UPDATE ON accounts TO platform_writer;
GRANT SELECT, INSERT, UPDATE ON organizations TO platform_writer;
GRANT SELECT, INSERT, UPDATE ON organization_members TO platform_writer;
GRANT SELECT, INSERT, UPDATE ON projects TO platform_writer;
GRANT SELECT, INSERT, UPDATE ON project_members TO platform_writer;
GRANT SELECT, INSERT, UPDATE ON subscriptions TO platform_writer;
GRANT SELECT, INSERT, UPDATE ON invoices TO platform_writer;
GRANT SELECT, INSERT, UPDATE ON invoice_line_items TO platform_writer;
GRANT SELECT, INSERT, UPDATE ON payment_transactions TO platform_writer;
GRANT SELECT, INSERT ON audit_events TO platform_writer;

GRANT ALL PRIVILEGES ON accounts TO platform_admin;
GRANT ALL PRIVILEGES ON organizations TO platform_admin;
GRANT ALL PRIVILEGES ON organization_members TO platform_admin;
GRANT ALL PRIVILEGES ON projects TO platform_admin;
GRANT ALL PRIVILEGES ON project_members TO platform_admin;
GRANT ALL PRIVILEGES ON subscriptions TO platform_admin;
GRANT ALL PRIVILEGES ON invoices TO platform_admin;
GRANT ALL PRIVILEGES ON invoice_line_items TO platform_admin;
GRANT ALL PRIVILEGES ON payment_transactions TO platform_admin;
GRANT ALL PRIVILEGES ON audit_events TO platform_admin;

GRANT USAGE, SELECT, UPDATE ON SEQUENCE accounts_account_id_seq TO platform_writer;
GRANT USAGE, SELECT, UPDATE ON SEQUENCE organizations_organization_id_seq TO platform_writer;
GRANT USAGE, SELECT, UPDATE ON SEQUENCE projects_project_id_seq TO platform_writer;
GRANT USAGE, SELECT, UPDATE ON SEQUENCE subscriptions_subscription_id_seq TO platform_writer;
GRANT USAGE, SELECT, UPDATE ON SEQUENCE invoices_invoice_id_seq TO platform_writer;
GRANT USAGE, SELECT, UPDATE ON SEQUENCE invoice_line_items_invoice_line_item_id_seq TO platform_writer;
GRANT USAGE, SELECT, UPDATE ON SEQUENCE payment_transactions_payment_transaction_id_seq TO platform_writer;
GRANT USAGE, SELECT, UPDATE ON SEQUENCE audit_events_audit_event_id_seq TO platform_writer;

GRANT USAGE, SELECT, UPDATE ON ALL SEQUENCES IN SCHEMA public TO platform_admin;
REVOKE ALL PRIVILEGES ON accounts FROM PUBLIC;
REVOKE ALL PRIVILEGES ON organizations FROM PUBLIC;
REVOKE ALL PRIVILEGES ON organization_members FROM PUBLIC;
REVOKE ALL PRIVILEGES ON projects FROM PUBLIC;
REVOKE ALL PRIVILEGES ON project_members FROM PUBLIC;
REVOKE ALL PRIVILEGES ON subscriptions FROM PUBLIC;
REVOKE ALL PRIVILEGES ON invoices FROM PUBLIC;
REVOKE ALL PRIVILEGES ON invoice_line_items FROM PUBLIC;
REVOKE ALL PRIVILEGES ON payment_transactions FROM PUBLIC;
REVOKE ALL PRIVILEGES ON audit_events FROM PUBLIC;