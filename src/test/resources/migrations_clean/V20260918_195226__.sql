DROP TABLE IF EXISTS audit_logs CASCADE;
DROP TABLE IF EXISTS user_roles CASCADE;
DROP TABLE IF EXISTS permissions CASCADE;
DROP TABLE IF EXISTS roles CASCADE;
DROP TABLE IF EXISTS users CASCADE;
DROP TABLE IF EXISTS departments CASCADE;
DROP TABLE IF EXISTS organizations CASCADE;
DROP USER IF EXISTS app_admin;
DROP USER IF EXISTS app_readonly;
DROP USER IF EXISTS app_readwrite;

CREATE TABLE organizations (
  organization_id SERIAL PRIMARY KEY,
  organization_name VARCHAR(255) NOT NULL UNIQUE,
  organization_code VARCHAR(50) NOT NULL UNIQUE,
  founded_date DATE NOT NULL,
  headquarters_address VARCHAR(500),
  contact_email VARCHAR(255) NOT NULL,
  contact_phone VARCHAR(20),
  is_active BOOLEAN NOT NULL DEFAULT TRUE,
  created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE departments (
  department_id SERIAL PRIMARY KEY,
  organization_id INTEGER NOT NULL REFERENCES organizations(organization_id),
  department_name VARCHAR(255) NOT NULL,
  department_code VARCHAR(50) NOT NULL,
  department_description TEXT,
  budget_allocation NUMERIC(15, 2),
  manager_id INTEGER,
  is_active BOOLEAN NOT NULL DEFAULT TRUE,
  created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
  UNIQUE(organization_id, department_code)
);

CREATE TABLE users (
  user_id SERIAL PRIMARY KEY,
  organization_id INTEGER NOT NULL REFERENCES organizations(organization_id),
  department_id INTEGER REFERENCES departments(department_id),
  username VARCHAR(128) NOT NULL UNIQUE,
  email_address VARCHAR(255) NOT NULL UNIQUE,
  first_name VARCHAR(100) NOT NULL,
  last_name VARCHAR(100) NOT NULL,
  phone_number VARCHAR(20),
  employment_status VARCHAR(50) NOT NULL DEFAULT 'ACTIVE',
  last_login_timestamp TIMESTAMP,
  password_hash VARCHAR(255),
  is_account_locked BOOLEAN NOT NULL DEFAULT FALSE,
  failed_login_attempts INTEGER NOT NULL DEFAULT 0,
  account_expiration_date DATE,
  created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE roles (
  role_id SERIAL PRIMARY KEY,
  organization_id INTEGER NOT NULL REFERENCES organizations(organization_id),
  role_name VARCHAR(128) NOT NULL,
  role_description TEXT,
  role_level INTEGER NOT NULL CHECK (role_level > 0 AND role_level <= 10),
  is_system_defined BOOLEAN NOT NULL DEFAULT FALSE,
  is_active BOOLEAN NOT NULL DEFAULT TRUE,
  created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
  UNIQUE(organization_id, role_name)
);

CREATE TABLE permissions (
  permission_id SERIAL PRIMARY KEY,
  permission_name VARCHAR(128) NOT NULL UNIQUE,
  permission_code VARCHAR(100) NOT NULL UNIQUE,
  permission_description TEXT,
  permission_category VARCHAR(100),
  is_system_defined BOOLEAN NOT NULL DEFAULT FALSE,
  is_active BOOLEAN NOT NULL DEFAULT TRUE,
  created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE role_permissions (
  role_permission_id SERIAL PRIMARY KEY,
  role_id INTEGER NOT NULL REFERENCES roles(role_id),
  permission_id INTEGER NOT NULL REFERENCES permissions(permission_id),
  granted_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
  granted_by_user_id INTEGER REFERENCES users(user_id),
  UNIQUE(role_id, permission_id)
);

CREATE TABLE user_roles (
  user_role_id SERIAL PRIMARY KEY,
  user_id INTEGER NOT NULL REFERENCES users(user_id),
  role_id INTEGER NOT NULL REFERENCES roles(role_id),
  assignment_date TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
  assignment_expiration_date DATE,
  assigned_by_user_id INTEGER REFERENCES users(user_id),
  is_assignment_active BOOLEAN NOT NULL DEFAULT TRUE,
  UNIQUE(user_id, role_id)
);

CREATE TABLE audit_logs (
  audit_log_id BIGSERIAL PRIMARY KEY,
  user_id INTEGER REFERENCES users(user_id),
  organization_id INTEGER NOT NULL REFERENCES organizations(organization_id),
  table_name VARCHAR(128) NOT NULL,
  operation_type VARCHAR(50) NOT NULL CHECK (operation_type IN ('INSERT', 'UPDATE', 'DELETE', 'LOGIN', 'LOGOUT', 'PERMISSION_CHANGE')),
  record_id INTEGER,
  old_values TEXT,
  new_values TEXT,
  change_timestamp TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
  ip_address VARCHAR(45),
  user_agent TEXT,
  is_successful BOOLEAN NOT NULL DEFAULT TRUE
);

CREATE INDEX idx_users_organization ON users(organization_id);
CREATE INDEX idx_users_department ON users(department_id);
CREATE INDEX idx_users_email ON users(email_address);
CREATE INDEX idx_departments_organization ON departments(organization_id);
CREATE INDEX idx_roles_organization ON roles(organization_id);
CREATE INDEX idx_user_roles_user ON user_roles(user_id);
CREATE INDEX idx_user_roles_role ON user_roles(role_id);
CREATE INDEX idx_role_permissions_role ON role_permissions(role_id);
CREATE INDEX idx_role_permissions_permission ON role_permissions(permission_id);
CREATE INDEX idx_audit_logs_user ON audit_logs(user_id);
CREATE INDEX idx_audit_logs_organization ON audit_logs(organization_id);
CREATE INDEX idx_audit_logs_timestamp ON audit_logs(change_timestamp);
CREATE INDEX idx_audit_logs_operation ON audit_logs(operation_type);

CREATE USER app_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_readonly WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_readwrite WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT CONNECT ON DATABASE postgres TO app_admin;
GRANT CONNECT ON DATABASE postgres TO app_readonly;
GRANT CONNECT ON DATABASE postgres TO app_readwrite;

GRANT USAGE ON SCHEMA public TO app_admin;
GRANT USAGE ON SCHEMA public TO app_readonly;
GRANT USAGE ON SCHEMA public TO app_readwrite;

GRANT SELECT, INSERT, UPDATE, DELETE ON organizations TO app_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON departments TO app_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON users TO app_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON roles TO app_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON permissions TO app_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON role_permissions TO app_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON user_roles TO app_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON audit_logs TO app_admin;

GRANT SELECT ON organizations TO app_readonly;
GRANT SELECT ON departments TO app_readonly;
GRANT SELECT ON users TO app_readonly;
GRANT SELECT ON roles TO app_readonly;
GRANT SELECT ON permissions TO app_readonly;
GRANT SELECT ON role_permissions TO app_readonly;
GRANT SELECT ON user_roles TO app_readonly;
GRANT SELECT ON audit_logs TO app_readonly;

GRANT SELECT, INSERT, UPDATE ON organizations TO app_readwrite;
GRANT SELECT, INSERT, UPDATE ON departments TO app_readwrite;
GRANT SELECT, INSERT, UPDATE ON users TO app_readwrite;
GRANT SELECT, INSERT, UPDATE ON roles TO app_readwrite;
GRANT SELECT, INSERT, UPDATE ON permissions TO app_readwrite;
GRANT SELECT, INSERT, UPDATE ON role_permissions TO app_readwrite;
GRANT SELECT, INSERT, UPDATE ON user_roles TO app_readwrite;
GRANT SELECT, INSERT ON audit_logs TO app_readwrite;

GRANT USAGE, SELECT ON SEQUENCE organizations_organization_id_seq TO app_admin;
GRANT USAGE, SELECT ON SEQUENCE departments_department_id_seq TO app_admin;
GRANT USAGE, SELECT ON SEQUENCE users_user_id_seq TO app_admin;
GRANT USAGE, SELECT ON SEQUENCE roles_role_id_seq TO app_admin;
GRANT USAGE, SELECT ON SEQUENCE permissions_permission_id_seq TO app_admin;
GRANT USAGE, SELECT ON SEQUENCE role_permissions_role_permission_id_seq TO app_admin;
GRANT USAGE, SELECT ON SEQUENCE user_roles_user_role_id_seq TO app_admin;
GRANT USAGE, SELECT ON SEQUENCE audit_logs_audit_log_id_seq TO app_admin;

GRANT USAGE, SELECT ON SEQUENCE organizations_organization_id_seq TO app_readwrite;
GRANT USAGE, SELECT ON SEQUENCE departments_department_id_seq TO app_readwrite;
GRANT USAGE, SELECT ON SEQUENCE users_user_id_seq TO app_readwrite;
GRANT USAGE, SELECT ON SEQUENCE roles_role_id_seq TO app_readwrite;
GRANT USAGE, SELECT ON SEQUENCE permissions_permission_id_seq TO app_readwrite;
GRANT USAGE, SELECT ON SEQUENCE role_permissions_role_permission_id_seq TO app_readwrite;
GRANT USAGE, SELECT ON SEQUENCE user_roles_user_role_id_seq TO app_readwrite;
GRANT USAGE, SELECT ON SEQUENCE audit_logs_audit_log_id_seq TO app_readwrite;

INSERT INTO permissions (permission_name, permission_code, permission_description, permission_category, is_system_defined, is_active) VALUES
('Create User', 'USER_CREATE', 'Permission to create new users in the system', 'USER_MANAGEMENT', TRUE, TRUE),
('Read User', 'USER_READ', 'Permission to view user information', 'USER_MANAGEMENT', TRUE, TRUE),
('Update User', 'USER_UPDATE', 'Permission to modify existing user information', 'USER_MANAGEMENT', TRUE, TRUE),
('Delete User', 'USER_DELETE', 'Permission to remove users from the system', 'USER_MANAGEMENT', TRUE, TRUE),
('Create Role', 'ROLE_CREATE', 'Permission to create new roles', 'ROLE_MANAGEMENT', TRUE, TRUE),
('Read Role', 'ROLE_READ', 'Permission to view role definitions', 'ROLE_MANAGEMENT', TRUE, TRUE),
('Update Role', 'ROLE_UPDATE', 'Permission to modify existing roles', 'ROLE_MANAGEMENT', TRUE, TRUE),
('Delete Role', 'ROLE_DELETE', 'Permission to remove roles from the system', 'ROLE_MANAGEMENT', TRUE, TRUE),
('Manage Permissions', 'PERMISSION_MANAGE', 'Permission to assign and revoke permissions', 'PERMISSION_MANAGEMENT', TRUE, TRUE),
('View Audit Logs', 'AUDIT_VIEW', 'Permission to access audit logs', 'AUDIT_MANAGEMENT', TRUE, TRUE);