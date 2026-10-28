DROP TABLE IF EXISTS audit_logs CASCADE;
DROP TABLE IF EXISTS user_permissions CASCADE;
DROP TABLE IF EXISTS resource_access CASCADE;
DROP TABLE IF EXISTS departments CASCADE;
DROP TABLE IF EXISTS employees CASCADE;
DROP TABLE IF EXISTS users CASCADE;
DROP USER IF EXISTS app_admin;
DROP USER IF EXISTS app_readonly;
DROP USER IF EXISTS app_developer;

CREATE USER app_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_readonly WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_developer WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(255) NOT NULL UNIQUE,
    email VARCHAR(255) NOT NULL UNIQUE,
    password_hash VARCHAR(512) NOT NULL,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    is_active BOOLEAN DEFAULT true,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    last_login_at TIMESTAMP,
    account_status VARCHAR(50) DEFAULT 'active' CHECK (account_status IN ('active', 'inactive', 'suspended', 'locked'))
);

CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    department_name VARCHAR(255) NOT NULL UNIQUE,
    description TEXT,
    budget NUMERIC(15, 2),
    manager_id INTEGER REFERENCES users(user_id) ON DELETE SET NULL,
    location VARCHAR(255),
    founded_date DATE,
    is_active BOOLEAN DEFAULT true,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    user_id INTEGER NOT NULL UNIQUE REFERENCES users(user_id) ON DELETE CASCADE,
    department_id INTEGER NOT NULL REFERENCES departments(department_id) ON DELETE RESTRICT,
    job_title VARCHAR(255) NOT NULL,
    hire_date DATE NOT NULL,
    salary NUMERIC(12, 2),
    employment_status VARCHAR(50) DEFAULT 'employed' CHECK (employment_status IN ('employed', 'on_leave', 'terminated', 'contract')),
    manager_id INTEGER REFERENCES employees(employee_id) ON DELETE SET NULL,
    phone_number VARCHAR(20),
    office_location VARCHAR(255),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT salary_positive CHECK (salary IS NULL OR salary > 0)
);

CREATE TABLE resource_access (
    access_id SERIAL PRIMARY KEY,
    resource_name VARCHAR(255) NOT NULL,
    resource_type VARCHAR(100) NOT NULL,
    owner_id INTEGER NOT NULL REFERENCES users(user_id) ON DELETE CASCADE,
    access_level VARCHAR(50) DEFAULT 'restricted' CHECK (access_level IN ('public', 'internal', 'restricted', 'confidential')),
    description TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_encrypted BOOLEAN DEFAULT false,
    data_classification VARCHAR(100),
    retention_days INTEGER DEFAULT 365 CHECK (retention_days > 0 OR retention_days = -1)
);

CREATE TABLE user_permissions (
    permission_id SERIAL PRIMARY KEY,
    user_id INTEGER NOT NULL REFERENCES users(user_id) ON DELETE CASCADE,
    resource_id INTEGER NOT NULL REFERENCES resource_access(access_id) ON DELETE CASCADE,
    permission_type VARCHAR(100) NOT NULL CHECK (permission_type IN ('read', 'write', 'execute', 'delete', 'admin', 'modify')),
    granted_by INTEGER REFERENCES users(user_id) ON DELETE SET NULL,
    granted_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    expires_at TIMESTAMP,
    is_active BOOLEAN DEFAULT true,
    revocation_reason VARCHAR(255),
    revoked_at TIMESTAMP,
    UNIQUE(user_id, resource_id, permission_type)
);

CREATE TABLE audit_logs (
    log_id BIGSERIAL PRIMARY KEY,
    user_id INTEGER REFERENCES users(user_id) ON DELETE SET NULL,
    action_type VARCHAR(100) NOT NULL CHECK (action_type IN ('create', 'read', 'update', 'delete', 'login', 'logout', 'permission_grant', 'permission_revoke', 'export', 'import')),
    table_name VARCHAR(255),
    record_id INTEGER,
    old_values TEXT,
    new_values TEXT,
    ip_address VARCHAR(45),
    user_agent TEXT,
    status VARCHAR(50) DEFAULT 'success' CHECK (status IN ('success', 'failure', 'pending')),
    error_message TEXT,
    execution_time_ms NUMERIC(10, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    indexed_timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE INDEX idx_users_username ON users(username);
CREATE INDEX idx_users_email ON users(email);
CREATE INDEX idx_users_is_active ON users(is_active);
CREATE INDEX idx_users_created_at ON users(created_at DESC);
CREATE INDEX idx_employees_user_id ON employees(user_id);
CREATE INDEX idx_employees_department_id ON employees(department_id);
CREATE INDEX idx_employees_manager_id ON employees(manager_id);
CREATE INDEX idx_employees_hire_date ON employees(hire_date);
CREATE INDEX idx_departments_manager_id ON departments(manager_id);
CREATE INDEX idx_departments_is_active ON departments(is_active);
CREATE INDEX idx_resource_access_owner_id ON resource_access(owner_id);
CREATE INDEX idx_resource_access_access_level ON resource_access(access_level);
CREATE INDEX idx_resource_access_created_at ON resource_access(created_at DESC);
CREATE INDEX idx_user_permissions_user_id ON user_permissions(user_id);
CREATE INDEX idx_user_permissions_resource_id ON user_permissions(resource_id);
CREATE INDEX idx_user_permissions_is_active ON user_permissions(is_active);
CREATE INDEX idx_user_permissions_expires_at ON user_permissions(expires_at);
CREATE INDEX idx_audit_logs_user_id ON audit_logs(user_id);
CREATE INDEX idx_audit_logs_action_type ON audit_logs(action_type);
CREATE INDEX idx_audit_logs_table_name ON audit_logs(table_name);
CREATE INDEX idx_audit_logs_created_at ON audit_logs(created_at DESC);
CREATE INDEX idx_audit_logs_indexed_timestamp ON audit_logs(indexed_timestamp DESC);

GRANT USAGE ON SCHEMA public TO app_admin, app_readonly, app_developer;

GRANT SELECT, INSERT, UPDATE ON users TO app_admin, app_developer;
GRANT SELECT ON users TO app_readonly;

GRANT SELECT, INSERT, UPDATE ON departments TO app_admin, app_developer;
GRANT SELECT ON departments TO app_readonly;

GRANT SELECT, INSERT, UPDATE ON employees TO app_admin, app_developer;
GRANT SELECT ON employees TO app_readonly;

GRANT SELECT, INSERT, UPDATE, DELETE ON resource_access TO app_admin, app_developer;
GRANT SELECT ON resource_access TO app_readonly;

GRANT SELECT, INSERT, UPDATE, DELETE ON user_permissions TO app_admin;
GRANT SELECT ON user_permissions TO app_readonly, app_developer;

GRANT SELECT ON audit_logs TO app_readonly, app_admin;
GRANT INSERT ON audit_logs TO app_admin, app_developer;

GRANT USAGE ON SEQUENCE users_user_id_seq TO app_admin, app_developer;
GRANT USAGE ON SEQUENCE departments_department_id_seq TO app_admin, app_developer;
GRANT USAGE ON SEQUENCE employees_employee_id_seq TO app_admin, app_developer;
GRANT USAGE ON SEQUENCE resource_access_access_id_seq TO app_admin, app_developer;
GRANT USAGE ON SEQUENCE user_permissions_permission_id_seq TO app_admin;
GRANT USAGE ON SEQUENCE audit_logs_log_id_seq TO app_admin, app_developer;

ALTER TABLE users OWNER TO app_admin;
ALTER TABLE departments OWNER TO app_admin;
ALTER TABLE employees OWNER TO app_admin;
ALTER TABLE resource_access OWNER TO app_admin;
ALTER TABLE user_permissions OWNER TO app_admin;
ALTER TABLE audit_logs OWNER TO app_admin;