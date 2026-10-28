DROP TABLE IF EXISTS audit_logs CASCADE;
DROP TABLE IF EXISTS user_permissions CASCADE;
DROP TABLE IF EXISTS role_assignments CASCADE;
DROP TABLE IF EXISTS departments CASCADE;
DROP TABLE IF EXISTS employees CASCADE;
DROP TABLE IF EXISTS organization_settings CASCADE;
DROP USER IF EXISTS app_readonly;
DROP USER IF EXISTS app_readwrite;
DROP USER IF EXISTS app_admin;
CREATE USER app_readonly WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_readwrite WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE organization_settings (
    setting_id BIGSERIAL PRIMARY KEY,
    setting_key VARCHAR(255) NOT NULL UNIQUE,
    setting_value TEXT NOT NULL,
    setting_type VARCHAR(50) NOT NULL,
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE departments (
    department_id BIGSERIAL PRIMARY KEY,
    department_code VARCHAR(50) NOT NULL UNIQUE,
    department_name VARCHAR(255) NOT NULL,
    department_description TEXT,
    budget_allocation NUMERIC(15, 2) DEFAULT 0.00,
    manager_id BIGINT,
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT department_code_length CHECK (CHAR_LENGTH(department_code) >= 2)
);
CREATE TABLE employees (
    employee_id BIGSERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email_address VARCHAR(255) NOT NULL UNIQUE,
    phone_number VARCHAR(20),
    date_of_birth DATE,
    hire_date DATE NOT NULL,
    department_id BIGINT NOT NULL REFERENCES departments(department_id),
    position_title VARCHAR(150) NOT NULL,
    salary NUMERIC(12, 2),
    employment_status VARCHAR(50) DEFAULT 'ACTIVE',
    is_system_admin BOOLEAN DEFAULT FALSE,
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT valid_email CHECK (email_address ~ '^[A-Za-z0-9._%+-]+@[A-Za-z0-9.-]+\.[A-Za-z]{2,}$'),
    CONSTRAINT valid_phone CHECK (phone_number IS NULL OR CHAR_LENGTH(phone_number) >= 10),
    CONSTRAINT valid_salary CHECK (salary IS NULL OR salary > 0),
    CONSTRAINT valid_hire_date CHECK (hire_date <= CURRENT_DATE)
);
CREATE TABLE role_assignments (
    role_assignment_id BIGSERIAL PRIMARY KEY,
    employee_id BIGINT NOT NULL REFERENCES employees(employee_id),
    role_name VARCHAR(100) NOT NULL,
    role_description TEXT,
    assignment_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    expiration_date TIMESTAMP,
    is_primary_role BOOLEAN DEFAULT FALSE,
    created_by BIGINT REFERENCES employees(employee_id),
    updated_by BIGINT REFERENCES employees(employee_id),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT valid_role_name CHECK (CHAR_LENGTH(TRIM(role_name)) > 0),
    CONSTRAINT valid_expiration CHECK (expiration_date IS NULL OR expiration_date > assignment_date)
);
CREATE TABLE user_permissions (
    permission_id BIGSERIAL PRIMARY KEY,
    employee_id BIGINT NOT NULL REFERENCES employees(employee_id),
    permission_code VARCHAR(100) NOT NULL,
    permission_description TEXT,
    resource_type VARCHAR(100),
    resource_id BIGINT,
    access_level VARCHAR(50) DEFAULT 'READ',
    is_inherited BOOLEAN DEFAULT FALSE,
    parent_permission_id BIGINT REFERENCES user_permissions(permission_id),
    grant_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    expiration_date TIMESTAMP,
    granted_by BIGINT REFERENCES employees(employee_id),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT valid_permission_code CHECK (CHAR_LENGTH(TRIM(permission_code)) > 0),
    CONSTRAINT valid_access_level CHECK (access_level IN ('READ', 'WRITE', 'EXECUTE', 'DELETE', 'ADMIN')),
    CONSTRAINT valid_expiration CHECK (expiration_date IS NULL OR expiration_date > grant_date)
);
CREATE TABLE audit_logs (
    audit_log_id BIGSERIAL PRIMARY KEY,
    employee_id BIGINT REFERENCES employees(employee_id),
    audit_action VARCHAR(100) NOT NULL,
    table_name VARCHAR(100) NOT NULL,
    record_id BIGINT,
    old_values BYTEA,
    new_values BYTEA,
    action_timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    ip_address VARCHAR(50),
    user_agent TEXT,
    action_status VARCHAR(50) DEFAULT 'SUCCESS',
    error_message TEXT,
    session_id VARCHAR(100),
    request_id VARCHAR(100),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT valid_action CHECK (audit_action IN ('INSERT', 'UPDATE', 'DELETE', 'SELECT', 'LOGIN', 'LOGOUT', 'PERMISSION_GRANT', 'PERMISSION_REVOKE'))
);
CREATE INDEX idx_employees_department_id ON employees(department_id);
CREATE INDEX idx_employees_email ON employees(email_address);
CREATE INDEX idx_employees_is_active ON employees(is_active) WHERE is_active = TRUE;
CREATE INDEX idx_role_assignments_employee_id ON role_assignments(employee_id);
CREATE INDEX idx_role_assignments_role_name ON role_assignments(role_name);
CREATE INDEX idx_user_permissions_employee_id ON user_permissions(employee_id);
CREATE INDEX idx_user_permissions_permission_code ON user_permissions(permission_code);
CREATE INDEX idx_user_permissions_access_level ON user_permissions(access_level);
CREATE INDEX idx_audit_logs_employee_id ON audit_logs(employee_id);
CREATE INDEX idx_audit_logs_action_timestamp ON audit_logs(action_timestamp);
CREATE INDEX idx_audit_logs_table_name ON audit_logs(table_name);
CREATE INDEX idx_departments_is_active ON departments(is_active) WHERE is_active = TRUE;
CREATE INDEX idx_organization_settings_is_active ON organization_settings(is_active) WHERE is_active = TRUE;
GRANT USAGE ON SCHEMA public TO app_readonly, app_readwrite, app_admin;
GRANT SELECT ON organization_settings, departments, employees, role_assignments, user_permissions, audit_logs TO app_readonly;
GRANT SELECT, INSERT, UPDATE ON organization_settings, departments, employees, role_assignments, user_permissions, audit_logs TO app_readwrite;
GRANT ALL PRIVILEGES ON organization_settings, departments, employees, role_assignments, user_permissions, audit_logs TO app_admin;
GRANT USAGE ON ALL SEQUENCES IN SCHEMA public TO app_readonly, app_readwrite, app_admin;
GRANT SELECT ON ALL SEQUENCES IN SCHEMA public TO app_readonly;
GRANT SELECT, USAGE ON ALL SEQUENCES IN SCHEMA public TO app_readwrite, app_admin;
INSERT INTO organization_settings (setting_key, setting_value, setting_type) VALUES ('company_name', 'Global Corporation', 'STRING'), ('max_login_attempts', '5', 'INTEGER'), ('session_timeout_minutes', '30', 'INTEGER'), ('enable_audit_logging', 'true', 'BOOLEAN');
INSERT INTO departments (department_code, department_name, department_description, budget_allocation) VALUES ('ENG', 'Engineering', 'Software and systems engineering department', 500000.00), ('HR', 'Human Resources', 'Human resources and recruitment', 200000.00), ('FIN', 'Finance', 'Financial operations and accounting', 300000.00), ('MKT', 'Marketing', 'Marketing and communications', 250000.00);