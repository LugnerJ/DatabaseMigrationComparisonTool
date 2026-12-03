DROP SCHEMA IF EXISTS reporting CASCADE;
DROP SCHEMA IF EXISTS platform CASCADE;
DROP SCHEMA IF EXISTS app_audit CASCADE;
DROP SCHEMA IF EXISTS app_core CASCADE;

DROP ROLE IF EXISTS app_api_user;
DROP ROLE IF EXISTS app_report_user;
DROP ROLE IF EXISTS app_admin;
DROP ROLE IF EXISTS app_writer;
DROP ROLE IF EXISTS app_readonly;

CREATE ROLE app_admin NOLOGIN;
CREATE ROLE app_writer NOLOGIN;
CREATE ROLE app_readonly NOLOGIN;
CREATE ROLE app_api_user LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE app_report_user LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

GRANT app_writer TO app_api_user;
GRANT app_readonly TO app_report_user;
GRANT app_readonly TO app_writer;
GRANT app_writer TO app_admin;

CREATE SCHEMA app_core;
CREATE SCHEMA app_audit;
CREATE SCHEMA reporting;

REVOKE ALL ON SCHEMA app_core FROM PUBLIC;
REVOKE ALL ON SCHEMA app_audit FROM PUBLIC;
REVOKE ALL ON SCHEMA reporting FROM PUBLIC;

GRANT USAGE ON SCHEMA app_core TO app_readonly, app_writer, app_admin;
GRANT USAGE ON SCHEMA app_audit TO app_readonly, app_writer, app_admin;
GRANT USAGE ON SCHEMA reporting TO app_readonly, app_writer, app_admin, app_report_user;

CREATE TABLE app_core.organization (
    organization_id BIGSERIAL PRIMARY KEY,
    external_key TEXT NOT NULL UNIQUE,
    name TEXT NOT NULL,
    slug TEXT NOT NULL UNIQUE,
    status TEXT NOT NULL DEFAULT 'active',
    billing_email TEXT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT now(),
    updated_at TIMESTAMPTZ NOT NULL DEFAULT now()
);

CREATE TABLE app_core.region (
    region_id BIGSERIAL PRIMARY KEY,
    region_code TEXT NOT NULL UNIQUE,
    region_name TEXT NOT NULL,
    is_enabled BOOLEAN NOT NULL DEFAULT TRUE,
    created_at TIMESTAMPTZ NOT NULL DEFAULT now()
);

CREATE TABLE app_core.account_user (
    user_id BIGSERIAL PRIMARY KEY,
    organization_id BIGINT NOT NULL REFERENCES app_core.organization(organization_id) ON DELETE CASCADE,
    email TEXT NOT NULL,
    full_name TEXT NOT NULL,
    password_hash TEXT NOT NULL,
    user_status TEXT NOT NULL DEFAULT 'pending',
    last_login_at TIMESTAMPTZ,
    is_service_account BOOLEAN NOT NULL DEFAULT FALSE,
    created_at TIMESTAMPTZ NOT NULL DEFAULT now(),
    updated_at TIMESTAMPTZ NOT NULL DEFAULT now(),
    UNIQUE (organization_id, email)
);

CREATE TABLE app_core.organization_member (
    organization_member_id BIGSERIAL PRIMARY KEY,
    organization_id BIGINT NOT NULL REFERENCES app_core.organization(organization_id) ON DELETE CASCADE,
    user_id BIGINT NOT NULL REFERENCES app_core.account_user(user_id) ON DELETE CASCADE,
    role_name TEXT NOT NULL,
    invited_by_user_id BIGINT REFERENCES app_core.account_user(user_id) ON DELETE RESTRICT,
    accepted_at TIMESTAMPTZ,
    created_at TIMESTAMPTZ NOT NULL DEFAULT now(),
    UNIQUE (organization_id, user_id, role_name)
);

CREATE TABLE app_core.project (
    project_id BIGSERIAL PRIMARY KEY,
    organization_id BIGINT NOT NULL REFERENCES app_core.organization(organization_id) ON DELETE CASCADE,
    project_key TEXT NOT NULL,
    project_name TEXT NOT NULL,
    description TEXT,
    lifecycle_state TEXT NOT NULL DEFAULT 'planning',
    region_id BIGINT REFERENCES app_core.region(region_id) ON DELETE RESTRICT,
    archived_at TIMESTAMPTZ,
    created_by_user_id BIGINT REFERENCES app_core.account_user(user_id) ON DELETE RESTRICT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT now(),
    updated_at TIMESTAMPTZ NOT NULL DEFAULT now(),
    UNIQUE (organization_id, project_key)
);

CREATE TABLE app_core.project_environment (
    project_environment_id BIGSERIAL PRIMARY KEY,
    project_id BIGINT NOT NULL REFERENCES app_core.project(project_id) ON DELETE CASCADE,
    env_name TEXT NOT NULL,
    env_tier TEXT NOT NULL,
    config_snapshot TEXT NOT NULL,
    is_protected BOOLEAN NOT NULL DEFAULT FALSE,
    created_at TIMESTAMPTZ NOT NULL DEFAULT now(),
    updated_at TIMESTAMPTZ NOT NULL DEFAULT now(),
    UNIQUE (project_id, env_name)
);

CREATE TABLE app_core.service (
    service_id BIGSERIAL PRIMARY KEY,
    project_id BIGINT NOT NULL REFERENCES app_core.project(project_id) ON DELETE CASCADE,
    service_key TEXT NOT NULL,
    service_name TEXT NOT NULL,
    runtime_name TEXT NOT NULL,
    runtime_version TEXT NOT NULL,
    source_repository_url TEXT NOT NULL,
    container_image_prefix TEXT,
    owner_user_id BIGINT REFERENCES app_core.account_user(user_id) ON DELETE RESTRICT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT now(),
    updated_at TIMESTAMPTZ NOT NULL DEFAULT now(),
    UNIQUE (project_id, service_key)
);

CREATE TABLE app_core.service_dependency (
    service_dependency_id BIGSERIAL PRIMARY KEY,
    service_id BIGINT NOT NULL REFERENCES app_core.service(service_id) ON DELETE CASCADE,
    depends_on_service_id BIGINT NOT NULL REFERENCES app_core.service(service_id) ON DELETE CASCADE,
    dependency_kind TEXT NOT NULL DEFAULT 'runtime',
    created_at TIMESTAMPTZ NOT NULL DEFAULT now(),
    UNIQUE (service_id, depends_on_service_id)
);

CREATE TABLE app_core.app_release (
    release_id BIGSERIAL PRIMARY KEY,
    service_id BIGINT NOT NULL REFERENCES app_core.service(service_id) ON DELETE CASCADE,
    release_version TEXT NOT NULL,
    commit_sha TEXT NOT NULL,
    changelog TEXT,
    release_status TEXT NOT NULL DEFAULT 'created',
    created_by_user_id BIGINT REFERENCES app_core.account_user(user_id) ON DELETE RESTRICT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT now(),
    UNIQUE (service_id, release_version)
);

CREATE TABLE app_core.deployment (
    deployment_id BIGSERIAL PRIMARY KEY,
    release_id BIGINT NOT NULL REFERENCES app_core.app_release(release_id) ON DELETE CASCADE,
    project_environment_id BIGINT NOT NULL REFERENCES app_core.project_environment(project_environment_id) ON DELETE CASCADE,
    deployed_by_user_id BIGINT REFERENCES app_core.account_user(user_id) ON DELETE RESTRICT,
    deployment_status TEXT NOT NULL DEFAULT 'queued',
    deployment_message TEXT,
    started_at TIMESTAMPTZ,
    finished_at TIMESTAMPTZ,
    created_at TIMESTAMPTZ NOT NULL DEFAULT now(),
    UNIQUE (release_id, project_environment_id, created_at)
);

CREATE TABLE app_core.api_token (
    api_token_id BIGSERIAL PRIMARY KEY,
    organization_id BIGINT NOT NULL REFERENCES app_core.organization(organization_id) ON DELETE CASCADE,
    token_name TEXT NOT NULL,
    token_hash TEXT NOT NULL UNIQUE,
    token_prefix TEXT NOT NULL,
    issued_to_user_id BIGINT REFERENCES app_core.account_user(user_id) ON DELETE RESTRICT,
    expires_at TIMESTAMPTZ,
    revoked_at TIMESTAMPTZ,
    created_at TIMESTAMPTZ NOT NULL DEFAULT now()
);

CREATE TABLE app_core.billing_plan (
    billing_plan_id BIGSERIAL PRIMARY KEY,
    plan_code TEXT NOT NULL UNIQUE,
    plan_name TEXT NOT NULL,
    monthly_price_cents INTEGER NOT NULL,
    annual_price_cents INTEGER NOT NULL,
    max_projects INTEGER NOT NULL,
    max_users INTEGER NOT NULL,
    is_active BOOLEAN NOT NULL DEFAULT TRUE,
    created_at TIMESTAMPTZ NOT NULL DEFAULT now()
);

CREATE TABLE app_core.subscription (
    subscription_id BIGSERIAL PRIMARY KEY,
    organization_id BIGINT NOT NULL REFERENCES app_core.organization(organization_id) ON DELETE CASCADE,
    billing_plan_id BIGINT NOT NULL REFERENCES app_core.billing_plan(billing_plan_id) ON DELETE RESTRICT,
    status TEXT NOT NULL DEFAULT 'trialing',
    starts_at TIMESTAMPTZ NOT NULL,
    ends_at TIMESTAMPTZ,
    canceled_at TIMESTAMPTZ,
    created_at TIMESTAMPTZ NOT NULL DEFAULT now(),
    UNIQUE (organization_id, billing_plan_id, starts_at)
);

CREATE TABLE app_core.invoice (
    invoice_id BIGSERIAL PRIMARY KEY,
    organization_id BIGINT NOT NULL REFERENCES app_core.organization(organization_id) ON DELETE CASCADE,
    subscription_id BIGINT NOT NULL REFERENCES app_core.subscription(subscription_id) ON DELETE CASCADE,
    invoice_number TEXT NOT NULL UNIQUE,
    invoice_status TEXT NOT NULL DEFAULT 'draft',
    subtotal_cents INTEGER NOT NULL,
    tax_cents INTEGER NOT NULL DEFAULT 0,
    total_cents INTEGER NOT NULL,
    issued_at TIMESTAMPTZ NOT NULL,
    due_at TIMESTAMPTZ NOT NULL,
    paid_at TIMESTAMPTZ,
    created_at TIMESTAMPTZ NOT NULL DEFAULT now()
);

CREATE TABLE app_core.invoice_line (
    invoice_line_id BIGSERIAL PRIMARY KEY,
    invoice_id BIGINT NOT NULL REFERENCES app_core.invoice(invoice_id) ON DELETE CASCADE,
    line_code TEXT NOT NULL,
    description TEXT NOT NULL,
    quantity INTEGER NOT NULL DEFAULT 1,
    unit_price_cents INTEGER NOT NULL,
    line_total_cents INTEGER NOT NULL,
    metadata_json TEXT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT now(),
    UNIQUE (invoice_id, line_code)
);

CREATE TABLE app_core.feature_flag (
    feature_flag_id BIGSERIAL PRIMARY KEY,
    organization_id BIGINT NOT NULL REFERENCES app_core.organization(organization_id) ON DELETE CASCADE,
    flag_key TEXT NOT NULL,
    flag_description TEXT,
    is_enabled BOOLEAN NOT NULL DEFAULT FALSE,
    rollout_percentage INTEGER NOT NULL DEFAULT 0,
    target_expression TEXT NOT NULL DEFAULT 'country == ''US'' AND plan IN (''starter'',''growth'',''enterprise'')',
    created_by_user_id BIGINT REFERENCES app_core.account_user(user_id) ON DELETE RESTRICT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT now(),
    updated_at TIMESTAMPTZ NOT NULL DEFAULT now(),
    UNIQUE (organization_id, flag_key)
);

CREATE TABLE app_audit.event_log (
    event_log_id BIGSERIAL PRIMARY KEY,
    organization_id BIGINT REFERENCES app_core.organization(organization_id) ON DELETE CASCADE,
    actor_user_id BIGINT REFERENCES app_core.account_user(user_id) ON DELETE RESTRICT,
    event_type TEXT NOT NULL,
    event_source TEXT NOT NULL,
    event_payload TEXT NOT NULL,
    correlation_id TEXT NOT NULL,
    occurred_at TIMESTAMPTZ NOT NULL DEFAULT now()
);

CREATE TABLE app_audit.security_log (
    security_log_id BIGSERIAL PRIMARY KEY,
    organization_id BIGINT REFERENCES app_core.organization(organization_id) ON DELETE CASCADE,
    user_id BIGINT REFERENCES app_core.account_user(user_id) ON DELETE RESTRICT,
    severity TEXT NOT NULL,
    action_type TEXT NOT NULL,
    source_ip_text TEXT NOT NULL,
    user_agent_text TEXT NOT NULL,
    outcome TEXT NOT NULL,
    details_text TEXT NOT NULL,
    occurred_at TIMESTAMPTZ NOT NULL DEFAULT now()
);

CREATE TABLE reporting.daily_task_metrics (
    metric_date DATE NOT NULL,
    organization_slug TEXT NOT NULL,
    project_key TEXT NOT NULL,
    total_services INTEGER NOT NULL,
    total_releases INTEGER NOT NULL,
    total_deployments INTEGER NOT NULL,
    succeeded_deployments INTEGER NOT NULL,
    failed_deployments INTEGER NOT NULL,
    created_at TIMESTAMPTZ NOT NULL DEFAULT now(),
    PRIMARY KEY (metric_date, organization_slug, project_key)
);

CREATE VIEW reporting.v_project_task_status AS
SELECT
    o.organization_id,
    o.slug AS organization_slug,
    p.project_id,
    p.project_key,
    p.project_name,
    COUNT(DISTINCT s.service_id) AS service_count,
    COUNT(DISTINCT ar.release_id) AS release_count,
    COUNT(d.deployment_id) AS deployment_count,
    COUNT(d.deployment_id) FILTER (WHERE d.deployment_status IN ('succeeded', 'success', 'completed')) AS deployment_success_count,
    COUNT(d.deployment_id) FILTER (WHERE d.deployment_status IN ('failed', 'error', 'rolled_back')) AS deployment_failure_count,
    MIN(d.created_at) AS first_deployment_at,
    MAX(d.created_at) AS last_deployment_at
FROM app_core.organization o
JOIN app_core.project p ON p.organization_id = o.organization_id
LEFT JOIN app_core.service s ON s.project_id = p.project_id
LEFT JOIN app_core.app_release ar ON ar.service_id = s.service_id
LEFT JOIN app_core.deployment d ON d.release_id = ar.release_id
GROUP BY
    o.organization_id,
    o.slug,
    p.project_id,
    p.project_key,
    p.project_name;

CREATE INDEX idx_account_user_org ON app_core.account_user(organization_id);
CREATE INDEX idx_project_org ON app_core.project(organization_id);
CREATE INDEX idx_service_project ON app_core.service(project_id);
CREATE INDEX idx_release_service ON app_core.app_release(service_id);
CREATE INDEX idx_deployment_release ON app_core.deployment(release_id);
CREATE INDEX idx_deployment_environment ON app_core.deployment(project_environment_id);
CREATE INDEX idx_subscription_org ON app_core.subscription(organization_id);
CREATE INDEX idx_invoice_org ON app_core.invoice(organization_id);
CREATE INDEX idx_event_log_org_time ON app_audit.event_log(organization_id, occurred_at);
CREATE INDEX idx_security_log_org_time ON app_audit.security_log(organization_id, occurred_at);
CREATE INDEX idx_daily_task_metrics_date ON reporting.daily_task_metrics(metric_date);

INSERT INTO app_core.billing_plan (
    plan_code,
    plan_name,
    monthly_price_cents,
    annual_price_cents,
    max_projects,
    max_users,
    is_active
) VALUES
('starter', 'Starter', 1999, 19990, 5, 10, TRUE),
('growth', 'Growth', 7999, 79990, 50, 100, TRUE),
('enterprise', 'Enterprise', 24999, 249990, 500, 5000, TRUE);

INSERT INTO app_core.region (
    region_code,
    region_name,
    is_enabled
) VALUES
('us-east-1', 'US East 1', TRUE),
('eu-central-1', 'EU Central 1', TRUE),
('ap-southeast-1', 'AP Southeast 1', TRUE);

INSERT INTO app_core.organization (
    external_key,
    name,
    slug,
    status,
    billing_email,
    created_at,
    updated_at
)
SELECT
    md5('Acme Corporation' || ':' || to_char(clock_timestamp(), 'YYYYMMDDHH24MISSUS')),
    'Acme Corporation',
    regexp_replace(lower(trim('Acme Corporation')), '[^a-z0-9]+', '-', 'g'),
    'active',
    'billing@acme.example',
    now() - interval '4 days',
    now() - interval '1 day';

INSERT INTO app_core.account_user (
    organization_id,
    email,
    full_name,
    password_hash,
    user_status,
    last_login_at,
    is_service_account,
    created_at,
    updated_at
)
SELECT
    o.organization_id,
    'owner@acme.example',
    'Acme Owner',
    md5('owner@acme.example' || ':' || o.external_key || ':' || 'v1'),
    'active',
    now() - interval '2 hours',
    FALSE,
    now() - interval '3 days',
    now() - interval '2 hours'
FROM app_core.organization o
WHERE o.slug = regexp_replace(lower(trim('Acme Corporation')), '[^a-z0-9]+', '-', 'g');

INSERT INTO app_core.project (
    organization_id,
    project_key,
    project_name,
    description,
    lifecycle_state,
    region_id,
    created_by_user_id,
    created_at,
    updated_at
)
SELECT
    o.organization_id,
    'platform-core',
    'Platform Core',
    'Core platform services for multi-tenant orchestration, deployment automation, centralized observability, and high-availability operations under strict governance boundaries.',
    'active',
    r.region_id,
    u.user_id,
    now() - interval '2 days',
    now() - interval '1 day'
FROM app_core.organization o
JOIN app_core.region r ON r.region_code = 'us-east-1'
JOIN app_core.account_user u ON u.organization_id = o.organization_id
WHERE o.name = 'Acme Corporation'
  AND u.email = 'owner@acme.example';

INSERT INTO app_core.project_environment (
    project_id,
    env_name,
    env_tier,
    config_snapshot,
    is_protected,
    created_at,
    updated_at
)
SELECT
    p.project_id,
    env_values.env_name,
    env_values.env_tier,
    '{"replicas":3,"autoScale":true,"maxSurge":"25%","nodeSelector":"general-purpose","podDisruptionBudget":{"minAvailable":2},"networkPolicy":"restricted"}',
    CASE WHEN env_values.env_name IN ('production', 'staging') THEN TRUE ELSE FALSE END,
    now() - interval '36 hours',
    now() - interval '12 hours'
FROM app_core.project p
JOIN (
    VALUES
        ('development', 'lower'),
        ('staging', 'middle'),
        ('production', 'upper')
) AS env_values(env_name, env_tier) ON TRUE
WHERE p.project_key = 'platform-core';

GRANT SELECT ON ALL TABLES IN SCHEMA app_core TO app_readonly;
GRANT SELECT ON ALL TABLES IN SCHEMA app_audit TO app_readonly;
GRANT SELECT ON ALL TABLES IN SCHEMA reporting TO app_readonly, app_report_user;

GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA app_core TO app_writer;
GRANT SELECT, INSERT ON ALL TABLES IN SCHEMA app_audit TO app_writer;
GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA reporting TO app_writer;

GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA app_core TO app_admin;
GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA app_audit TO app_admin;
GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA reporting TO app_admin;

GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA app_core TO app_readonly;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA app_audit TO app_readonly;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA reporting TO app_readonly, app_report_user;

GRANT USAGE, SELECT, UPDATE ON ALL SEQUENCES IN SCHEMA app_core TO app_writer;
GRANT USAGE, SELECT, UPDATE ON ALL SEQUENCES IN SCHEMA app_audit TO app_writer;
GRANT USAGE, SELECT, UPDATE ON ALL SEQUENCES IN SCHEMA reporting TO app_writer;

GRANT ALL PRIVILEGES ON ALL SEQUENCES IN SCHEMA app_core TO app_admin;
GRANT ALL PRIVILEGES ON ALL SEQUENCES IN SCHEMA app_audit TO app_admin;
GRANT ALL PRIVILEGES ON ALL SEQUENCES IN SCHEMA reporting TO app_admin;

REVOKE ALL ON ALL TABLES IN SCHEMA app_core FROM PUBLIC;
REVOKE ALL ON ALL TABLES IN SCHEMA app_audit FROM PUBLIC;
REVOKE ALL ON ALL TABLES IN SCHEMA reporting FROM PUBLIC;

REVOKE ALL ON ALL SEQUENCES IN SCHEMA app_core FROM PUBLIC;
REVOKE ALL ON ALL SEQUENCES IN SCHEMA app_audit FROM PUBLIC;
REVOKE ALL ON ALL SEQUENCES IN SCHEMA reporting FROM PUBLIC;