DROP VIEW IF EXISTS customer_account_summary;
DROP VIEW IF EXISTS active_subscription_details;
DROP TABLE IF EXISTS payment_transactions RESTRICT;
DROP TABLE IF EXISTS support_messages RESTRICT;
DROP TABLE IF EXISTS subscriptions RESTRICT;
DROP TABLE IF EXISTS customer_profiles RESTRICT;
DROP TABLE IF EXISTS accounts RESTRICT;
DROP TABLE IF EXISTS service_plans RESTRICT;
DROP TABLE IF EXISTS organizations RESTRICT;
DROP TABLE IF EXISTS audit_events RESTRICT;
DROP ROLE IF EXISTS migration_app_reader;
DROP ROLE IF EXISTS migration_app_writer;
DROP ROLE IF EXISTS migration_app_owner;

CREATE ROLE migration_app_owner NOLOGIN;
CREATE USER migration_app_reader WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER migration_app_writer WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE organizations (
    organization_id bigserial PRIMARY KEY,
    organization_name varchar(200) NOT NULL,
    organization_code varchar(80) NOT NULL UNIQUE,
    industry varchar(120),
    billing_email varchar(320) NOT NULL,
    phone_number varchar(40),
    headquarters_country varchar(100),
    employee_count integer,
    annual_revenue numeric(18,2),
    is_active boolean NOT NULL DEFAULT true,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT organizations_employee_count_positive
        CHECK (employee_count IS NULL OR employee_count >= 0),
    CONSTRAINT organizations_annual_revenue_nonnegative
        CHECK (annual_revenue IS NULL OR annual_revenue >= 0)
);

CREATE TABLE accounts (
    account_id bigserial PRIMARY KEY,
    organization_id bigint NOT NULL REFERENCES organizations (organization_id),
    external_reference varchar(120) NOT NULL UNIQUE,
    account_name varchar(200) NOT NULL,
    account_status varchar(40) NOT NULL DEFAULT 'active',
    account_tier varchar(40) NOT NULL DEFAULT 'standard',
    primary_email varchar(320) NOT NULL,
    secondary_email varchar(320),
    timezone_name varchar(100) NOT NULL DEFAULT 'UTC',
    locale_name varchar(20) NOT NULL DEFAULT 'en-US',
    credit_limit numeric(18,2) NOT NULL DEFAULT 0,
    current_balance numeric(18,2) NOT NULL DEFAULT 0,
    last_login_at timestamptz,
    suspended_at timestamptz,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT accounts_credit_limit_nonnegative CHECK (credit_limit >= 0)
);

CREATE TABLE customer_profiles (
    profile_id bigserial PRIMARY KEY,
    account_id bigint NOT NULL UNIQUE REFERENCES accounts (account_id),
    first_name varchar(100) NOT NULL,
    middle_name varchar(100),
    last_name varchar(100) NOT NULL,
    display_name varchar(240) NOT NULL,
    date_of_birth date,
    preferred_language varchar(40) NOT NULL DEFAULT 'en',
    marketing_opt_in boolean NOT NULL DEFAULT false,
    sms_opt_in boolean NOT NULL DEFAULT false,
    address_line_one varchar(200),
    address_line_two varchar(200),
    city varchar(100),
    region_name varchar(100),
    postal_code varchar(30),
    country_code varchar(3),
    profile_metadata json,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE service_plans (
    plan_id bigserial PRIMARY KEY,
    plan_code varchar(60) NOT NULL UNIQUE,
    plan_name varchar(160) NOT NULL,
    plan_description text,
    billing_period varchar(30) NOT NULL,
    monthly_price numeric(18,2) NOT NULL,
    setup_fee numeric(18,2) NOT NULL DEFAULT 0,
    included_users integer NOT NULL DEFAULT 1,
    included_storage_gb numeric(12,2) NOT NULL DEFAULT 0,
    api_rate_limit integer NOT NULL DEFAULT 1000,
    is_public boolean NOT NULL DEFAULT true,
    is_active boolean NOT NULL DEFAULT true,
    available_from date NOT NULL DEFAULT CURRENT_DATE,
    available_until date,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT service_plans_monthly_price_nonnegative CHECK (monthly_price >= 0),
    CONSTRAINT service_plans_setup_fee_nonnegative CHECK (setup_fee >= 0),
    CONSTRAINT service_plans_included_users_positive CHECK (included_users > 0),
    CONSTRAINT service_plans_storage_nonnegative CHECK (included_storage_gb >= 0),
    CONSTRAINT service_plans_rate_limit_positive CHECK (api_rate_limit > 0)
);

CREATE TABLE subscriptions (
    subscription_id bigserial PRIMARY KEY,
    account_id bigint NOT NULL REFERENCES accounts (account_id),
    plan_id bigint NOT NULL REFERENCES service_plans (plan_id),
    subscription_reference varchar(120) NOT NULL UNIQUE,
    subscription_status varchar(40) NOT NULL DEFAULT 'trialing',
    started_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    trial_ends_at timestamptz,
    current_period_start timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    current_period_end timestamptz NOT NULL,
    cancelled_at timestamptz,
    cancellation_reason varchar(500),
    renewal_count integer NOT NULL DEFAULT 0,
    quantity integer NOT NULL DEFAULT 1,
    unit_price numeric(18,2) NOT NULL,
    discount_amount numeric(18,2) NOT NULL DEFAULT 0,
    tax_amount numeric(18,2) NOT NULL DEFAULT 0,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT subscriptions_quantity_positive CHECK (quantity > 0),
    CONSTRAINT subscriptions_unit_price_nonnegative CHECK (unit_price >= 0),
    CONSTRAINT subscriptions_discount_nonnegative CHECK (discount_amount >= 0),
    CONSTRAINT subscriptions_tax_nonnegative CHECK (tax_amount >= 0),
    CONSTRAINT subscriptions_renewal_count_nonnegative CHECK (renewal_count >= 0)
);

CREATE TABLE payment_transactions (
    payment_id bigserial PRIMARY KEY,
    account_id bigint NOT NULL REFERENCES accounts (account_id),
    subscription_id bigint REFERENCES subscriptions (subscription_id),
    transaction_reference varchar(140) NOT NULL UNIQUE,
    payment_provider varchar(80) NOT NULL,
    provider_transaction_id varchar(180),
    payment_status varchar(40) NOT NULL DEFAULT 'pending',
    payment_method varchar(50) NOT NULL,
    amount numeric(18,2) NOT NULL,
    currency_code varchar(3) NOT NULL DEFAULT 'USD',
    authorization_code varchar(100),
    failure_code varchar(100),
    failure_message text,
    processed_at timestamptz,
    refunded_at timestamptz,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT payment_transactions_amount_positive CHECK (amount > 0)
);

CREATE TABLE support_messages (
    message_id bigserial PRIMARY KEY,
    account_id bigint NOT NULL REFERENCES accounts (account_id),
    parent_message_id bigint REFERENCES support_messages (message_id),
    message_reference varchar(140) NOT NULL UNIQUE,
    sender_type varchar(30) NOT NULL,
    sender_email varchar(320),
    subject varchar(240) NOT NULL,
    message_body text NOT NULL,
    message_status varchar(40) NOT NULL DEFAULT 'open',
    priority_level varchar(20) NOT NULL DEFAULT 'normal',
    assigned_team varchar(100),
    first_response_at timestamptz,
    resolved_at timestamptz,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE audit_events (
    audit_event_id bigserial PRIMARY KEY,
    organization_id bigint REFERENCES organizations (organization_id),
    account_id bigint REFERENCES accounts (account_id),
    event_category varchar(80) NOT NULL,
    event_action varchar(120) NOT NULL,
    actor_identifier varchar(200) NOT NULL,
    request_identifier varchar(160),
    source_ip_address varchar(64),
    resource_type varchar(100),
    resource_identifier varchar(160),
    event_description text NOT NULL,
    event_payload json,
    occurred_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE INDEX organizations_active_name_idx
    ON organizations (is_active, organization_name);

CREATE INDEX accounts_organization_status_idx
    ON accounts (organization_id, account_status);

CREATE INDEX accounts_primary_email_lower_idx
    ON accounts (lower(primary_email));

CREATE INDEX subscriptions_account_status_idx
    ON subscriptions (account_id, subscription_status);

CREATE INDEX subscriptions_period_end_idx
    ON subscriptions (current_period_end);

CREATE INDEX payment_transactions_account_created_idx
    ON payment_transactions (account_id, created_at DESC);

CREATE INDEX payment_transactions_status_processed_idx
    ON payment_transactions (payment_status, processed_at);

CREATE INDEX support_messages_account_status_idx
    ON support_messages (account_id, message_status);

CREATE INDEX support_messages_open_priority_idx
    ON support_messages (message_status, priority_level, created_at);

CREATE INDEX audit_events_account_occurred_idx
    ON audit_events (account_id, occurred_at DESC);

CREATE INDEX audit_events_category_action_idx
    ON audit_events (event_category, event_action, occurred_at DESC);

CREATE VIEW active_subscription_details AS
SELECT
    s.subscription_id,
    s.subscription_reference,
    s.subscription_status,
    s.started_at,
    s.current_period_start,
    s.current_period_end,
    s.quantity,
    s.unit_price,
    s.discount_amount,
    s.tax_amount,
    a.account_id,
    a.account_name,
    a.primary_email,
    a.account_status,
    o.organization_id,
    o.organization_name,
    p.plan_id,
    p.plan_code,
    p.plan_name,
    p.billing_period,
    round(
        (
            (s.quantity::numeric * s.unit_price)
            - s.discount_amount
            + s.tax_amount
        ),
        2
    ) AS estimated_period_total,
    CASE
        WHEN s.current_period_end <= CURRENT_TIMESTAMP THEN 'expired'
        WHEN s.current_period_end <= CURRENT_TIMESTAMP + INTERVAL '7 days' THEN 'renewal_due'
        ELSE 'current'
    END AS renewal_state
FROM subscriptions AS s
JOIN accounts AS a
    ON a.account_id = s.account_id
JOIN organizations AS o
    ON o.organization_id = a.organization_id
JOIN service_plans AS p
    ON p.plan_id = s.plan_id
WHERE s.subscription_status IN ('trialing', 'active', 'past_due');

CREATE VIEW customer_account_summary AS
SELECT
    a.account_id,
    a.external_reference,
    a.account_name,
    a.account_status,
    a.account_tier,
    a.primary_email,
    o.organization_name,
    o.organization_code,
    concat_ws(' ', cp.first_name, cp.middle_name, cp.last_name) AS customer_full_name,
    count(DISTINCT s.subscription_id) AS subscription_count,
    count(DISTINCT pt.payment_id) AS payment_count,
    coalesce(sum(pt.amount) FILTER (WHERE pt.payment_status = 'succeeded'), 0) AS successful_payment_total,
    coalesce(sum(pt.amount) FILTER (WHERE pt.payment_status = 'refunded'), 0) AS refunded_payment_total,
    count(DISTINCT sm.message_id) FILTER (WHERE sm.message_status IN ('open', 'pending')) AS unresolved_message_count,
    max(pt.processed_at) AS last_successful_payment_at,
    max(sm.created_at) AS last_support_message_at,
    CASE
        WHEN a.suspended_at IS NOT NULL THEN 'suspended'
        WHEN a.account_status <> 'active' THEN 'inactive'
        WHEN count(DISTINCT s.subscription_id) = 0 THEN 'no_subscription'
        WHEN count(DISTINCT s.subscription_id) FILTER (
            WHERE s.subscription_status IN ('active', 'trialing')
        ) > 0 THEN 'subscribed'
        ELSE 'subscription_attention_required'
    END AS customer_lifecycle_state
FROM accounts AS a
JOIN organizations AS o
    ON o.organization_id = a.organization_id
LEFT JOIN customer_profiles AS cp
    ON cp.account_id = a.account_id
LEFT JOIN subscriptions AS s
    ON s.account_id = a.account_id
LEFT JOIN payment_transactions AS pt
    ON pt.account_id = a.account_id
LEFT JOIN support_messages AS sm
    ON sm.account_id = a.account_id
GROUP BY
    a.account_id,
    a.external_reference,
    a.account_name,
    a.account_status,
    a.account_tier,
    a.primary_email,
    a.suspended_at,
    o.organization_name,
    o.organization_code,
    cp.first_name,
    cp.middle_name,
    cp.last_name;

GRANT USAGE ON SCHEMA public TO migration_app_owner;
GRANT USAGE ON SCHEMA public TO migration_app_reader;
GRANT USAGE ON SCHEMA public TO migration_app_writer;

GRANT ALL PRIVILEGES ON TABLE organizations TO migration_app_owner;
GRANT ALL PRIVILEGES ON TABLE accounts TO migration_app_owner;
GRANT ALL PRIVILEGES ON TABLE customer_profiles TO migration_app_owner;
GRANT ALL PRIVILEGES ON TABLE service_plans TO migration_app_owner;
GRANT ALL PRIVILEGES ON TABLE subscriptions TO migration_app_owner;
GRANT ALL PRIVILEGES ON TABLE payment_transactions TO migration_app_owner;
GRANT ALL PRIVILEGES ON TABLE support_messages TO migration_app_owner;
GRANT ALL PRIVILEGES ON TABLE audit_events TO migration_app_owner;
GRANT SELECT ON active_subscription_details TO migration_app_owner;
GRANT SELECT ON customer_account_summary TO migration_app_owner;

GRANT SELECT ON organizations TO migration_app_reader;
GRANT SELECT ON accounts TO migration_app_reader;
GRANT SELECT ON customer_profiles TO migration_app_reader;
GRANT SELECT ON service_plans TO migration_app_reader;
GRANT SELECT ON subscriptions TO migration_app_reader;
GRANT SELECT ON payment_transactions TO migration_app_reader;
GRANT SELECT ON support_messages TO migration_app_reader;
GRANT SELECT ON audit_events TO migration_app_reader;
GRANT SELECT ON active_subscription_details TO migration_app_reader;
GRANT SELECT ON customer_account_summary TO migration_app_reader;

GRANT SELECT, INSERT, UPDATE ON organizations TO migration_app_writer;
GRANT SELECT, INSERT, UPDATE ON accounts TO migration_app_writer;
GRANT SELECT, INSERT, UPDATE ON customer_profiles TO migration_app_writer;
GRANT SELECT, INSERT, UPDATE ON service_plans TO migration_app_writer;
GRANT SELECT, INSERT, UPDATE ON subscriptions TO migration_app_writer;
GRANT SELECT, INSERT, UPDATE ON payment_transactions TO migration_app_writer;
GRANT SELECT, INSERT, UPDATE ON support_messages TO migration_app_writer;
GRANT SELECT, INSERT ON audit_events TO migration_app_writer;
GRANT SELECT ON active_subscription_details TO migration_app_writer;
GRANT SELECT ON customer_account_summary TO migration_app_writer;

GRANT USAGE, SELECT ON SEQUENCE organizations_organization_id_seq TO migration_app_writer;
GRANT USAGE, SELECT ON SEQUENCE accounts_account_id_seq TO migration_app_writer;
GRANT USAGE, SELECT ON SEQUENCE customer_profiles_profile_id_seq TO migration_app_writer;
GRANT USAGE, SELECT ON SEQUENCE service_plans_plan_id_seq TO migration_app_writer;
GRANT USAGE, SELECT ON SEQUENCE subscriptions_subscription_id_seq TO migration_app_writer;
GRANT USAGE, SELECT ON SEQUENCE payment_transactions_payment_id_seq TO migration_app_writer;
GRANT USAGE, SELECT ON SEQUENCE support_messages_message_id_seq TO migration_app_writer;
GRANT USAGE, SELECT ON SEQUENCE audit_events_audit_event_id_seq TO migration_app_writer;

REVOKE INSERT, UPDATE, DELETE ON audit_events FROM migration_app_reader;
REVOKE INSERT, UPDATE, DELETE ON active_subscription_details FROM migration_app_reader;
REVOKE INSERT, UPDATE, DELETE ON customer_account_summary FROM migration_app_reader;
REVOKE ALL PRIVILEGES ON TABLE organizations FROM PUBLIC;
REVOKE ALL PRIVILEGES ON TABLE accounts FROM PUBLIC;
REVOKE ALL PRIVILEGES ON TABLE customer_profiles FROM PUBLIC;
REVOKE ALL PRIVILEGES ON TABLE service_plans FROM PUBLIC;
REVOKE ALL PRIVILEGES ON TABLE subscriptions FROM PUBLIC;
REVOKE ALL PRIVILEGES ON TABLE payment_transactions FROM PUBLIC;
REVOKE ALL PRIVILEGES ON TABLE support_messages FROM PUBLIC;
REVOKE ALL PRIVILEGES ON TABLE audit_events FROM PUBLIC;
REVOKE ALL PRIVILEGES ON active_subscription_details FROM PUBLIC;
REVOKE ALL PRIVILEGES ON customer_account_summary FROM PUBLIC;