DROP DATABASE IF EXISTS advanced_migration_db;

CREATE DATABASE advanced_migration_db;

DROP USER IF EXISTS admin_user;
DROP USER IF EXISTS app_user;
DROP USER IF EXISTS read_only_user;

CREATE USER admin_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER read_only_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

DROP SCHEMA IF EXISTS business_logic CASCADE;
DROP SCHEMA IF EXISTS audit_logs CASCADE;
DROP SCHEMA IF EXISTS reporting CASCADE;

CREATE SCHEMA business_logic;
CREATE SCHEMA audit_logs;
CREATE SCHEMA reporting;

DROP TABLE IF EXISTS business_logic.organizations CASCADE;
DROP TABLE IF EXISTS business_logic.departments CASCADE;
DROP TABLE IF EXISTS business_logic.employees CASCADE;
DROP TABLE IF EXISTS business_logic.projects CASCADE;
DROP TABLE IF EXISTS business_logic.project_assignments CASCADE;
DROP TABLE IF EXISTS business_logic.performance_reviews CASCADE;
DROP TABLE IF EXISTS audit_logs.change_log CASCADE;
DROP TABLE IF EXISTS audit_logs.access_log CASCADE;
DROP TABLE IF EXISTS reporting.employee_summary CASCADE;
DROP TABLE IF EXISTS reporting.department_metrics CASCADE;

CREATE TABLE business_logic.organizations (
    organization_id SERIAL PRIMARY KEY,
    organization_name VARCHAR(255) NOT NULL UNIQUE,
    founded_date DATE NOT NULL,
    headquarters_location VARCHAR(255),
    industry_type VARCHAR(100),
    employee_count INTEGER CHECK (employee_count >= 0),
    annual_revenue NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE business_logic.departments (
    department_id SERIAL PRIMARY KEY,
    organization_id INTEGER NOT NULL REFERENCES business_logic.organizations(organization_id) ON DELETE RESTRICT,
    department_name VARCHAR(255) NOT NULL,
    department_code VARCHAR(50) NOT NULL,
    budget_allocation NUMERIC(12, 2),
    manager_id INTEGER,
    location VARCHAR(255),
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    UNIQUE(organization_id, department_code)
);

CREATE TABLE business_logic.employees (
    employee_id SERIAL PRIMARY KEY,
    department_id INTEGER NOT NULL REFERENCES business_logic.departments(department_id) ON DELETE RESTRICT,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email_address VARCHAR(255) NOT NULL UNIQUE,
    phone_number VARCHAR(20),
    employment_date DATE NOT NULL,
    employment_type VARCHAR(50) CHECK (employment_type IN ('Full-Time', 'Part-Time', 'Contract', 'Temporary')),
    salary NUMERIC(10, 2) CHECK (salary > 0),
    job_title VARCHAR(150),
    is_manager BOOLEAN DEFAULT FALSE,
    manager_id INTEGER REFERENCES business_logic.employees(employee_id),
    work_location VARCHAR(255),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE business_logic.projects (
    project_id SERIAL PRIMARY KEY,
    organization_id INTEGER NOT NULL REFERENCES business_logic.organizations(organization_id) ON DELETE RESTRICT,
    project_name VARCHAR(255) NOT NULL,
    project_description TEXT,
    start_date DATE NOT NULL,
    end_date DATE,
    status VARCHAR(50) CHECK (status IN ('Planning', 'Active', 'On Hold', 'Completed', 'Cancelled')),
    budget NUMERIC(12, 2),
    priority VARCHAR(20) CHECK (priority IN ('Low', 'Medium', 'High', 'Critical')),
    project_manager_id INTEGER REFERENCES business_logic.employees(employee_id),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE business_logic.project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER NOT NULL REFERENCES business_logic.projects(project_id) ON DELETE RESTRICT,
    employee_id INTEGER NOT NULL REFERENCES business_logic.employees(employee_id) ON DELETE RESTRICT,
    assignment_role VARCHAR(150),
    allocation_percentage NUMERIC(5, 2) CHECK (allocation_percentage > 0 AND allocation_percentage <= 100),
    assignment_start_date DATE NOT NULL,
    assignment_end_date DATE,
    is_lead BOOLEAN DEFAULT FALSE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    UNIQUE(project_id, employee_id)
);

CREATE TABLE business_logic.performance_reviews (
    review_id SERIAL PRIMARY KEY,
    employee_id INTEGER NOT NULL REFERENCES business_logic.employees(employee_id) ON DELETE RESTRICT,
    reviewer_id INTEGER NOT NULL REFERENCES business_logic.employees(employee_id) ON DELETE RESTRICT,
    review_date DATE NOT NULL,
    rating NUMERIC(3, 1) CHECK (rating >= 1 AND rating <= 5),
    technical_skills_score NUMERIC(3, 1) CHECK (technical_skills_score >= 1 AND technical_skills_score <= 5),
    communication_score NUMERIC(3, 1) CHECK (communication_score >= 1 AND communication_score <= 5),
    teamwork_score NUMERIC(3, 1) CHECK (teamwork_score >= 1 AND teamwork_score <= 5),
    overall_comments TEXT,
    recommendations TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE audit_logs.change_log (
    change_id BIGSERIAL PRIMARY KEY,
    table_name VARCHAR(255) NOT NULL,
    record_id INTEGER,
    change_type VARCHAR(20) CHECK (change_type IN ('INSERT', 'UPDATE', 'DELETE')),
    old_values TEXT,
    new_values TEXT,
    changed_by VARCHAR(255),
    change_timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    change_reason VARCHAR(500)
);

CREATE TABLE audit_logs.access_log (
    access_id BIGSERIAL PRIMARY KEY,
    user_name VARCHAR(255) NOT NULL,
    accessed_table VARCHAR(255),
    access_type VARCHAR(20) CHECK (access_type IN ('SELECT', 'INSERT', 'UPDATE', 'DELETE', 'EXECUTE')),
    access_timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    ip_address VARCHAR(45),
    success_status BOOLEAN DEFAULT TRUE,
    access_reason VARCHAR(255)
);

CREATE TABLE reporting.employee_summary (
    summary_id SERIAL PRIMARY KEY,
    employee_id INTEGER NOT NULL REFERENCES business_logic.employees(employee_id) ON DELETE RESTRICT,
    total_projects_assigned INTEGER DEFAULT 0,
    total_allocation_percentage NUMERIC(5, 2) DEFAULT 0,
    average_performance_rating NUMERIC(3, 1),
    last_review_date DATE,
    years_in_organization NUMERIC(5, 2),
    department_name VARCHAR(255),
    manager_name VARCHAR(255),
    summary_generated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    summary_updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE reporting.department_metrics (
    metric_id SERIAL PRIMARY KEY,
    department_id INTEGER NOT NULL REFERENCES business_logic.departments(department_id) ON DELETE RESTRICT,
    total_employees INTEGER DEFAULT 0,
    total_budget_allocated NUMERIC(12, 2),
    total_active_projects INTEGER DEFAULT 0,
    average_employee_rating NUMERIC(3, 1),
    budget_utilization_percentage NUMERIC(5, 2),
    metric_generated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    metric_updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE INDEX idx_organizations_industry ON business_logic.organizations(industry_type);
CREATE INDEX idx_departments_organization ON business_logic.departments(organization_id);
CREATE INDEX idx_departments_active ON business_logic.departments(is_active);
CREATE INDEX idx_employees_department ON business_logic.employees(department_id);
CREATE INDEX idx_employees_email ON business_logic.employees(email_address);
CREATE INDEX idx_employees_manager ON business_logic.employees(manager_id);
CREATE INDEX idx_projects_organization ON business_logic.projects(organization_id);
CREATE INDEX idx_projects_status ON business_logic.projects(status);
CREATE INDEX idx_projects_manager ON business_logic.projects(project_manager_id);
CREATE INDEX idx_project_assignments_project ON business_logic.project_assignments(project_id);
CREATE INDEX idx_project_assignments_employee ON business_logic.project_assignments(employee_id);
CREATE INDEX idx_performance_reviews_employee ON business_logic.performance_reviews(employee_id);
CREATE INDEX idx_performance_reviews_date ON business_logic.performance_reviews(review_date);
CREATE INDEX idx_audit_change_log_table ON audit_logs.change_log(table_name);
CREATE INDEX idx_audit_change_log_timestamp ON audit_logs.change_log(change_timestamp);
CREATE INDEX idx_audit_access_log_user ON audit_logs.access_log(user_name);
CREATE INDEX idx_audit_access_log_timestamp ON audit_logs.access_log(access_timestamp);
CREATE INDEX idx_reporting_employee_summary_employee ON reporting.employee_summary(employee_id);
CREATE INDEX idx_reporting_department_metrics_department ON reporting.department_metrics(department_id);

GRANT USAGE ON SCHEMA business_logic TO app_user;
GRANT USAGE ON SCHEMA business_logic TO read_only_user;
GRANT USAGE ON SCHEMA audit_logs TO app_user;
GRANT USAGE ON SCHEMA reporting TO app_user;
GRANT USAGE ON SCHEMA reporting TO read_only_user;

GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA business_logic TO admin_user;
GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA audit_logs TO admin_user;
GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA reporting TO admin_user;
GRANT ALL PRIVILEGES ON ALL SEQUENCES IN SCHEMA business_logic TO admin_user;
GRANT ALL PRIVILEGES ON ALL SEQUENCES IN SCHEMA audit_logs TO admin_user;
GRANT ALL PRIVILEGES ON ALL SEQUENCES IN SCHEMA reporting TO admin_user;

GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA business_logic TO app_user;
GRANT USAGE ON ALL SEQUENCES IN SCHEMA business_logic TO app_user;
GRANT SELECT, INSERT ON ALL TABLES IN SCHEMA audit_logs TO app_user;
GRANT USAGE ON ALL SEQUENCES IN SCHEMA audit_logs TO app_user;
GRANT SELECT, INSERT, UPDATE ON ALL TABLES IN SCHEMA reporting TO app_user;
GRANT USAGE ON ALL SEQUENCES IN SCHEMA reporting TO app_user;

GRANT SELECT ON ALL TABLES IN SCHEMA business_logic TO read_only_user;
GRANT SELECT ON ALL TABLES IN SCHEMA audit_logs TO read_only_user;
GRANT SELECT ON ALL TABLES IN SCHEMA reporting TO read_only_user