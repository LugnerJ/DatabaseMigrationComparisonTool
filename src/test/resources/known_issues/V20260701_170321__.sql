DROP SCHEMA IF EXISTS app_core CASCADE;
DROP ROLE IF EXISTS app_core_admin;
DROP ROLE IF EXISTS app_core_writer;
DROP ROLE IF EXISTS app_core_reader;

CREATE ROLE app_core_reader LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE app_core_writer LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE app_core_admin LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

CREATE SCHEMA app_core;

CREATE TABLE app_core.tenants (
    tenant_id BIGSERIAL PRIMARY KEY,
    tenant_code VARCHAR(32) NOT NULL UNIQUE,
    tenant_name VARCHAR(255) NOT NULL,
    legal_name VARCHAR(255) NOT NULL,
    billing_email VARCHAR(320) NOT NULL,
    status VARCHAR(20) NOT NULL DEFAULT 'active',
    default_currency CHAR(3) NOT NULL DEFAULT 'USD',
    timezone_name VARCHAR(64) NOT NULL DEFAULT 'UTC',
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT tenants_status_chk CHECK (status IN ('active', 'suspended', 'closed'))
);

CREATE TABLE app_core.billing_accounts (
    billing_account_id BIGSERIAL PRIMARY KEY,
    tenant_id BIGINT NOT NULL REFERENCES app_core.tenants(tenant_id) ON DELETE CASCADE,
    provider_name VARCHAR(80) NOT NULL,
    provider_customer_ref VARCHAR(120) NOT NULL,
    payment_terms_days INTEGER NOT NULL DEFAULT 30,
    tax_region VARCHAR(40) NOT NULL,
    tax_rate NUMERIC(7,4) NOT NULL DEFAULT 0.0000,
    billing_cycle_day INTEGER NOT NULL DEFAULT 1,
    is_primary BOOLEAN NOT NULL DEFAULT TRUE,
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT billing_accounts_cycle_day_chk CHECK (billing_cycle_day BETWEEN 1 AND 28),
    CONSTRAINT billing_accounts_tax_rate_chk CHECK (tax_rate >= 0.0000 AND tax_rate <= 1.0000),
    CONSTRAINT billing_accounts_terms_chk CHECK (payment_terms_days BETWEEN 1 AND 365),
    CONSTRAINT billing_accounts_unique_ref UNIQUE (tenant_id, provider_name, provider_customer_ref)
);

CREATE TABLE app_core.app_users (
    user_id BIGSERIAL PRIMARY KEY,
    tenant_id BIGINT NOT NULL REFERENCES app_core.tenants(tenant_id) ON DELETE CASCADE,
    username VARCHAR(80) NOT NULL,
    email VARCHAR(320) NOT NULL,
    full_name VARCHAR(200) NOT NULL,
    role_name VARCHAR(30) NOT NULL DEFAULT 'member',
    password_hash VARCHAR(256) NOT NULL,
    is_active BOOLEAN NOT NULL DEFAULT TRUE,
    last_login_at TIMESTAMPTZ,
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT app_users_role_chk CHECK (role_name IN ('owner', 'manager', 'member', 'auditor')),
    CONSTRAINT app_users_username_unique UNIQUE (tenant_id, username),
    CONSTRAINT app_users_email_unique UNIQUE (tenant_id, email)
);

CREATE TABLE app_core.teams (
    team_id BIGSERIAL PRIMARY KEY,
    tenant_id BIGINT NOT NULL REFERENCES app_core.tenants(tenant_id) ON DELETE CASCADE,
    team_code VARCHAR(40) NOT NULL,
    team_name VARCHAR(120) NOT NULL,
    team_description TEXT NOT NULL DEFAULT '',
    is_default BOOLEAN NOT NULL DEFAULT FALSE,
    created_by BIGINT REFERENCES app_core.app_users(user_id) ON DELETE RESTRICT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT teams_unique_code UNIQUE (tenant_id, team_code),
    CONSTRAINT teams_unique_name UNIQUE (tenant_id, team_name)
);

CREATE TABLE app_core.team_memberships (
    team_membership_id BIGSERIAL PRIMARY KEY,
    team_id BIGINT NOT NULL REFERENCES app_core.teams(team_id) ON DELETE CASCADE,
    user_id BIGINT NOT NULL REFERENCES app_core.app_users(user_id) ON DELETE CASCADE,
    membership_role VARCHAR(24) NOT NULL DEFAULT 'member',
    joined_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    left_at TIMESTAMPTZ,
    CONSTRAINT team_memberships_role_chk CHECK (membership_role IN ('lead', 'member', 'observer')),
    CONSTRAINT team_memberships_unique UNIQUE (team_id, user_id)
);

CREATE TABLE app_core.projects (
    project_id BIGSERIAL PRIMARY KEY,
    tenant_id BIGINT NOT NULL REFERENCES app_core.tenants(tenant_id) ON DELETE CASCADE,
    billing_account_id BIGINT REFERENCES app_core.billing_accounts(billing_account_id) ON DELETE RESTRICT,
    project_code VARCHAR(40) NOT NULL,
    project_name VARCHAR(180) NOT NULL,
    project_description TEXT NOT NULL DEFAULT '',
    lifecycle_status VARCHAR(30) NOT NULL DEFAULT 'planning',
    budget_amount NUMERIC(14,2) NOT NULL DEFAULT 0.00,
    starts_on DATE NOT NULL,
    ends_on DATE,
    created_by BIGINT REFERENCES app_core.app_users(user_id) ON DELETE RESTRICT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT projects_status_chk CHECK (lifecycle_status IN ('planning', 'active', 'on_hold', 'completed', 'cancelled')),
    CONSTRAINT projects_budget_chk CHECK (budget_amount >= 0.00),
    CONSTRAINT projects_date_chk CHECK (ends_on IS NULL OR ends_on >= starts_on),
    CONSTRAINT projects_unique_code UNIQUE (tenant_id, project_code)
);

CREATE TABLE app_core.project_memberships (
    project_membership_id BIGSERIAL PRIMARY KEY,
    project_id BIGINT NOT NULL REFERENCES app_core.projects(project_id) ON DELETE CASCADE,
    user_id BIGINT NOT NULL REFERENCES app_core.app_users(user_id) ON DELETE CASCADE,
    access_level VARCHAR(24) NOT NULL DEFAULT 'contributor',
    allocation_pct NUMERIC(5,2) NOT NULL DEFAULT 100.00,
    assigned_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT project_memberships_level_chk CHECK (access_level IN ('owner', 'maintainer', 'contributor', 'viewer')),
    CONSTRAINT project_memberships_alloc_chk CHECK (allocation_pct >= 0.00 AND allocation_pct <= 100.00),
    CONSTRAINT project_memberships_unique UNIQUE (project_id, user_id)
);

CREATE TABLE app_core.work_items (
    work_item_id BIGSERIAL PRIMARY KEY,
    project_id BIGINT NOT NULL REFERENCES app_core.projects(project_id) ON DELETE CASCADE,
    parent_work_item_id BIGINT REFERENCES app_core.work_items(work_item_id) ON DELETE CASCADE,
    title VARCHAR(240) NOT NULL,
    details TEXT NOT NULL DEFAULT '',
    item_type VARCHAR(20) NOT NULL DEFAULT 'task',
    priority VARCHAR(16) NOT NULL DEFAULT 'medium',
    workflow_state VARCHAR(24) NOT NULL DEFAULT 'todo',
    story_points INTEGER NOT NULL DEFAULT 0,
    assignee_user_id BIGINT REFERENCES app_core.app_users(user_id) ON DELETE RESTRICT,
    reporter_user_id BIGINT REFERENCES app_core.app_users(user_id) ON DELETE RESTRICT,
    due_at TIMESTAMPTZ,
    started_at TIMESTAMPTZ,
    completed_at TIMESTAMPTZ,
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT work_items_type_chk CHECK (item_type IN ('epic', 'story', 'task', 'bug', 'chore')),
    CONSTRAINT work_items_priority_chk CHECK (priority IN ('low', 'medium', 'high', 'critical')),
    CONSTRAINT work_items_state_chk CHECK (workflow_state IN ('todo', 'in_progress', 'blocked', 'review', 'done')),
    CONSTRAINT work_items_points_chk CHECK (story_points >= 0 AND story_points <= 100),
    CONSTRAINT work_items_completion_chk CHECK (completed_at IS NULL OR started_at IS NULL OR completed_at >= started_at)
);

CREATE TABLE app_core.work_item_history (
    history_id BIGSERIAL PRIMARY KEY,
    work_item_id BIGINT NOT NULL REFERENCES app_core.work_items(work_item_id) ON DELETE CASCADE,
    changed_by_user_id BIGINT REFERENCES app_core.app_users(user_id) ON DELETE RESTRICT,
    change_type VARCHAR(30) NOT NULL,
    old_value TEXT,
    new_value TEXT,
    changed_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT work_item_history_change_type_chk CHECK (change_type IN ('create', 'status_change', 'reassign', 'estimate_change', 'comment', 'close', 'reopen'))
);

CREATE TABLE app_core.time_entries (
    time_entry_id BIGSERIAL PRIMARY KEY,
    work_item_id BIGINT NOT NULL REFERENCES app_core.work_items(work_item_id) ON DELETE CASCADE,
    user_id BIGINT NOT NULL REFERENCES app_core.app_users(user_id) ON DELETE CASCADE,
    spent_minutes INTEGER NOT NULL,
    activity_date DATE NOT NULL,
    notes TEXT NOT NULL DEFAULT '',
    billable BOOLEAN NOT NULL DEFAULT TRUE,
    approved_by_user_id BIGINT REFERENCES app_core.app_users(user_id) ON DELETE RESTRICT,
    approved_at TIMESTAMPTZ,
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT time_entries_spent_minutes_chk CHECK (spent_minutes > 0 AND spent_minutes <= 1440)
);

CREATE TABLE app_core.invoices (
    invoice_id BIGSERIAL PRIMARY KEY,
    tenant_id BIGINT NOT NULL REFERENCES app_core.tenants(tenant_id) ON DELETE CASCADE,
    billing_account_id BIGINT NOT NULL REFERENCES app_core.billing_accounts(billing_account_id) ON DELETE RESTRICT,
    project_id BIGINT REFERENCES app_core.projects(project_id) ON DELETE RESTRICT,
    invoice_number VARCHAR(60) NOT NULL,
    invoice_status VARCHAR(20) NOT NULL DEFAULT 'draft',
    issued_on DATE NOT NULL,
    due_on DATE NOT NULL,
    subtotal_amount NUMERIC(14,2) NOT NULL DEFAULT 0.00,
    tax_amount NUMERIC(14,2) NOT NULL DEFAULT 0.00,
    total_amount NUMERIC(14,2) NOT NULL DEFAULT 0.00,
    currency CHAR(3) NOT NULL DEFAULT 'USD',
    notes TEXT NOT NULL DEFAULT '',
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT invoices_status_chk CHECK (invoice_status IN ('draft', 'issued', 'partially_paid', 'paid', 'void')),
    CONSTRAINT invoices_total_chk CHECK (total_amount >= 0.00 AND subtotal_amount >= 0.00 AND tax_amount >= 0.00),
    CONSTRAINT invoices_due_chk CHECK (due_on >= issued_on),
    CONSTRAINT invoices_unique_number UNIQUE (tenant_id, invoice_number)
);

CREATE TABLE app_core.invoice_lines (
    invoice_line_id BIGSERIAL PRIMARY KEY,
    invoice_id BIGINT NOT NULL REFERENCES app_core.invoices(invoice_id) ON DELETE CASCADE,
    work_item_id BIGINT REFERENCES app_core.work_items(work_item_id) ON DELETE RESTRICT,
    line_description TEXT NOT NULL,
    quantity NUMERIC(12,2) NOT NULL DEFAULT 1.00,
    unit_price NUMERIC(12,2) NOT NULL DEFAULT 0.00,
    line_subtotal NUMERIC(14,2) NOT NULL DEFAULT 0.00,
    tax_rate NUMERIC(7,4) NOT NULL DEFAULT 0.0000,
    line_total NUMERIC(14,2) NOT NULL DEFAULT 0.00,
    sort_order INTEGER NOT NULL DEFAULT 1,
    CONSTRAINT invoice_lines_qty_chk CHECK (quantity > 0.00),
    CONSTRAINT invoice_lines_price_chk CHECK (unit_price >= 0.00),
    CONSTRAINT invoice_lines_tax_rate_chk CHECK (tax_rate >= 0.0000 AND tax_rate <= 1.0000),
    CONSTRAINT invoice_lines_total_chk CHECK (line_total >= 0.00)
);

CREATE TABLE app_core.payments (
    payment_id BIGSERIAL PRIMARY KEY,
    invoice_id BIGINT NOT NULL REFERENCES app_core.invoices(invoice_id) ON DELETE CASCADE,
    payment_reference VARCHAR(120) NOT NULL,
    payment_provider VARCHAR(60) NOT NULL,
    amount_paid NUMERIC(14,2) NOT NULL,
    paid_at TIMESTAMPTZ NOT NULL,
    settlement_status VARCHAR(20) NOT NULL DEFAULT 'pending',
    raw_payload TEXT NOT NULL DEFAULT '',
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT payments_amount_chk CHECK (amount_paid > 0.00),
    CONSTRAINT payments_status_chk CHECK (settlement_status IN ('pending', 'settled', 'failed', 'refunded')),
    CONSTRAINT payments_unique_reference UNIQUE (payment_provider, payment_reference)
);

CREATE TABLE app_core.api_clients (
    api_client_id BIGSERIAL PRIMARY KEY,
    tenant_id BIGINT NOT NULL REFERENCES app_core.tenants(tenant_id) ON DELETE CASCADE,
    client_name VARCHAR(160) NOT NULL,
    client_identifier VARCHAR(120) NOT NULL,
    owner_user_id BIGINT REFERENCES app_core.app_users(user_id) ON DELETE RESTRICT,
    status VARCHAR(20) NOT NULL DEFAULT 'active',
    rate_limit_per_minute INTEGER NOT NULL DEFAULT 120,
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT api_clients_status_chk CHECK (status IN ('active', 'disabled', 'revoked')),
    CONSTRAINT api_clients_rate_limit_chk CHECK (rate_limit_per_minute BETWEEN 1 AND 60000),
    CONSTRAINT api_clients_unique_identifier UNIQUE (tenant_id, client_identifier)
);

CREATE TABLE app_core.api_tokens (
    api_token_id BIGSERIAL PRIMARY KEY,
    api_client_id BIGINT NOT NULL REFERENCES app_core.api_clients(api_client_id) ON DELETE CASCADE,
    issued_to_user_id BIGINT REFERENCES app_core.app_users(user_id) ON DELETE RESTRICT,
    token_hash VARCHAR(256) NOT NULL,
    scope_text TEXT NOT NULL,
    expires_at TIMESTAMPTZ,
    revoked_at TIMESTAMPTZ,
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT api_tokens_hash_unique UNIQUE (token_hash)
);

CREATE INDEX idx_app_users_tenant_active ON app_core.app_users (tenant_id, is_active);
CREATE INDEX idx_teams_tenant_default ON app_core.teams (tenant_id, is_default);
CREATE INDEX idx_projects_tenant_status ON app_core.projects (tenant_id, lifecycle_status);
CREATE INDEX idx_work_items_project_state_priority ON app_core.work_items (project_id, workflow_state, priority);
CREATE INDEX idx_work_items_assignee_state ON app_core.work_items (assignee_user_id, workflow_state);
CREATE INDEX idx_time_entries_user_date ON app_core.time_entries (user_id, activity_date);
CREATE INDEX idx_invoices_tenant_status_due ON app_core.invoices (tenant_id, invoice_status, due_on);
CREATE INDEX idx_payments_invoice_paid_at ON app_core.payments (invoice_id, paid_at);
CREATE INDEX idx_api_clients_tenant_status ON app_core.api_clients (tenant_id, status);

INSERT INTO app_core.tenants (
    tenant_code,
    tenant_name,
    legal_name,
    billing_email,
    status,
    default_currency,
    timezone_name
) VALUES
('ACME', 'Acme Delivery Platform', 'Acme Delivery Platform Incorporated', 'billing@acme.example', 'active', 'USD', 'America/New_York'),
('NOVA', 'Nova Data Labs', 'Nova Data Labs LLC', 'finance@nova.example', 'active', 'EUR', 'Europe/Berlin'),
('ORBI', 'Orbit Retail Group', 'Orbit Retail Group PLC', 'ap@orbit.example', 'suspended', 'GBP', 'Europe/London');

INSERT INTO app_core.billing_accounts (
    tenant_id,
    provider_name,
    provider_customer_ref,
    payment_terms_days,
    tax_region,
    tax_rate,
    billing_cycle_day,
    is_primary
)
SELECT
    t.tenant_id,
    'stripe',
    'cust_' || lower(substr(md5(t.tenant_code || ':' || t.tenant_name || ':' || t.billing_email), 1, 24)),
    CASE WHEN t.tenant_code = 'ACME' THEN 15 WHEN t.tenant_code = 'NOVA' THEN 30 ELSE 45 END,
    CASE WHEN t.default_currency = 'USD' THEN 'US-CA' WHEN t.default_currency = 'EUR' THEN 'DE-BE' ELSE 'GB-LND' END,
    CASE WHEN t.tenant_code = 'ACME' THEN 0.0825 WHEN t.tenant_code = 'NOVA' THEN 0.1900 ELSE 0.2000 END,
    CASE WHEN length(t.tenant_name) % 2 = 0 THEN 1 ELSE 15 END,
    TRUE
FROM app_core.tenants t;

INSERT INTO app_core.app_users (
    tenant_id,
    username,
    email,
    full_name,
    role_name,
    password_hash,
    is_active
)
SELECT
    t.tenant_id,
    lower(replace(t.tenant_code, ' ', '')) || '_owner',
    lower(replace(t.tenant_code, ' ', '')) || '.owner@' || split_part(t.billing_email, '@', 2),
    initcap(lower(t.tenant_code)) || ' Platform Owner',
    'owner',
    md5(t.tenant_code || ':' || t.billing_email || ':owner:' || t.created_at::text),
    (t.status = 'active')
FROM app_core.tenants t;

INSERT INTO app_core.teams (
    tenant_id,
    team_code,
    team_name,
    team_description,
    is_default,
    created_by
)
SELECT
    t.tenant_id,
    'CORE-' || t.tenant_code,
    initcap(lower(t.tenant_code)) || ' Core Team',
    'Auto-provisioned default team for tenant ' || t.tenant_name || ' with timezone ' || t.timezone_name || ' and billing contact ' || t.billing_email,
    TRUE,
    u.user_id
FROM app_core.tenants t
JOIN app_core.app_users u
    ON u.tenant_id = t.tenant_id
   AND u.role_name = 'owner';

INSERT INTO app_core.team_memberships (
    team_id,
    user_id,
    membership_role
)
SELECT
    tm.team_id,
    u.user_id,
    'lead'
FROM app_core.teams tm
JOIN app_core.app_users u
    ON u.tenant_id = tm.tenant_id
   AND u.role_name = 'owner';

INSERT INTO app_core.projects (
    tenant_id,
    billing_account_id,
    project_code,
    project_name,
    project_description,
    lifecycle_status,
    budget_amount,
    starts_on,
    ends_on,
    created_by
)
SELECT
    t.tenant_id,
    b.billing_account_id,
    'PRJ-' || t.tenant_code || '-001',
    initcap(lower(t.tenant_code)) || ' Foundational Rollout',
    'Initial tenant rollout project using currency ' || t.default_currency || ', timezone ' || t.timezone_name || ', and legal entity ' || t.legal_name,
    CASE WHEN t.status = 'active' THEN 'active' ELSE 'on_hold' END,
    CASE WHEN t.default_currency = 'USD' THEN 150000.00 WHEN t.default_currency = 'EUR' THEN 120000.00 ELSE 98000.00 END,
    CURRENT_DATE - ((length(t.tenant_name) * 3) % 40),
    CURRENT_DATE + 180,
    u.user_id
FROM app_core.tenants t
JOIN app_core.billing_accounts b
    ON b.tenant_id = t.tenant_id
   AND b.is_primary = TRUE
JOIN app_core.app_users u
    ON u.tenant_id = t.tenant_id
   AND u.role_name = 'owner';

INSERT INTO app_core.project_memberships (
    project_id,
    user_id,
    access_level,
    allocation_pct
)
SELECT
    p.project_id,
    u.user_id,
    'owner',
    100.00
FROM app_core.projects p
JOIN app_core.app_users u
    ON u.tenant_id = p.tenant_id
   AND u.role_name = 'owner';

INSERT INTO app_core.work_items (
    project_id,
    parent_work_item_id,
    title,
    details,
    item_type,
    priority,
    workflow_state,
    story_points,
    assignee_user_id,
    reporter_user_id,
    due_at,
    started_at,
    completed_at
)
SELECT
    p.project_id,
    NULL,
    'Tenant onboarding workflow for ' || p.project_code,
    'Coordinate kickoff, provisioning, policy bootstrap, access setup, and baseline reporting for project ' || p.project_name || ' with budget ' || p.budget_amount::text,
    'story',
    CASE WHEN p.lifecycle_status = 'active' THEN 'high' ELSE 'medium' END,
    CASE WHEN p.lifecycle_status = 'active' THEN 'in_progress' ELSE 'todo' END,
    8,
    pm.user_id,
    pm.user_id,
    CURRENT_TIMESTAMP + INTERVAL '21 days',
    CURRENT_TIMESTAMP - INTERVAL '2 days',
    NULL
FROM app_core.projects p
JOIN app_core.project_memberships pm
    ON pm.project_id = p.project_id
   AND pm.access_level = 'owner';

REVOKE ALL ON SCHEMA app_core FROM PUBLIC;
GRANT USAGE ON SCHEMA app_core TO app_core_reader;
GRANT USAGE ON SCHEMA app_core TO app_core_writer;
GRANT ALL PRIVILEGES ON SCHEMA app_core TO app_core_admin;

GRANT SELECT ON ALL TABLES IN SCHEMA app_core TO app_core_reader;
GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA app_core TO app_core_writer;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA app_core TO app_core_writer;
GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA app_core TO app_core_admin;
GRANT ALL PRIVILEGES ON ALL SEQUENCES IN SCHEMA app_core TO app_core_admin;

GRANT app_core_reader TO app_core_writer;
GRANT app_core_writer TO app_core_admin;