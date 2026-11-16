DROP TABLE IF EXISTS audit_logs CASCADE;
DROP TABLE IF EXISTS user_permissions CASCADE;
DROP TABLE IF EXISTS resource_access CASCADE;
DROP TABLE IF EXISTS audit_log_archives CASCADE;
DROP TABLE IF EXISTS permission_groups CASCADE;
DROP TABLE IF EXISTS users CASCADE;
DROP TABLE IF EXISTS organizations CASCADE;
DROP USER IF EXISTS app_admin;
DROP USER IF EXISTS app_readonly;
DROP USER IF EXISTS app_writer;

CREATE TABLE organizations (
    id BIGSERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL UNIQUE,
    description TEXT,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT true,
    metadata JSON DEFAULT '{}'::json,
    region VARCHAR(50) NOT NULL DEFAULT 'us-east-1',
    max_users INTEGER DEFAULT 100,
    subscription_level VARCHAR(50) DEFAULT 'free'
);

CREATE TABLE users (
    id BIGSERIAL PRIMARY KEY,
    organization_id BIGINT NOT NULL REFERENCES organizations(id),
    username VARCHAR(255) NOT NULL,
    email VARCHAR(255) NOT NULL,
    full_name VARCHAR(255),
    is_active BOOLEAN DEFAULT true,
    last_login TIMESTAMP WITH TIME ZONE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    account_locked_until TIMESTAMP WITH TIME ZONE,
    failed_login_attempts INTEGER DEFAULT 0,
    UNIQUE(organization_id, username),
    UNIQUE(organization_id, email)
);

CREATE TABLE permission_groups (
    id BIGSERIAL PRIMARY KEY,
    organization_id BIGINT NOT NULL REFERENCES organizations(id),
    group_name VARCHAR(255) NOT NULL,
    description TEXT,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_system_group BOOLEAN DEFAULT false,
    permissions_count INTEGER DEFAULT 0,
    UNIQUE(organization_id, group_name)
);

CREATE TABLE resource_access (
    id BIGSERIAL PRIMARY KEY,
    user_id BIGINT NOT NULL REFERENCES users(id),
    resource_name VARCHAR(255) NOT NULL,
    resource_type VARCHAR(100) NOT NULL,
    access_level VARCHAR(50) NOT NULL DEFAULT 'read',
    granted_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    granted_by_user_id BIGINT REFERENCES users(id),
    expires_at TIMESTAMP WITH TIME ZONE,
    is_inherited BOOLEAN DEFAULT false,
    revocation_reason VARCHAR(255),
    revoked_at TIMESTAMP WITH TIME ZONE,
    UNIQUE(user_id, resource_name, resource_type)
);

CREATE TABLE user_permissions (
    id BIGSERIAL PRIMARY KEY,
    user_id BIGINT NOT NULL REFERENCES users(id),
    permission_group_id BIGINT NOT NULL REFERENCES permission_groups(id),
    assigned_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    assigned_by_user_id BIGINT REFERENCES users(id),
    assignment_reason TEXT,
    is_temporary BOOLEAN DEFAULT false,
    valid_until TIMESTAMP WITH TIME ZONE,
    UNIQUE(user_id, permission_group_id)
);

CREATE TABLE audit_logs (
    id BIGSERIAL PRIMARY KEY,
    organization_id BIGINT NOT NULL REFERENCES organizations(id),
    user_id BIGINT REFERENCES users(id),
    action_type VARCHAR(100) NOT NULL,
    resource_type VARCHAR(100) NOT NULL,
    resource_id VARCHAR(255),
    old_values JSON DEFAULT '{}'::json,
    new_values JSON DEFAULT '{}'::json,
    ip_address INET,
    user_agent TEXT,
    status VARCHAR(50) NOT NULL DEFAULT 'success',
    error_message TEXT,
    execution_time_ms INTEGER,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    related_audit_id BIGINT REFERENCES audit_logs(id)
);

CREATE TABLE audit_log_archives (
    id BIGSERIAL PRIMARY KEY,
    audit_log_id BIGINT NOT NULL REFERENCES audit_logs(id),
    organization_id BIGINT NOT NULL REFERENCES organizations(id),
    archived_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    archive_reason VARCHAR(255),
    retention_until TIMESTAMP WITH TIME ZONE,
    is_compressed BOOLEAN DEFAULT false,
    storage_location VARCHAR(500)
);

CREATE INDEX idx_users_organization_id ON users(organization_id);
CREATE INDEX idx_users_email ON users(email);
CREATE INDEX idx_users_is_active ON users(is_active);
CREATE INDEX idx_permission_groups_organization_id ON permission_groups(organization_id);
CREATE INDEX idx_resource_access_user_id ON resource_access(user_id);
CREATE INDEX idx_resource_access_expires_at ON resource_access(expires_at);
CREATE INDEX idx_user_permissions_user_id ON user_permissions(user_id);
CREATE INDEX idx_user_permissions_group_id ON user_permissions(permission_group_id);
CREATE INDEX idx_audit_logs_organization_id ON audit_logs(organization_id);
CREATE INDEX idx_audit_logs_user_id ON audit_logs(user_id);
CREATE INDEX idx_audit_logs_created_at ON audit_logs(created_at);
CREATE INDEX idx_audit_logs_action_type ON audit_logs(action_type);
CREATE INDEX idx_audit_log_archives_organization_id ON audit_log_archives(organization_id);
CREATE INDEX idx_audit_log_archives_archived_at ON audit_log_archives(archived_at);

CREATE USER app_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_readonly WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_writer WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT ALL PRIVILEGES ON TABLE organizations TO app_admin;
GRANT ALL PRIVILEGES ON TABLE users TO app_admin;
GRANT ALL PRIVILEGES ON TABLE permission_groups TO app_admin;
GRANT ALL PRIVILEGES ON TABLE resource_access TO app_admin;
GRANT ALL PRIVILEGES ON TABLE user_permissions TO app_admin;
GRANT ALL PRIVILEGES ON TABLE audit_logs TO app_admin;
GRANT ALL PRIVILEGES ON TABLE audit_log_archives TO app_admin;

GRANT ALL PRIVILEGES ON ALL SEQUENCES IN SCHEMA public TO app_admin;

GRANT SELECT ON TABLE organizations TO app_readonly;
GRANT SELECT ON TABLE users TO app_readonly;
GRANT SELECT ON TABLE permission_groups TO app_readonly;
GRANT SELECT ON TABLE resource_access TO app_readonly;
GRANT SELECT ON TABLE user_permissions TO app_readonly;
GRANT SELECT ON TABLE audit_logs TO app_readonly;
GRANT SELECT ON TABLE audit_log_archives TO app_readonly;

GRANT SELECT, INSERT, UPDATE ON TABLE organizations TO app_writer;
GRANT SELECT, INSERT, UPDATE ON TABLE users TO app_writer;
GRANT SELECT, INSERT, UPDATE ON TABLE permission_groups TO app_writer;
GRANT SELECT, INSERT, UPDATE ON TABLE resource_access TO app_writer;
GRANT SELECT, INSERT, UPDATE ON TABLE user_permissions TO app_writer;
GRANT SELECT, INSERT ON TABLE audit_logs TO app_writer;
GRANT SELECT, INSERT, UPDATE ON TABLE audit_log_archives TO app_writer;

GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO app_writer;

ALTER DEFAULT PRIVILEGES IN SCHEMA public GRANT SELECT ON TABLES TO app_readonly;
ALTER DEFAULT PRIVILEGES IN SCHEMA public GRANT SELECT, INSERT, UPDATE ON TABLES TO app_writer;
ALTER DEFAULT PRIVILEGES IN SCHEMA public GRANT ALL ON TABLES TO app_admin;

COMMENT ON TABLE organizations IS 'Stores organization data for multi-tenant application with subscription levels and regional information';
COMMENT ON TABLE users IS 'Stores user profiles with authentication and activity tracking including account lockout mechanisms';
COMMENT ON TABLE permission_groups IS 'Manages permission groups for role-based access control with inheritance support';
COMMENT ON TABLE resource_access IS 'Tracks user access to specific resources with expiration and revocation capabilities';
COMMENT ON TABLE user_permissions IS 'Associates users with permission groups for permission management and temporal validity';
COMMENT ON TABLE audit_logs IS 'Comprehensive audit trail capturing all system actions with user context and execution metrics';
COMMENT ON TABLE audit_log_archives IS 'Archives and manages retention of audit logs with compression and storage location tracking';

COMMENT ON COLUMN users.failed_login_attempts IS 'Counter for failed login attempts used for account security and lockout mechanisms';
COMMENT ON COLUMN resource_access.is_inherited IS 'Flag indicating if access was inherited from a permission group rather than directly assigned';
COMMENT ON COLUMN audit_logs.execution_time_ms IS 'Measures performance of audited operations in milliseconds for monitoring purposes';