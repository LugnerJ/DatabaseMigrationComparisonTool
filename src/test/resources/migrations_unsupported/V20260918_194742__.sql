DROP TABLE IF EXISTS audit_logs;
DROP TABLE IF EXISTS user_permissions;
DROP TABLE IF EXISTS role_assignments;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS organizations;
DROP USER IF EXISTS app_admin;
DROP USER IF EXISTS app_user;
DROP USER IF EXISTS app_readonly;

CREATE TABLE organizations (
    id BIGSERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL UNIQUE,
    description TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    tax_id VARCHAR(50) UNIQUE,
    headquarters_address VARCHAR(500),
    phone_number VARCHAR(20),
    email_address VARCHAR(255),
    website_url VARCHAR(500),
    founded_year INTEGER CHECK (founded_year >= 1800 AND founded_year <= EXTRACT(YEAR FROM CURRENT_DATE))
);

CREATE TABLE departments (
    id BIGSERIAL PRIMARY KEY,
    organization_id BIGINT NOT NULL REFERENCES organizations(id),
    name VARCHAR(255) NOT NULL,
    description TEXT,
    head_email VARCHAR(255),
    budget_allocation NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    department_code VARCHAR(10) UNIQUE,
    location VARCHAR(255),
    UNIQUE (organization_id, name)
);

CREATE TABLE employees (
    id BIGSERIAL PRIMARY KEY,
    organization_id BIGINT NOT NULL REFERENCES organizations(id),
    department_id BIGINT NOT NULL REFERENCES departments(id),
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email_address VARCHAR(255) NOT NULL UNIQUE,
    phone_number VARCHAR(20),
    hire_date DATE NOT NULL,
    employment_status VARCHAR(50) DEFAULT 'ACTIVE' CHECK (employment_status IN ('ACTIVE', 'INACTIVE', 'ON_LEAVE', 'TERMINATED')),
    salary NUMERIC(12, 2),
    job_title VARCHAR(150),
    manager_id BIGINT REFERENCES employees(id),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_verified BOOLEAN DEFAULT FALSE,
    date_of_birth DATE,
    ssn_last_four VARCHAR(4),
    office_location VARCHAR(255),
    contract_type VARCHAR(50) DEFAULT 'PERMANENT'
);

CREATE TABLE role_assignments (
    id BIGSERIAL PRIMARY KEY,
    employee_id BIGINT NOT NULL REFERENCES employees(id),
    role_name VARCHAR(100) NOT NULL,
    assigned_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    revoked_date TIMESTAMP,
    assigned_by_employee_id BIGINT REFERENCES employees(id),
    reason_for_assignment VARCHAR(500),
    priority_level INTEGER DEFAULT 0,
    is_temporary BOOLEAN DEFAULT FALSE,
    temporary_expiry_date TIMESTAMP,
    UNIQUE (employee_id, role_name, assigned_date)
);

CREATE TABLE user_permissions (
    id BIGSERIAL PRIMARY KEY,
    employee_id BIGINT NOT NULL REFERENCES employees(id),
    resource_name VARCHAR(255) NOT NULL,
    permission_type VARCHAR(50) NOT NULL CHECK (permission_type IN ('READ', 'WRITE', 'DELETE', 'EXECUTE', 'ADMIN')),
    granted_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    granted_by_employee_id BIGINT REFERENCES employees(id),
    expires_at TIMESTAMP,
    grant_reason VARCHAR(500),
    approval_status VARCHAR(50) DEFAULT 'APPROVED' CHECK (approval_status IN ('PENDING', 'APPROVED', 'REJECTED', 'REVOKED')),
    last_used_date TIMESTAMP,
    usage_count INTEGER DEFAULT 0,
    UNIQUE (employee_id, resource_name, permission_type)
);

CREATE TABLE audit_logs (
    id BIGSERIAL PRIMARY KEY,
    employee_id BIGINT REFERENCES employees(id),
    action_type VARCHAR(100) NOT NULL,
    table_name VARCHAR(100) NOT NULL,
    record_id BIGINT,
    old_values TEXT,
    new_values TEXT,
    action_timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    ip_address VARCHAR(45),
    user_agent TEXT,
    session_id VARCHAR(255),
    severity_level VARCHAR(20) DEFAULT 'INFO' CHECK (severity_level IN ('DEBUG', 'INFO', 'WARNING', 'ERROR', 'CRITICAL')),
    affected_rows INTEGER DEFAULT 1,
    execution_time_ms INTEGER
);

CREATE INDEX idx_organizations_active ON organizations(is_active) WHERE is_active = TRUE;
CREATE INDEX idx_departments_organization ON departments(organization_id);
CREATE INDEX idx_departments_active ON departments(is_active) WHERE is_active = TRUE;
CREATE INDEX idx_employees_organization ON employees(organization_id);
CREATE INDEX idx_employees_department ON employees(department_id);
CREATE INDEX idx_employees_email ON employees(email_address);
CREATE INDEX idx_employees_status ON employees(employment_status);
CREATE INDEX idx_employees_manager ON employees(manager_id);
CREATE INDEX idx_role_assignments_employee ON role_assignments(employee_id);
CREATE INDEX idx_role_assignments_revoked ON role_assignments(revoked_date) WHERE revoked_date IS NULL;
CREATE INDEX idx_user_permissions_employee ON user_permissions(employee_id);
CREATE INDEX idx_user_permissions_approval ON user_permissions(approval_status);
CREATE INDEX idx_user_permissions_expires ON user_permissions(expires_at) WHERE expires_at IS NOT NULL;
CREATE INDEX idx_audit_logs_employee ON audit_logs(employee_id);
CREATE INDEX idx_audit_logs_timestamp ON audit_logs(action_timestamp);
CREATE INDEX idx_audit_logs_table ON audit_logs(table_name, record_id);
CREATE INDEX idx_audit_logs_severity ON audit_logs(severity_level);

CREATE USER app_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_readonly WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT ALL PRIVILEGES ON TABLE organizations TO app_admin;
GRANT ALL PRIVILEGES ON TABLE departments TO app_admin;
GRANT ALL PRIVILEGES ON TABLE employees TO app_admin;
GRANT ALL PRIVILEGES ON TABLE role_assignments TO app_admin;
GRANT ALL PRIVILEGES ON TABLE user_permissions TO app_admin;
GRANT ALL PRIVILEGES ON TABLE audit_logs TO app_admin;

GRANT ALL PRIVILEGES ON SEQUENCE organizations_id_seq TO app_admin;
GRANT ALL PRIVILEGES ON SEQUENCE departments_id_seq TO app_admin;
GRANT ALL PRIVILEGES ON SEQUENCE employees_id_seq TO app_admin;
GRANT ALL PRIVILEGES ON SEQUENCE role_assignments_id_seq TO app_admin;
GRANT ALL PRIVILEGES ON SEQUENCE user_permissions_id_seq TO app_admin;
GRANT ALL PRIVILEGES ON SEQUENCE audit_logs_id_seq TO app_admin;

GRANT SELECT, INSERT, UPDATE ON TABLE organizations TO app_user;
GRANT SELECT, INSERT, UPDATE ON TABLE departments TO app_user;
GRANT SELECT, INSERT, UPDATE ON TABLE employees TO app_user;
GRANT SELECT, INSERT, UPDATE ON TABLE role_assignments TO app_user;
GRANT SELECT, INSERT ON TABLE user_permissions TO app_user;
GRANT SELECT, INSERT ON TABLE audit_logs TO app_user;

GRANT USAGE ON SEQUENCE organizations_id_seq TO app_user;
GRANT USAGE ON SEQUENCE departments_id_seq TO app_user;
GRANT USAGE ON SEQUENCE employees_id_seq TO app_user;
GRANT USAGE ON SEQUENCE role_assignments_id_seq TO app_user;
GRANT USAGE ON SEQUENCE user_permissions_id_seq TO app_user;
GRANT USAGE ON SEQUENCE audit_logs_id_seq TO app_user;

GRANT SELECT ON TABLE organizations TO app_readonly;
GRANT SELECT ON TABLE departments TO app_readonly;
GRANT SELECT ON TABLE employees TO app_readonly;
GRANT SELECT ON TABLE role_assignments TO app_readonly;
GRANT SELECT ON TABLE user_permissions TO app_readonly;
GRANT SELECT ON TABLE audit_logs TO app_readonly;

GRANT USAGE ON SCHEMA public TO app_admin;
GRANT USAGE ON SCHEMA public TO app_user;
GRANT USAGE ON SCHEMA public TO app_readonly;