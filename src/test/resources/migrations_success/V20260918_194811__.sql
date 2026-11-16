DROP TABLE IF EXISTS audit_logs CASCADE;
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
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL UNIQUE,
    description TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    headquarters_city VARCHAR(100),
    headquarters_country VARCHAR(100),
    registration_number VARCHAR(50) UNIQUE
);

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    organization_id INTEGER NOT NULL REFERENCES organizations(id),
    name VARCHAR(255) NOT NULL,
    description TEXT,
    budget NUMERIC(15, 2) DEFAULT 0.00,
    manager_id INTEGER,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    location VARCHAR(100),
    UNIQUE(organization_id, name)
);

CREATE TABLE users (
    id SERIAL PRIMARY KEY,
    username VARCHAR(100) NOT NULL UNIQUE,
    email VARCHAR(255) NOT NULL UNIQUE,
    password_hash VARCHAR(512) NOT NULL,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    organization_id INTEGER NOT NULL REFERENCES organizations(id),
    department_id INTEGER REFERENCES departments(id),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    last_login TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    is_locked BOOLEAN DEFAULT FALSE,
    failed_login_attempts INTEGER DEFAULT 0,
    profile_picture_url VARCHAR(512)
);

CREATE TABLE roles (
    id SERIAL PRIMARY KEY,
    name VARCHAR(100) NOT NULL UNIQUE,
    description TEXT,
    organization_id INTEGER REFERENCES organizations(id),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_system_role BOOLEAN DEFAULT FALSE
);

CREATE TABLE permissions (
    id SERIAL PRIMARY KEY,
    name VARCHAR(100) NOT NULL UNIQUE,
    description TEXT,
    resource VARCHAR(100),
    action VARCHAR(50),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE role_permissions (
    id SERIAL PRIMARY KEY,
    role_id INTEGER NOT NULL REFERENCES roles(id) ON DELETE CASCADE,
    permission_id INTEGER NOT NULL REFERENCES permissions(id) ON DELETE CASCADE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    UNIQUE(role_id, permission_id)
);

CREATE TABLE user_roles (
    id SERIAL PRIMARY KEY,
    user_id INTEGER NOT NULL REFERENCES users(id) ON DELETE CASCADE,
    role_id INTEGER NOT NULL REFERENCES roles(id) ON DELETE CASCADE,
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    assigned_by INTEGER REFERENCES users(id),
    UNIQUE(user_id, role_id)
);

CREATE TABLE audit_logs (
    id SERIAL PRIMARY KEY,
    user_id INTEGER REFERENCES users(id),
    action VARCHAR(50) NOT NULL,
    table_name VARCHAR(100),
    record_id INTEGER,
    old_values JSON,
    new_values JSON,
    ip_address VARCHAR(45),
    user_agent VARCHAR(512),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    organization_id INTEGER REFERENCES organizations(id),
    severity_level VARCHAR(20) DEFAULT 'INFO'
);

CREATE INDEX idx_users_organization_id ON users(organization_id);
CREATE INDEX idx_users_department_id ON users(department_id);
CREATE INDEX idx_users_is_active ON users(is_active);
CREATE INDEX idx_users_created_at ON users(created_at);
CREATE INDEX idx_departments_organization_id ON departments(organization_id);
CREATE INDEX idx_departments_manager_id ON departments(manager_id);
CREATE INDEX idx_role_permissions_role_id ON role_permissions(role_id);
CREATE INDEX idx_role_permissions_permission_id ON role_permissions(permission_id);
CREATE INDEX idx_user_roles_user_id ON user_roles(user_id);
CREATE INDEX idx_user_roles_role_id ON user_roles(role_id);
CREATE INDEX idx_audit_logs_user_id ON audit_logs(user_id);
CREATE INDEX idx_audit_logs_organization_id ON audit_logs(organization_id);
CREATE INDEX idx_audit_logs_created_at ON audit_logs(created_at);
CREATE INDEX idx_audit_logs_action ON audit_logs(action);

CREATE USER app_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER readonly_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER admin_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT CONNECT ON DATABASE postgres TO app_user;
GRANT CONNECT ON DATABASE postgres TO readonly_user;
GRANT CONNECT ON DATABASE postgres TO admin_user;

GRANT USAGE ON SCHEMA public TO app_user;
GRANT USAGE ON SCHEMA public TO readonly_user;
GRANT USAGE ON SCHEMA public TO admin_user;

GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO app_user;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO readonly_user;
GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA public TO admin_user;

GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO app_user;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO readonly_user;
GRANT ALL PRIVILEGES ON ALL SEQUENCES IN SCHEMA public TO admin_user;

ALTER DEFAULT PRIVILEGES IN SCHEMA public GRANT SELECT, INSERT, UPDATE, DELETE ON TABLES TO app_user;
ALTER DEFAULT PRIVILEGES IN SCHEMA public GRANT SELECT ON TABLES TO readonly_user;
ALTER DEFAULT PRIVILEGES IN SCHEMA public GRANT ALL PRIVILEGES ON TABLES TO admin_user;

ALTER DEFAULT PRIVILEGES IN SCHEMA public GRANT USAGE, SELECT ON SEQUENCES TO app_user;
ALTER DEFAULT PRIVILEGES IN SCHEMA public GRANT USAGE, SELECT ON SEQUENCES TO readonly_user;
ALTER DEFAULT PRIVILEGES IN SCHEMA public GRANT ALL PRIVILEGES ON SEQUENCES TO admin_user;

INSERT INTO organizations (name, description, headquarters_city, headquarters_country, registration_number) VALUES
('TechCorp International', 'Leading technology corporation with global presence', 'San Francisco', 'United States', 'REG-2024-001'),
('GlobalServices Ltd', 'International service provider with multiple offices', 'London', 'United Kingdom', 'REG-2024-002');

INSERT INTO departments (organization_id, name, description, budget, location, is_active) VALUES
(1, 'Engineering', 'Software development and infrastructure', 500000.00, 'San Francisco', TRUE),
(1, 'Sales', 'Sales and business development', 300000.00, 'San Francisco', TRUE),
(1, 'Human Resources', 'HR and recruitment operations', 200000.00, 'San Francisco', TRUE),
(2, 'Operations', 'Day-to-day operations management', 400000.00, 'London', TRUE),
(2, 'Finance', 'Financial operations and accounting', 350000.00, 'London', TRUE);

INSERT INTO roles (name, description, is_system_role) VALUES
('System Administrator', 'Full system access and control', TRUE),
('Organization Admin', 'Administrator for specific organization', FALSE),
('Department Manager', 'Manager of specific department', FALSE),
('Employee', 'Standard employee role', FALSE),
('Guest', 'Limited guest access', FALSE);

INSERT INTO permissions (name, description, resource, action) VALUES
('view_users', 'View user list and details', 'users', 'view'),
('create_users', 'Create new user accounts', 'users', 'create'),
('edit_users', 'Edit user information', 'users', 'edit'),
('delete_users', 'Delete user accounts', 'users', 'delete'),
('view_departments', 'View department information', 'departments', 'view'),
('create_departments', 'Create new departments', 'departments', 'create'),
('edit_departments', 'Edit department information', 'departments', 'edit'),
('delete_departments', 'Delete departments', 'departments', 'delete'),
('view_roles', 'View role definitions', 'roles', 'view'),
('manage_roles', 'Create and modify roles', 'roles', 'manage'),
('view_audit_logs', 'View audit logs', 'audit_logs', 'view'),
('manage_permissions', 'Create and modify permissions', 'permissions', 'manage'),
('export_data', 'Export data from system', 'data', 'export'),
('import_data', 'Import data into system', 'data', 'import');

INSERT INTO role_permissions (role_id, permission_id) SELECT r.id, p.id FROM roles r, permissions p WHERE r.name = 'System Administrator';
INSERT INTO role_permissions (role_id, permission_id) SELECT r.id, p.id FROM roles r, permissions p WHERE r.name = 'Organization Admin' AND p.name IN ('view_users', 'create_users', 'edit_users', 'view_departments', 'view_audit_logs', 'view_roles');

REVOKE ALL ON organizations FROM PUBLIC;
REVOKE ALL ON departments FROM PUBLIC;
REVOKE ALL ON users FROM PUBLIC;
REVOKE ALL ON roles FROM PUBLIC;
REVOKE ALL ON permissions FROM PUBLIC;
REVOKE ALL ON role_permissions FROM PUBLIC;
REVOKE ALL ON user_roles FROM PUBLIC;
REVOKE ALL ON audit_logs FROM PUBLIC;

GRANT SELECT ON organizations TO readonly_user;
GRANT SELECT ON departments TO readonly_user;
GRANT SELECT ON users TO readonly_user;
GRANT SELECT ON roles TO readonly_user;
GRANT SELECT ON permissions TO readonly_user;
GRANT SELECT ON role_permissions TO readonly_user;
GRANT SELECT ON user_roles TO readonly_user;
GRANT SELECT ON audit_logs TO readonly_user;

GRANT SELECT, INSERT, UPDATE ON organizations TO app_user;
GRANT SELECT, INSERT, UPDATE ON departments TO app_user;
GRANT SELECT, INSERT, UPDATE ON users TO app_user;
GRANT SELECT, INSERT ON audit_logs TO app_user;

GRANT ALL ON organizations TO admin_user;
GRANT ALL ON departments TO admin_user;
GRANT ALL ON users TO admin_user;
GRANT ALL ON roles TO admin_user;
GRANT ALL ON permissions TO admin_user;
GRANT ALL ON role_permissions TO admin_user;
GRANT ALL ON user_roles TO admin_user;
GRANT ALL ON audit_logs TO admin_user;