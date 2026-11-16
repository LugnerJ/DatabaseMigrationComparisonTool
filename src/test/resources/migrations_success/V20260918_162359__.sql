DROP ROLE IF EXISTS analytics_reader;
DROP ROLE IF EXISTS application_writer;
DROP ROLE IF EXISTS migration_operator;
DROP ROLE IF EXISTS reporting_user;

CREATE ROLE analytics_reader;
CREATE ROLE application_writer;
CREATE ROLE migration_operator;
CREATE USER reporting_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

DROP TABLE IF EXISTS audit_event;
DROP TABLE IF EXISTS notification_delivery;
DROP TABLE IF EXISTS notification;
DROP TABLE IF EXISTS invoice_line;
DROP TABLE IF EXISTS invoice;
DROP TABLE IF EXISTS payment;
DROP TABLE IF EXISTS subscription;
DROP TABLE IF EXISTS project_member;
DROP TABLE IF EXISTS project;
DROP TABLE IF EXISTS organization_member;
DROP TABLE IF EXISTS organization;
DROP TABLE IF EXISTS account_profile;

CREATE TABLE account_profile (
    account_id BIGSERIAL PRIMARY KEY,
    external_reference VARCHAR(120) NOT NULL UNIQUE,
    email_address VARCHAR(320) NOT NULL UNIQUE,
    display_name VARCHAR(200) NOT NULL,
    preferred_timezone VARCHAR(80) NOT NULL DEFAULT 'UTC',
    locale_code VARCHAR(20) NOT NULL DEFAULT 'en-US',
    is_active BOOLEAN NOT NULL DEFAULT TRUE,
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    last_login_at TIMESTAMPTZ
);

CREATE TABLE organization (
    organization_id BIGSERIAL PRIMARY KEY,
    owner_account_id BIGINT NOT NULL REFERENCES account_profile(account_id),
    organization_code VARCHAR(40) NOT NULL UNIQUE,
    legal_name VARCHAR(240) NOT NULL,
    billing_email VARCHAR(320),
    industry_name VARCHAR(120),
    employee_count INTEGER,
    annual_revenue NUMERIC(18,2),
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE organization_member (
    organization_id BIGINT NOT NULL REFERENCES organization(organization_id),
    account_id BIGINT NOT NULL REFERENCES account_profile(account_id),
    membership_role VARCHAR(40) NOT NULL DEFAULT 'member',
    joined_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    invited_by_account_id BIGINT REFERENCES account_profile(account_id),
    is_active BOOLEAN NOT NULL DEFAULT TRUE,
    PRIMARY KEY (organization_id, account_id)
);

CREATE TABLE project (
    project_id BIGSERIAL PRIMARY KEY,
    organization_id BIGINT NOT NULL REFERENCES organization(organization_id),
    project_key VARCHAR(50) NOT NULL,
    project_name VARCHAR(200) NOT NULL,
    project_description TEXT,
    status_code VARCHAR(30) NOT NULL DEFAULT 'planned',
    priority_level SMALLINT NOT NULL DEFAULT 3,
    budget_amount NUMERIC(18,2),
    start_date DATE,
    target_date DATE,
    completed_at TIMESTAMPTZ,
    created_by_account_id BIGINT NOT NULL REFERENCES account_profile(account_id),
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    UNIQUE (organization_id, project_key)
);

CREATE TABLE project_member (
    project_id BIGINT NOT NULL REFERENCES project(project_id),
    account_id BIGINT NOT NULL REFERENCES account_profile(account_id),
    project_role VARCHAR(60) NOT NULL DEFAULT 'contributor',
    allocation_percentage NUMERIC(5,2) NOT NULL DEFAULT 100.00,
    assigned_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    released_at TIMESTAMPTZ,
    PRIMARY KEY (project_id, account_id)
);

CREATE TABLE subscription (
    subscription_id BIGSERIAL PRIMARY KEY,
    organization_id BIGINT NOT NULL REFERENCES organization(organization_id),
    plan_code VARCHAR(50) NOT NULL,
    billing_interval VARCHAR(20) NOT NULL DEFAULT 'monthly',
    status_code VARCHAR(30) NOT NULL DEFAULT 'trialing',
    external_customer_reference VARCHAR(160),
    external_subscription_reference VARCHAR(160) UNIQUE,
    quantity INTEGER NOT NULL DEFAULT 1,
    unit_price NUMERIC(18,2) NOT NULL DEFAULT 0.00,
    currency_code CHAR(3) NOT NULL DEFAULT 'USD',
    trial_ends_at TIMESTAMPTZ,
    starts_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    ends_at TIMESTAMPTZ,
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE payment (
    payment_id BIGSERIAL PRIMARY KEY,
    subscription_id BIGINT NOT NULL REFERENCES subscription(subscription_id),
    organization_id BIGINT NOT NULL REFERENCES organization(organization_id),
    payment_reference VARCHAR(160) NOT NULL UNIQUE,
    provider_reference VARCHAR(160),
    payment_status VARCHAR(30) NOT NULL DEFAULT 'pending',
    amount NUMERIC(18,2) NOT NULL,
    currency_code CHAR(3) NOT NULL DEFAULT 'USD',
    payment_method_type VARCHAR(40),
    failure_code VARCHAR(80),
    failure_message TEXT,
    processed_at TIMESTAMPTZ,
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE invoice (
    invoice_id BIGSERIAL PRIMARY KEY,
    organization_id BIGINT NOT NULL REFERENCES organization(organization_id),
    subscription_id BIGINT REFERENCES subscription(subscription_id),
    invoice_number VARCHAR(80) NOT NULL UNIQUE,
    invoice_status VARCHAR(30) NOT NULL DEFAULT 'draft',
    issue_date DATE NOT NULL DEFAULT CURRENT_DATE,
    due_date DATE,
    subtotal_amount NUMERIC(18,2) NOT NULL DEFAULT 0.00,
    tax_amount NUMERIC(18,2) NOT NULL DEFAULT 0.00,
    total_amount NUMERIC(18,2) NOT NULL DEFAULT 0.00,
    amount_paid NUMERIC(18,2) NOT NULL DEFAULT 0.00,
    currency_code CHAR(3) NOT NULL DEFAULT 'USD',
    notes TEXT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE invoice_line (
    invoice_line_id BIGSERIAL PRIMARY KEY,
    invoice_id BIGINT NOT NULL REFERENCES invoice(invoice_id),
    project_id BIGINT REFERENCES project(project_id),
    line_description VARCHAR(500) NOT NULL,
    quantity NUMERIC(12,3) NOT NULL DEFAULT 1.000,
    unit_amount NUMERIC(18,2) NOT NULL DEFAULT 0.00,
    tax_rate NUMERIC(7,4) NOT NULL DEFAULT 0.0000,
    line_subtotal NUMERIC(18,2) NOT NULL DEFAULT 0.00,
    line_total NUMERIC(18,2) NOT NULL DEFAULT 0.00,
    display_order INTEGER NOT NULL DEFAULT 1
);

CREATE TABLE notification (
    notification_id BIGSERIAL PRIMARY KEY,
    account_id BIGINT NOT NULL REFERENCES account_profile(account_id),
    organization_id BIGINT REFERENCES organization(organization_id),
    notification_type VARCHAR(60) NOT NULL,
    subject_text VARCHAR(300) NOT NULL,
    body_text TEXT NOT NULL,
    priority_code VARCHAR(20) NOT NULL DEFAULT 'normal',
    is_read BOOLEAN NOT NULL DEFAULT FALSE,
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    read_at TIMESTAMPTZ
);

CREATE TABLE notification_delivery (
    delivery_id BIGSERIAL PRIMARY KEY,
    notification_id BIGINT NOT NULL REFERENCES notification(notification_id),
    channel_code VARCHAR(30) NOT NULL,
    delivery_status VARCHAR(30) NOT NULL DEFAULT 'queued',
    provider_message_id VARCHAR(180),
    attempt_count INTEGER NOT NULL DEFAULT 0,
    queued_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    sent_at TIMESTAMPTZ,
    failed_at TIMESTAMPTZ,
    failure_reason TEXT,
    UNIQUE (notification_id, channel_code)
);

CREATE TABLE audit_event (
    audit_event_id BIGSERIAL PRIMARY KEY,
    account_id BIGINT REFERENCES account_profile(account_id),
    organization_id BIGINT REFERENCES organization(organization_id),
    project_id BIGINT REFERENCES project(project_id),
    event_name VARCHAR(120) NOT NULL,
    entity_type VARCHAR(80) NOT NULL,
    entity_identifier VARCHAR(160),
    request_identifier UUID,
    source_ip_address INET,
    user_agent_text TEXT,
    event_payload TEXT,
    occurred_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE INDEX account_profile_active_idx
    ON account_profile (is_active, created_at DESC);

CREATE INDEX organization_owner_idx
    ON organization (owner_account_id);

CREATE INDEX organization_member_account_idx
    ON organization_member (account_id, is_active);

CREATE INDEX project_organization_status_idx
    ON project (organization_id, status_code, target_date);

CREATE INDEX project_member_account_idx
    ON project_member (account_id, released_at);

CREATE INDEX subscription_organization_status_idx
    ON subscription (organization_id, status_code, starts_at DESC);

CREATE INDEX payment_organization_created_idx
    ON payment (organization_id, created_at DESC);

CREATE INDEX invoice_organization_status_idx
    ON invoice (organization_id, invoice_status, due_date);

CREATE INDEX invoice_line_invoice_order_idx
    ON invoice_line (invoice_id, display_order);

CREATE INDEX notification_account_unread_idx
    ON notification (account_id, is_read, created_at DESC);

CREATE INDEX notification_delivery_status_idx
    ON notification_delivery (delivery_status, queued_at);

CREATE INDEX audit_event_organization_time_idx
    ON audit_event (organization_id, occurred_at DESC);

CREATE INDEX audit_event_entity_lookup_idx
    ON audit_event (entity_type, entity_identifier, occurred_at DESC);

GRANT USAGE ON SCHEMA public TO analytics_reader;
GRANT USAGE ON SCHEMA public TO application_writer;
GRANT USAGE ON SCHEMA public TO migration_operator;
GRANT USAGE ON SCHEMA public TO reporting_user;

GRANT SELECT ON account_profile TO analytics_reader;
GRANT SELECT ON organization TO analytics_reader;
GRANT SELECT ON organization_member TO analytics_reader;
GRANT SELECT ON project TO analytics_reader;
GRANT SELECT ON project_member TO analytics_reader;
GRANT SELECT ON subscription TO analytics_reader;
GRANT SELECT ON payment TO analytics_reader;
GRANT SELECT ON invoice TO analytics_reader;
GRANT SELECT ON invoice_line TO analytics_reader;
GRANT SELECT ON notification TO analytics_reader;
GRANT SELECT ON notification_delivery TO analytics_reader;
GRANT SELECT ON audit_event TO analytics_reader;

GRANT SELECT, INSERT, UPDATE ON account_profile TO application_writer;
GRANT SELECT, INSERT, UPDATE ON organization TO application_writer;
GRANT SELECT, INSERT, UPDATE ON organization_member TO application_writer;
GRANT SELECT, INSERT, UPDATE ON project TO application_writer;
GRANT SELECT, INSERT, UPDATE ON project_member TO application_writer;
GRANT SELECT, INSERT, UPDATE ON subscription TO application_writer;
GRANT SELECT, INSERT, UPDATE ON payment TO application_writer;
GRANT SELECT, INSERT, UPDATE ON invoice TO application_writer;
GRANT SELECT, INSERT, UPDATE ON invoice_line TO application_writer;
GRANT SELECT, INSERT, UPDATE ON notification TO application_writer;
GRANT SELECT, INSERT, UPDATE ON notification_delivery TO application_writer;
GRANT SELECT, INSERT, UPDATE ON audit_event TO application_writer;

GRANT SELECT, INSERT, UPDATE, DELETE ON account_profile TO migration_operator;
GRANT SELECT, INSERT, UPDATE, DELETE ON organization TO migration_operator;
GRANT SELECT, INSERT, UPDATE, DELETE ON organization_member TO migration_operator;
GRANT SELECT, INSERT, UPDATE, DELETE ON project TO migration_operator;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_member TO migration_operator;
GRANT SELECT, INSERT, UPDATE, DELETE ON subscription TO migration_operator;
GRANT SELECT, INSERT, UPDATE, DELETE ON payment TO migration_operator;
GRANT SELECT, INSERT, UPDATE, DELETE ON invoice TO migration_operator;
GRANT SELECT, INSERT, UPDATE, DELETE ON invoice_line TO migration_operator;
GRANT SELECT, INSERT, UPDATE, DELETE ON notification TO migration_operator;
GRANT SELECT, INSERT, UPDATE, DELETE ON notification_delivery TO migration_operator;
GRANT SELECT, INSERT, UPDATE, DELETE ON audit_event TO migration_operator;

GRANT SELECT ON account_profile TO reporting_user;
GRANT SELECT ON organization TO reporting_user;
GRANT SELECT ON organization_member TO reporting_user;
GRANT SELECT ON project TO reporting_user;
GRANT SELECT ON project_member TO reporting_user;
GRANT SELECT ON subscription TO reporting_user;
GRANT SELECT ON payment TO reporting_user;
GRANT SELECT ON invoice TO reporting_user;
GRANT SELECT ON invoice_line TO reporting_user;
GRANT SELECT ON notification TO reporting_user;
GRANT SELECT ON notification_delivery TO reporting_user;
GRANT SELECT ON audit_event TO reporting_user;

GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO application_writer;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO migration_operator;

REVOKE INSERT, UPDATE, DELETE ON audit_event FROM application_writer;
REVOKE INSERT, UPDATE, DELETE ON audit_event FROM reporting_user;
REVOKE UPDATE, DELETE ON account_profile FROM analytics_reader;
REVOKE INSERT, UPDATE, DELETE ON payment FROM reporting_user;