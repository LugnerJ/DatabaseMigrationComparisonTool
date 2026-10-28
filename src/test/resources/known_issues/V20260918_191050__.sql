DROP TABLE IF EXISTS audit_logs CASCADE;
DROP TABLE IF EXISTS user_permissions CASCADE;
DROP TABLE IF EXISTS resource_access CASCADE;
DROP TABLE IF EXISTS departments CASCADE;
DROP TABLE IF EXISTS employees CASCADE;
DROP TABLE IF EXISTS organizations CASCADE;
DROP USER IF EXISTS data_analyst_user;
DROP USER IF EXISTS content_manager_user;
DROP USER IF EXISTS readonly_user;

CREATE TABLE organizations (
    organization_id SERIAL PRIMARY KEY,
    organization_name VARCHAR(255) NOT NULL UNIQUE,
    organization_code VARCHAR(50) NOT NULL UNIQUE,
    established_date DATE DEFAULT CURRENT_DATE,
    headquarters_address TEXT,
    primary_contact_email VARCHAR(255),
    organization_status VARCHAR(50) DEFAULT 'ACTIVE' CHECK (organization_status IN ('ACTIVE', 'INACTIVE', 'PENDING', 'SUSPENDED')),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    organization_id INTEGER NOT NULL REFERENCES organizations(organization_id),
    department_name VARCHAR(255) NOT NULL,
    department_code VARCHAR(50) NOT NULL,
    department_head_name VARCHAR(255),
    department_budget NUMERIC(15, 2) DEFAULT 0.00,
    location_building VARCHAR(100),
    location_floor INTEGER,
    department_description TEXT,
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    UNIQUE(organization_id, department_code)
);

CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    organization_id INTEGER NOT NULL REFERENCES organizations(organization_id),
    department_id INTEGER NOT NULL REFERENCES departments(department_id),
    employee_first_name VARCHAR(100) NOT NULL,
    employee_last_name VARCHAR(100) NOT NULL,
    employee_email VARCHAR(255) NOT NULL UNIQUE,
    employee_phone VARCHAR(20),
    job_title VARCHAR(150),
    employment_status VARCHAR(50) DEFAULT 'ACTIVE' CHECK (employment_status IN ('ACTIVE', 'INACTIVE', 'ON_LEAVE', 'TERMINATED')),
    hire_date DATE NOT NULL,
    termination_date DATE,
    salary NUMERIC(12, 2),
    is_manager BOOLEAN DEFAULT FALSE,
    manager_id INTEGER REFERENCES employees(employee_id),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE resource_access (
    resource_id SERIAL PRIMARY KEY,
    organization_id INTEGER NOT NULL REFERENCES organizations(organization_id),
    resource_name VARCHAR(255) NOT NULL,
    resource_type VARCHAR(100) NOT NULL CHECK (resource_type IN ('DATABASE', 'FILE_SYSTEM', 'API', 'APPLICATION', 'REPORT', 'SYSTEM')),
    resource_description TEXT,
    resource_uri VARCHAR(500),
    requires_approval BOOLEAN DEFAULT FALSE,
    data_classification VARCHAR(50) DEFAULT 'PUBLIC' CHECK (data_classification IN ('PUBLIC', 'INTERNAL', 'CONFIDENTIAL', 'RESTRICTED')),
    owner_employee_id INTEGER REFERENCES employees(employee_id),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    UNIQUE(organization_id, resource_name)
);

CREATE TABLE user_permissions (
    permission_id SERIAL PRIMARY KEY,
    employee_id INTEGER NOT NULL REFERENCES employees(employee_id),
    resource_id INTEGER NOT NULL REFERENCES resource_access(resource_id),
    permission_level VARCHAR(50) NOT NULL CHECK (permission_level IN ('VIEWER', 'EDITOR', 'ADMINISTRATOR', 'OWNER', 'GUEST')),
    permission_granted_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    permission_expires_date TIMESTAMP,
    is_revoked BOOLEAN DEFAULT FALSE,
    revoked_date TIMESTAMP,
    granted_by_employee_id INTEGER REFERENCES employees(employee_id),
    revoked_by_employee_id INTEGER REFERENCES employees(employee_id),
    reason_for_permission TEXT,
    UNIQUE(employee_id, resource_id)
);

CREATE TABLE audit_logs (
    audit_id BIGSERIAL PRIMARY KEY,
    organization_id INTEGER NOT NULL REFERENCES organizations(organization_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    resource_id INTEGER REFERENCES resource_access(resource_id),
    action_type VARCHAR(100) NOT NULL CHECK (action_type IN ('INSERT', 'UPDATE', 'DELETE', 'ACCESS', 'PERMISSION_GRANT', 'PERMISSION_REVOKE', 'LOGIN', 'LOGOUT', 'EXPORT', 'IMPORT')),
    action_timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    action_description TEXT,
    ip_address INET,
    user_agent VARCHAR(500),
    affected_table_name VARCHAR(100),
    affected_record_id INTEGER,
    old_values JSONB,
    new_values JSONB,
    is_sensitive BOOLEAN DEFAULT FALSE,
    audit_status VARCHAR(50) DEFAULT 'COMPLETED' CHECK (audit_status IN ('COMPLETED', 'PENDING_REVIEW', 'FLAGGED', 'INVESTIGATED'))
);

CREATE USER data_analyst_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER content_manager_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER readonly_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT CONNECT ON DATABASE postgres TO data_analyst_user;
GRANT CONNECT ON DATABASE postgres TO content_manager_user;
GRANT CONNECT ON DATABASE postgres TO readonly_user;

GRANT USAGE ON SCHEMA public TO data_analyst_user;
GRANT USAGE ON SCHEMA public TO content_manager_user;
GRANT USAGE ON SCHEMA public TO readonly_user;

GRANT SELECT, INSERT, UPDATE ON TABLE organizations TO data_analyst_user;
GRANT SELECT, INSERT, UPDATE ON TABLE departments TO data_analyst_user;
GRANT SELECT, INSERT, UPDATE ON TABLE employees TO data_analyst_user;
GRANT SELECT, INSERT, UPDATE ON TABLE resource_access TO data_analyst_user;
GRANT SELECT, INSERT, UPDATE ON TABLE user_permissions TO data_analyst_user;
GRANT SELECT, INSERT ON TABLE audit_logs TO data_analyst_user;

GRANT SELECT, INSERT, UPDATE ON TABLE organizations TO content_manager_user;
GRANT SELECT, INSERT, UPDATE ON TABLE resource_access TO content_manager_user;
GRANT SELECT ON TABLE employees TO content_manager_user;
GRANT SELECT ON TABLE departments TO content_manager_user;
GRANT SELECT ON TABLE user_permissions TO content_manager_user;

GRANT SELECT ON TABLE organizations TO readonly_user;
GRANT SELECT ON TABLE departments TO readonly_user;
GRANT SELECT ON TABLE employees TO readonly_user;
GRANT SELECT ON TABLE resource_access TO readonly_user;
GRANT SELECT ON TABLE user_permissions TO readonly_user;
GRANT SELECT ON TABLE audit_logs TO readonly_user;

GRANT USAGE, SELECT ON SEQUENCE organizations_organization_id_seq TO data_analyst_user;
GRANT USAGE, SELECT ON SEQUENCE departments_department_id_seq TO data_analyst_user;
GRANT USAGE, SELECT ON SEQUENCE employees_employee_id_seq TO data_analyst_user;
GRANT USAGE, SELECT ON SEQUENCE resource_access_resource_id_seq TO data_analyst_user;
GRANT USAGE, SELECT ON SEQUENCE user_permissions_permission_id_seq TO data_analyst_user;
GRANT USAGE, SELECT ON SEQUENCE audit_logs_audit_id_seq TO data_analyst_user;

GRANT USAGE, SELECT ON SEQUENCE organizations_organization_id_seq TO content_manager_user;
GRANT USAGE, SELECT ON SEQUENCE resource_access_resource_id_seq TO content_manager_user;

CREATE INDEX idx_organizations_status ON organizations(organization_status);
CREATE INDEX idx_departments_organization ON departments(organization_id);
CREATE INDEX idx_departments_active ON departments(is_active);
CREATE INDEX idx_employees_organization ON employees(organization_id);
CREATE INDEX idx_employees_department ON employees(department_id);
CREATE INDEX idx_employees_email ON employees(employee_email);
CREATE INDEX idx_employees_status ON employees(employment_status);
CREATE INDEX idx_employees_manager ON employees(manager_id);
CREATE INDEX idx_resource_access_organization ON resource_access(organization_id);
CREATE INDEX idx_resource_access_type ON resource_access(resource_type);
CREATE INDEX idx_resource_access_classification ON resource_access(data_classification);
CREATE INDEX idx_resource_access_owner ON resource_access(owner_employee_id);
CREATE INDEX idx_user_permissions_employee ON user_permissions(employee_id);
CREATE INDEX idx_user_permissions_resource ON user_permissions(resource_id);
CREATE INDEX idx_user_permissions_level ON user_permissions(permission_level);
CREATE INDEX idx_user_permissions_revoked ON user_permissions(is_revoked);
CREATE INDEX idx_audit_logs_organization ON audit_logs(organization_id);
CREATE INDEX idx_audit_logs_employee ON audit_logs(employee_id);
CREATE INDEX idx_audit_logs_resource ON audit_logs(resource_id);
CREATE INDEX idx_audit_logs_action_type ON audit_logs(action_type);
CREATE INDEX idx_audit_logs_timestamp ON audit_logs(action_timestamp);
CREATE INDEX idx_audit_logs_status ON audit_logs(audit_status);

REVOKE ALL PRIVILEGES ON TABLE organizations FROM PUBLIC;
REVOKE ALL PRIVILEGES ON TABLE departments FROM PUBLIC;
REVOKE ALL PRIVILEGES ON TABLE employees FROM PUBLIC;
REVOKE ALL PRIVILEGES ON TABLE resource_access FROM PUBLIC;
REVOKE ALL PRIVILEGES ON TABLE user_permissions FROM PUBLIC;
REVOKE ALL PRIVILEGES ON TABLE audit_logs FROM PUBLIC;

ALTER DEFAULT PRIVILEGES IN SCHEMA public GRANT SELECT ON TABLES TO readonly_user;
ALTER DEFAULT PRIVILEGES IN SCHEMA public GRANT SELECT, INSERT, UPDATE ON TABLES TO data_analyst_user;
ALTER DEFAULT PRIVILEGES IN SCHEMA public GRANT SELECT, INSERT, UPDATE ON TABLES TO content_manager_user;