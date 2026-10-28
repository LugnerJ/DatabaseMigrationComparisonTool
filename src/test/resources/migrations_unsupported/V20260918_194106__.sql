DROP TABLE IF EXISTS audit_log CASCADE;
DROP TABLE IF EXISTS user_roles CASCADE;
DROP TABLE IF EXISTS role_permissions CASCADE;
DROP TABLE IF EXISTS permissions CASCADE;
DROP TABLE IF EXISTS roles CASCADE;
DROP TABLE IF EXISTS users CASCADE;
DROP TABLE IF EXISTS departments CASCADE;
DROP TABLE IF EXISTS organizations CASCADE;
DROP USER IF EXISTS app_user;
DROP USER IF EXISTS readonly_user;
DROP USER IF EXISTS admin_user;

CREATE TABLE organizations (
  organization_id SERIAL PRIMARY KEY,
  organization_name VARCHAR(255) NOT NULL UNIQUE,
  organization_code VARCHAR(50) NOT NULL UNIQUE,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  is_active BOOLEAN DEFAULT TRUE,
  description TEXT,
  country VARCHAR(100),
  timezone VARCHAR(50) DEFAULT 'UTC'
);

CREATE TABLE departments (
  department_id SERIAL PRIMARY KEY,
  organization_id INTEGER NOT NULL REFERENCES organizations(organization_id),
  department_name VARCHAR(255) NOT NULL,
  department_code VARCHAR(50) NOT NULL,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  is_active BOOLEAN DEFAULT TRUE,
  description TEXT,
  budget NUMERIC(15, 2) DEFAULT 0.00,
  UNIQUE(organization_id, department_code)
);

CREATE TABLE users (
  user_id SERIAL PRIMARY KEY,
  organization_id INTEGER NOT NULL REFERENCES organizations(organization_id),
  department_id INTEGER REFERENCES departments(department_id),
  username VARCHAR(100) NOT NULL UNIQUE,
  email VARCHAR(255) NOT NULL UNIQUE,
  password_hash VARCHAR(255) NOT NULL,
  first_name VARCHAR(100),
  last_name VARCHAR(100),
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  last_login TIMESTAMP,
  is_active BOOLEAN DEFAULT TRUE,
  is_verified BOOLEAN DEFAULT FALSE,
  phone_number VARCHAR(20),
  employee_id VARCHAR(50),
  job_title VARCHAR(100)
);

CREATE TABLE roles (
  role_id SERIAL PRIMARY KEY,
  organization_id INTEGER NOT NULL REFERENCES organizations(organization_id),
  role_name VARCHAR(100) NOT NULL,
  role_description TEXT,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  is_system_role BOOLEAN DEFAULT FALSE,
  is_active BOOLEAN DEFAULT TRUE,
  UNIQUE(organization_id, role_name)
);

CREATE TABLE permissions (
  permission_id SERIAL PRIMARY KEY,
  permission_code VARCHAR(100) NOT NULL UNIQUE,
  permission_name VARCHAR(255) NOT NULL,
  permission_description TEXT,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  resource_type VARCHAR(50),
  action_type VARCHAR(50)
);

CREATE TABLE role_permissions (
  role_permission_id SERIAL PRIMARY KEY,
  role_id INTEGER NOT NULL REFERENCES roles(role_id),
  permission_id INTEGER NOT NULL REFERENCES permissions(permission_id),
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  granted_by INTEGER REFERENCES users(user_id),
  UNIQUE(role_id, permission_id)
);

CREATE TABLE user_roles (
  user_role_id SERIAL PRIMARY KEY,
  user_id INTEGER NOT NULL REFERENCES users(user_id),
  role_id INTEGER NOT NULL REFERENCES roles(role_id),
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  assigned_by INTEGER REFERENCES users(user_id),
  is_active BOOLEAN DEFAULT TRUE,
  UNIQUE(user_id, role_id)
);

CREATE TABLE audit_log (
  audit_id SERIAL PRIMARY KEY,
  user_id INTEGER REFERENCES users(user_id),
  action_type VARCHAR(100) NOT NULL,
  table_name VARCHAR(100) NOT NULL,
  record_id INTEGER,
  old_values JSONB,
  new_values JSONB,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  ip_address VARCHAR(45),
  user_agent TEXT,
  status VARCHAR(20) DEFAULT 'SUCCESS'
);

CREATE INDEX idx_users_organization_id ON users(organization_id);
CREATE INDEX idx_users_department_id ON users(department_id);
CREATE INDEX idx_users_username ON users(username);
CREATE INDEX idx_users_email ON users(email);
CREATE INDEX idx_users_created_at ON users(created_at);
CREATE INDEX idx_departments_organization_id ON departments(organization_id);
CREATE INDEX idx_roles_organization_id ON roles(organization_id);
CREATE INDEX idx_user_roles_user_id ON user_roles(user_id);
CREATE INDEX idx_user_roles_role_id ON user_roles(role_id);
CREATE INDEX idx_role_permissions_role_id ON role_permissions(role_id);
CREATE INDEX idx_role_permissions_permission_id ON role_permissions(permission_id);
CREATE INDEX idx_audit_log_user_id ON audit_log(user_id);
CREATE INDEX idx_audit_log_table_name ON audit_log(table_name);
CREATE INDEX idx_audit_log_created_at ON audit_log(created_at);

CREATE USER app_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER readonly_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER admin_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT USAGE ON SCHEMA public TO app_user, readonly_user, admin_user;

GRANT SELECT, INSERT, UPDATE ON organizations TO app_user;
GRANT SELECT, INSERT, UPDATE ON departments TO app_user;
GRANT SELECT, INSERT, UPDATE ON users TO app_user;
GRANT SELECT, INSERT, UPDATE ON roles TO app_user;
GRANT SELECT, INSERT, UPDATE ON permissions TO app_user;
GRANT SELECT, INSERT, UPDATE ON user_roles TO app_user;
GRANT SELECT, INSERT, UPDATE ON role_permissions TO app_user;
GRANT SELECT, INSERT ON audit_log TO app_user;

GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO app_user;

GRANT SELECT ON organizations TO readonly_user;
GRANT SELECT ON departments TO readonly_user;
GRANT SELECT ON users TO readonly_user;
GRANT SELECT ON roles TO readonly_user;
GRANT SELECT ON permissions TO readonly_user;
GRANT SELECT ON user_roles TO readonly_user;
GRANT SELECT ON role_permissions TO readonly_user;
GRANT SELECT ON audit_log TO readonly_user;

GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA public TO admin_user;
GRANT ALL PRIVILEGES ON ALL SEQUENCES IN SCHEMA public TO admin_user;

ALTER DEFAULT PRIVILEGES IN SCHEMA public GRANT SELECT, INSERT, UPDATE ON TABLES TO app_user;
ALTER DEFAULT PRIVILEGES IN SCHEMA public GRANT USAGE ON SEQUENCES TO app_user;
ALTER DEFAULT PRIVILEGES IN SCHEMA public GRANT SELECT ON TABLES TO readonly_user;

INSERT INTO organizations (organization_name, organization_code, description, country, timezone) VALUES
  ('Global Tech Solutions', 'GTS', 'Leading technology solutions provider', 'USA', 'America/New_York'),
  ('European Innovations', 'EI', 'European innovation hub', 'Germany', 'Europe/Berlin'),
  ('Asia Pacific Services', 'APS', 'Asia Pacific regional services', 'Singapore', 'Asia/Singapore');

INSERT INTO departments (organization_id, department_name, department_code, description, budget) VALUES
  (1, 'Software Development', 'SD', 'Core development team', 500000.00),
  (1, 'Quality Assurance', 'QA', 'Testing and quality assurance', 250000.00),
  (1, 'Operations', 'OPS', 'Operations and infrastructure', 300000.00),
  (2, 'Research and Development', 'RD', 'Innovation research', 400000.00),
  (2, 'Marketing', 'MKT', 'Marketing and communications', 200000.00),
  (3, 'Customer Support', 'CS', 'Customer support services', 350000.00);

INSERT INTO permissions (permission_code, permission_name, permission_description, resource_type, action_type) VALUES
  ('USERS_VIEW', 'View Users', 'Permission to view user records', 'USERS', 'READ'),
  ('USERS_CREATE', 'Create Users', 'Permission to create new user accounts', 'USERS', 'CREATE'),
  ('USERS_EDIT', 'Edit Users', 'Permission to modify user records', 'USERS', 'UPDATE'),
  ('USERS_DELETE', 'Delete Users', 'Permission to delete user accounts', 'USERS', 'DELETE'),
  ('ROLES_VIEW', 'View Roles', 'Permission to view role information', 'ROLES', 'READ'),
  ('ROLES_MANAGE', 'Manage Roles', 'Permission to create and modify roles', 'ROLES', 'UPDATE'),
  ('PERMISSIONS_VIEW', 'View Permissions', 'Permission to view system permissions', 'PERMISSIONS', 'READ'),
  ('AUDIT_VIEW', 'View Audit Log', 'Permission to view audit logs', 'AUDIT', 'READ'),
  ('DEPARTMENTS_VIEW', 'View Departments', 'Permission to view departments', 'DEPARTMENTS', 'READ'),
  ('DEPARTMENTS_MANAGE', 'Manage Departments', 'Permission to manage departments', 'DEPARTMENTS', 'UPDATE'),
  ('ORGANIZATIONS_VIEW', 'View Organizations', 'Permission to view organizations', 'ORGANIZATIONS', 'READ'),
  ('ORGANIZATIONS_MANAGE', 'Manage Organizations', 'Permission to manage organizations', 'ORGANIZATIONS', 'UPDATE'),
  ('REPORTS_GENERATE', 'Generate Reports', 'Permission to generate reports', 'REPORTS', 'CREATE'),
  ('SETTINGS_MANAGE', 'Manage Settings', 'Permission to manage system settings', 'SETTINGS', 'UPDATE');

INSERT INTO roles (organization_id, role_name, role_description, is_system_role, is_active) VALUES
  (1, 'System Administrator', 'Full system access', TRUE, TRUE),
  (1, 'Organization Administrator', 'Organization-level administration', FALSE, TRUE),
  (1, 'Department Manager', 'Department management access', FALSE, TRUE),
  (1, 'User Manager', 'User account management', FALSE, TRUE),
  (1, 'Analyst', 'Data analysis and reporting', FALSE, TRUE),
  (1, 'Viewer', 'Read-only access', FALSE, TRUE),
  (2, 'System Administrator', 'Full system access', TRUE, TRUE),
  (2, 'Organization Administrator', 'Organization-level administration', FALSE, TRUE),
  (3, 'System Administrator', 'Full system access', TRUE, TRUE),
  (3, 'Organization Administrator', 'Organization-level administration', FALSE, TRUE);

INSERT INTO role_permissions (role_id, permission_id) 
SELECT r.role_id, p.permission_id 
FROM roles r, permissions p 
WHERE r.role_name = 'System Administrator' AND p.permission_code IN (
  'USERS_VIEW', 'USERS_CREATE', 'USERS_EDIT', 'USERS_DELETE',
  'ROLES_VIEW', 'ROLES_MANAGE', 'PERMISSIONS_VIEW', 'AUDIT_VIEW',
  'DEPARTMENTS_VIEW', 'DEPARTMENTS_MANAGE', 'ORGANIZATIONS_VIEW',
  'ORGANIZATIONS_MANAGE', 'REPORTS_GENERATE', 'SETTINGS_MANAGE'
);

INSERT INTO role_permissions (role_id, permission_id)
SELECT r.role_id, p.permission_id
FROM roles r, permissions p
WHERE r.role_name = 'Organization Administrator' AND p.permission_code IN (
  'USERS_VIEW', 'USERS_CREATE', 'USERS_EDIT', 'ROLES_VIEW',
  'DEPARTMENTS_VIEW', 'DEPARTMENTS_MANAGE', 'AUDIT_VIEW', 'REPORTS_GENERATE'
);

INSERT INTO role_permissions (role_id, permission_id)
SELECT r.role_id, p.permission_id
FROM roles r, permissions p
WHERE r.role_name = 'Department Manager' AND p.permission_code IN (
  'USERS_VIEW', 'DEPARTMENTS_VIEW', 'AUDIT_VIEW', 'REPORTS_GENERATE'
);

INSERT INTO role_permissions (role_id, permission_id)
SELECT r.role_id, p.permission_id
FROM roles r, permissions p
WHERE r.role_name = 'Analyst' AND p.permission_code IN (
  'USERS_VIEW', 'DEPARTMENTS_VIEW', 'AUDIT_VIEW', 'REPORTS_GENERATE', 'ORGANIZATIONS_VIEW'
);

INSERT INTO role_permissions (role_id, permission_id)
SELECT r.role_id, p.permission_id
FROM roles r, permissions p
WHERE r.role_name = 'Viewer' AND p.permission_code IN (
  'USERS_VIEW', 'DEPARTMENTS_VIEW', 'ORGANIZATIONS_VIEW'
);

REVOKE ALL PRIVILEGES ON ALL TABLES IN SCHEMA public FROM PUBLIC;
REVOKE ALL PRIVILEGES ON ALL SEQUENCES IN SCHEMA public FROM PUBLIC;