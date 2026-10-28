DROP DATABASE IF EXISTS complex_migration_db;
CREATE DATABASE complex_migration_db;

CREATE SCHEMA IF NOT EXISTS business_domain;
CREATE SCHEMA IF NOT EXISTS audit_domain;
CREATE SCHEMA IF NOT EXISTS reporting_domain;

DROP USER IF EXISTS app_user;
DROP USER IF EXISTS audit_user;
DROP USER IF EXISTS reporting_user;
DROP USER IF EXISTS migration_executor;

CREATE USER app_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER audit_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER reporting_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER migration_executor WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT CONNECT ON DATABASE complex_migration_db TO app_user;
GRANT CONNECT ON DATABASE complex_migration_db TO audit_user;
GRANT CONNECT ON DATABASE complex_migration_db TO reporting_user;
GRANT CONNECT ON DATABASE complex_migration_db TO migration_executor;

GRANT USAGE ON SCHEMA business_domain TO app_user;
GRANT USAGE ON SCHEMA business_domain TO migration_executor;
GRANT USAGE ON SCHEMA audit_domain TO audit_user;
GRANT USAGE ON SCHEMA audit_domain TO migration_executor;
GRANT USAGE ON SCHEMA reporting_domain TO reporting_user;
GRANT USAGE ON SCHEMA reporting_domain TO migration_executor;

CREATE TABLE IF NOT EXISTS business_domain.organizations (
    organization_id BIGSERIAL PRIMARY KEY,
    organization_name VARCHAR(500) NOT NULL UNIQUE,
    organization_description TEXT,
    organization_registration_number VARCHAR(100) UNIQUE,
    organization_tax_identification_number VARCHAR(50) UNIQUE,
    organization_founded_year INTEGER,
    organization_headquarters_country VARCHAR(100),
    organization_headquarters_city VARCHAR(100),
    organization_status VARCHAR(50) DEFAULT 'active',
    organization_created_timestamp TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    organization_updated_timestamp TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    organization_is_deleted BOOLEAN DEFAULT FALSE
);

CREATE TABLE IF NOT EXISTS business_domain.departments (
    department_id BIGSERIAL PRIMARY KEY,
    department_name VARCHAR(255) NOT NULL,
    department_code VARCHAR(50) NOT NULL,
    organization_id BIGINT NOT NULL REFERENCES business_domain.organizations(organization_id) ON DELETE RESTRICT,
    department_parent_department_id BIGINT REFERENCES business_domain.departments(department_id) ON DELETE RESTRICT,
    department_budget_allocation DECIMAL(18, 2) DEFAULT 0.00,
    department_employee_count INTEGER DEFAULT 0,
    department_description TEXT,
    department_manager_email VARCHAR(254),
    department_status VARCHAR(50) DEFAULT 'operational',
    department_created_timestamp TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    department_updated_timestamp TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT department_unique_code_per_org UNIQUE(organization_id, department_code)
);

CREATE TABLE IF NOT EXISTS business_domain.employees (
    employee_id BIGSERIAL PRIMARY KEY,
    employee_first_name VARCHAR(100) NOT NULL,
    employee_last_name VARCHAR(100) NOT NULL,
    employee_email_address VARCHAR(254) NOT NULL UNIQUE,
    employee_phone_number VARCHAR(20),
    employee_mobile_number VARCHAR(20),
    employee_date_of_birth DATE,
    employee_gender VARCHAR(20),
    employee_nationality VARCHAR(100),
    organization_id BIGINT NOT NULL REFERENCES business_domain.organizations(organization_id) ON DELETE RESTRICT,
    department_id BIGINT NOT NULL REFERENCES business_domain.departments(department_id) ON DELETE RESTRICT,
    employee_job_title VARCHAR(150) NOT NULL,
    employee_employment_type VARCHAR(50) NOT NULL,
    employee_salary DECIMAL(18, 2),
    employee_hire_date DATE NOT NULL,
    employee_termination_date DATE,
    employee_manager_id BIGINT REFERENCES business_domain.employees(employee_id),
    employee_office_location VARCHAR(150),
    employee_status VARCHAR(50) DEFAULT 'active',
    employee_created_timestamp TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    employee_updated_timestamp TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    employee_is_deleted BOOLEAN DEFAULT FALSE,
    CONSTRAINT employee_email_format CHECK (employee_email_address ~ '^[A-Za-z0-9._%+-]+@[A-Za-z0-9.-]+\.[A-Z|a-z]{2,}$')
);

CREATE TABLE IF NOT EXISTS business_domain.projects (
    project_id BIGSERIAL PRIMARY KEY,
    project_name VARCHAR(300) NOT NULL,
    project_code VARCHAR(100) NOT NULL UNIQUE,
    project_description TEXT,
    organization_id BIGINT NOT NULL REFERENCES business_domain.organizations(organization_id) ON DELETE RESTRICT,
    project_start_date DATE NOT NULL,
    project_end_date DATE,
    project_budget DECIMAL(18, 2),
    project_status VARCHAR(50) DEFAULT 'planning',
    project_priority_level VARCHAR(50) DEFAULT 'medium',
    project_manager_id BIGINT NOT NULL REFERENCES business_domain.employees(employee_id) ON DELETE RESTRICT,
    project_sponsor_id BIGINT REFERENCES business_domain.employees(employee_id),
    project_created_timestamp TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    project_updated_timestamp TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT project_date_validation CHECK (project_end_date IS NULL OR project_end_date >= project_start_date)
);

CREATE TABLE IF NOT EXISTS business_domain.project_assignments (
    assignment_id BIGSERIAL PRIMARY KEY,
    project_id BIGINT NOT NULL REFERENCES business_domain.projects(project_id) ON DELETE RESTRICT,
    employee_id BIGINT NOT NULL REFERENCES business_domain.employees(employee_id) ON DELETE RESTRICT,
    assignment_role VARCHAR(150) NOT NULL,
    assignment_allocation_percentage NUMERIC(5, 2) DEFAULT 100.00,
    assignment_start_date DATE NOT NULL,
    assignment_end_date DATE,
    assignment_status VARCHAR(50) DEFAULT 'active',
    assignment_created_timestamp TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    assignment_updated_timestamp TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT unique_employee_project_assignment UNIQUE(project_id, employee_id),
    CONSTRAINT assignment_allocation_range CHECK (assignment_allocation_percentage >= 0 AND assignment_allocation_percentage <= 100),
    CONSTRAINT assignment_date_validation CHECK (assignment_end_date IS NULL OR assignment_end_date >= assignment_start_date)
);

CREATE TABLE IF NOT EXISTS business_domain.skills (
    skill_id BIGSERIAL PRIMARY KEY,
    skill_name VARCHAR(200) NOT NULL UNIQUE,
    skill_category VARCHAR(100) NOT NULL,
    skill_description TEXT,
    skill_proficiency_levels VARCHAR(500),
    skill_created_timestamp TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    skill_updated_timestamp TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE IF NOT EXISTS business_domain.employee_skills (
    employee_skill_id BIGSERIAL PRIMARY KEY,
    employee_id BIGINT NOT NULL REFERENCES business_domain.employees(employee_id) ON DELETE RESTRICT,
    skill_id BIGINT NOT NULL REFERENCES business_domain.skills(skill_id) ON DELETE RESTRICT,
    proficiency_level VARCHAR(50) NOT NULL,
    years_of_experience NUMERIC(5, 2),
    skill_verification_status VARCHAR(50) DEFAULT 'unverified',
    last_verified_date DATE,
    created_timestamp TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_timestamp TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT unique_employee_skill UNIQUE(employee_id, skill_id),
    CONSTRAINT experience_validation CHECK (years_of_experience >= 0)
);

CREATE TABLE IF NOT EXISTS audit_domain.audit_logs (
    audit_log_id BIGSERIAL PRIMARY KEY,
    audit_table_name VARCHAR(255) NOT NULL,
    audit_record_id BIGINT NOT NULL,
    audit_action_type VARCHAR(50) NOT NULL,
    audit_user_name VARCHAR(200),
    audit_old_values TEXT,
    audit_new_values TEXT,
    audit_timestamp TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    audit_ip_address VARCHAR(45),
    audit_application_name VARCHAR(200),
    CONSTRAINT audit_action_validation CHECK (audit_action_type IN ('INSERT', 'UPDATE', 'DELETE'))
);

CREATE TABLE IF NOT EXISTS audit_domain.error_logs (
    error_log_id BIGSERIAL PRIMARY KEY,
    error_severity_level VARCHAR(50) NOT NULL,
    error_message TEXT NOT NULL,
    error_stack_trace TEXT,
    error_user_context VARCHAR(200),
    error_timestamp TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    error_resolved BOOLEAN DEFAULT FALSE,
    error_resolution_notes TEXT,
    CONSTRAINT error_severity_validation CHECK (error_severity_level IN ('INFO', 'WARNING', 'ERROR', 'CRITICAL'))
);

CREATE TABLE IF NOT EXISTS reporting_domain.monthly_salary_reports (
    report_id BIGSERIAL PRIMARY KEY,
    report_month DATE NOT NULL,
    organization_id BIGINT NOT NULL REFERENCES business_domain.organizations(organization_id) ON DELETE RESTRICT,
    total_salaries_paid DECIMAL(18, 2),
    employee_count INTEGER,
    average_salary DECIMAL(18, 2),
    highest_salary DECIMAL(18, 2),
    lowest_salary DECIMAL(18, 2),
    report_generated_timestamp TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    report_generated_by_user VARCHAR(200),
    CONSTRAINT unique_monthly_report UNIQUE(report_month, organization_id)
);

CREATE TABLE IF NOT EXISTS reporting_domain.project_performance_metrics (
    metric_id BIGSERIAL PRIMARY KEY,
    project_id BIGINT NOT NULL REFERENCES business_domain.projects(project_id) ON DELETE RESTRICT,
    metric_month DATE NOT NULL,
    budget_utilization_percentage NUMERIC(5, 2),
    timeline_performance_percentage NUMERIC(5, 2),
    resource_allocation_efficiency NUMERIC(5, 2),
    team_satisfaction_score NUMERIC(3, 1),
    deliverables_completed INTEGER DEFAULT 0,
    deliverables_planned INTEGER DEFAULT 0,
    metric_calculated_timestamp TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT unique_project_month_metric UNIQUE(project_id, metric_month),
    CONSTRAINT budget_percentage_validation CHECK (budget_utilization_percentage >= 0 AND budget_utilization_percentage <= 100),
    CONSTRAINT timeline_percentage_validation CHECK (timeline_performance_percentage >= 0 AND timeline_performance_percentage <= 100),
    CONSTRAINT resource_efficiency_validation CHECK (resource_allocation_efficiency >= 0 AND resource_allocation_efficiency <= 100),
    CONSTRAINT satisfaction_score_validation CHECK (team_satisfaction_score >= 0 AND team_satisfaction_score <= 10)
);

CREATE INDEX IF NOT EXISTS idx_organizations_status ON business_domain.organizations(organization_status);
CREATE INDEX IF NOT EXISTS idx_organizations_created ON business_domain.organizations(organization_created_timestamp);
CREATE INDEX IF NOT EXISTS idx_departments_org_id ON business_domain.departments(organization_id);
CREATE INDEX IF NOT EXISTS idx_departments_parent_id ON business_domain.departments(department_parent_department_id);
CREATE INDEX IF NOT EXISTS idx_employees_org_id ON business_domain.employees(organization_id);
CREATE INDEX IF NOT EXISTS idx_employees_dept_id ON business_domain.employees(department_id);
CREATE INDEX IF NOT EXISTS idx_employees_email ON business_domain.employees(employee_email_address);
CREATE INDEX IF NOT EXISTS idx_employees_manager_id ON business_domain.employees(employee_manager_id);
CREATE INDEX IF NOT EXISTS idx_projects_org_id ON business_domain.projects(organization_id);
CREATE INDEX IF NOT EXISTS idx_projects_manager_id ON business_domain.projects(project_manager_id);
CREATE INDEX IF NOT EXISTS idx_projects_status ON business_domain.projects(project_status);
CREATE INDEX IF NOT EXISTS idx_assignments_project_id ON business_domain.project_assignments(project_id);
CREATE INDEX IF NOT EXISTS idx_assignments_employee_id ON business_domain.project_assignments(employee_id);
CREATE INDEX IF NOT EXISTS idx_employee_skills_employee_id ON business_domain.employee_skills(employee_id);
CREATE INDEX IF NOT EXISTS idx_employee_skills_skill_id ON business_domain.employee_skills(skill_id);
CREATE INDEX IF NOT EXISTS idx_audit_logs_action_type ON audit_domain.audit_logs(audit_action_type);
CREATE INDEX IF NOT EXISTS idx_audit_logs_timestamp ON audit_domain.audit_logs(audit_timestamp);
CREATE INDEX IF NOT EXISTS idx_error_logs_severity ON audit_domain.error_logs(error_severity_level);
CREATE INDEX IF NOT EXISTS idx_error_logs_timestamp ON audit_domain.error_logs(error_timestamp);
CREATE INDEX IF NOT EXISTS idx_monthly_reports_month ON reporting_domain.monthly_salary_reports(report_month);
CREATE INDEX IF NOT EXISTS idx_project_metrics_month ON reporting_domain.project_performance_metrics(metric_month);

GRANT SELECT, INSERT, UPDATE ON business_domain.organizations TO app_user;
GRANT SELECT, INSERT, UPDATE ON business_domain.departments TO app_user;
GRANT SELECT, INSERT, UPDATE ON business_domain.employees TO app_user;
GRANT SELECT, INSERT, UPDATE ON business_domain.projects TO app_user;
GRANT SELECT, INSERT, UPDATE ON business_domain.project_assignments TO app_user;
GRANT SELECT, INSERT, UPDATE ON business_domain.skills TO app_user;
GRANT SELECT, INSERT, UPDATE ON business_domain.employee_skills TO app_user;

GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA business_domain TO app_user;

GRANT SELECT ON business_domain.organizations TO reporting_user;
GRANT SELECT ON business_domain.departments TO reporting_user;
GRANT SELECT ON business_domain.employees TO reporting_user;
GRANT SELECT ON business_domain.projects TO reporting_user;
GRANT SELECT ON business_domain.project_assignments TO reporting_user;
GRANT SELECT, INSERT ON reporting_domain.monthly_salary_reports TO reporting_user;
GRANT SELECT, INSERT ON reporting_domain.project_performance_metrics TO reporting_user;

GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA reporting_domain TO reporting_user;

GRANT SELECT, INSERT ON audit_domain.audit_logs TO audit_user;
GRANT SELECT, INSERT ON audit_domain.error_logs TO audit_user;
GRANT SELECT ON business_domain.organizations TO audit_user;
GRANT SELECT ON business_domain.employees TO audit_user;

GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA audit_domain TO audit_user;

GRANT ALL PRIVILEGES ON SCHEMA business_domain TO migration_executor;
GRANT ALL PRIVILEGES ON SCHEMA audit_domain TO migration_executor;
GRANT ALL PRIVILEGES ON SCHEMA reporting_domain TO migration_executor;
GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA business_domain TO migration_executor;
GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA audit_domain TO migration_executor;
GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA reporting_domain TO migration_executor;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA business_domain TO migration_executor;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA audit_domain TO migration_executor;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA reporting_domain TO migration_executor;