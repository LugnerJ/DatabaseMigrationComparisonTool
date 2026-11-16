DROP SCHEMA IF EXISTS reporting_app CASCADE;
DROP SCHEMA IF EXISTS core_app CASCADE;
DROP SCHEMA IF EXISTS app_audit CASCADE;
DROP SCHEMA IF EXISTS app_core CASCADE;

DROP ROLE IF EXISTS app_service;
DROP ROLE IF EXISTS app_admin;
DROP ROLE IF EXISTS app_writer;
DROP ROLE IF EXISTS app_readonly;

CREATE ROLE app_readonly NOLOGIN;
CREATE ROLE app_writer NOLOGIN;
CREATE ROLE app_admin LOGIN PASSWORD 'iAmAHighlySecure!Password!1' INHERIT;
CREATE ROLE app_service LOGIN PASSWORD 'iAmAHighlySecure!Password!1' INHERIT;

GRANT app_readonly TO app_writer;
GRANT app_writer TO app_admin;
GRANT app_writer TO app_service;

CREATE SCHEMA app_core;
CREATE SCHEMA app_audit;

CREATE TABLE app_core.tenants (
    tenant_id BIGSERIAL PRIMARY KEY,
    tenant_key TEXT NOT NULL UNIQUE,
    display_name TEXT NOT NULL,
    legal_name TEXT NOT NULL,
    billing_email TEXT NOT NULL,
    status TEXT NOT NULL DEFAULT 'active',
    metadata JSON NOT NULL DEFAULT json_build_object('source','migration','version',1,'flags',json_build_array('core','billing','analytics')),
    created_at TIMESTAMPTZ NOT NULL DEFAULT now(),
    updated_at TIMESTAMPTZ NOT NULL DEFAULT now(),
    archived_at TIMESTAMPTZ,
    CONSTRAINT tenants_status_chk CHECK (status IN ('active','suspended','trial','archived'))
);

CREATE TABLE app_core.users (
    user_id BIGSERIAL PRIMARY KEY,
    tenant_id BIGINT NOT NULL REFERENCES app_core.tenants(tenant_id) ON DELETE CASCADE,
    external_ref TEXT,
    email TEXT NOT NULL,
    normalized_email TEXT NOT NULL,
    display_name TEXT NOT NULL,
    locale TEXT NOT NULL DEFAULT 'en-US',
    timezone TEXT NOT NULL DEFAULT 'UTC',
    status TEXT NOT NULL DEFAULT 'active',
    profile JSON NOT NULL DEFAULT json_build_object('theme','system','notifications',json_build_object('email',true,'sms',false,'push',true)),
    created_at TIMESTAMPTZ NOT NULL DEFAULT now(),
    last_seen_at TIMESTAMPTZ,
    deleted_at TIMESTAMPTZ,
    UNIQUE (tenant_id, email),
    UNIQUE (tenant_id, normalized_email),
    CONSTRAINT users_status_chk CHECK (status IN ('active','disabled','pending','invited'))
);

CREATE TABLE app_core.user_credentials (
    credential_id BIGSERIAL PRIMARY KEY,
    user_id BIGINT NOT NULL UNIQUE REFERENCES app_core.users(user_id) ON DELETE CASCADE,
    password_hash TEXT NOT NULL,
    password_algo TEXT NOT NULL DEFAULT 'argon2id',
    password_updated_at TIMESTAMPTZ NOT NULL DEFAULT now(),
    mfa_enabled BOOLEAN NOT NULL DEFAULT false,
    mfa_secret TEXT,
    failed_login_count INTEGER NOT NULL DEFAULT 0,
    lock_expires_at TIMESTAMPTZ,
    recovery_contact TEXT,
    security_metadata JSON NOT NULL DEFAULT json_build_object('rotation_days',90,'history_depth',8,'ip_binding',false)
);

CREATE TABLE app_core.app_roles (
    role_id BIGSERIAL PRIMARY KEY,
    role_code TEXT NOT NULL UNIQUE,
    role_name TEXT NOT NULL,
    role_scope TEXT NOT NULL DEFAULT 'tenant',
    description TEXT NOT NULL,
    is_system BOOLEAN NOT NULL DEFAULT false,
    priority INTEGER NOT NULL DEFAULT 100,
    created_at TIMESTAMPTZ NOT NULL DEFAULT now(),
    CONSTRAINT app_roles_scope_chk CHECK (role_scope IN ('global','tenant','project'))
);

CREATE TABLE app_core.app_permissions (
    permission_id BIGSERIAL PRIMARY KEY,
    permission_code TEXT NOT NULL UNIQUE,
    resource TEXT NOT NULL,
    action TEXT NOT NULL,
    description TEXT NOT NULL,
    is_sensitive BOOLEAN NOT NULL DEFAULT false,
    created_at TIMESTAMPTZ NOT NULL DEFAULT now(),
    UNIQUE (resource, action)
);

CREATE TABLE app_core.role_permissions (
    role_permission_id BIGSERIAL PRIMARY KEY,
    role_id BIGINT NOT NULL REFERENCES app_core.app_roles(role_id) ON DELETE CASCADE,
    permission_id BIGINT NOT NULL REFERENCES app_core.app_permissions(permission_id) ON DELETE CASCADE,
    grant_mode TEXT NOT NULL DEFAULT 'allow',
    created_at TIMESTAMPTZ NOT NULL DEFAULT now(),
    UNIQUE (role_id, permission_id),
    CONSTRAINT role_permissions_grant_mode_chk CHECK (grant_mode IN ('allow','deny'))
);

CREATE TABLE app_core.user_roles (
    user_role_id BIGSERIAL PRIMARY KEY,
    user_id BIGINT NOT NULL REFERENCES app_core.users(user_id) ON DELETE CASCADE,
    role_id BIGINT NOT NULL REFERENCES app_core.app_roles(role_id) ON DELETE CASCADE,
    assigned_by BIGINT REFERENCES app_core.users(user_id) ON DELETE RESTRICT,
    assigned_at TIMESTAMPTZ NOT NULL DEFAULT now(),
    expires_at TIMESTAMPTZ,
    UNIQUE (user_id, role_id)
);

CREATE TABLE app_core.projects (
    project_id BIGSERIAL PRIMARY KEY,
    tenant_id BIGINT NOT NULL REFERENCES app_core.tenants(tenant_id) ON DELETE CASCADE,
    project_key TEXT NOT NULL,
    project_name TEXT NOT NULL,
    description TEXT,
    owner_user_id BIGINT REFERENCES app_core.users(user_id) ON DELETE RESTRICT,
    visibility TEXT NOT NULL DEFAULT 'private',
    settings JSON NOT NULL DEFAULT json_build_object('ci_enabled',true,'auto_archive_days',180,'labels',json_build_array('default','core')),
    created_at TIMESTAMPTZ NOT NULL DEFAULT now(),
    archived_at TIMESTAMPTZ,
    UNIQUE (tenant_id, project_key),
    CONSTRAINT projects_visibility_chk CHECK (visibility IN ('private','internal','public'))
);

CREATE TABLE app_core.project_members (
    project_member_id BIGSERIAL PRIMARY KEY,
    project_id BIGINT NOT NULL REFERENCES app_core.projects(project_id) ON DELETE CASCADE,
    user_id BIGINT NOT NULL REFERENCES app_core.users(user_id) ON DELETE CASCADE,
    member_type TEXT NOT NULL DEFAULT 'contributor',
    can_deploy BOOLEAN NOT NULL DEFAULT false,
    joined_at TIMESTAMPTZ NOT NULL DEFAULT now(),
    left_at TIMESTAMPTZ,
    UNIQUE (project_id, user_id),
    CONSTRAINT project_members_type_chk CHECK (member_type IN ('owner','maintainer','contributor','viewer'))
);

CREATE TABLE app_core.environments (
    environment_id BIGSERIAL PRIMARY KEY,
    project_id BIGINT NOT NULL REFERENCES app_core.projects(project_id) ON DELETE CASCADE,
    environment_code TEXT NOT NULL,
    environment_name TEXT NOT NULL,
    tier TEXT NOT NULL DEFAULT 'dev',
    config JSON NOT NULL DEFAULT json_build_object('replicas',1,'autoscaling',false,'limits',json_build_object('cpu','500m','memory','512Mi')),
    is_protected BOOLEAN NOT NULL DEFAULT false,
    created_at TIMESTAMPTZ NOT NULL DEFAULT now(),
    UNIQUE (project_id, environment_code),
    CONSTRAINT environments_tier_chk CHECK (tier IN ('dev','qa','staging','prod'))
);

CREATE TABLE app_core.releases (
    release_id BIGSERIAL PRIMARY KEY,
    project_id BIGINT NOT NULL REFERENCES app_core.projects(project_id) ON DELETE CASCADE,
    release_version TEXT NOT NULL,
    commit_sha TEXT NOT NULL,
    artifact_uri TEXT NOT NULL,
    changelog TEXT NOT NULL DEFAULT '',
    created_by BIGINT REFERENCES app_core.users(user_id) ON DELETE RESTRICT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT now(),
    metadata JSON NOT NULL DEFAULT json_build_object('build_system','internal','quality_gate','unknown','tags',json_build_array()),
    UNIQUE (project_id, release_version)
);

CREATE TABLE app_core.deployments (
    deployment_id BIGSERIAL PRIMARY KEY,
    release_id BIGINT NOT NULL REFERENCES app_core.releases(release_id) ON DELETE CASCADE,
    environment_id BIGINT NOT NULL REFERENCES app_core.environments(environment_id) ON DELETE CASCADE,
    initiated_by BIGINT REFERENCES app_core.users(user_id) ON DELETE RESTRICT,
    deployment_status TEXT NOT NULL DEFAULT 'queued',
    started_at TIMESTAMPTZ,
    finished_at TIMESTAMPTZ,
    logs_uri TEXT,
    diagnostics JSON NOT NULL DEFAULT json_build_object('attempt',1,'rollback',false,'events',json_build_array()),
    CONSTRAINT deployments_status_chk CHECK (deployment_status IN ('queued','running','succeeded','failed','cancelled'))
);

CREATE TABLE app_core.api_clients (
    client_id BIGSERIAL PRIMARY KEY,
    tenant_id BIGINT NOT NULL REFERENCES app_core.tenants(tenant_id) ON DELETE CASCADE,
    owner_user_id BIGINT REFERENCES app_core.users(user_id) ON DELETE RESTRICT,
    client_key TEXT NOT NULL UNIQUE,
    client_name TEXT NOT NULL,
    status TEXT NOT NULL DEFAULT 'active',
    redirect_uris JSON NOT NULL DEFAULT json_build_array(),
    scopes JSON NOT NULL DEFAULT json_build_array('read:profile','read:projects'),
    created_at TIMESTAMPTZ NOT NULL DEFAULT now(),
    CONSTRAINT api_clients_status_chk CHECK (status IN ('active','disabled','revoked'))
);

CREATE TABLE app_core.api_tokens (
    token_id BIGSERIAL PRIMARY KEY,
    client_id BIGINT NOT NULL REFERENCES app_core.api_clients(client_id) ON DELETE CASCADE,
    subject_user_id BIGINT REFERENCES app_core.users(user_id) ON DELETE CASCADE,
    token_hash TEXT NOT NULL UNIQUE,
    token_type TEXT NOT NULL DEFAULT 'bearer',
    issued_at TIMESTAMPTZ NOT NULL DEFAULT now(),
    expires_at TIMESTAMPTZ NOT NULL,
    revoked_at TIMESTAMPTZ,
    claims JSON NOT NULL DEFAULT json_build_object('aud','api','iss','platform','amr',json_build_array('pwd'))
);

CREATE TABLE app_core.sessions (
    session_id BIGSERIAL PRIMARY KEY,
    tenant_id BIGINT NOT NULL REFERENCES app_core.tenants(tenant_id) ON DELETE CASCADE,
    user_id BIGINT NOT NULL REFERENCES app_core.users(user_id) ON DELETE CASCADE,
    session_token_hash TEXT NOT NULL UNIQUE,
    ip_address INET,
    user_agent TEXT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT now(),
    expires_at TIMESTAMPTZ NOT NULL,
    invalidated_at TIMESTAMPTZ,
    context JSON NOT NULL DEFAULT json_build_object('device','unknown','trusted',false,'geo',json_build_object('country','unknown','region','unknown'))
);

CREATE TABLE app_core.job_queue (
    job_id BIGSERIAL PRIMARY KEY,
    tenant_id BIGINT NOT NULL REFERENCES app_core.tenants(tenant_id) ON DELETE CASCADE,
    project_id BIGINT REFERENCES app_core.projects(project_id) ON DELETE CASCADE,
    requested_by BIGINT REFERENCES app_core.users(user_id) ON DELETE RESTRICT,
    job_type TEXT NOT NULL,
    payload JSON NOT NULL DEFAULT json_build_object('params',json_build_object(),'priority',50,'retry',json_build_object('max_attempts',5,'backoff_seconds',30)),
    queue_name TEXT NOT NULL DEFAULT 'default',
    state TEXT NOT NULL DEFAULT 'pending',
    available_at TIMESTAMPTZ NOT NULL DEFAULT now(),
    created_at TIMESTAMPTZ NOT NULL DEFAULT now(),
    CONSTRAINT job_queue_state_chk CHECK (state IN ('pending','leased','completed','failed','dead_letter'))
);

CREATE TABLE app_core.job_runs (
    job_run_id BIGSERIAL PRIMARY KEY,
    job_id BIGINT NOT NULL REFERENCES app_core.job_queue(job_id) ON DELETE CASCADE,
    worker_name TEXT NOT NULL,
    started_at TIMESTAMPTZ NOT NULL DEFAULT now(),
    finished_at TIMESTAMPTZ,
    success BOOLEAN NOT NULL DEFAULT false,
    attempt_no INTEGER NOT NULL DEFAULT 1,
    result JSON NOT NULL DEFAULT json_build_object('output',null,'error',null,'metrics',json_build_object('cpu_ms',0,'io_ops',0))
);

CREATE TABLE app_audit.audit_events (
    event_id BIGSERIAL PRIMARY KEY,
    tenant_id BIGINT REFERENCES app_core.tenants(tenant_id) ON DELETE CASCADE,
    actor_user_id BIGINT REFERENCES app_core.users(user_id) ON DELETE RESTRICT,
    event_category TEXT NOT NULL,
    event_type TEXT NOT NULL,
    entity_table TEXT NOT NULL,
    entity_id TEXT NOT NULL,
    request_id TEXT,
    event_time TIMESTAMPTZ NOT NULL DEFAULT now(),
    ip_address INET,
    details JSON NOT NULL DEFAULT json_build_object('before',null,'after',null,'reason','unspecified')
);

CREATE TABLE app_audit.data_change_log (
    change_id BIGSERIAL PRIMARY KEY,
    event_id BIGINT NOT NULL REFERENCES app_audit.audit_events(event_id) ON DELETE CASCADE,
    changed_table TEXT NOT NULL,
    changed_pk TEXT NOT NULL,
    operation TEXT NOT NULL,
    changed_columns JSON NOT NULL DEFAULT json_build_array(),
    row_snapshot JSON NOT NULL DEFAULT json_build_object('old',null,'new',null),
    changed_at TIMESTAMPTZ NOT NULL DEFAULT now(),
    CONSTRAINT data_change_log_operation_chk CHECK (operation IN ('insert','update','delete'))
);

CREATE INDEX idx_users_tenant_status ON app_core.users (tenant_id, status);
CREATE INDEX idx_projects_tenant_visibility ON app_core.projects (tenant_id, visibility);
CREATE INDEX idx_deployments_env_status ON app_core.deployments (environment_id, deployment_status);
CREATE INDEX idx_sessions_user_expires ON app_core.sessions (user_id, expires_at);
CREATE INDEX idx_job_queue_state_available ON app_core.job_queue (state, available_at);
CREATE INDEX idx_job_runs_job_attempt ON app_core.job_runs (job_id, attempt_no);
CREATE INDEX idx_audit_events_tenant_time ON app_audit.audit_events (tenant_id, event_time);
CREATE INDEX idx_data_change_log_table_time ON app_audit.data_change_log (changed_table, changed_at);

INSERT INTO app_core.app_roles (role_code, role_name, role_scope, description, is_system, priority)
VALUES
('platform_admin', 'Platform Administrator', 'global', 'Unrestricted administrative capabilities across all tenants, projects, environments, and operational features.', true, 1),
('tenant_admin', 'Tenant Administrator', 'tenant', 'Administrative control within a tenant including member lifecycle, project governance, and deployment policy configuration.', true, 10),
('project_maintainer', 'Project Maintainer', 'project', 'Operational access to configure project resources, manage releases, and execute controlled deployments.', true, 30),
('project_viewer', 'Project Viewer', 'project', 'Read-only access to project metadata, release history, audit trails, and environment health summaries.', true, 90);

INSERT INTO app_core.app_permissions (permission_code, resource, action, description, is_sensitive)
VALUES
('tenant.read', 'tenant', 'read', 'Read tenant profile, quotas, settings, and billing contact details.', false),
('tenant.write', 'tenant', 'write', 'Modify tenant configuration, lifecycle state, and policy metadata.', true),
('user.read', 'user', 'read', 'Read user account metadata and membership relationships.', false),
('user.write', 'user', 'write', 'Create, update, suspend, and reactivate user accounts.', true),
('project.read', 'project', 'read', 'Read project settings, members, and release data.', false),
('project.write', 'project', 'write', 'Create and update project settings, members, and repository linkage.', true),
('deploy.execute', 'deployment', 'execute', 'Initiate deployment runs and control deployment orchestration workflow.', true),
('audit.read', 'audit', 'read', 'Read audit events and detailed data change records.', true);

INSERT INTO app_core.role_permissions (role_id, permission_id, grant_mode)
SELECT r.role_id, p.permission_id, 'allow'
FROM app_core.app_roles r
JOIN app_core.app_permissions p
  ON (
      (r.role_code = 'platform_admin')
      OR (r.role_code = 'tenant_admin' AND p.permission_code IN ('tenant.read','tenant.write','user.read','user.write','project.read','project.write','deploy.execute','audit.read'))
      OR (r.role_code = 'project_maintainer' AND p.permission_code IN ('project.read','project.write','deploy.execute'))
      OR (r.role_code = 'project_viewer' AND p.permission_code IN ('project.read','audit.read'))
  );

REVOKE ALL ON SCHEMA app_core FROM PUBLIC;
REVOKE ALL ON SCHEMA app_audit FROM PUBLIC;

GRANT USAGE ON SCHEMA app_core TO app_readonly;
GRANT USAGE ON SCHEMA app_core TO app_writer;
GRANT USAGE ON SCHEMA app_core TO app_service;
GRANT USAGE ON SCHEMA app_audit TO app_readonly;
GRANT USAGE ON SCHEMA app_audit TO app_writer;

GRANT SELECT ON ALL TABLES IN SCHEMA app_core TO app_readonly;
GRANT SELECT ON ALL TABLES IN SCHEMA app_audit TO app_readonly;

GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA app_core TO app_writer;
GRANT SELECT, INSERT ON ALL TABLES IN SCHEMA app_audit TO app_writer;

GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE app_core.sessions TO app_service;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE app_core.job_queue TO app_service;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE app_core.job_runs TO app_service;
GRANT SELECT ON TABLE app_core.users TO app_service;
GRANT SELECT ON TABLE app_core.projects TO app_service;

GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA app_core TO app_readonly;
GRANT USAGE, SELECT, UPDATE ON ALL SEQUENCES IN SCHEMA app_core TO app_writer;
GRANT USAGE, SELECT, UPDATE ON ALL SEQUENCES IN SCHEMA app_core TO app_service;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA app_audit TO app_readonly;
GRANT USAGE, SELECT, UPDATE ON ALL SEQUENCES IN SCHEMA app_audit TO app_writer;

REVOKE DELETE ON TABLE app_core.tenants FROM app_writer;
REVOKE DELETE ON TABLE app_core.users FROM app_writer;
REVOKE UPDATE ON TABLE app_core.app_permissions FROM app_writer;
REVOKE UPDATE ON TABLE app_core.role_permissions FROM app_writer;