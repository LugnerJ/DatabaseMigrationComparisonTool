DROP TABLE IF EXISTS audit_logs CASCADE;
DROP TABLE IF EXISTS user_permissions CASCADE;
DROP TABLE IF EXISTS role_assignments CASCADE;
DROP TABLE IF EXISTS departments CASCADE;
DROP TABLE IF EXISTS employees CASCADE;
DROP TABLE IF EXISTS organizations CASCADE;
DROP USER IF EXISTS app_admin;
DROP USER IF EXISTS app_user;
DROP USER IF EXISTS app_readonly;

CREATE USER app_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_readonly WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE organizations (
    organization_id BIGSERIAL PRIMARY KEY,
    organization_name VARCHAR(255) NOT NULL UNIQUE,
    organization_code VARCHAR(50) NOT NULL UNIQUE,
    registration_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    contact_email VARCHAR(255),
    contact_phone VARCHAR(20),
    headquarters_address TEXT,
    founded_year INTEGER,
    employee_count INTEGER DEFAULT 0,
    annual_revenue NUMERIC(15, 2),
    industry_sector VARCHAR(100),
    registration_number VARCHAR(50) UNIQUE,
    tax_identification_number VARCHAR(50) UNIQUE,
    metadata JSONB DEFAULT '{}'::jsonb,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE departments (
    department_id BIGSERIAL PRIMARY KEY,
    organization_id BIGINT NOT NULL REFERENCES organizations(organization_id),
    department_name VARCHAR(255) NOT NULL,
    department_code VARCHAR(50) NOT NULL,
    department_description TEXT,
    manager_id BIGINT,
    budget_allocation NUMERIC(12, 2),
    head_count INTEGER DEFAULT 0,
    location_city VARCHAR(100),
    location_country VARCHAR(100),
    establishment_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    parent_department_id BIGINT REFERENCES departments(department_id),
    performance_rating NUMERIC(3, 2),
    strategic_goals TEXT,
    quarterly_objectives TEXT,
    metadata JSONB DEFAULT '{}'::jsonb,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    UNIQUE(organization_id, department_code)
);

CREATE TABLE employees (
    employee_id BIGSERIAL PRIMARY KEY,
    organization_id BIGINT NOT NULL REFERENCES organizations(organization_id),
    department_id BIGINT NOT NULL REFERENCES departments(department_id),
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email_address VARCHAR(255) NOT NULL UNIQUE,
    phone_number VARCHAR(20),
    date_of_birth DATE,
    employee_code VARCHAR(50) NOT NULL UNIQUE,
    job_title VARCHAR(150),
    employment_type VARCHAR(50),
    employment_status VARCHAR(50) DEFAULT 'ACTIVE',
    hire_date TIMESTAMP NOT NULL,
    termination_date TIMESTAMP,
    salary_amount NUMERIC(12, 2),
    currency_code VARCHAR(3) DEFAULT 'USD',
    direct_manager_id BIGINT REFERENCES employees(employee_id),
    office_location VARCHAR(100),
    work_shift VARCHAR(50),
    performance_score NUMERIC(3, 2),
    years_of_experience INTEGER,
    education_level VARCHAR(100),
    professional_certifications TEXT,
    emergency_contact_name VARCHAR(255),
    emergency_contact_phone VARCHAR(20),
    skills_profile TEXT,
    training_completed TEXT,
    metadata JSONB DEFAULT '{}'::jsonb,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE role_assignments (
    role_assignment_id BIGSERIAL PRIMARY KEY,
    employee_id BIGINT NOT NULL REFERENCES employees(employee_id),
    role_name VARCHAR(100) NOT NULL,
    role_description TEXT,
    assignment_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    expiration_date TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    assignment_type VARCHAR(50),
    approval_status VARCHAR(50) DEFAULT 'PENDING',
    approver_id BIGINT REFERENCES employees(employee_id),
    approval_timestamp TIMESTAMP,
    approval_comments TEXT,
    assigned_by_id BIGINT REFERENCES employees(employee_id),
    department_specific_permissions TEXT,
    metadata JSONB DEFAULT '{}'::jsonb,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE user_permissions (
    permission_id BIGSERIAL PRIMARY KEY,
    role_assignment_id BIGINT NOT NULL REFERENCES role_assignments(role_assignment_id),
    permission_name VARCHAR(255) NOT NULL,
    permission_category VARCHAR(100),
    resource_type VARCHAR(100),
    resource_identifier VARCHAR(255),
    action_allowed VARCHAR(100),
    permission_scope VARCHAR(50),
    is_delegable BOOLEAN DEFAULT FALSE,
    delegation_depth INTEGER DEFAULT 0,
    granted_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    expiration_date TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    grant_reason TEXT,
    audit_trail TEXT,
    conditional_logic JSONB DEFAULT '{}'::jsonb,
    metadata JSONB DEFAULT '{}'::jsonb,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    UNIQUE(role_assignment_id, permission_name, resource_identifier)
);

CREATE TABLE audit_logs (
    audit_log_id BIGSERIAL PRIMARY KEY,
    employee_id BIGINT REFERENCES employees(employee_id),
    action_performed VARCHAR(255) NOT NULL,
    action_category VARCHAR(100),
    affected_table_name VARCHAR(100),
    affected_record_id BIGINT,
    old_values JSONB DEFAULT '{}'::jsonb,
    new_values JSONB DEFAULT '{}'::jsonb,
    change_summary TEXT,
    action_timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    ip_address VARCHAR(45),
    user_agent TEXT,
    session_identifier VARCHAR(255),
    organization_id BIGINT REFERENCES organizations(organization_id),
    department_id BIGINT REFERENCES departments(department_id),
    approval_status VARCHAR(50),
    risk_level VARCHAR(50),
    system_notes TEXT,
    remediation_actions TEXT,
    compliance_reference VARCHAR(100),
    data_sensitivity_level VARCHAR(50),
    encryption_status VARCHAR(50),
    metadata JSONB DEFAULT '{}'::jsonb,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

GRANT USAGE ON SCHEMA public TO app_admin, app_user, app_readonly;

GRANT SELECT, INSERT, UPDATE, DELETE ON organizations TO app_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON departments TO app_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO app_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON role_assignments TO app_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON user_permissions TO app_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON audit_logs TO app_admin;

GRANT SELECT, INSERT, UPDATE ON organizations TO app_user;
GRANT SELECT, INSERT, UPDATE ON departments TO app_user;
GRANT SELECT, INSERT, UPDATE ON employees TO app_user;
GRANT SELECT, INSERT, UPDATE ON role_assignments TO app_user;
GRANT SELECT, INSERT, UPDATE ON user_permissions TO app_user;
GRANT SELECT, INSERT ON audit_logs TO app_user;

GRANT SELECT ON organizations TO app_readonly;
GRANT SELECT ON departments TO app_readonly;
GRANT SELECT ON employees TO app_readonly;
GRANT SELECT ON role_assignments TO app_readonly;
GRANT SELECT ON user_permissions TO app_readonly;
GRANT SELECT ON audit_logs TO app_readonly;

GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO app_admin, app_user;

CREATE INDEX idx_organizations_active_status ON organizations(is_active, organization_id);
CREATE INDEX idx_organizations_registration_date ON organizations(registration_date DESC);
CREATE INDEX idx_departments_organization_id ON departments(organization_id, is_active);
CREATE INDEX idx_departments_parent_id ON departments(parent_department_id);
CREATE INDEX idx_employees_organization_id ON employees(organization_id, employment_status);
CREATE INDEX idx_employees_department_id ON employees(department_id);
CREATE INDEX idx_employees_manager_id ON employees(direct_manager_id);
CREATE INDEX idx_employees_email ON employees(email_address);
CREATE INDEX idx_role_assignments_employee_id ON role_assignments(employee_id, is_active);
CREATE INDEX idx_role_assignments_approval_status ON role_assignments(approval_status);
CREATE INDEX idx_user_permissions_role_assignment_id ON user_permissions(role_assignment_id, is_active);
CREATE INDEX idx_user_permissions_resource ON user_permissions(resource_type, resource_identifier);
CREATE INDEX idx_audit_logs_employee_id ON audit_logs(employee_id, action_timestamp DESC);
CREATE INDEX idx_audit_logs_organization_id ON audit_logs(organization_id);
CREATE INDEX idx_audit_logs_affected_table ON audit_logs(affected_table_name, action_timestamp DESC);
CREATE INDEX idx_audit_logs_action_category ON audit_logs(action_category);

ALTER TABLE organizations OWNER TO app_admin;
ALTER TABLE departments OWNER TO app_admin;
ALTER TABLE employees OWNER TO app_admin;
ALTER TABLE role_assignments OWNER TO app_admin;
ALTER TABLE user_permissions OWNER TO app_admin;
ALTER TABLE audit_logs OWNER TO app_admin;