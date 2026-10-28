DROP SCHEMA IF EXISTS enterprise_migration RESTRICT;
DROP ROLE IF EXISTS enterprise_auditor;
DROP ROLE IF EXISTS enterprise_operator;
DROP ROLE IF EXISTS enterprise_app;
CREATE SCHEMA enterprise_migration;
CREATE ROLE enterprise_app LOGIN PASSWORD 'iAmAHighlySecure!Password!1' NOSUPERUSER NOCREATEDB NOCREATEROLE NOREPLICATION;
CREATE ROLE enterprise_operator NOLOGIN NOSUPERUSER NOCREATEDB NOCREATEROLE NOREPLICATION;
CREATE ROLE enterprise_auditor NOLOGIN NOSUPERUSER NOCREATEDB NOCREATEROLE NOREPLICATION;
GRANT USAGE ON SCHEMA enterprise_migration TO enterprise_app;
GRANT USAGE ON SCHEMA enterprise_migration TO enterprise_operator;
GRANT USAGE ON SCHEMA enterprise_migration TO enterprise_auditor;
CREATE TABLE enterprise_migration.organizations (
    organization_id bigserial PRIMARY KEY,
    organization_code varchar(40) NOT NULL UNIQUE,
    organization_name varchar(200) NOT NULL,
    legal_name varchar(250),
    industry_code varchar(30),
    headquarters_country char(2),
    annual_revenue numeric(20,2),
    employee_count integer,
    is_active boolean NOT NULL DEFAULT true,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE enterprise_migration.users (
    user_id bigserial PRIMARY KEY,
    organization_id bigint NOT NULL REFERENCES enterprise_migration.organizations(organization_id) ON DELETE CASCADE,
    external_reference varchar(100) NOT NULL,
    username varchar(120) NOT NULL,
    email_address varchar(320) NOT NULL,
    display_name varchar(200) NOT NULL,
    preferred_locale varchar(20) NOT NULL DEFAULT 'en-US',
    timezone_name varchar(80) NOT NULL DEFAULT 'UTC',
    status varchar(30) NOT NULL DEFAULT 'active',
    last_login_at timestamptz,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    UNIQUE (organization_id, external_reference),
    UNIQUE (organization_id, username),
    UNIQUE (organization_id, email_address)
);
CREATE TABLE enterprise_migration.roles (
    role_id bigserial PRIMARY KEY,
    organization_id bigint REFERENCES enterprise_migration.organizations(organization_id) ON DELETE CASCADE,
    role_code varchar(60) NOT NULL,
    role_name varchar(160) NOT NULL,
    description text,
    is_system_role boolean NOT NULL DEFAULT false,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    UNIQUE (organization_id, role_code)
);
CREATE TABLE enterprise_migration.user_roles (
    user_id bigint NOT NULL REFERENCES enterprise_migration.users(user_id) ON DELETE CASCADE,
    role_id bigint NOT NULL REFERENCES enterprise_migration.roles(role_id) ON DELETE CASCADE,
    assigned_by bigint REFERENCES enterprise_migration.users(user_id),
    assigned_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    assignment_source varchar(40) NOT NULL DEFAULT 'migration',
    PRIMARY KEY (user_id, role_id)
);
CREATE TABLE enterprise_migration.permissions (
    permission_id bigserial PRIMARY KEY,
    permission_code varchar(120) NOT NULL UNIQUE,
    permission_name varchar(180) NOT NULL,
    resource_name varchar(120) NOT NULL,
    action_name varchar(80) NOT NULL,
    description text,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE enterprise_migration.role_permissions (
    role_id bigint NOT NULL REFERENCES enterprise_migration.roles(role_id) ON DELETE CASCADE,
    permission_id bigint NOT NULL REFERENCES enterprise_migration.permissions(permission_id) ON DELETE CASCADE,
    granted_by bigint REFERENCES enterprise_migration.users(user_id),
    granted_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (role_id, permission_id)
);
CREATE TABLE enterprise_migration.projects (
    project_id bigserial PRIMARY KEY,
    organization_id bigint NOT NULL REFERENCES enterprise_migration.organizations(organization_id) ON DELETE CASCADE,
    project_code varchar(60) NOT NULL,
    project_name varchar(220) NOT NULL,
    project_summary text,
    project_status varchar(30) NOT NULL DEFAULT 'planned',
    budget_amount numeric(20,2) NOT NULL DEFAULT 0,
    starts_on date,
    ends_on date,
    owner_user_id bigint REFERENCES enterprise_migration.users(user_id),
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    UNIQUE (organization_id, project_code)
);
CREATE TABLE enterprise_migration.project_members (
    project_id bigint NOT NULL REFERENCES enterprise_migration.projects(project_id) ON DELETE CASCADE,
    user_id bigint NOT NULL REFERENCES enterprise_migration.users(user_id) ON DELETE CASCADE,
    membership_type varchar(40) NOT NULL DEFAULT 'member',
    allocation_percent numeric(7,4) NOT NULL DEFAULT 100.0000,
    joined_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    left_at timestamptz,
    PRIMARY KEY (project_id, user_id)
);
CREATE TABLE enterprise_migration.audit_events (
    audit_event_id bigserial PRIMARY KEY,
    organization_id bigint REFERENCES enterprise_migration.organizations(organization_id) ON DELETE CASCADE,
    actor_user_id bigint REFERENCES enterprise_migration.users(user_id),
    event_type varchar(100) NOT NULL,
    entity_type varchar(100) NOT NULL,
    entity_id bigint,
    event_description text NOT NULL,
    request_identifier varchar(120),
    source_ip_address varchar(64),
    event_payload text,
    occurred_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE enterprise_migration.api_clients (
    api_client_id bigserial PRIMARY KEY,
    organization_id bigint NOT NULL REFERENCES enterprise_migration.organizations(organization_id) ON DELETE CASCADE,
    client_name varchar(160) NOT NULL,
    client_identifier varchar(160) NOT NULL UNIQUE,
    client_secret_digest varchar(255) NOT NULL,
    access_level varchar(30) NOT NULL DEFAULT 'standard',
    is_enabled boolean NOT NULL DEFAULT true,
    expires_at timestamptz,
    created_by bigint REFERENCES enterprise_migration.users(user_id),
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    UNIQUE (organization_id, client_name)
);
CREATE TABLE enterprise_migration.integration_endpoints (
    endpoint_id bigserial PRIMARY KEY,
    organization_id bigint NOT NULL REFERENCES enterprise_migration.organizations(organization_id) ON DELETE CASCADE,
    endpoint_name varchar(160) NOT NULL,
    endpoint_url text NOT NULL,
    http_method varchar(12) NOT NULL DEFAULT 'POST',
    authentication_mode varchar(40) NOT NULL DEFAULT 'client_credentials',
    timeout_milliseconds integer NOT NULL DEFAULT 30000,
    retry_limit integer NOT NULL DEFAULT 3,
    is_enabled boolean NOT NULL DEFAULT true,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    UNIQUE (organization_id, endpoint_name)
);
CREATE INDEX organizations_active_idx
    ON enterprise_migration.organizations (is_active, organization_name);
CREATE INDEX users_organization_status_idx
    ON enterprise_migration.users (organization_id, status, updated_at DESC);
CREATE INDEX users_email_lookup_idx
    ON enterprise_migration.users (lower(email_address));
CREATE INDEX projects_organization_status_idx
    ON enterprise_migration.projects (organization_id, project_status, starts_on);
CREATE INDEX project_members_user_idx
    ON enterprise_migration.project_members (user_id, membership_type);
CREATE INDEX audit_events_organization_time_idx
    ON enterprise_migration.audit_events (organization_id, occurred_at DESC);
CREATE INDEX audit_events_actor_type_idx
    ON enterprise_migration.audit_events (actor_user_id, event_type, occurred_at DESC);
CREATE INDEX api_clients_enabled_idx
    ON enterprise_migration.api_clients (organization_id, is_enabled, expires_at);
CREATE INDEX integration_endpoints_active_idx
    ON enterprise_migration.integration_endpoints (organization_id, is_enabled);
CREATE VIEW enterprise_migration.organization_access_summary AS
SELECT
    o.organization_id,
    o.organization_code,
    o.organization_name,
    o.is_active,
    COUNT(DISTINCT u.user_id) AS total_users,
    COUNT(DISTINCT CASE WHEN u.status = 'active' THEN u.user_id END) AS active_users,
    COUNT(DISTINCT p.project_id) AS total_projects,
    COUNT(DISTINCT CASE WHEN p.project_status IN ('active', 'in_progress') THEN p.project_id END) AS active_projects,
    COALESCE(SUM(CASE WHEN p.project_status IN ('active', 'in_progress') THEN p.budget_amount ELSE 0 END), 0) AS active_project_budget,
    MAX(GREATEST(o.updated_at, COALESCE(u.updated_at, o.updated_at), COALESCE(p.updated_at, o.updated_at))) AS latest_change_at
FROM enterprise_migration.organizations o
LEFT JOIN enterprise_migration.users u
    ON u.organization_id = o.organization_id
LEFT JOIN enterprise_migration.projects p
    ON p.organization_id = o.organization_id
GROUP BY
    o.organization_id,
    o.organization_code,
    o.organization_name,
    o.is_active;
CREATE VIEW enterprise_migration.user_permission_matrix AS
SELECT
    u.user_id,
    u.organization_id,
    u.username,
    u.email_address,
    r.role_code,
    r.role_name,
    p.permission_code,
    p.resource_name,
    p.action_name,
    ur.assigned_at,
    rp.granted_at,
    CASE
        WHEN u.status <> 'active' THEN 'inactive_user'
        WHEN r.is_system_role THEN 'system_role'
        WHEN p.permission_code IS NULL THEN 'role_without_permission'
        ELSE 'effective'
    END AS access_state
FROM enterprise_migration.users u
JOIN enterprise_migration.user_roles ur
    ON ur.user_id = u.user_id
JOIN enterprise_migration.roles r
    ON r.role_id = ur.role_id
LEFT JOIN enterprise_migration.role_permissions rp
    ON rp.role_id = r.role_id
LEFT JOIN enterprise_migration.permissions p
    ON p.permission_id = rp.permission_id;
INSERT INTO enterprise_migration.permissions
    (permission_code, permission_name, resource_name, action_name, description)
VALUES
    ('organization.read', 'Read organizations', 'organization', 'read', 'View organization information'),
    ('organization.update', 'Update organizations', 'organization', 'update', 'Modify organization information'),
    ('user.read', 'Read users', 'user', 'read', 'View user profiles'),
    ('user.manage', 'Manage users', 'user', 'manage', 'Create, update, and deactivate users'),
    ('project.read', 'Read projects', 'project', 'read', 'View project information'),
    ('project.manage', 'Manage projects', 'project', 'manage', 'Create, update, and archive projects'),
    ('audit.read', 'Read audit events', 'audit', 'read', 'View security and operational events'),
    ('integration.manage', 'Manage integrations', 'integration', 'manage', 'Configure integration endpoints');
INSERT INTO enterprise_migration.roles
    (organization_id, role_code, role_name, description, is_system_role)
VALUES
    (NULL, 'platform_admin', 'Platform Administrator', 'Full platform administration access', true),
    (NULL, 'organization_admin', 'Organization Administrator', 'Administrative access for an organization', true),
    (NULL, 'project_manager', 'Project Manager', 'Project planning and delivery access', true),
    (NULL, 'auditor', 'Auditor', 'Read-only compliance and audit access', true);
INSERT INTO enterprise_migration.role_permissions (role_id, permission_id)
SELECT r.role_id, p.permission_id
FROM enterprise_migration.roles r
CROSS JOIN enterprise_migration.permissions p
WHERE r.role_code = 'platform_admin';
INSERT INTO enterprise_migration.role_permissions (role_id, permission_id)
SELECT r.role_id, p.permission_id
FROM enterprise_migration.roles r
JOIN enterprise_migration.permissions p
    ON p.permission_code IN (
        'organization.read',
        'organization.update',
        'user.read',
        'user.manage',
        'project.read',
        'project.manage',
        'integration.manage'
    )
WHERE r.role_code = 'organization_admin';
INSERT INTO enterprise_migration.role_permissions (role_id, permission_id)
SELECT r.role_id, p.permission_id
FROM enterprise_migration.roles r
JOIN enterprise_migration.permissions p
    ON p.permission_code IN (
        'organization.read',
        'user.read',
        'project.read',
        'project.manage'
    )
WHERE r.role_code = 'project_manager';
INSERT INTO enterprise_migration.role_permissions (role_id, permission_id)
SELECT r.role_id, p.permission_id
FROM enterprise_migration.roles r
JOIN enterprise_migration.permissions p
    ON p.permission_code IN (
        'organization.read',
        'user.read',
        'project.read',
        'audit.read'
    )
WHERE r.role_code = 'auditor';
GRANT SELECT ON enterprise_migration.organization_access_summary TO enterprise_auditor;
GRANT SELECT ON enterprise_migration.user_permission_matrix TO enterprise_auditor;
GRANT SELECT ON enterprise_migration.organizations TO enterprise_auditor;
GRANT SELECT ON enterprise_migration.users TO enterprise_auditor;
GRANT SELECT ON enterprise_migration.projects TO enterprise_auditor;
GRANT SELECT ON enterprise_migration.audit_events TO enterprise_auditor;
GRANT SELECT ON enterprise_migration.organization_access_summary TO enterprise_operator;
GRANT SELECT ON enterprise_migration.user_permission_matrix TO enterprise_operator;
GRANT SELECT, INSERT, UPDATE ON enterprise_migration.organizations TO enterprise_operator;
GRANT SELECT, INSERT, UPDATE ON enterprise_migration.users TO enterprise_operator;
GRANT SELECT, INSERT, UPDATE ON enterprise_migration.projects TO enterprise_operator;
GRANT SELECT, INSERT, UPDATE ON enterprise_migration.project_members TO enterprise_operator;
GRANT SELECT, INSERT ON enterprise_migration.audit_events TO enterprise_operator;
GRANT SELECT, INSERT, UPDATE ON enterprise_migration.api_clients TO enterprise_operator;
GRANT SELECT, INSERT, UPDATE ON enterprise_migration.integration_endpoints TO enterprise_operator;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA enterprise_migration TO enterprise_operator;
GRANT SELECT ON enterprise_migration.organization_access_summary TO enterprise_app;
GRANT SELECT ON enterprise_migration.user_permission_matrix TO enterprise_app;
GRANT SELECT, INSERT, UPDATE ON enterprise_migration.audit_events TO enterprise_app;
GRANT SELECT ON enterprise_migration.organizations TO enterprise_app;
GRANT SELECT ON enterprise_migration.users TO enterprise_app;
GRANT SELECT ON enterprise_migration.projects TO enterprise_app;
GRANT SELECT ON enterprise_migration.project_members TO enterprise_app;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA enterprise_migration TO enterprise_app;
REVOKE DELETE ON ALL TABLES IN SCHEMA enterprise_migration FROM enterprise_app;
REVOKE DELETE ON ALL TABLES IN SCHEMA enterprise_migration FROM enterprise_operator;
REVOKE INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA enterprise_migration FROM enterprise_auditor;