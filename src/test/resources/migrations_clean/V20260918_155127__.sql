DROP TABLE IF EXISTS audit_events;
DROP TABLE IF EXISTS notification_deliveries;
DROP TABLE IF EXISTS notifications;
DROP TABLE IF EXISTS invoice_lines;
DROP TABLE IF EXISTS invoices;
DROP TABLE IF EXISTS api_keys;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS feature_flags;
DROP TABLE IF EXISTS daily_metrics;
DROP TABLE IF EXISTS account_users;
DROP TABLE IF EXISTS organizations;

DROP ROLE IF EXISTS app_auditor;
DROP ROLE IF EXISTS app_reader;
DROP ROLE IF EXISTS app_writer;
DROP ROLE IF EXISTS app_admin;

CREATE ROLE app_admin
    LOGIN
    PASSWORD 'iAmAHighlySecure!Password!1'
    NOSUPERUSER
    CREATEDB
    NOCREATEROLE
    INHERIT;

CREATE ROLE app_writer
    LOGIN
    PASSWORD 'iAmAHighlySecure!Password!1'
    NOSUPERUSER
    NOCREATEDB
    NOCREATEROLE
    INHERIT;

CREATE ROLE app_reader
    LOGIN
    PASSWORD 'iAmAHighlySecure!Password!1'
    NOSUPERUSER
    NOCREATEDB
    NOCREATEROLE
    INHERIT;

CREATE ROLE app_auditor
    LOGIN
    PASSWORD 'iAmAHighlySecure!Password!1'
    NOSUPERUSER
    NOCREATEDB
    NOCREATEROLE
    INHERIT;

CREATE TABLE organizations
(
    organization_id BIGSERIAL PRIMARY KEY,
    organization_code VARCHAR(80) NOT NULL UNIQUE,
    legal_name VARCHAR(240) NOT NULL,
    display_name VARCHAR(180) NOT NULL,
    billing_email VARCHAR(320),
    contact_phone VARCHAR(40),
    timezone_name VARCHAR(80) NOT NULL DEFAULT 'UTC',
    is_active BOOLEAN NOT NULL DEFAULT TRUE,
    settings JSON,
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT organizations_code_format
        CHECK (organization_code = lower(organization_code)),
    CONSTRAINT organizations_name_length
        CHECK (length(trim(legal_name)) >= 2)
);

CREATE TABLE account_users
(
    user_id BIGSERIAL PRIMARY KEY,
    organization_id BIGINT NOT NULL
        REFERENCES organizations (organization_id),
    external_subject VARCHAR(220) NOT NULL,
    email_address VARCHAR(320) NOT NULL,
    full_name VARCHAR(240) NOT NULL,
    role_name VARCHAR(40) NOT NULL DEFAULT 'member',
    is_enabled BOOLEAN NOT NULL DEFAULT TRUE,
    last_login_at TIMESTAMPTZ,
    preferences JSON,
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    UNIQUE (organization_id, external_subject),
    UNIQUE (organization_id, email_address),
    CONSTRAINT account_users_role_name
        CHECK (role_name IN ('owner', 'administrator', 'manager', 'member', 'viewer')),
    CONSTRAINT account_users_email_format
        CHECK (position('@' IN email_address) > 1)
);

CREATE TABLE projects
(
    project_id BIGSERIAL PRIMARY KEY,
    organization_id BIGINT NOT NULL
        REFERENCES organizations (organization_id),
    project_key VARCHAR(40) NOT NULL,
    project_name VARCHAR(180) NOT NULL,
    description TEXT,
    lifecycle_state VARCHAR(30) NOT NULL DEFAULT 'planned',
    priority SMALLINT NOT NULL DEFAULT 3,
    budget_amount NUMERIC(18, 2),
    budget_currency CHAR(3) NOT NULL DEFAULT 'USD',
    starts_on DATE,
    ends_on DATE,
    archived_at TIMESTAMPTZ,
    created_by BIGINT REFERENCES account_users (user_id),
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    UNIQUE (organization_id, project_key),
    CONSTRAINT projects_lifecycle_state
        CHECK (lifecycle_state IN ('planned', 'active', 'paused', 'completed', 'cancelled')),
    CONSTRAINT projects_priority_range
        CHECK (priority BETWEEN 1 AND 5),
    CONSTRAINT projects_date_range
        CHECK (ends_on IS NULL OR starts_on IS NULL OR ends_on >= starts_on),
    CONSTRAINT projects_budget_nonnegative
        CHECK (budget_amount IS NULL OR budget_amount >= 0)
);

CREATE TABLE project_members
(
    project_id BIGINT NOT NULL REFERENCES projects (project_id),
    user_id BIGINT NOT NULL REFERENCES account_users (user_id),
    membership_role VARCHAR(40) NOT NULL DEFAULT 'contributor',
    allocation_percent NUMERIC(5, 2) NOT NULL DEFAULT 100.00,
    joined_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    left_at TIMESTAMPTZ,
    PRIMARY KEY (project_id, user_id),
    CONSTRAINT project_members_role
        CHECK (membership_role IN ('sponsor', 'manager', 'contributor', 'observer')),
    CONSTRAINT project_members_allocation
        CHECK (allocation_percent > 0 AND allocation_percent <= 100),
    CONSTRAINT project_members_dates
        CHECK (left_at IS NULL OR left_at >= joined_at)
);

CREATE TABLE api_keys
(
    api_key_id BIGSERIAL PRIMARY KEY,
    organization_id BIGINT NOT NULL REFERENCES organizations (organization_id),
    user_id BIGINT REFERENCES account_users (user_id),
    key_name VARCHAR(120) NOT NULL,
    key_digest VARCHAR(180) NOT NULL UNIQUE,
    key_prefix VARCHAR(24) NOT NULL,
    scopes TEXT[] NOT NULL DEFAULT ARRAY['read']::TEXT[],
    expires_at TIMESTAMPTZ,
    last_used_at TIMESTAMPTZ,
    revoked_at TIMESTAMPTZ,
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    UNIQUE (organization_id, key_name),
    CONSTRAINT api_keys_expiration
        CHECK (expires_at IS NULL OR expires_at > created_at),
    CONSTRAINT api_keys_revocation
        CHECK (revoked_at IS NULL OR revoked_at >= created_at)
);

CREATE TABLE feature_flags
(
    feature_flag_id BIGSERIAL PRIMARY KEY,
    organization_id BIGINT NOT NULL REFERENCES organizations (organization_id),
    flag_key VARCHAR(120) NOT NULL,
    description TEXT,
    enabled BOOLEAN NOT NULL DEFAULT FALSE,
    rollout_percent NUMERIC(5, 2) NOT NULL DEFAULT 0.00,
    configuration JSON,
    created_by BIGINT REFERENCES account_users (user_id),
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    UNIQUE (organization_id, flag_key),
    CONSTRAINT feature_flags_rollout_percent
        CHECK (rollout_percent >= 0 AND rollout_percent <= 100)
);

CREATE TABLE daily_metrics
(
    metric_id BIGSERIAL PRIMARY KEY,
    organization_id BIGINT NOT NULL REFERENCES organizations (organization_id),
    project_id BIGINT REFERENCES projects (project_id),
    metric_date DATE NOT NULL,
    metric_name VARCHAR(120) NOT NULL,
    metric_value NUMERIC(24, 8) NOT NULL DEFAULT 0,
    dimensions JSON,
    recorded_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    UNIQUE (organization_id, project_id, metric_date, metric_name),
    CONSTRAINT daily_metrics_value_finite
        CHECK (
            metric_value > '-999999999999999999999999'::NUMERIC
            AND metric_value < '999999999999999999999999'::NUMERIC
        )
);

CREATE TABLE invoices
(
    invoice_id BIGSERIAL PRIMARY KEY,
    organization_id BIGINT NOT NULL REFERENCES organizations (organization_id),
    invoice_number VARCHAR(80) NOT NULL,
    invoice_status VARCHAR(30) NOT NULL DEFAULT 'draft',
    issue_date DATE NOT NULL DEFAULT CURRENT_DATE,
    due_date DATE,
    subtotal_amount NUMERIC(18, 2) NOT NULL DEFAULT 0,
    tax_amount NUMERIC(18, 2) NOT NULL DEFAULT 0,
    total_amount NUMERIC(18, 2) NOT NULL DEFAULT 0,
    currency_code CHAR(3) NOT NULL DEFAULT 'USD',
    paid_at TIMESTAMPTZ,
    notes TEXT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    UNIQUE (organization_id, invoice_number),
    CONSTRAINT invoices_status
        CHECK (invoice_status IN ('draft', 'issued', 'overdue', 'paid', 'void')),
    CONSTRAINT invoices_due_date
        CHECK (due_date IS NULL OR due_date >= issue_date),
    CONSTRAINT invoices_amounts
        CHECK (subtotal_amount >= 0 AND tax_amount >= 0 AND total_amount >= 0),
    CONSTRAINT invoices_total_consistency
        CHECK (total_amount = subtotal_amount + tax_amount)
);

CREATE TABLE invoice_lines
(
    invoice_line_id BIGSERIAL PRIMARY KEY,
    invoice_id BIGINT NOT NULL REFERENCES invoices (invoice_id),
    project_id BIGINT REFERENCES projects (project_id),
    line_position INTEGER NOT NULL,
    description VARCHAR(500) NOT NULL,
    quantity NUMERIC(18, 6) NOT NULL DEFAULT 1,
    unit_price NUMERIC(18, 6) NOT NULL DEFAULT 0,
    line_amount NUMERIC(18, 2) NOT NULL DEFAULT 0,
    tax_rate NUMERIC(7, 4) NOT NULL DEFAULT 0,
    metadata JSON,
    UNIQUE (invoice_id, line_position),
    CONSTRAINT invoice_lines_position
        CHECK (line_position > 0),
    CONSTRAINT invoice_lines_quantity
        CHECK (quantity > 0),
    CONSTRAINT invoice_lines_unit_price
        CHECK (unit_price >= 0),
    CONSTRAINT invoice_lines_tax_rate
        CHECK (tax_rate >= 0 AND tax_rate <= 100)
);

CREATE TABLE notifications
(
    notification_id BIGSERIAL PRIMARY KEY,
    organization_id BIGINT NOT NULL REFERENCES organizations (organization_id),
    recipient_user_id BIGINT NOT NULL REFERENCES account_users (user_id),
    notification_type VARCHAR(80) NOT NULL,
    subject VARCHAR(240) NOT NULL,
    body TEXT NOT NULL,
    payload JSON,
    delivery_state VARCHAR(30) NOT NULL DEFAULT 'pending',
    scheduled_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    delivered_at TIMESTAMPTZ,
    read_at TIMESTAMPTZ,
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT notifications_delivery_state
        CHECK (delivery_state IN ('pending', 'processing', 'delivered', 'failed', 'cancelled')),
    CONSTRAINT notifications_delivery_time
        CHECK (delivered_at IS NULL OR delivered_at >= scheduled_at),
    CONSTRAINT notifications_read_time
        CHECK (read_at IS NULL OR read_at >= created_at)
);

CREATE TABLE notification_deliveries
(
    delivery_id BIGSERIAL PRIMARY KEY,
    notification_id BIGINT NOT NULL REFERENCES notifications (notification_id),
    channel VARCHAR(30) NOT NULL,
    attempt_number INTEGER NOT NULL DEFAULT 1,
    provider_message_id VARCHAR(220),
    delivery_state VARCHAR(30) NOT NULL DEFAULT 'queued',
    attempted_at TIMESTAMPTZ,
    completed_at TIMESTAMPTZ,
    failure_reason TEXT,
    UNIQUE (notification_id, channel, attempt_number),
    CONSTRAINT notification_deliveries_channel
        CHECK (channel IN ('email', 'sms', 'webhook', 'in_app')),
    CONSTRAINT notification_deliveries_attempt
        CHECK (attempt_number > 0),
    CONSTRAINT notification_deliveries_state
        CHECK (delivery_state IN ('queued', 'sent', 'failed', 'suppressed')),
    CONSTRAINT notification_deliveries_completed_time
        CHECK (
            completed_at IS NULL
            OR attempted_at IS NULL
            OR completed_at >= attempted_at
        )
);

CREATE TABLE audit_events
(
    audit_event_id BIGSERIAL PRIMARY KEY,
    organization_id BIGINT REFERENCES organizations (organization_id),
    actor_user_id BIGINT REFERENCES account_users (user_id),
    event_category VARCHAR(80) NOT NULL,
    event_action VARCHAR(120) NOT NULL,
    entity_type VARCHAR(100) NOT NULL,
    entity_identifier VARCHAR(180),
    request_identifier VARCHAR(180),
    source_ip TEXT,
    event_payload JSON,
    occurred_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT audit_events_category
        CHECK (length(trim(event_category)) > 0),
    CONSTRAINT audit_events_action
        CHECK (length(trim(event_action)) > 0)
);

CREATE INDEX organizations_active_idx
    ON organizations (is_active, organization_id);

CREATE INDEX account_users_organization_enabled_idx
    ON account_users (organization_id, is_enabled, email_address);

CREATE INDEX projects_organization_state_idx
    ON projects (organization_id, lifecycle_state, priority);

CREATE INDEX project_members_user_idx
    ON project_members (user_id, project_id);

CREATE INDEX api_keys_active_idx
    ON api_keys (organization_id, revoked_at, expires_at);

CREATE INDEX feature_flags_enabled_idx
    ON feature_flags (organization_id, enabled, flag_key);

CREATE INDEX daily_metrics_lookup_idx
    ON daily_metrics (organization_id, metric_name, metric_date);

CREATE INDEX invoices_status_due_date_idx
    ON invoices (organization_id, invoice_status, due_date);

CREATE INDEX invoice_lines_project_idx
    ON invoice_lines (project_id, invoice_id);

CREATE INDEX notifications_recipient_state_idx
    ON notifications (recipient_user_id, delivery_state, scheduled_at);

CREATE INDEX notification_deliveries_state_idx
    ON notification_deliveries (delivery_state, attempted_at);

CREATE INDEX audit_events_organization_time_idx
    ON audit_events (organization_id, occurred_at DESC);

CREATE INDEX audit_events_actor_time_idx
    ON audit_events (actor_user_id, occurred_at DESC);

GRANT USAGE ON SCHEMA public TO app_admin;
GRANT USAGE ON SCHEMA public TO app_writer;
GRANT USAGE ON SCHEMA public TO app_reader;
GRANT USAGE ON SCHEMA public TO app_auditor;

GRANT SELECT, INSERT, UPDATE, DELETE
    ON organizations, account_users, projects, project_members, api_keys,
       feature_flags, daily_metrics, invoices, invoice_lines, notifications,
       notification_deliveries, audit_events
    TO app_admin;

GRANT USAGE, SELECT
    ON ALL SEQUENCES IN SCHEMA public
    TO app_admin;

GRANT SELECT, INSERT, UPDATE
    ON organizations, account_users, projects, project_members, api_keys,
       feature_flags, daily_metrics, invoices, invoice_lines, notifications,
       notification_deliveries
    TO app_writer;

GRANT SELECT, INSERT
    ON audit_events
    TO app_writer;

GRANT USAGE, SELECT
    ON ALL SEQUENCES IN SCHEMA public
    TO app_writer;

GRANT SELECT
    ON organizations, account_users, projects, project_members, feature_flags,
       daily_metrics, invoices, invoice_lines, notifications,
       notification_deliveries, audit_events
    TO app_reader;

GRANT SELECT
    ON organizations, account_users, projects, project_members, invoices,
       invoice_lines, audit_events
    TO app_auditor;

GRANT INSERT
    ON audit_events
    TO app_auditor;

GRANT USAGE, SELECT
    ON ALL SEQUENCES IN SCHEMA public
    TO app_auditor;

REVOKE INSERT, UPDATE, DELETE
    ON organizations, account_users, projects, project_members, api_keys,
       feature_flags, daily_metrics, invoices, invoice_lines, notifications,
       notification_deliveries, audit_events
    FROM app_reader;

REVOKE UPDATE, DELETE
    ON audit_events
    FROM app_auditor;

GRANT app_reader TO app_writer;
GRANT app_reader TO app_auditor;
GRANT app_writer TO app_admin;

GRANT USAGE, SELECT
    ON SEQUENCE organizations_organization_id_seq
    TO app_admin;

GRANT USAGE, SELECT
    ON SEQUENCE account_users_user_id_seq
    TO app_admin;

GRANT USAGE, SELECT
    ON SEQUENCE projects_project_id_seq
    TO app_admin;

GRANT USAGE, SELECT
    ON SEQUENCE invoices_invoice_id_seq
    TO app_admin;

GRANT USAGE, SELECT
    ON SEQUENCE audit_events_audit_event_id_seq
    TO app_auditor;