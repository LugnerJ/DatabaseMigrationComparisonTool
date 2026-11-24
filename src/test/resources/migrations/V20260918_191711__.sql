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
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL UNIQUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    description TEXT,
    headquarters_location VARCHAR(500),
    employee_count INTEGER CHECK (employee_count >= 0),
    founding_year INTEGER CHECK (founding_year >= 1800 AND founding_year <= EXTRACT(YEAR FROM CURRENT_DATE))
);

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    organization_id INTEGER NOT NULL REFERENCES organizations(id),
    name VARCHAR(255) NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    budget_allocation NUMERIC(15, 2) CHECK (budget_allocation >= 0),
    head_name VARCHAR(255),
    is_operational BOOLEAN DEFAULT TRUE,
    UNIQUE(organization_id, name)
);

CREATE TABLE users (
    id SERIAL PRIMARY KEY,
    username VARCHAR(100) NOT NULL UNIQUE,
    email VARCHAR(255) NOT NULL UNIQUE,
    full_name VARCHAR(255) NOT NULL,
    password_hash VARCHAR(255),
    organization_id INTEGER NOT NULL REFERENCES organizations(id),
    department_id INTEGER REFERENCES departments(id),
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    last_login TIMESTAMP,
    failed_login_attempts INTEGER DEFAULT 0 CHECK (failed_login_attempts >= 0),
    is_locked BOOLEAN DEFAULT FALSE,
    phone_number VARCHAR(20),
    job_title VARCHAR(100)
);

CREATE TABLE roles (
    id SERIAL PRIMARY KEY,
    role_name VARCHAR(100) NOT NULL UNIQUE,
    description TEXT,
    is_system_role BOOLEAN DEFAULT FALSE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    permission_level INTEGER DEFAULT 1 CHECK (permission_level BETWEEN 1 AND 5)
);

CREATE TABLE permissions (
    id SERIAL PRIMARY KEY,
    permission_code VARCHAR(100) NOT NULL UNIQUE,
    permission_name VARCHAR(255) NOT NULL,
    description TEXT,
    resource_type VARCHAR(100),
    action_type VARCHAR(50),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_deprecated BOOLEAN DEFAULT FALSE
);

CREATE TABLE role_permissions (
    id SERIAL PRIMARY KEY,
    role_id INTEGER NOT NULL REFERENCES roles(id),
    permission_id INTEGER NOT NULL REFERENCES permissions(id),
    granted_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    granted_by_user_id INTEGER REFERENCES users(id),
    UNIQUE(role_id, permission_id)
);

CREATE TABLE user_roles (
    id SERIAL PRIMARY KEY,
    user_id INTEGER NOT NULL REFERENCES users(id),
    role_id INTEGER NOT NULL REFERENCES roles(id),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    assigned_by_user_id INTEGER REFERENCES users(id),
    expires_at TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    UNIQUE(user_id, role_id)
);

CREATE TABLE audit_logs (
    id BIGSERIAL PRIMARY KEY,
    user_id INTEGER REFERENCES users(id),
    action_type VARCHAR(100) NOT NULL,
    table_name VARCHAR(100),
    record_id INTEGER,
    old_values TEXT,
    new_values TEXT,
    ip_address VARCHAR(45),
    user_agent TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    organization_id INTEGER REFERENCES organizations(id),
    severity_level VARCHAR(20) DEFAULT 'INFO' CHECK (severity_level IN ('DEBUG', 'INFO', 'WARNING', 'ERROR', 'CRITICAL'))
);

CREATE INDEX idx_users_organization ON users(organization_id);
CREATE INDEX idx_users_username ON users(username);
CREATE INDEX idx_departments_organization ON departments(organization_id);
CREATE INDEX idx_user_roles_user ON user_roles(user_id);
CREATE INDEX idx_user_roles_role ON user_roles(role_id);
CREATE INDEX idx_role_permissions_role ON role_permissions(role_id);
CREATE INDEX idx_audit_logs_user ON audit_logs(user_id);
CREATE INDEX idx_audit_logs_organization ON audit_logs(organization_id);
CREATE INDEX idx_audit_logs_created_at ON audit_logs(created_at);

CREATE USER app_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_readonly WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT CONNECT ON DATABASE postgres TO app_admin;
GRANT CONNECT ON DATABASE postgres TO app_user;
GRANT CONNECT ON DATABASE postgres TO app_readonly;

GRANT ALL PRIVILEGES ON TABLE organizations TO app_admin;
GRANT ALL PRIVILEGES ON TABLE departments TO app_admin;
GRANT ALL PRIVILEGES ON TABLE users TO app_admin;
GRANT ALL PRIVILEGES ON TABLE roles TO app_admin;
GRANT ALL PRIVILEGES ON TABLE permissions TO app_admin;
GRANT ALL PRIVILEGES ON TABLE role_permissions TO app_admin;
GRANT ALL PRIVILEGES ON TABLE user_roles TO app_admin;
GRANT ALL PRIVILEGES ON TABLE audit_logs TO app_admin;

GRANT ALL PRIVILEGES ON SEQUENCE organizations_id_seq TO app_admin;
GRANT ALL PRIVILEGES ON SEQUENCE departments_id_seq TO app_admin;
GRANT ALL PRIVILEGES ON SEQUENCE users_id_seq TO app_admin;
GRANT ALL PRIVILEGES ON SEQUENCE roles_id_seq TO app_admin;
GRANT ALL PRIVILEGES ON SEQUENCE permissions_id_seq TO app_admin;
GRANT ALL PRIVILEGES ON SEQUENCE role_permissions_id_seq TO app_admin;
GRANT ALL PRIVILEGES ON SEQUENCE user_roles_id_seq TO app_admin;
GRANT ALL PRIVILEGES ON SEQUENCE audit_logs_id_seq TO app_admin;

GRANT SELECT, INSERT, UPDATE ON TABLE organizations TO app_user;
GRANT SELECT, INSERT, UPDATE ON TABLE departments TO app_user;
GRANT SELECT, INSERT, UPDATE ON TABLE users TO app_user;
GRANT SELECT ON TABLE roles TO app_user;
GRANT SELECT ON TABLE permissions TO app_user;
GRANT SELECT ON TABLE role_permissions TO app_user;
GRANT SELECT, INSERT, UPDATE ON TABLE user_roles TO app_user;
GRANT SELECT, INSERT ON TABLE audit_logs TO app_user;

GRANT USAGE ON SEQUENCE organizations_id_seq TO app_user;
GRANT USAGE ON SEQUENCE departments_id_seq TO app_user;
GRANT USAGE ON SEQUENCE users_id_seq TO app_user;
GRANT USAGE ON SEQUENCE user_roles_id_seq TO app_user;
GRANT USAGE ON SEQUENCE audit_logs_id_seq TO app_user;

GRANT SELECT ON TABLE organizations TO app_readonly;
GRANT SELECT ON TABLE departments TO app_readonly;
GRANT SELECT ON TABLE users TO app_readonly;
GRANT SELECT ON TABLE roles TO app_readonly;
GRANT SELECT ON TABLE permissions TO app_readonly;
GRANT SELECT ON TABLE role_permissions TO app_readonly;
GRANT SELECT ON TABLE user_roles TO app_readonly;
GRANT SELECT ON TABLE audit_logs TO app_readonly;

INSERT INTO organizations (name, description, headquarters_location, employee_count, founding_year) VALUES ('TechCorp International', 'Leading technology solutions provider', 'San Francisco, CA', 5000, 2010);
INSERT INTO organizations (name, description, headquarters_location, employee_count, founding_year) VALUES ('FinanceHub Global', 'Premier financial services company', 'New York, NY', 3000, 2005);

INSERT INTO departments (organization_id, name, budget_allocation, head_name, is_operational) VALUES (1, 'Engineering', 2500000.00, 'John Smith', TRUE);
INSERT INTO departments (organization_id, name, budget_allocation, head_name, is_operational) VALUES (1, 'Sales', 1500000.00, 'Sarah Johnson', TRUE);
INSERT INTO departments (organization_id, name, budget_allocation, head_name, is_operational) VALUES (2, 'Risk Management', 1000000.00, 'Michael Chen', TRUE);

INSERT INTO roles (role_name, description, is_system_role, permission_level) VALUES ('Administrator', 'Full system access with all privileges', TRUE, 5);
INSERT INTO roles (role_name, description, is_system_role, permission_level) VALUES ('Manager', 'Management level access to organizational data', FALSE, 4);
INSERT INTO roles (role_name, description, is_system_role, permission_level) VALUES ('Employee', 'Standard employee access level', FALSE, 2);
INSERT INTO roles (role_name, description, is_system_role, permission_level) VALUES ('Viewer', 'Read-only access to selected resources', FALSE, 1);

INSERT INTO permissions (permission_code, permission_name, description, resource_type, action_type) VALUES ('USER_CREATE', 'Create Users', 'Permission to create new user accounts', 'users', 'create');
INSERT INTO permissions (permission_code, permission_name, description, resource_type, action_type) VALUES ('USER_DELETE', 'Delete Users', 'Permission to delete user accounts', 'users', 'delete');
INSERT INTO permissions (permission_code, permission_name, description, resource_type, action_type) VALUES ('USER_UPDATE', 'Update Users', 'Permission to modify user information', 'users', 'update');
INSERT INTO permissions (permission_code, permission_name, description, resource_type, action_type) VALUES ('ROLE_MANAGE', 'Manage Roles', 'Permission to create and modify roles', 'roles', 'manage');
INSERT INTO permissions (permission_code, permission_name, description, resource_type, action_type) VALUES ('AUDIT_VIEW', 'View Audit Logs', 'Permission to access audit trail information', 'audit_logs', 'read');
INSERT INTO permissions (permission_code, permission_name, description, resource_type, action_type) VALUES ('REPORT_GENERATE', 'Generate Reports', 'Permission to create and export reports', 'reports', 'create');

INSERT INTO role_permissions (role_id, permission_id) SELECT r.id, p.id FROM roles r, permissions p WHERE r.role_name = 'Administrator';
INSERT INTO role_permissions (role_id, permission_id) VALUES ((SELECT id FROM roles WHERE role_name = 'Manager'), (SELECT id FROM permissions WHERE permission_code = 'USER_UPDATE'));
INSERT INTO role_permissions (role_id, permission_id) VALUES ((SELECT id FROM roles WHERE role_name = 'Manager'), (SELECT id FROM permissions WHERE permission_code = 'AUDIT_VIEW'));
INSERT INTO role_permissions (role_id, permission_id) VALUES ((SELECT id FROM roles WHERE role_name = 'Manager'), (SELECT id FROM permissions WHERE permission_code = 'REPORT_GENERATE'));
INSERT INTO role_permissions (role_id, permission_id) VALUES ((SELECT id FROM roles WHERE role_name = 'Employee'), (SELECT id FROM permissions WHERE permission_code = 'REPORT_GENERATE'));

INSERT INTO users (username, email, full_name, organization_id, department_id, job_title, is_active) VALUES ('admin_user', 'admin@techcorp.com', 'Administrator User', 1, 1, 'System Administrator', TRUE);
INSERT INTO users (username, email, full_name, organization_id, department_id, job_title, is_active) VALUES ('manager_user', 'manager@techcorp.com', 'Manager User', 1, 1, 'Engineering Manager', TRUE);
INSERT INTO users (username, email, full_name, organization_id, department_id, job_title, is_active) VALUES ('employee_user', 'employee@techcorp.com', 'Employee User', 1, 1, 'Senior Engineer', TRUE);

INSERT INTO user_roles (user_id, role_id, is_active) VALUES ((SELECT id FROM users WHERE username = 'admin_user'), (SELECT id FROM roles WHERE role_name = 'Administrator'), TRUE);
INSERT INTO user_roles (user_id, role_id, is_active) VALUES ((SELECT id FROM users WHERE username = 'manager_user'), (SELECT id FROM roles WHERE role_name = 'Manager'), TRUE);
INSERT INTO user_roles (user_id, role_id, is_active) VALUES ((SELECT id FROM users WHERE username = 'employee_user'), (SELECT id FROM roles WHERE role_name = 'Employee'), TRUE);