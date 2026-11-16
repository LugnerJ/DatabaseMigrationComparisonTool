DROP TABLE IF EXISTS audit_logs CASCADE;
DROP TABLE IF EXISTS user_roles CASCADE;
DROP TABLE IF EXISTS role_permissions CASCADE;
DROP TABLE IF EXISTS permissions CASCADE;
DROP TABLE IF EXISTS roles CASCADE;
DROP TABLE IF EXISTS users CASCADE;
DROP TABLE IF EXISTS departments CASCADE;
DROP TABLE IF EXISTS organizations CASCADE;
DROP USER IF EXISTS app_admin;
DROP USER IF EXISTS app_user;
DROP USER IF EXISTS app_readonly;

CREATE TABLE organizations (
    organization_id SERIAL PRIMARY KEY,
    organization_name VARCHAR(255) NOT NULL UNIQUE,
    organization_code VARCHAR(50) NOT NULL UNIQUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    description TEXT
);

CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    organization_id INTEGER NOT NULL REFERENCES organizations(organization_id),
    department_name VARCHAR(255) NOT NULL,
    department_code VARCHAR(50) NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    budget_allocation NUMERIC(15, 2) DEFAULT 0.00,
    UNIQUE(organization_id, department_code)
);

CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    organization_id INTEGER NOT NULL REFERENCES organizations(organization_id),
    department_id INTEGER NOT NULL REFERENCES departments(department_id),
    username VARCHAR(100) NOT NULL UNIQUE,
    email VARCHAR(255) NOT NULL UNIQUE,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    password_hash VARCHAR(255) NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    last_login TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    account_locked BOOLEAN DEFAULT FALSE,
    failed_login_attempts INTEGER DEFAULT 0
);

CREATE TABLE roles (
    role_id SERIAL PRIMARY KEY,
    role_name VARCHAR(100) NOT NULL UNIQUE,
    role_description TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_system_role BOOLEAN DEFAULT FALSE
);

CREATE TABLE permissions (
    permission_id SERIAL PRIMARY KEY,
    permission_name VARCHAR(100) NOT NULL UNIQUE,
    permission_description TEXT,
    permission_category VARCHAR(100),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE role_permissions (
    role_permission_id SERIAL PRIMARY KEY,
    role_id INTEGER NOT NULL REFERENCES roles(role_id),
    permission_id INTEGER NOT NULL REFERENCES permissions(permission_id),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    UNIQUE(role_id, permission_id)
);

CREATE TABLE user_roles (
    user_role_id SERIAL PRIMARY KEY,
    user_id INTEGER NOT NULL REFERENCES users(user_id),
    role_id INTEGER NOT NULL REFERENCES roles(role_id),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    assigned_by INTEGER REFERENCES users(user_id),
    is_primary BOOLEAN DEFAULT FALSE,
    UNIQUE(user_id, role_id)
);

CREATE TABLE audit_logs (
    audit_log_id SERIAL PRIMARY KEY,
    user_id INTEGER REFERENCES users(user_id),
    action_type VARCHAR(50) NOT NULL,
    table_name VARCHAR(100) NOT NULL,
    record_id INTEGER,
    old_values JSONB,
    new_values JSONB,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    ip_address INET,
    user_agent TEXT
);

CREATE INDEX idx_users_organization_id ON users(organization_id);
CREATE INDEX idx_users_department_id ON users(department_id);
CREATE INDEX idx_users_email ON users(email);
CREATE INDEX idx_users_username ON users(username);
CREATE INDEX idx_users_is_active ON users(is_active);
CREATE INDEX idx_departments_organization_id ON departments(organization_id);
CREATE INDEX idx_user_roles_user_id ON user_roles(user_id);
CREATE INDEX idx_user_roles_role_id ON user_roles(role_id);
CREATE INDEX idx_role_permissions_role_id ON role_permissions(role_id);
CREATE INDEX idx_role_permissions_permission_id ON role_permissions(permission_id);
CREATE INDEX idx_audit_logs_user_id ON audit_logs(user_id);
CREATE INDEX idx_audit_logs_table_name ON audit_logs(table_name);
CREATE INDEX idx_audit_logs_created_at ON audit_logs(created_at);
CREATE INDEX idx_audit_logs_action_type ON audit_logs(action_type);

INSERT INTO permissions (permission_name, permission_description, permission_category) VALUES
('USER_CREATE', 'Permission to create new users', 'USER_MANAGEMENT'),
('USER_READ', 'Permission to read user information', 'USER_MANAGEMENT'),
('USER_UPDATE', 'Permission to update user information', 'USER_MANAGEMENT'),
('USER_DELETE', 'Permission to delete users', 'USER_MANAGEMENT'),
('ROLE_CREATE', 'Permission to create new roles', 'ROLE_MANAGEMENT'),
('ROLE_READ', 'Permission to read role information', 'ROLE_MANAGEMENT'),
('ROLE_UPDATE', 'Permission to update role information', 'ROLE_MANAGEMENT'),
('ROLE_DELETE', 'Permission to delete roles', 'ROLE_MANAGEMENT'),
('DEPARTMENT_CREATE', 'Permission to create new departments', 'DEPARTMENT_MANAGEMENT'),
('DEPARTMENT_READ', 'Permission to read department information', 'DEPARTMENT_MANAGEMENT'),
('DEPARTMENT_UPDATE', 'Permission to update department information', 'DEPARTMENT_MANAGEMENT'),
('DEPARTMENT_DELETE', 'Permission to delete departments', 'DEPARTMENT_MANAGEMENT'),
('AUDIT_LOG_READ', 'Permission to read audit logs', 'AUDIT'),
('ORGANIZATION_READ', 'Permission to read organization information', 'ORGANIZATION'),
('ORGANIZATION_UPDATE', 'Permission to update organization information', 'ORGANIZATION');

INSERT INTO roles (role_name, role_description, is_system_role) VALUES
('SYSTEM_ADMINISTRATOR', 'Full system access with all permissions', TRUE),
('ORGANIZATION_ADMIN', 'Organization administrator with broad permissions', TRUE),
('DEPARTMENT_MANAGER', 'Department manager with department-level permissions', FALSE),
('USER_OPERATOR', 'User operator with limited user management permissions', FALSE),
('VIEWER', 'Read-only access to system information', FALSE);

INSERT INTO role_permissions (role_id, permission_id) 
SELECT r.role_id, p.permission_id FROM roles r, permissions p 
WHERE r.role_name = 'SYSTEM_ADMINISTRATOR' AND p.permission_id IS NOT NULL;

INSERT INTO role_permissions (role_id, permission_id)
SELECT r.role_id, p.permission_id FROM roles r, permissions p
WHERE r.role_name = 'ORGANIZATION_ADMIN' AND p.permission_name IN ('USER_CREATE', 'USER_READ', 'USER_UPDATE', 'USER_DELETE', 'ROLE_READ', 'DEPARTMENT_READ', 'DEPARTMENT_CREATE', 'DEPARTMENT_UPDATE', 'AUDIT_LOG_READ', 'ORGANIZATION_READ', 'ORGANIZATION_UPDATE');

INSERT INTO role_permissions (role_id, permission_id)
SELECT r.role_id, p.permission_id FROM roles r, permissions p
WHERE r.role_name = 'DEPARTMENT_MANAGER' AND p.permission_name IN ('USER_READ', 'USER_UPDATE', 'DEPARTMENT_READ', 'AUDIT_LOG_READ');

INSERT INTO role_permissions (role_id, permission_id)
SELECT r.role_id, p.permission_id FROM roles r, permissions p
WHERE r.role_name = 'USER_OPERATOR' AND p.permission_name IN ('USER_CREATE', 'USER_READ', 'USER_UPDATE', 'AUDIT_LOG_READ');

INSERT INTO role_permissions (role_id, permission_id)
SELECT r.role_id, p.permission_id FROM roles r, permissions p
WHERE r.role_name = 'VIEWER' AND p.permission_name IN ('USER_READ', 'ROLE_READ', 'DEPARTMENT_READ', 'ORGANIZATION_READ', 'AUDIT_LOG_READ');

CREATE USER app_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_readonly WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT CONNECT ON DATABASE postgres TO app_admin;
GRANT CONNECT ON DATABASE postgres TO app_user;
GRANT CONNECT ON DATABASE postgres TO app_readonly;

GRANT USAGE ON SCHEMA public TO app_admin;
GRANT USAGE ON SCHEMA public TO app_user;
GRANT USAGE ON SCHEMA public TO app_readonly;

GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA public TO app_admin;
GRANT ALL PRIVILEGES ON ALL SEQUENCES IN SCHEMA public TO app_admin;

GRANT SELECT, INSERT, UPDATE ON organizations TO app_admin;
GRANT SELECT, INSERT, UPDATE ON departments TO app_admin;
GRANT SELECT, INSERT, UPDATE ON users TO app_admin;
GRANT SELECT, INSERT, UPDATE ON roles TO app_admin;
GRANT SELECT, INSERT, UPDATE ON permissions TO app_admin;
GRANT SELECT, INSERT, UPDATE ON role_permissions TO app_admin;
GRANT SELECT, INSERT, UPDATE ON user_roles TO app_admin;
GRANT SELECT, INSERT ON audit_logs TO app_admin;

GRANT SELECT, INSERT, UPDATE ON organizations TO app_user;
GRANT SELECT, INSERT, UPDATE ON departments TO app_user;
GRANT SELECT, INSERT, UPDATE ON users TO app_user;
GRANT SELECT ON roles TO app_user;
GRANT SELECT ON permissions TO app_user;
GRANT SELECT ON role_permissions TO app_user;
GRANT SELECT ON user_roles TO app_user;
GRANT SELECT ON audit_logs TO app_user;

GRANT SELECT ON organizations TO app_readonly;
GRANT SELECT ON departments TO app_readonly;
GRANT SELECT ON users TO app_readonly;
GRANT SELECT ON roles TO app_readonly;
GRANT SELECT ON permissions TO app_readonly;
GRANT SELECT ON role_permissions TO app_readonly;
GRANT SELECT ON user_roles TO app_readonly;
GRANT SELECT ON audit_logs TO app_readonly;

GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO app_admin;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO app_user;
GRANT SELECT ON ALL SEQUENCES IN SCHEMA public TO app_readonly;

ALTER DEFAULT PRIVILEGES IN SCHEMA public GRANT ALL ON TABLES TO app_admin;
ALTER DEFAULT PRIVILEGES IN SCHEMA public GRANT SELECT, INSERT, UPDATE ON TABLES TO app_user;
ALTER DEFAULT PRIVILEGES IN SCHEMA public GRANT SELECT ON TABLES TO app_readonly;