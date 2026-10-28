DROP TABLE IF EXISTS audit_logs CASCADE;
DROP TABLE IF EXISTS user_permissions CASCADE;
DROP TABLE IF EXISTS resource_allocations CASCADE;
DROP TABLE IF EXISTS departments CASCADE;
DROP TABLE IF EXISTS employees CASCADE;
DROP TABLE IF EXISTS organizations CASCADE;
DROP SCHEMA IF EXISTS management CASCADE;
DROP USER IF EXISTS app_manager;
DROP USER IF EXISTS audit_reviewer;
DROP USER IF EXISTS data_analyst;

CREATE SCHEMA management;

CREATE USER app_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER audit_reviewer WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER data_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE organizations (
    organization_id BIGSERIAL PRIMARY KEY,
    organization_name VARCHAR(255) NOT NULL,
    organization_code VARCHAR(50) UNIQUE NOT NULL,
    established_date DATE NOT NULL,
    country VARCHAR(100) NOT NULL,
    region VARCHAR(100),
    headquarters_address TEXT,
    contact_email VARCHAR(255),
    contact_phone VARCHAR(20),
    website_url VARCHAR(255),
    employee_count INTEGER,
    annual_revenue NUMERIC(15, 2),
    industry_sector VARCHAR(100),
    is_active BOOLEAN DEFAULT true,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE departments (
    department_id BIGSERIAL PRIMARY KEY,
    organization_id BIGINT NOT NULL REFERENCES organizations(organization_id),
    department_name VARCHAR(255) NOT NULL,
    department_code VARCHAR(50) NOT NULL,
    department_manager_id BIGINT,
    budget_allocation NUMERIC(12, 2),
    location VARCHAR(255),
    description TEXT,
    establishment_date DATE,
    is_operational BOOLEAN DEFAULT true,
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
    email_address VARCHAR(255) UNIQUE NOT NULL,
    phone_number VARCHAR(20),
    date_of_birth DATE,
    employee_status VARCHAR(50) DEFAULT 'ACTIVE',
    employment_type VARCHAR(50),
    hire_date DATE NOT NULL,
    salary NUMERIC(10, 2),
    manager_id BIGINT REFERENCES employees(employee_id),
    office_location VARCHAR(255),
    job_title VARCHAR(150),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE resource_allocations (
    allocation_id BIGSERIAL PRIMARY KEY,
    employee_id BIGINT NOT NULL REFERENCES employees(employee_id),
    department_id BIGINT NOT NULL REFERENCES departments(department_id),
    resource_type VARCHAR(100) NOT NULL,
    resource_name VARCHAR(255) NOT NULL,
    quantity_allocated INTEGER NOT NULL,
    quantity_used INTEGER DEFAULT 0,
    allocation_date DATE NOT NULL,
    expiration_date DATE,
    allocation_status VARCHAR(50) DEFAULT 'ACTIVE',
    cost_per_unit NUMERIC(10, 2),
    total_cost NUMERIC(12, 2),
    approval_status VARCHAR(50),
    approver_employee_id BIGINT REFERENCES employees(employee_id),
    notes TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE user_permissions (
    permission_id BIGSERIAL PRIMARY KEY,
    user_name VARCHAR(100) NOT NULL,
    resource_type VARCHAR(100) NOT NULL,
    resource_id BIGINT,
    permission_level VARCHAR(50) NOT NULL,
    operation_type VARCHAR(50),
    granted_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    expiration_date TIMESTAMP,
    is_revoked BOOLEAN DEFAULT false,
    revoked_date TIMESTAMP,
    revoked_by VARCHAR(100),
    grant_reason TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE audit_logs (
    log_id BIGSERIAL PRIMARY KEY,
    user_name VARCHAR(100) NOT NULL,
    table_name VARCHAR(100) NOT NULL,
    operation_type VARCHAR(50) NOT NULL,
    record_id BIGINT,
    old_values JSONB,
    new_values JSONB,
    operation_timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    ip_address VARCHAR(45),
    session_identifier VARCHAR(255),
    change_reason TEXT,
    affected_rows INTEGER,
    execution_time_milliseconds INTEGER,
    success_status BOOLEAN DEFAULT true,
    error_message TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

ALTER TABLE organizations OWNER TO app_manager;
ALTER TABLE departments OWNER TO app_manager;
ALTER TABLE employees OWNER TO app_manager;
ALTER TABLE resource_allocations OWNER TO app_manager;
ALTER TABLE user_permissions OWNER TO app_manager;
ALTER TABLE audit_logs OWNER TO app_manager;

GRANT USAGE ON SCHEMA management TO app_manager, audit_reviewer, data_analyst;

GRANT SELECT, INSERT, UPDATE, DELETE ON organizations TO app_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON departments TO app_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO app_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON resource_allocations TO app_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON user_permissions TO app_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON audit_logs TO app_manager;

GRANT SELECT ON organizations TO audit_reviewer;
GRANT SELECT ON departments TO audit_reviewer;
GRANT SELECT ON employees TO audit_reviewer;
GRANT SELECT ON resource_allocations TO audit_reviewer;
GRANT SELECT ON user_permissions TO audit_reviewer;
GRANT SELECT ON audit_logs TO audit_reviewer;

GRANT SELECT ON organizations TO data_analyst;
GRANT SELECT ON departments TO data_analyst;
GRANT SELECT ON employees TO data_analyst;
GRANT SELECT ON resource_allocations TO data_analyst;

GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO app_manager;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO audit_reviewer;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO data_analyst;

INSERT INTO organizations (organization_name, organization_code, established_date, country, region, contact_email, industry_sector, is_active) 
VALUES ('TechCorp International', 'TECH001', '2015-03-15', 'United States', 'North America', 'info@techcorp.com', 'Information Technology', true);

INSERT INTO departments (organization_id, department_name, department_code, budget_allocation, location, is_operational) 
VALUES (1, 'Engineering Division', 'ENG001', 500000.00, 'San Francisco', true);

INSERT INTO employees (organization_id, department_id, first_name, last_name, email_address, employment_type, hire_date, salary, job_title, employee_status) 
VALUES (1, 1, 'John', 'Manager', 'john.manager@techcorp.com', 'FULL_TIME', '2018-06-01', 95000.00, 'Engineering Manager', 'ACTIVE');

INSERT INTO user_permissions (user_name, resource_type, resource_id, permission_level, operation_type, grant_reason) 
VALUES ('app_manager', 'TABLE', 1, 'ADMIN', 'ALL', 'Default administrative access granted');

INSERT INTO audit_logs (user_name, table_name, operation_type, record_id, new_values, success_status, affected_rows) 
VALUES ('app_manager', 'organizations', 'INSERT', 1, '{"organization_name": "TechCorp International", "organization_code": "TECH001"}', true, 1);