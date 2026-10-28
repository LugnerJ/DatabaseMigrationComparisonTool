DROP TABLE IF EXISTS audit_logs CASCADE;
DROP TABLE IF EXISTS user_sessions CASCADE;
DROP TABLE IF EXISTS user_permissions CASCADE;
DROP TABLE IF EXISTS permission_categories CASCADE;
DROP TABLE IF EXISTS departments CASCADE;
DROP TABLE IF EXISTS employees CASCADE;
DROP TABLE IF EXISTS users CASCADE;
DROP USER IF EXISTS app_admin;
DROP USER IF EXISTS app_user;
DROP USER IF EXISTS app_readonly;

CREATE USER app_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_readonly WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(255) NOT NULL UNIQUE,
    email VARCHAR(255) NOT NULL UNIQUE,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    is_active BOOLEAN NOT NULL DEFAULT TRUE,
    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    last_login TIMESTAMP NULL,
    password_hash VARCHAR(500) NOT NULL,
    account_status VARCHAR(50) NOT NULL DEFAULT 'pending' CHECK (account_status IN ('pending', 'active', 'suspended', 'locked', 'deleted'))
);

CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    department_name VARCHAR(200) NOT NULL UNIQUE,
    department_code VARCHAR(50) NOT NULL UNIQUE,
    description TEXT NULL,
    budget NUMERIC(15, 2) NOT NULL DEFAULT 0.00,
    manager_id INTEGER NULL REFERENCES users(user_id),
    is_active BOOLEAN NOT NULL DEFAULT TRUE,
    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    user_id INTEGER NOT NULL UNIQUE REFERENCES users(user_id),
    department_id INTEGER NOT NULL REFERENCES departments(department_id),
    employee_code VARCHAR(50) NOT NULL UNIQUE,
    job_title VARCHAR(150) NOT NULL,
    salary NUMERIC(12, 2) NOT NULL,
    hire_date DATE NOT NULL,
    contract_type VARCHAR(50) NOT NULL DEFAULT 'full_time' CHECK (contract_type IN ('full_time', 'part_time', 'contract', 'temporary')),
    supervisor_id INTEGER NULL REFERENCES employees(employee_id),
    is_active BOOLEAN NOT NULL DEFAULT TRUE,
    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE permission_categories (
    category_id SERIAL PRIMARY KEY,
    category_name VARCHAR(150) NOT NULL UNIQUE,
    category_description TEXT NULL,
    resource_type VARCHAR(100) NOT NULL,
    priority INTEGER NOT NULL DEFAULT 0,
    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE user_permissions (
    permission_id SERIAL PRIMARY KEY,
    user_id INTEGER NOT NULL REFERENCES users(user_id),
    category_id INTEGER NOT NULL REFERENCES permission_categories(category_id),
    permission_level VARCHAR(50) NOT NULL CHECK (permission_level IN ('view', 'edit', 'delete', 'admin', 'execute')),
    granted_by INTEGER NOT NULL REFERENCES users(user_id),
    granted_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    expires_at TIMESTAMP NULL,
    is_revoked BOOLEAN NOT NULL DEFAULT FALSE,
    revoked_at TIMESTAMP NULL,
    revoked_by INTEGER NULL REFERENCES users(user_id),
    UNIQUE(user_id, category_id, permission_level)
);

CREATE TABLE user_sessions (
    session_id SERIAL PRIMARY KEY,
    user_id INTEGER NOT NULL REFERENCES users(user_id),
    session_token VARCHAR(500) NOT NULL UNIQUE,
    ip_address VARCHAR(45) NOT NULL,
    user_agent TEXT NOT NULL,
    login_timestamp TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    logout_timestamp TIMESTAMP NULL,
    session_expiry TIMESTAMP NOT NULL,
    is_active BOOLEAN NOT NULL DEFAULT TRUE,
    last_activity TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    location_country VARCHAR(100) NULL,
    location_city VARCHAR(100) NULL,
    device_type VARCHAR(50) NULL CHECK (device_type IN ('desktop', 'mobile', 'tablet', 'unknown'))
);

CREATE TABLE audit_logs (
    audit_id SERIAL PRIMARY KEY,
    user_id INTEGER NULL REFERENCES users(user_id),
    action_type VARCHAR(100) NOT NULL CHECK (action_type IN ('create', 'read', 'update', 'delete', 'login', 'logout', 'permission_grant', 'permission_revoke', 'export', 'import', 'system_config')),
    table_name VARCHAR(100) NOT NULL,
    record_id INTEGER NULL,
    old_values JSONB NULL,
    new_values JSONB NULL,
    timestamp TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    ip_address VARCHAR(45) NOT NULL,
    session_id INTEGER NULL REFERENCES user_sessions(session_id),
    status VARCHAR(20) NOT NULL DEFAULT 'success' CHECK (status IN ('success', 'failure', 'pending')),
    error_message TEXT NULL,
    duration_ms INTEGER NULL
);

CREATE INDEX idx_users_username ON users(username);
CREATE INDEX idx_users_email ON users(email);
CREATE INDEX idx_users_is_active ON users(is_active);
CREATE INDEX idx_users_created_at ON users(created_at);
CREATE INDEX idx_departments_manager_id ON departments(manager_id);
CREATE INDEX idx_employees_user_id ON employees(user_id);
CREATE INDEX idx_employees_department_id ON employees(department_id);
CREATE INDEX idx_employees_supervisor_id ON employees(supervisor_id);
CREATE INDEX idx_user_permissions_user_id ON user_permissions(user_id);
CREATE INDEX idx_user_permissions_category_id ON user_permissions(category_id);
CREATE INDEX idx_user_permissions_expires_at ON user_permissions(expires_at);
CREATE INDEX idx_user_sessions_user_id ON user_sessions(user_id);
CREATE INDEX idx_user_sessions_session_token ON user_sessions(session_token);
CREATE INDEX idx_user_sessions_session_expiry ON user_sessions(session_expiry);
CREATE INDEX idx_audit_logs_user_id ON audit_logs(user_id);
CREATE INDEX idx_audit_logs_action_type ON audit_logs(action_type);
CREATE INDEX idx_audit_logs_timestamp ON audit_logs(timestamp);
CREATE INDEX idx_audit_logs_table_name ON audit_logs(table_name);

GRANT USAGE ON SCHEMA public TO app_admin, app_user, app_readonly;

GRANT SELECT, INSERT, UPDATE, DELETE ON users TO app_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON departments TO app_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO app_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON permission_categories TO app_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON user_permissions TO app_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON user_sessions TO app_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON audit_logs TO app_admin;

GRANT SELECT, INSERT, UPDATE ON users TO app_user;
GRANT SELECT ON departments TO app_user;
GRANT SELECT ON employees TO app_user;
GRANT SELECT ON permission_categories TO app_user;
GRANT SELECT ON user_permissions TO app_user;
GRANT SELECT, INSERT, UPDATE ON user_sessions TO app_user;
GRANT SELECT, INSERT ON audit_logs TO app_user;

GRANT SELECT ON users TO app_readonly;
GRANT SELECT ON departments TO app_readonly;
GRANT SELECT ON employees TO app_readonly;
GRANT SELECT ON permission_categories TO app_readonly;
GRANT SELECT ON user_permissions TO app_readonly;
GRANT SELECT ON user_sessions TO app_readonly;
GRANT SELECT ON audit_logs TO app_readonly;

GRANT USAGE, SELECT ON SEQUENCE users_user_id_seq TO app_admin, app_user;
GRANT USAGE, SELECT ON SEQUENCE departments_department_id_seq TO app_admin, app_user;
GRANT USAGE, SELECT ON SEQUENCE employees_employee_id_seq TO app_admin, app_user;
GRANT USAGE, SELECT ON SEQUENCE permission_categories_category_id_seq TO app_admin, app_user;
GRANT USAGE, SELECT ON SEQUENCE user_permissions_permission_id_seq TO app_admin, app_user;
GRANT USAGE, SELECT ON SEQUENCE user_sessions_session_id_seq TO app_admin, app_user;
GRANT USAGE, SELECT ON SEQUENCE audit_logs_audit_id_seq TO app_admin, app_user;

ALTER DEFAULT PRIVILEGES IN SCHEMA public GRANT SELECT ON TABLES TO app_readonly;
ALTER DEFAULT PRIVILEGES IN SCHEMA public GRANT SELECT, INSERT, UPDATE, DELETE ON TABLES TO app_admin;