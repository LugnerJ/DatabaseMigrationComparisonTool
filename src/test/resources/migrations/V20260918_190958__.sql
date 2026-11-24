DROP TABLE IF EXISTS audit_log CASCADE;
DROP TABLE IF EXISTS user_roles CASCADE;
DROP TABLE IF EXISTS role_permissions CASCADE;
DROP TABLE IF EXISTS permissions CASCADE;
DROP TABLE IF EXISTS roles CASCADE;
DROP TABLE IF EXISTS users CASCADE;
DROP TABLE IF EXISTS departments CASCADE;
DROP TABLE IF EXISTS organization CASCADE;
DROP USER IF EXISTS app_admin;
DROP USER IF EXISTS app_user;
DROP USER IF EXISTS app_readonly;

CREATE TABLE organization (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL UNIQUE,
    description TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    organization_id INTEGER NOT NULL REFERENCES organization(id),
    name VARCHAR(255) NOT NULL,
    description TEXT,
    budget NUMERIC(15, 2) DEFAULT 0.00,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    UNIQUE(organization_id, name)
);

CREATE TABLE users (
    id SERIAL PRIMARY KEY,
    department_id INTEGER NOT NULL REFERENCES departments(id),
    username VARCHAR(100) NOT NULL UNIQUE,
    email VARCHAR(255) NOT NULL UNIQUE,
    full_name VARCHAR(255) NOT NULL,
    password_hash VARCHAR(255),
    is_active BOOLEAN DEFAULT TRUE,
    last_login TIMESTAMP,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    failed_login_attempts INTEGER DEFAULT 0,
    account_locked BOOLEAN DEFAULT FALSE
);

CREATE TABLE roles (
    id SERIAL PRIMARY KEY,
    organization_id INTEGER NOT NULL REFERENCES organization(id),
    role_name VARCHAR(100) NOT NULL,
    description TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_system_role BOOLEAN DEFAULT FALSE,
    UNIQUE(organization_id, role_name)
);

CREATE TABLE permissions (
    id SERIAL PRIMARY KEY,
    permission_code VARCHAR(100) NOT NULL UNIQUE,
    description TEXT,
    resource_type VARCHAR(100) NOT NULL,
    action_type VARCHAR(50) NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_system_permission BOOLEAN DEFAULT FALSE
);

CREATE TABLE role_permissions (
    id SERIAL PRIMARY KEY,
    role_id INTEGER NOT NULL REFERENCES roles(id),
    permission_id INTEGER NOT NULL REFERENCES permissions(id),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    granted_by INTEGER REFERENCES users(id),
    UNIQUE(role_id, permission_id)
);

CREATE TABLE user_roles (
    id SERIAL PRIMARY KEY,
    user_id INTEGER NOT NULL REFERENCES users(id),
    role_id INTEGER NOT NULL REFERENCES roles(id),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    assigned_by INTEGER REFERENCES users(id),
    UNIQUE(user_id, role_id)
);

CREATE TABLE audit_log (
    id BIGSERIAL PRIMARY KEY,
    user_id INTEGER REFERENCES users(id),
    action_type VARCHAR(100) NOT NULL,
    resource_type VARCHAR(100) NOT NULL,
    resource_id INTEGER,
    old_value TEXT,
    new_value TEXT,
    ip_address VARCHAR(50),
    user_agent TEXT,
    status VARCHAR(50) DEFAULT 'SUCCESS',
    error_message TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    duration_ms INTEGER
);

CREATE INDEX idx_audit_log_user_id ON audit_log(user_id);
CREATE INDEX idx_audit_log_created_at ON audit_log(created_at);
CREATE INDEX idx_audit_log_action_type ON audit_log(action_type);
CREATE INDEX idx_users_department_id ON users(department_id);
CREATE INDEX idx_users_email ON users(email);
CREATE INDEX idx_departments_organization_id ON departments(organization_id);
CREATE INDEX idx_roles_organization_id ON roles(organization_id);
CREATE INDEX idx_role_permissions_role_id ON role_permissions(role_id);
CREATE INDEX idx_role_permissions_permission_id ON role_permissions(permission_id);
CREATE INDEX idx_user_roles_user_id ON user_roles(user_id);
CREATE INDEX idx_user_roles_role_id ON user_roles(role_id);

CREATE USER app_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_readonly WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT CONNECT ON DATABASE postgres TO app_admin;
GRANT CONNECT ON DATABASE postgres TO app_user;
GRANT CONNECT ON DATABASE postgres TO app_readonly;

GRANT USAGE ON SCHEMA public TO app_admin;
GRANT USAGE ON SCHEMA public TO app_user;
GRANT USAGE ON SCHEMA public TO app_readonly;

GRANT ALL PRIVILEGES ON TABLE organization TO app_admin;
GRANT ALL PRIVILEGES ON TABLE departments TO app_admin;
GRANT ALL PRIVILEGES ON TABLE users TO app_admin;
GRANT ALL PRIVILEGES ON TABLE roles TO app_admin;
GRANT ALL PRIVILEGES ON TABLE permissions TO app_admin;
GRANT ALL PRIVILEGES ON TABLE role_permissions TO app_admin;
GRANT ALL PRIVILEGES ON TABLE user_roles TO app_admin;
GRANT ALL PRIVILEGES ON TABLE audit_log TO app_admin;

GRANT ALL PRIVILEGES ON SEQUENCE organization_id_seq TO app_admin;
GRANT ALL PRIVILEGES ON SEQUENCE departments_id_seq TO app_admin;
GRANT ALL PRIVILEGES ON SEQUENCE users_id_seq TO app_admin;
GRANT ALL PRIVILEGES ON SEQUENCE roles_id_seq TO app_admin;
GRANT ALL PRIVILEGES ON SEQUENCE permissions_id_seq TO app_admin;
GRANT ALL PRIVILEGES ON SEQUENCE role_permissions_id_seq TO app_admin;
GRANT ALL PRIVILEGES ON SEQUENCE user_roles_id_seq TO app_admin;
GRANT ALL PRIVILEGES ON SEQUENCE audit_log_id_seq TO app_admin;

GRANT SELECT, INSERT, UPDATE ON TABLE organization TO app_user;
GRANT SELECT, INSERT, UPDATE ON TABLE departments TO app_user;
GRANT SELECT, INSERT, UPDATE ON TABLE users TO app_user;
GRANT SELECT, INSERT, UPDATE ON TABLE roles TO app_user;
GRANT SELECT ON TABLE permissions TO app_user;
GRANT SELECT, INSERT ON TABLE role_permissions TO app_user;
GRANT SELECT, INSERT ON TABLE user_roles TO app_user;
GRANT INSERT ON TABLE audit_log TO app_user;

GRANT USAGE, SELECT ON SEQUENCE organization_id_seq TO app_user;
GRANT USAGE, SELECT ON SEQUENCE departments_id_seq TO app_user;
GRANT USAGE, SELECT ON SEQUENCE users_id_seq TO app_user;
GRANT USAGE, SELECT ON SEQUENCE roles_id_seq TO app_user;
GRANT USAGE, SELECT ON SEQUENCE role_permissions_id_seq TO app_user;
GRANT USAGE, SELECT ON SEQUENCE user_roles_id_seq TO app_user;
GRANT USAGE, SELECT ON SEQUENCE audit_log_id_seq TO app_user;

GRANT SELECT ON TABLE organization TO app_readonly;
GRANT SELECT ON TABLE departments TO app_readonly;
GRANT SELECT ON TABLE users TO app_readonly;
GRANT SELECT ON TABLE roles TO app_readonly;
GRANT SELECT ON TABLE permissions TO app_readonly;
GRANT SELECT ON TABLE role_permissions TO app_readonly;
GRANT SELECT ON TABLE user_roles TO app_readonly;
GRANT SELECT ON TABLE audit_log TO app_readonly;

INSERT INTO organization (name, description, is_active) VALUES ('Default Organization', 'Default organization for system initialization', TRUE);
INSERT INTO departments (organization_id, name, description, budget, is_active) VALUES (1, 'Administration', 'Administrative department', 50000.00, TRUE);
INSERT INTO permissions (permission_code, description, resource_type, action_type, is_system_permission) VALUES ('USER_CREATE', 'Permission to create users', 'USER', 'CREATE', TRUE);
INSERT INTO permissions (permission_code, description, resource_type, action_type, is_system_permission) VALUES ('USER_READ', 'Permission to read user data', 'USER', 'READ', TRUE);
INSERT INTO permissions (permission_code, description, resource_type, action_type, is_system_permission) VALUES ('USER_UPDATE', 'Permission to update users', 'USER', 'UPDATE', TRUE);
INSERT INTO permissions (permission_code, description, resource_type, action_type, is_system_permission) VALUES ('USER_DELETE', 'Permission to delete users', 'USER', 'DELETE', TRUE);
INSERT INTO permissions (permission_code, description, resource_type, action_type, is_system_permission) VALUES ('ROLE_CREATE', 'Permission to create roles', 'ROLE', 'CREATE', TRUE);
INSERT INTO permissions (permission_code, description, resource_type, action_type, is_system_permission) VALUES ('ROLE_READ', 'Permission to read roles', 'ROLE', 'READ', TRUE);
INSERT INTO permissions (permission_code, description, resource_type, action_type, is_system_permission) VALUES ('ROLE_UPDATE', 'Permission to update roles', 'ROLE', 'UPDATE', TRUE);
INSERT INTO permissions (permission_code, description, resource_type, action_type, is_system_permission) VALUES ('ROLE_DELETE', 'Permission to delete roles', 'ROLE', 'DELETE', TRUE);
INSERT INTO roles (organization_id, role_name, description, is_system_role) VALUES (1, 'Administrator', 'System administrator with full access', TRUE);
INSERT INTO roles (organization_id, role_name, description, is_system_role) VALUES (1, 'Manager', 'Manager with limited administrative access', TRUE);
INSERT INTO roles (organization_id, role_name, description, is_system_role) VALUES (1, 'User', 'Standard user with basic access', TRUE);
INSERT INTO role_permissions (role_id, permission_id) SELECT 1, id FROM permissions WHERE is_system_permission = TRUE;