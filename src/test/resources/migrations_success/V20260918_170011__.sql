DROP TABLE IF EXISTS audit_events;
DROP TABLE IF EXISTS invoice_lines;
DROP TABLE IF EXISTS invoices;
DROP TABLE IF EXISTS payment_transactions;
DROP TABLE IF EXISTS subscription_items;
DROP TABLE IF EXISTS subscriptions;
DROP TABLE IF EXISTS product_prices;
DROP TABLE IF EXISTS products;
DROP TABLE IF EXISTS customer_addresses;
DROP TABLE IF EXISTS user_sessions;
DROP TABLE IF EXISTS user_accounts;
DROP TABLE IF EXISTS organizations;

DROP ROLE IF EXISTS app_reporting;
DROP ROLE IF EXISTS app_operator;
DROP ROLE IF EXISTS app_api;

CREATE USER app_api
WITH LOGIN
PASSWORD 'iAmAHighlySecure!Password!1'
NOSUPERUSER
NOCREATEDB
NOCREATEROLE
INHERIT
NOREPLICATION
NOBYPASSRLS;

CREATE USER app_operator
WITH LOGIN
PASSWORD 'iAmAHighlySecure!Password!1'
NOSUPERUSER
NOCREATEDB
NOCREATEROLE
INHERIT
NOREPLICATION
NOBYPASSRLS;

CREATE USER app_reporting
WITH LOGIN
PASSWORD 'iAmAHighlySecure!Password!1'
NOSUPERUSER
NOCREATEDB
NOCREATEROLE
INHERIT
NOREPLICATION
NOBYPASSRLS;

CREATE TABLE organizations (
    organization_id bigserial PRIMARY KEY,
    organization_code varchar(40) NOT NULL UNIQUE,
    organization_name varchar(200) NOT NULL,
    legal_name varchar(300),
    billing_email varchar(320),
    active boolean NOT NULL DEFAULT true,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE user_accounts (
    user_account_id bigserial PRIMARY KEY,
    organization_id bigint NOT NULL REFERENCES organizations(organization_id) ON DELETE CASCADE,
    external_identifier varchar(200) NOT NULL,
    email_address varchar(320) NOT NULL,
    display_name varchar(200) NOT NULL,
    account_status varchar(30) NOT NULL DEFAULT 'active',
    last_login_at timestamptz,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    UNIQUE (organization_id, external_identifier),
    UNIQUE (organization_id, email_address)
);

CREATE TABLE user_sessions (
    session_id uuid PRIMARY KEY,
    user_account_id bigint NOT NULL REFERENCES user_accounts(user_account_id) ON DELETE CASCADE,
    issued_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    expires_at timestamptz NOT NULL,
    revoked_at timestamptz,
    client_ip_text varchar(64),
    user_agent_text text,
    session_metadata jsonb NOT NULL DEFAULT '{}'::jsonb
);

CREATE TABLE customer_addresses (
    address_id bigserial PRIMARY KEY,
    user_account_id bigint NOT NULL REFERENCES user_accounts(user_account_id) ON DELETE CASCADE,
    address_label varchar(80) NOT NULL,
    recipient_name varchar(200) NOT NULL,
    address_line_one varchar(250) NOT NULL,
    address_line_two varchar(250),
    locality varchar(150) NOT NULL,
    region_name varchar(150),
    postal_code varchar(40) NOT NULL,
    country_code varchar(2) NOT NULL,
    is_primary boolean NOT NULL DEFAULT false,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE products (
    product_id bigserial PRIMARY KEY,
    organization_id bigint NOT NULL REFERENCES organizations(organization_id) ON DELETE CASCADE,
    product_code varchar(100) NOT NULL,
    product_name varchar(250) NOT NULL,
    product_description text,
    product_status varchar(30) NOT NULL DEFAULT 'active',
    attributes jsonb NOT NULL DEFAULT '{}'::jsonb,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    UNIQUE (organization_id, product_code)
);

CREATE TABLE product_prices (
    product_price_id bigserial PRIMARY KEY,
    product_id bigint NOT NULL REFERENCES products(product_id) ON DELETE CASCADE,
    currency_code varchar(3) NOT NULL,
    amount numeric(18,4) NOT NULL,
    valid_from timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    valid_until timestamptz,
    pricing_metadata jsonb NOT NULL DEFAULT '{}'::jsonb,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    UNIQUE (product_id, currency_code, valid_from)
);

CREATE TABLE subscriptions (
    subscription_id bigserial PRIMARY KEY,
    organization_id bigint NOT NULL REFERENCES organizations(organization_id) ON DELETE CASCADE,
    user_account_id bigint NOT NULL REFERENCES user_accounts(user_account_id) ON DELETE RESTRICT,
    subscription_number varchar(100) NOT NULL,
    subscription_status varchar(30) NOT NULL DEFAULT 'trialing',
    started_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    ended_at timestamptz,
    renewal_at timestamptz,
    subscription_metadata jsonb NOT NULL DEFAULT '{}'::jsonb,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    UNIQUE (organization_id, subscription_number)
);

CREATE TABLE subscription_items (
    subscription_item_id bigserial PRIMARY KEY,
    subscription_id bigint NOT NULL REFERENCES subscriptions(subscription_id) ON DELETE CASCADE,
    product_id bigint NOT NULL REFERENCES products(product_id) ON DELETE RESTRICT,
    quantity numeric(18,4) NOT NULL DEFAULT 1,
    unit_price numeric(18,4) NOT NULL,
    currency_code varchar(3) NOT NULL,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    UNIQUE (subscription_id, product_id)
);

CREATE TABLE payment_transactions (
    payment_transaction_id bigserial PRIMARY KEY,
    organization_id bigint NOT NULL REFERENCES organizations(organization_id) ON DELETE CASCADE,
    subscription_id bigint REFERENCES subscriptions(subscription_id) ON DELETE RESTRICT,
    transaction_reference varchar(200) NOT NULL,
    transaction_status varchar(40) NOT NULL DEFAULT 'pending',
    transaction_type varchar(40) NOT NULL,
    amount numeric(18,4) NOT NULL,
    currency_code varchar(3) NOT NULL,
    provider_name varchar(100),
    provider_response jsonb NOT NULL DEFAULT '{}'::jsonb,
    processed_at timestamptz,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    UNIQUE (organization_id, transaction_reference)
);

CREATE TABLE invoices (
    invoice_id bigserial PRIMARY KEY,
    organization_id bigint NOT NULL REFERENCES organizations(organization_id) ON DELETE CASCADE,
    subscription_id bigint REFERENCES subscriptions(subscription_id) ON DELETE RESTRICT,
    invoice_number varchar(100) NOT NULL,
    invoice_status varchar(30) NOT NULL DEFAULT 'draft',
    issued_at timestamptz,
    due_at timestamptz,
    subtotal_amount numeric(18,4) NOT NULL DEFAULT 0,
    tax_amount numeric(18,4) NOT NULL DEFAULT 0,
    total_amount numeric(18,4) NOT NULL DEFAULT 0,
    currency_code varchar(3) NOT NULL,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    UNIQUE (organization_id, invoice_number)
);

CREATE TABLE invoice_lines (
    invoice_line_id bigserial PRIMARY KEY,
    invoice_id bigint NOT NULL REFERENCES invoices(invoice_id) ON DELETE CASCADE,
    product_id bigint REFERENCES products(product_id) ON DELETE RESTRICT,
    line_description varchar(500) NOT NULL,
    quantity numeric(18,4) NOT NULL DEFAULT 1,
    unit_amount numeric(18,4) NOT NULL,
    line_amount numeric(18,4) NOT NULL,
    tax_amount numeric(18,4) NOT NULL DEFAULT 0,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE audit_events (
    audit_event_id bigserial PRIMARY KEY,
    organization_id bigint REFERENCES organizations(organization_id) ON DELETE RESTRICT,
    user_account_id bigint REFERENCES user_accounts(user_account_id) ON DELETE RESTRICT,
    event_name varchar(200) NOT NULL,
    event_category varchar(100) NOT NULL,
    event_description text,
    source_service varchar(150) NOT NULL,
    correlation_identifier varchar(200),
    event_payload jsonb NOT NULL DEFAULT '{}'::jsonb,
    occurred_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE INDEX organizations_active_idx
ON organizations (active, organization_name);

CREATE INDEX user_accounts_organization_status_idx
ON user_accounts (organization_id, account_status, created_at DESC);

CREATE INDEX user_sessions_user_expiry_idx
ON user_sessions (user_account_id, expires_at);

CREATE INDEX customer_addresses_user_primary_idx
ON customer_addresses (user_account_id, is_primary);

CREATE INDEX products_organization_status_idx
ON products (organization_id, product_status, product_name);

CREATE INDEX product_prices_product_currency_idx
ON product_prices (product_id, currency_code, valid_from DESC);

CREATE INDEX subscriptions_organization_status_idx
ON subscriptions (organization_id, subscription_status, renewal_at);

CREATE INDEX subscriptions_user_status_idx
ON subscriptions (user_account_id, subscription_status);

CREATE INDEX payment_transactions_organization_created_idx
ON payment_transactions (organization_id, created_at DESC);

CREATE INDEX payment_transactions_status_idx
ON payment_transactions (transaction_status, processed_at);

CREATE INDEX invoices_organization_status_due_idx
ON invoices (organization_id, invoice_status, due_at);

CREATE INDEX invoice_lines_invoice_idx
ON invoice_lines (invoice_id, created_at);

CREATE INDEX audit_events_organization_occurred_idx
ON audit_events (organization_id, occurred_at DESC);

CREATE INDEX audit_events_user_occurred_idx
ON audit_events (user_account_id, occurred_at DESC);

REVOKE ALL ON organizations FROM PUBLIC;
REVOKE ALL ON user_accounts FROM PUBLIC;
REVOKE ALL ON user_sessions FROM PUBLIC;
REVOKE ALL ON customer_addresses FROM PUBLIC;
REVOKE ALL ON products FROM PUBLIC;
REVOKE ALL ON product_prices FROM PUBLIC;
REVOKE ALL ON subscriptions FROM PUBLIC;
REVOKE ALL ON subscription_items FROM PUBLIC;
REVOKE ALL ON payment_transactions FROM PUBLIC;
REVOKE ALL ON invoices FROM PUBLIC;
REVOKE ALL ON invoice_lines FROM PUBLIC;
REVOKE ALL ON audit_events FROM PUBLIC;

GRANT SELECT, INSERT, UPDATE ON organizations TO app_api;
GRANT SELECT, INSERT, UPDATE ON user_accounts TO app_api;
GRANT SELECT, INSERT, UPDATE, DELETE ON user_sessions TO app_api;
GRANT SELECT, INSERT, UPDATE, DELETE ON customer_addresses TO app_api;
GRANT SELECT ON products TO app_api;
GRANT SELECT ON product_prices TO app_api;
GRANT SELECT, INSERT, UPDATE ON subscriptions TO app_api;
GRANT SELECT, INSERT, UPDATE, DELETE ON subscription_items TO app_api;
GRANT SELECT, INSERT ON payment_transactions TO app_api;
GRANT SELECT, INSERT, UPDATE ON invoices TO app_api;
GRANT SELECT, INSERT, UPDATE, DELETE ON invoice_lines TO app_api;
GRANT INSERT ON audit_events TO app_api;

GRANT SELECT, INSERT, UPDATE, DELETE ON organizations TO app_operator;
GRANT SELECT, INSERT, UPDATE, DELETE ON user_accounts TO app_operator;
GRANT SELECT, INSERT, UPDATE, DELETE ON user_sessions TO app_operator;
GRANT SELECT, INSERT, UPDATE, DELETE ON customer_addresses TO app_operator;
GRANT SELECT, INSERT, UPDATE, DELETE ON products TO app_operator;
GRANT SELECT, INSERT, UPDATE, DELETE ON product_prices TO app_operator;
GRANT SELECT, INSERT, UPDATE, DELETE ON subscriptions TO app_operator;
GRANT SELECT, INSERT, UPDATE, DELETE ON subscription_items TO app_operator;
GRANT SELECT, INSERT, UPDATE, DELETE ON payment_transactions TO app_operator;
GRANT SELECT, INSERT, UPDATE, DELETE ON invoices TO app_operator;
GRANT SELECT, INSERT, UPDATE, DELETE ON invoice_lines TO app_operator;
GRANT SELECT, INSERT, UPDATE, DELETE ON audit_events TO app_operator;

GRANT SELECT ON organizations TO app_reporting;
GRANT SELECT ON user_accounts TO app_reporting;
GRANT SELECT ON user_sessions TO app_reporting;
GRANT SELECT ON customer_addresses TO app_reporting;
GRANT SELECT ON products TO app_reporting;
GRANT SELECT ON product_prices TO app_reporting;
GRANT SELECT ON subscriptions TO app_reporting;
GRANT SELECT ON subscription_items TO app_reporting;
GRANT SELECT ON payment_transactions TO app_reporting;
GRANT SELECT ON invoices TO app_reporting;
GRANT SELECT ON invoice_lines TO app_reporting;
GRANT SELECT ON audit_events TO app_reporting;

GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO app_api;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO app_operator;