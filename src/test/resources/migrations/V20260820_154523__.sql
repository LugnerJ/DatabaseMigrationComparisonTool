DROP DATABASE IF EXISTS complex_migration_db;
CREATE DATABASE complex_migration_db;

DROP USER IF EXISTS app_user;
DROP USER IF EXISTS analytics_user;
DROP USER IF EXISTS admin_user;

CREATE USER app_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER analytics_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER admin_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT CONNECT ON DATABASE complex_migration_db TO app_user;
GRANT CONNECT ON DATABASE complex_migration_db TO analytics_user;
GRANT CONNECT ON DATABASE complex_migration_db TO admin_user;

CREATE SCHEMA IF NOT EXISTS public;
CREATE SCHEMA IF NOT EXISTS analytics;
CREATE SCHEMA IF NOT EXISTS logs;

DROP TABLE IF EXISTS public.performance_reviews CASCADE;
DROP TABLE IF EXISTS public.timesheets CASCADE;
DROP TABLE IF EXISTS public.assignments CASCADE;
DROP TABLE IF EXISTS public.projects CASCADE;
DROP TABLE IF EXISTS public.employees CASCADE;
DROP TABLE IF EXISTS public.departments CASCADE;
DROP TABLE IF EXISTS public.organizations CASCADE;
DROP TABLE IF EXISTS analytics.employee_statistics CASCADE;
DROP TABLE IF EXISTS analytics.department_metrics CASCADE;
DROP TABLE IF EXISTS logs.audit_log CASCADE;
DROP TABLE IF EXISTS logs.system_events CASCADE;

CREATE TABLE public.organizations (
    organization_id BIGSERIAL PRIMARY KEY,
    organization_name VARCHAR(255) NOT NULL UNIQUE,
    organization_type VARCHAR(100) NOT NULL CHECK (organization_type IN ('Corporate', 'NonProfit', 'Government', 'Educational', 'Healthcare')),
    registration_number VARCHAR(50) NOT NULL UNIQUE,
    country_code CHAR(2) NOT NULL,
    postal_code VARCHAR(20),
    street_address VARCHAR(255),
    city VARCHAR(100),
    founded_date DATE NOT NULL,
    employee_count INTEGER NOT NULL CHECK (employee_count > 0),
    annual_revenue NUMERIC(15, 2),
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE public.departments (
    department_id BIGSERIAL PRIMARY KEY,
    department_name VARCHAR(255) NOT NULL,
    organization_id BIGINT NOT NULL REFERENCES public.organizations(organization_id),
    department_code VARCHAR(50) NOT NULL,
    budget_allocation NUMERIC(12, 2) NOT NULL CHECK (budget_allocation >= 0),
    manager_id BIGINT,
    location VARCHAR(255),
    description TEXT,
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    UNIQUE(organization_id, department_code)
);

CREATE TABLE public.employees (
    employee_id BIGSERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email_address VARCHAR(255) NOT NULL UNIQUE,
    phone_number VARCHAR(20),
    department_id BIGINT NOT NULL REFERENCES public.departments(department_id),
    organization_id BIGINT NOT NULL REFERENCES public.organizations(organization_id),
    employment_date DATE NOT NULL,
    employment_type VARCHAR(50) NOT NULL CHECK (employment_type IN ('FullTime', 'PartTime', 'Contract', 'Intern')),
    salary NUMERIC(10, 2) NOT NULL CHECK (salary > 0),
    job_title VARCHAR(200) NOT NULL,
    supervisor_id BIGINT REFERENCES public.employees(employee_id),
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE public.projects (
    project_id BIGSERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    organization_id BIGINT NOT NULL REFERENCES public.organizations(organization_id),
    project_code VARCHAR(50) NOT NULL,
    project_description TEXT NOT NULL,
    project_status VARCHAR(50) NOT NULL CHECK (project_status IN ('Planning', 'Active', 'OnHold', 'Completed', 'Cancelled')),
    start_date DATE NOT NULL,
    end_date DATE,
    budget NUMERIC(15, 2) NOT NULL CHECK (budget > 0),
    actual_cost NUMERIC(15, 2) DEFAULT 0 CHECK (actual_cost >= 0),
    lead_employee_id BIGINT NOT NULL REFERENCES public.employees(employee_id),
    priority_level VARCHAR(50) CHECK (priority_level IN ('Critical', 'High', 'Medium', 'Low')),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    UNIQUE(organization_id, project_code)
);

CREATE TABLE public.assignments (
    assignment_id BIGSERIAL PRIMARY KEY,
    employee_id BIGINT NOT NULL REFERENCES public.employees(employee_id),
    project_id BIGINT NOT NULL REFERENCES public.projects(project_id),
    assignment_start_date DATE NOT NULL,
    assignment_end_date DATE,
    allocation_percentage INTEGER NOT NULL CHECK (allocation_percentage > 0 AND allocation_percentage <= 100),
    role_on_project VARCHAR(150) NOT NULL,
    assignment_status VARCHAR(50) DEFAULT 'Active' CHECK (assignment_status IN ('Active', 'OnHold', 'Completed', 'Terminated')),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    UNIQUE(employee_id, project_id, assignment_start_date)
);

CREATE TABLE public.timesheets (
    timesheet_id BIGSERIAL PRIMARY KEY,
    employee_id BIGINT NOT NULL REFERENCES public.employees(employee_id),
    project_id BIGINT NOT NULL REFERENCES public.projects(project_id),
    timesheet_date DATE NOT NULL,
    hours_worked NUMERIC(5, 2) NOT NULL CHECK (hours_worked > 0 AND hours_worked <= 24),
    work_description TEXT NOT NULL,
    task_category VARCHAR(100) NOT NULL CHECK (task_category IN ('Development', 'Testing', 'Documentation', 'Management', 'Other')),
    billable BOOLEAN DEFAULT TRUE,
    hourly_rate NUMERIC(8, 2) NOT NULL CHECK (hourly_rate > 0),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE public.performance_reviews (
    review_id BIGSERIAL PRIMARY KEY,
    employee_id BIGINT NOT NULL REFERENCES public.employees(employee_id),
    reviewer_id BIGINT NOT NULL REFERENCES public.employees(employee_id),
    review_period_start DATE NOT NULL,
    review_period_end DATE NOT NULL,
    performance_rating VARCHAR(50) NOT NULL CHECK (performance_rating IN ('Excellent', 'VeryGood', 'Good', 'Satisfactory', 'NeedImprovement')),
    comments TEXT,
    technical_skills_rating INTEGER CHECK (technical_skills_rating BETWEEN 1 AND 5),
    communication_rating INTEGER CHECK (communication_rating BETWEEN 1 AND 5),
    teamwork_rating INTEGER CHECK (teamwork_rating BETWEEN 1 AND 5),
    overall_score NUMERIC(3, 2) CHECK (overall_score BETWEEN 1 AND 5),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE analytics.employee_statistics (
    stat_id BIGSERIAL PRIMARY KEY,
    employee_id BIGINT NOT NULL REFERENCES public.employees(employee_id),
    statistics_date DATE NOT NULL,
    total_hours_worked NUMERIC(8, 2) NOT NULL DEFAULT 0,
    total_billable_hours NUMERIC(8, 2) NOT NULL DEFAULT 0,
    project_count INTEGER NOT NULL DEFAULT 0,
    average_utilization_percentage NUMERIC(5, 2) NOT NULL DEFAULT 0,
    total_earnings NUMERIC(12, 2) NOT NULL DEFAULT 0,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    UNIQUE(employee_id, statistics_date)
);

CREATE TABLE analytics.department_metrics (
    metric_id BIGSERIAL PRIMARY KEY,
    department_id BIGINT NOT NULL REFERENCES public.departments(department_id),
    metrics_date DATE NOT NULL,
    total_employees INTEGER NOT NULL,
    active_projects INTEGER NOT NULL,
    total_budget_allocated NUMERIC(15, 2) NOT NULL,
    total_spent NUMERIC(15, 2) NOT NULL,
    average_employee_salary NUMERIC(10, 2) NOT NULL,
    department_efficiency_score NUMERIC(5, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    UNIQUE(department_id, metrics_date)
);

CREATE TABLE logs.audit_log (
    log_id BIGSERIAL PRIMARY KEY,
    table_name VARCHAR(100) NOT NULL,
    operation_type VARCHAR(50) NOT NULL CHECK (operation_type IN ('INSERT', 'UPDATE', 'DELETE')),
    record_id BIGINT NOT NULL,
    user_name VARCHAR(255) NOT NULL,
    changed_fields JSON,
    old_values JSON,
    new_values JSON,
    operation_timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE logs.system_events (
    event_id BIGSERIAL PRIMARY KEY,
    event_type VARCHAR(100) NOT NULL,
    event_description TEXT NOT NULL,
    event_severity VARCHAR(50) CHECK (event_severity IN ('Critical', 'High', 'Medium', 'Low', 'Info')),
    affected_entity VARCHAR(255),
    entity_id BIGINT,
    event_timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE INDEX idx_org_active ON public.organizations(is_active) WHERE is_active = TRUE;
CREATE INDEX idx_emp_org ON public.employees(organization_id);
CREATE INDEX idx_emp_dept ON public.employees(department_id);
CREATE INDEX idx_emp_email ON public.employees(email_address);
CREATE INDEX idx_dept_org ON public.departments(organization_id);
CREATE INDEX idx_proj_org ON public.projects(organization_id);
CREATE INDEX idx_proj_status ON public.projects(project_status);
CREATE INDEX idx_assign_emp ON public.assignments(employee_id);
CREATE INDEX idx_assign_proj ON public.assignments(project_id);
CREATE INDEX idx_timesheet_emp ON public.timesheets(employee_id);
CREATE INDEX idx_timesheet_date ON public.timesheets(timesheet_date);
CREATE INDEX idx_review_emp ON public.performance_reviews(employee_id);
CREATE INDEX idx_stats_emp ON analytics.employee_statistics(employee_id);
CREATE INDEX idx_stats_date ON analytics.employee_statistics(statistics_date);
CREATE INDEX idx_dept_metrics ON analytics.department_metrics(department_id);
CREATE INDEX idx_audit_table ON logs.audit_log(table_name);
CREATE INDEX idx_audit_timestamp ON logs.audit_log(operation_timestamp);
CREATE INDEX idx_system_events_type ON logs.system_events(event_type);
CREATE INDEX idx_system_events_timestamp ON logs.system_events(event_timestamp);

GRANT USAGE ON SCHEMA public TO app_user;
GRANT USAGE ON SCHEMA analytics TO analytics_user;
GRANT USAGE ON SCHEMA logs TO admin_user;

GRANT SELECT, INSERT, UPDATE ON ALL TABLES IN SCHEMA public TO app_user;
GRANT SELECT ON ALL TABLES IN SCHEMA analytics TO analytics_user;
GRANT SELECT, INSERT ON ALL TABLES IN SCHEMA logs TO admin_user;

GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO app_user;
GRANT SELECT ON ALL SEQUENCES IN SCHEMA analytics TO analytics_user;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA logs TO admin_user;