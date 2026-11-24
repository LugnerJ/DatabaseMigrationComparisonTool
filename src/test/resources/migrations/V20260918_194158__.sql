DROP TABLE IF EXISTS audit_logs CASCADE;
DROP TABLE IF EXISTS user_roles CASCADE;
DROP TABLE IF EXISTS role_permissions CASCADE;
DROP TABLE IF EXISTS permissions CASCADE;
DROP TABLE IF EXISTS roles CASCADE;
DROP TABLE IF EXISTS users CASCADE;
DROP TABLE IF EXISTS departments CASCADE;
DROP USER IF EXISTS migration_admin;
DROP USER IF EXISTS app_readonly;
DROP USER IF EXISTS app_readwrite;

CREATE USER migration_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_readonly WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_readwrite WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE departments (
  id SERIAL PRIMARY KEY,
  name VARCHAR(255) NOT NULL UNIQUE,
  description TEXT,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  is_active BOOLEAN DEFAULT TRUE,
  budget_allocation NUMERIC(15, 2) DEFAULT 0.00
);

CREATE TABLE users (
  id SERIAL PRIMARY KEY,
  username VARCHAR(100) NOT NULL UNIQUE,
  email VARCHAR(255) NOT NULL UNIQUE,
  first_name VARCHAR(100),
  last_name VARCHAR(100),
  department_id INTEGER REFERENCES departments(id) ON DELETE RESTRICT,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  last_login TIMESTAMP,
  is_active BOOLEAN DEFAULT TRUE,
  login_attempts INTEGER DEFAULT 0,
  account_locked_until TIMESTAMP
);

CREATE TABLE roles (
  id SERIAL PRIMARY KEY,
  role_name VARCHAR(100) NOT NULL UNIQUE,
  description TEXT,
  hierarchy_level INTEGER NOT NULL CHECK (hierarchy_level > 0 AND hierarchy_level <= 10),
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  is_system_role BOOLEAN DEFAULT FALSE
);

CREATE TABLE permissions (
  id SERIAL PRIMARY KEY,
  permission_code VARCHAR(100) NOT NULL UNIQUE,
  permission_name VARCHAR(255) NOT NULL,
  description TEXT,
  resource_type VARCHAR(100) NOT NULL,
  action_type VARCHAR(50) NOT NULL,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE role_permissions (
  id SERIAL PRIMARY KEY,
  role_id INTEGER NOT NULL REFERENCES roles(id) ON DELETE RESTRICT,
  permission_id INTEGER NOT NULL REFERENCES permissions(id) ON DELETE RESTRICT,
  granted_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  granted_by_user_id INTEGER REFERENCES users(id) ON DELETE SET NULL,
  UNIQUE(role_id, permission_id)
);

CREATE TABLE user_roles (
  id SERIAL PRIMARY KEY,
  user_id INTEGER NOT NULL REFERENCES users(id) ON DELETE RESTRICT,
  role_id INTEGER NOT NULL REFERENCES roles(id) ON DELETE RESTRICT,
  assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  assigned_by_user_id INTEGER REFERENCES users(id) ON DELETE SET NULL,
  expires_at TIMESTAMP,
  is_active BOOLEAN DEFAULT TRUE,
  UNIQUE(user_id, role_id)
);

CREATE TABLE audit_logs (
  id BIGSERIAL PRIMARY KEY,
  user_id INTEGER REFERENCES users(id) ON DELETE SET NULL,
  entity_type VARCHAR(100) NOT NULL,
  entity_id INTEGER NOT NULL,
  action_type VARCHAR(50) NOT NULL,
  old_values JSONB,
  new_values JSONB,
  ip_address VARCHAR(45),
  user_agent TEXT,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  operation_status VARCHAR(20) DEFAULT 'SUCCESS',
  error_message TEXT
);

CREATE INDEX idx_users_department_id ON users(department_id);
CREATE INDEX idx_users_email ON users(email);
CREATE INDEX idx_users_username ON users(username);
CREATE INDEX idx_users_is_active ON users(is_active);
CREATE INDEX idx_user_roles_user_id ON user_roles(user_id);
CREATE INDEX idx_user_roles_role_id ON user_roles(role_id);
CREATE INDEX idx_user_roles_expires_at ON user_roles(expires_at);
CREATE INDEX idx_role_permissions_role_id ON role_permissions(role_id);
CREATE INDEX idx_role_permissions_permission_id ON role_permissions(permission_id);
CREATE INDEX idx_audit_logs_user_id ON audit_logs(user_id);
CREATE INDEX idx_audit_logs_entity_type ON audit_logs(entity_type);
CREATE INDEX idx_audit_logs_created_at ON audit_logs(created_at);
CREATE INDEX idx_audit_logs_action_type ON audit_logs(action_type);
CREATE INDEX idx_departments_is_active ON departments(is_active);

GRANT CONNECT ON DATABASE postgres TO migration_admin;
GRANT USAGE ON SCHEMA public TO migration_admin;
GRANT USAGE ON SCHEMA public TO app_readonly;
GRANT USAGE ON SCHEMA public TO app_readwrite;

GRANT SELECT ON departments TO app_readonly;
GRANT SELECT ON users TO app_readonly;
GRANT SELECT ON roles TO app_readonly;
GRANT SELECT ON permissions TO app_readonly;
GRANT SELECT ON role_permissions TO app_readonly;
GRANT SELECT ON user_roles TO app_readonly;
GRANT SELECT ON audit_logs TO app_readonly;

GRANT SELECT, INSERT, UPDATE ON departments TO app_readwrite;
GRANT SELECT, INSERT, UPDATE ON users TO app_readwrite;
GRANT SELECT, INSERT, UPDATE ON roles TO app_readwrite;
GRANT SELECT, INSERT, UPDATE ON permissions TO app_readwrite;
GRANT SELECT, INSERT, UPDATE ON role_permissions TO app_readwrite;
GRANT SELECT, INSERT, UPDATE ON user_roles TO app_readwrite;
GRANT SELECT, INSERT ON audit_logs TO app_readwrite;

GRANT USAGE, SELECT ON SEQUENCE departments_id_seq TO app_readwrite;
GRANT USAGE, SELECT ON SEQUENCE users_id_seq TO app_readwrite;
GRANT USAGE, SELECT ON SEQUENCE roles_id_seq TO app_readwrite;
GRANT USAGE, SELECT ON SEQUENCE permissions_id_seq TO app_readwrite;
GRANT USAGE, SELECT ON SEQUENCE role_permissions_id_seq TO app_readwrite;
GRANT USAGE, SELECT ON SEQUENCE user_roles_id_seq TO app_readwrite;
GRANT USAGE, SELECT ON SEQUENCE audit_logs_id_seq TO app_readwrite;

GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA public TO migration_admin;
GRANT ALL PRIVILEGES ON ALL SEQUENCES IN SCHEMA public TO migration_admin;

INSERT INTO departments (name, description, budget_allocation) VALUES ('Engineering', 'Software Development and Infrastructure', 500000.00);
INSERT INTO departments (name, description, budget_allocation) VALUES ('Sales', 'Sales and Business Development', 300000.00);
INSERT INTO departments (name, description, budget_allocation) VALUES ('Human Resources', 'HR and Recruitment', 150000.00);

INSERT INTO roles (role_name, description, hierarchy_level, is_system_role) VALUES ('Super Administrator', 'Full system access with all permissions', 1, TRUE);
INSERT INTO roles (role_name, description, hierarchy_level, is_system_role) VALUES ('Administrator', 'Administrative access with limited system configuration', 2, TRUE);
INSERT INTO roles (role_name, description, hierarchy_level, is_system_role) VALUES ('Department Manager', 'Can manage department and team members', 5, FALSE);
INSERT INTO roles (role_name, description, hierarchy_level, is_system_role) VALUES ('Regular User', 'Standard user access to application features', 8, FALSE);

INSERT INTO permissions (permission_code, permission_name, description, resource_type, action_type) VALUES ('PERM_USER_CREATE', 'Create User', 'Permission to create new users in the system', 'USER', 'CREATE');
INSERT INTO permissions (permission_code, permission_name, description, resource_type, action_type) VALUES ('PERM_USER_READ', 'Read User', 'Permission to view user information', 'USER', 'READ');
INSERT INTO permissions (permission_code, permission_name, description, resource_type, action_type) VALUES ('PERM_USER_UPDATE', 'Update User', 'Permission to modify user information', 'USER', 'UPDATE');
INSERT INTO permissions (permission_code, permission_name, description, resource_type, action_type) VALUES ('PERM_USER_DELETE', 'Delete User', 'Permission to delete users from the system', 'USER', 'DELETE');
INSERT INTO permissions (permission_code, permission_name, description, resource_type, action_type) VALUES ('PERM_ROLE_MANAGE', 'Manage Roles', 'Permission to create and modify roles', 'ROLE', 'WRITE');
INSERT INTO permissions (permission_code, permission_name, description, resource_type, action_type) VALUES ('PERM_AUDIT_VIEW', 'View Audit Logs', 'Permission to access audit logs and historical data', 'AUDIT', 'READ');
INSERT INTO permissions (permission_code, permission_name, description, resource_type, action_type) VALUES ('PERM_DEPT_MANAGE', 'Manage Departments', 'Permission to manage department settings and budgets', 'DEPARTMENT', 'WRITE');

INSERT INTO role_permissions (role_id, permission_id) SELECT r.id, p.id FROM roles r, permissions p WHERE r.role_name = 'Super Administrator' AND p.permission_code IN ('PERM_USER_CREATE', 'PERM_USER_READ', 'PERM_USER_UPDATE', 'PERM_USER_DELETE', 'PERM_ROLE_MANAGE', 'PERM_AUDIT_VIEW', 'PERM_DEPT_MANAGE');
INSERT INTO role_permissions (role_id, permission_id) SELECT r.id, p.id FROM roles r, permissions p WHERE r.role_name = 'Administrator' AND p.permission_code IN ('PERM_USER_READ', 'PERM_USER_UPDATE', 'PERM_AUDIT_VIEW', 'PERM_DEPT_MANAGE');
INSERT INTO role_permissions (role_id, permission_id) SELECT r.id, p.id FROM roles r, permissions p WHERE r.role_name = 'Department Manager' AND p.permission_code IN ('PERM_USER_READ', 'PERM_AUDIT_VIEW');
INSERT INTO role_permissions (role_id, permission_id) SELECT r.id, p.id FROM roles r, permissions p WHERE r.role_name = 'Regular User' AND p.permission_code IN ('PERM_USER_READ');