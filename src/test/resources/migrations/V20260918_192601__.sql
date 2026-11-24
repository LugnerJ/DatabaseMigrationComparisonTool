DROP TABLE IF EXISTS audit_log CASCADE;
DROP TABLE IF EXISTS user_permissions CASCADE;
DROP TABLE IF EXISTS resource_access_control CASCADE;
DROP TABLE IF EXISTS department_hierarchy CASCADE;
DROP TABLE IF EXISTS employee_records CASCADE;
DROP TABLE IF EXISTS company_divisions CASCADE;
DROP USER IF EXISTS app_readonly;
DROP USER IF EXISTS app_readwrite;
DROP USER IF EXISTS app_admin;

CREATE USER app_readonly WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_readwrite WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE company_divisions (
    division_id SERIAL PRIMARY KEY,
    division_name VARCHAR(255) NOT NULL UNIQUE,
    division_code CHAR(4) NOT NULL UNIQUE,
    established_date DATE NOT NULL,
    budget_allocation NUMERIC(15, 2) NOT NULL CHECK (budget_allocation > 0),
    manager_email VARCHAR(255) NOT NULL,
    is_active BOOLEAN DEFAULT true,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employee_records (
    employee_id SERIAL PRIMARY KEY,
    division_id INTEGER NOT NULL REFERENCES company_divisions(division_id),
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email_address VARCHAR(255) NOT NULL UNIQUE,
    phone_number VARCHAR(20),
    hire_date DATE NOT NULL,
    employment_status VARCHAR(50) NOT NULL DEFAULT 'ACTIVE' CHECK (employment_status IN ('ACTIVE', 'INACTIVE', 'SUSPENDED', 'TERMINATED')),
    salary_range VARCHAR(50),
    department_assignment VARCHAR(150),
    is_verified BOOLEAN DEFAULT false,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE department_hierarchy (
    hierarchy_id SERIAL PRIMARY KEY,
    parent_department_id INTEGER REFERENCES department_hierarchy(hierarchy_id),
    division_id INTEGER NOT NULL REFERENCES company_divisions(division_id),
    department_name VARCHAR(200) NOT NULL,
    department_code VARCHAR(10) NOT NULL UNIQUE,
    head_employee_id INTEGER REFERENCES employee_records(employee_id),
    budget_percentage NUMERIC(5, 2) CHECK (budget_percentage >= 0 AND budget_percentage <= 100),
    operational_year INTEGER NOT NULL,
    is_operational BOOLEAN DEFAULT true,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE resource_access_control (
    access_control_id SERIAL PRIMARY KEY,
    employee_id INTEGER NOT NULL REFERENCES employee_records(employee_id) ON DELETE CASCADE,
    resource_type VARCHAR(100) NOT NULL,
    resource_identifier VARCHAR(255) NOT NULL,
    access_level VARCHAR(50) NOT NULL CHECK (access_level IN ('VIEW_ONLY', 'EDIT', 'DELETE', 'ADMIN')),
    granted_by_employee_id INTEGER REFERENCES employee_records(employee_id),
    grant_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    expiration_date TIMESTAMP,
    is_delegated BOOLEAN DEFAULT false,
    requires_approval BOOLEAN DEFAULT false,
    approval_status VARCHAR(50) DEFAULT 'PENDING' CHECK (approval_status IN ('PENDING', 'APPROVED', 'REJECTED', 'EXPIRED')),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE user_permissions (
    permission_id SERIAL PRIMARY KEY,
    employee_id INTEGER NOT NULL REFERENCES employee_records(employee_id) ON DELETE CASCADE,
    permission_name VARCHAR(100) NOT NULL,
    permission_scope VARCHAR(100) NOT NULL,
    object_type VARCHAR(100),
    object_id INTEGER,
    is_inherited BOOLEAN DEFAULT false,
    source_role VARCHAR(100),
    is_revoked BOOLEAN DEFAULT false,
    revocation_reason VARCHAR(500),
    revoked_at TIMESTAMP,
    revoked_by_employee_id INTEGER REFERENCES employee_records(employee_id),
    effective_from TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    effective_until TIMESTAMP,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE audit_log (
    audit_id BIGSERIAL PRIMARY KEY,
    action_type VARCHAR(100) NOT NULL CHECK (action_type IN ('CREATE', 'UPDATE', 'DELETE', 'READ', 'PERMISSION_GRANT', 'PERMISSION_REVOKE', 'ACCESS_GRANT', 'ACCESS_REVOKE')),
    entity_type VARCHAR(100) NOT NULL,
    entity_id INTEGER,
    performed_by_employee_id INTEGER REFERENCES employee_records(employee_id),
    description TEXT NOT NULL,
    old_values JSON,
    new_values JSON,
    ip_address VARCHAR(45),
    user_agent VARCHAR(500),
    status VARCHAR(50) NOT NULL DEFAULT 'SUCCESS' CHECK (status IN ('SUCCESS', 'FAILURE', 'PARTIAL')),
    error_message VARCHAR(1000),
    execution_duration_ms INTEGER,
    transaction_id VARCHAR(50),
    correlation_id VARCHAR(100),
    source_system VARCHAR(100),
    affected_records_count INTEGER,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE INDEX idx_employee_division ON employee_records(division_id);
CREATE INDEX idx_employee_email ON employee_records(email_address);
CREATE INDEX idx_employee_status ON employee_records(employment_status);
CREATE INDEX idx_resource_access_employee ON resource_access_control(employee_id);
CREATE INDEX idx_resource_access_level ON resource_access_control(access_level);
CREATE INDEX idx_resource_access_expiry ON resource_access_control(expiration_date);
CREATE INDEX idx_user_permissions_employee ON user_permissions(employee_id);
CREATE INDEX idx_user_permissions_revoked ON user_permissions(is_revoked);
CREATE INDEX idx_audit_action_type ON audit_log(action_type);
CREATE INDEX idx_audit_entity ON audit_log(entity_type, entity_id);
CREATE INDEX idx_audit_timestamp ON audit_log(created_at);
CREATE INDEX idx_audit_performer ON audit_log(performed_by_employee_id);
CREATE INDEX idx_department_division ON department_hierarchy(division_id);
CREATE INDEX idx_department_operational ON department_hierarchy(is_operational);
CREATE INDEX idx_department_year ON department_hierarchy(operational_year);

GRANT CONNECT ON DATABASE postgres TO app_readonly;
GRANT CONNECT ON DATABASE postgres TO app_readwrite;
GRANT CONNECT ON DATABASE postgres TO app_admin;

GRANT USAGE ON SCHEMA public TO app_readonly;
GRANT USAGE ON SCHEMA public TO app_readwrite;
GRANT USAGE ON SCHEMA public TO app_admin;

GRANT SELECT ON ALL TABLES IN SCHEMA public TO app_readonly;
GRANT SELECT ON ALL SEQUENCES IN SCHEMA public TO app_readonly;

GRANT SELECT, INSERT, UPDATE ON ALL TABLES IN SCHEMA public TO app_readwrite;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO app_readwrite;

GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA public TO app_admin;
GRANT ALL PRIVILEGES ON ALL SEQUENCES IN SCHEMA public TO app_admin;

ALTER DEFAULT PRIVILEGES IN SCHEMA public GRANT SELECT ON TABLES TO app_readonly;
ALTER DEFAULT PRIVILEGES IN SCHEMA public GRANT SELECT, INSERT, UPDATE ON TABLES TO app_readwrite;
ALTER DEFAULT PRIVILEGES IN SCHEMA public GRANT ALL ON TABLES TO app_admin;

REVOKE CREATE ON SCHEMA public FROM PUBLIC;
GRANT CREATE ON SCHEMA public TO app_admin;

GRANT EXECUTE ON ALL FUNCTIONS IN SCHEMA public TO app_readonly;
GRANT EXECUTE ON ALL FUNCTIONS IN SCHEMA public TO app_readwrite;
GRANT EXECUTE ON ALL FUNCTIONS IN SCHEMA public TO app_admin;

ALTER DEFAULT PRIVILEGES IN SCHEMA public GRANT EXECUTE ON FUNCTIONS TO app_readonly;
ALTER DEFAULT PRIVILEGES IN SCHEMA public GRANT EXECUTE ON FUNCTIONS TO app_readwrite;
ALTER DEFAULT PRIVILEGES IN SCHEMA public GRANT EXECUTE ON FUNCTIONS TO app_admin;

COMMENT ON TABLE company_divisions IS 'Stores organizational divisions with budget and management information';
COMMENT ON TABLE employee_records IS 'Contains employee information including hiring, status, and departmental assignment';
COMMENT ON TABLE department_hierarchy IS 'Manages hierarchical department structures across divisions';
COMMENT ON TABLE resource_access_control IS 'Controls granular access to resources with approval workflows';
COMMENT ON TABLE user_permissions IS 'Tracks permission assignments with inheritance and revocation tracking';
COMMENT ON TABLE audit_log IS 'Comprehensive audit trail of all system actions and changes';

COMMENT ON COLUMN company_divisions.division_code IS 'Unique 4-character code identifying the division';
COMMENT ON COLUMN employee_records.employment_status IS 'Current employment status of the employee';
COMMENT ON COLUMN resource_access_control.access_level IS 'Level of access granted: VIEW_ONLY, EDIT, DELETE, or ADMIN';
COMMENT ON COLUMN user_permissions.is_inherited IS 'Indicates if permission is inherited from a role';
COMMENT ON COLUMN audit_log.action_type IS 'Type of action performed on the system';