DROP DATABASE IF EXISTS complex_migration_db;
CREATE DATABASE complex_migration_db;
CREATE USER app_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_readonly WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_writer WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT CONNECT ON DATABASE complex_migration_db TO app_admin;
GRANT CONNECT ON DATABASE complex_migration_db TO app_readonly;
GRANT CONNECT ON DATABASE complex_migration_db TO app_writer;
DROP SCHEMA IF EXISTS enterprise;
CREATE SCHEMA enterprise;
GRANT USAGE ON SCHEMA enterprise TO app_admin;
GRANT USAGE ON SCHEMA enterprise TO app_readonly;
GRANT USAGE ON SCHEMA enterprise TO app_writer;
DROP TABLE IF EXISTS enterprise.organizations;
CREATE TABLE enterprise.organizations (
    organization_id SERIAL PRIMARY KEY,
    organization_name VARCHAR(255) NOT NULL UNIQUE,
    organization_code VARCHAR(50) NOT NULL UNIQUE,
    created_timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    headquarters_address TEXT,
    contact_email VARCHAR(254),
    contact_phone VARCHAR(20),
    industry_type VARCHAR(100),
    employee_count INTEGER,
    annual_revenue NUMERIC(15, 2),
    registration_date DATE,
    tax_identifier VARCHAR(50)
);
GRANT SELECT, INSERT, UPDATE ON enterprise.organizations TO app_writer;
GRANT SELECT ON enterprise.organizations TO app_readonly;
GRANT ALL ON enterprise.organizations TO app_admin;
DROP TABLE IF EXISTS enterprise.departments;
CREATE TABLE enterprise.departments (
    department_id SERIAL PRIMARY KEY,
    organization_id INTEGER NOT NULL REFERENCES enterprise.organizations(organization_id),
    department_name VARCHAR(255) NOT NULL,
    department_code VARCHAR(50) NOT NULL,
    manager_name VARCHAR(255),
    budget_allocation NUMERIC(12, 2),
    headcount_authorized INTEGER,
    headcount_current INTEGER,
    created_timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    description TEXT,
    cost_center_code VARCHAR(50),
    reporting_hierarchy_level INTEGER,
    UNIQUE(organization_id, department_code)
);
GRANT SELECT, INSERT, UPDATE ON enterprise.departments TO app_writer;
GRANT SELECT ON enterprise.departments TO app_readonly;
GRANT ALL ON enterprise.departments TO app_admin;
DROP TABLE IF EXISTS enterprise.employees;
CREATE TABLE enterprise.employees (
    employee_id SERIAL PRIMARY KEY,
    organization_id INTEGER NOT NULL REFERENCES enterprise.organizations(organization_id),
    department_id INTEGER NOT NULL REFERENCES enterprise.departments(department_id),
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email_address VARCHAR(254) UNIQUE NOT NULL,
    phone_number VARCHAR(20),
    employee_type VARCHAR(50),
    employment_status VARCHAR(50),
    hire_date DATE NOT NULL,
    termination_date DATE,
    salary NUMERIC(10, 2),
    job_title VARCHAR(150),
    reporting_manager_id INTEGER REFERENCES enterprise.employees(employee_id),
    created_timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    office_location VARCHAR(255),
    skill_tags TEXT,
    performance_rating NUMERIC(3, 2),
    certification_level VARCHAR(100)
);
GRANT SELECT, INSERT, UPDATE ON enterprise.employees TO app_writer;
GRANT SELECT ON enterprise.employees TO app_readonly;
GRANT ALL ON enterprise.employees TO app_admin;
DROP TABLE IF EXISTS enterprise.projects;
CREATE TABLE enterprise.projects (
    project_id SERIAL PRIMARY KEY,
    organization_id INTEGER NOT NULL REFERENCES enterprise.organizations(organization_id),
    project_name VARCHAR(255) NOT NULL,
    project_code VARCHAR(50) NOT NULL,
    project_description TEXT,
    start_date DATE NOT NULL,
    end_date DATE,
    budget NUMERIC(15, 2),
    spent_amount NUMERIC(15, 2) DEFAULT 0,
    project_manager_id INTEGER REFERENCES enterprise.employees(employee_id),
    project_status VARCHAR(50),
    priority_level VARCHAR(50),
    created_timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    client_name VARCHAR(255),
    resource_allocation NUMERIC(5, 2),
    risk_assessment VARCHAR(50),
    UNIQUE(organization_id, project_code)
);
GRANT SELECT, INSERT, UPDATE ON enterprise.projects TO app_writer;
GRANT SELECT ON enterprise.projects TO app_readonly;
GRANT ALL ON enterprise.projects TO app_admin;
DROP TABLE IF EXISTS enterprise.project_assignments;
CREATE TABLE enterprise.project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER NOT NULL REFERENCES enterprise.projects(project_id),
    employee_id INTEGER NOT NULL REFERENCES enterprise.employees(employee_id),
    allocation_percentage NUMERIC(5, 2) NOT NULL,
    assignment_start_date DATE NOT NULL,
    assignment_end_date DATE,
    role_on_project VARCHAR(100),
    created_timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    UNIQUE(project_id, employee_id, assignment_start_date)
);
GRANT SELECT, INSERT, UPDATE ON enterprise.project_assignments TO app_writer;
GRANT SELECT ON enterprise.project_assignments TO app_readonly;
GRANT ALL ON enterprise.project_assignments TO app_admin;
DROP TABLE IF EXISTS enterprise.performance_reviews;
CREATE TABLE enterprise.performance_reviews (
    review_id SERIAL PRIMARY KEY,
    employee_id INTEGER NOT NULL REFERENCES enterprise.employees(employee_id),
    reviewer_id INTEGER NOT NULL REFERENCES enterprise.employees(employee_id),
    review_period_start DATE NOT NULL,
    review_period_end DATE NOT NULL,
    overall_rating NUMERIC(3, 2),
    technical_competency_rating NUMERIC(3, 2),
    communication_rating NUMERIC(3, 2),
    leadership_rating NUMERIC(3, 2),
    collaboration_rating NUMERIC(3, 2),
    review_comments TEXT,
    recommendation_for_promotion BOOLEAN,
    salary_increase_percentage NUMERIC(5, 2),
    created_timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE
);
GRANT SELECT, INSERT, UPDATE ON enterprise.performance_reviews TO app_writer;
GRANT SELECT ON enterprise.performance_reviews TO app_readonly;
GRANT ALL ON enterprise.performance_reviews TO app_admin;
DROP TABLE IF EXISTS enterprise.audit_logs;
CREATE TABLE enterprise.audit_logs (
    log_id SERIAL PRIMARY KEY,
    table_name VARCHAR(100) NOT NULL,
    record_id INTEGER,
    operation_type VARCHAR(50) NOT NULL,
    modified_by_user VARCHAR(255),
    modified_timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    old_values TEXT,
    new_values TEXT,
    ip_address VARCHAR(45),
    session_id VARCHAR(100)
);
GRANT SELECT, INSERT ON enterprise.audit_logs TO app_writer;
GRANT SELECT ON enterprise.audit_logs TO app_readonly;
GRANT ALL ON enterprise.audit_logs TO app_admin;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA enterprise TO app_writer;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA enterprise TO app_readonly;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA enterprise TO app_admin;
CREATE INDEX idx_org_code ON enterprise.organizations(organization_code);
CREATE INDEX idx_org_active ON enterprise.organizations(is_active);
CREATE INDEX idx_dept_org ON enterprise.departments(organization_id);
CREATE INDEX idx_dept_active ON enterprise.departments(is_active);
CREATE INDEX idx_emp_org ON enterprise.employees(organization_id);
CREATE INDEX idx_emp_dept ON enterprise.employees(department_id);
CREATE INDEX idx_emp_email ON enterprise.employees(email_address);
CREATE INDEX idx_emp_active ON enterprise.employees(is_active);
CREATE INDEX idx_emp_mgr ON enterprise.employees(reporting_manager_id);
CREATE INDEX idx_proj_org ON enterprise.projects(organization_id);
CREATE INDEX idx_proj_mgr ON enterprise.projects(project_manager_id);
CREATE INDEX idx_proj_active ON enterprise.projects(is_active);
CREATE INDEX idx_assign_proj ON enterprise.project_assignments(project_id);
CREATE INDEX idx_assign_emp ON enterprise.project_assignments(employee_id);
CREATE INDEX idx_assign_active ON enterprise.project_assignments(is_active);
CREATE INDEX idx_review_emp ON enterprise.performance_reviews(employee_id);
CREATE INDEX idx_review_reviewer ON enterprise.performance_reviews(reviewer_id);
CREATE INDEX idx_audit_table ON enterprise.audit_logs(table_name);
CREATE INDEX idx_audit_timestamp ON enterprise.audit_logs(modified_timestamp);