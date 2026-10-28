DROP DATABASE IF EXISTS corporate_management_db;
CREATE DATABASE corporate_management_db;

DROP ROLE IF EXISTS hr_admin_role;
CREATE ROLE hr_admin_role WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

DROP ROLE IF EXISTS hr_readonly_role;
CREATE ROLE hr_readonly_role WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

DROP ROLE IF EXISTS hr_analyst_role;
CREATE ROLE hr_analyst_role WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

DROP ROLE IF EXISTS hr_payroll_role;
CREATE ROLE hr_payroll_role WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

BEGIN;

DROP SCHEMA IF EXISTS corporate_hr;
CREATE SCHEMA corporate_hr;

COMMIT;

BEGIN;

DROP TABLE IF EXISTS corporate_hr.departments;
CREATE TABLE corporate_hr.departments (
    department_id SERIAL PRIMARY KEY,
    department_name VARCHAR(100) NOT NULL UNIQUE,
    department_budget NUMERIC(14,2) NOT NULL DEFAULT 0.00,
    department_location VARCHAR(150),
    department_manager_name VARCHAR(150),
    is_active_department BOOLEAN NOT NULL DEFAULT TRUE,
    created_at TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP
);

DROP TABLE IF EXISTS corporate_hr.employees;
CREATE TABLE corporate_hr.employees (
    employee_id SERIAL PRIMARY KEY,
    first_name VARCHAR(80) NOT NULL,
    last_name VARCHAR(80) NOT NULL,
    email VARCHAR(150) NOT NULL UNIQUE,
    phone_number VARCHAR(30),
    hire_date DATE NOT NULL DEFAULT CURRENT_DATE,
    job_title VARCHAR(100) NOT NULL,
    department_id INTEGER REFERENCES corporate_hr.departments(department_id),
    manager_id INTEGER,
    base_salary NUMERIC(12,2) NOT NULL CHECK (base_salary >= 0),
    employment_status VARCHAR(20) NOT NULL DEFAULT 'ACTIVE' CHECK (employment_status IN ('ACTIVE','INACTIVE','TERMINATED','ON_LEAVE')),
    performance_rating NUMERIC(3,2) DEFAULT 0.00,
    created_at TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP
);

COMMIT;

BEGIN;

ALTER TABLE corporate_hr.employees ADD CONSTRAINT fk_employees_manager FOREIGN KEY (manager_id) REFERENCES corporate_hr.employees(employee_id);

DROP TABLE IF EXISTS corporate_hr.projects;
CREATE TABLE corporate_hr.projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(150) NOT NULL,
    project_description VARCHAR(2000),
    department_id INTEGER REFERENCES corporate_hr.departments(department_id),
    project_lead_employee_id INTEGER REFERENCES corporate_hr.employees(employee_id),
    start_date DATE NOT NULL,
    end_date DATE,
    project_budget NUMERIC(14,2) NOT NULL DEFAULT 0.00,
    project_status VARCHAR(20) NOT NULL DEFAULT 'PLANNED' CHECK (project_status IN ('PLANNED','IN_PROGRESS','COMPLETED','CANCELLED')),
    created_at TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP
);

DROP TABLE IF EXISTS corporate_hr.employee_projects;
CREATE TABLE corporate_hr.employee_projects (
    employee_id INTEGER NOT NULL REFERENCES corporate_hr.employees(employee_id),
    project_id INTEGER NOT NULL REFERENCES corporate_hr.projects(project_id),
    assigned_role VARCHAR(100) NOT NULL DEFAULT 'CONTRIBUTOR',
    hours_allocated NUMERIC(6,2) NOT NULL DEFAULT 0.00,
    assigned_date DATE NOT NULL DEFAULT CURRENT_DATE,
    completion_percentage NUMERIC(5,2) NOT NULL DEFAULT 0.00 CHECK (completion_percentage BETWEEN 0 AND 100),
    PRIMARY KEY (employee_id, project_id)
);

COMMIT;

BEGIN;

DROP TABLE IF EXISTS corporate_hr.salary_history;
CREATE TABLE corporate_hr.salary_history (
    salary_history_id BIGSERIAL PRIMARY KEY,
    employee_id INTEGER NOT NULL REFERENCES corporate_hr.employees(employee_id),
    previous_salary NUMERIC(12,2),
    new_salary NUMERIC(12,2) NOT NULL,
    percentage_change NUMERIC(6,2),
    change_reason VARCHAR(255),
    approved_by_employee_id INTEGER REFERENCES corporate_hr.employees(employee_id),
    changed_by VARCHAR(100) NOT NULL DEFAULT CURRENT_USER,
    changed_at TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP
);

DROP TABLE IF EXISTS corporate_hr.audit_log;
CREATE TABLE corporate_hr.audit_log (
    audit_id BIGSERIAL PRIMARY KEY,
    table_name VARCHAR(100) NOT NULL,
    operation_type VARCHAR(20) NOT NULL CHECK (operation_type IN ('INSERT','UPDATE','DELETE')),
    record_id BIGINT,
    performed_by VARCHAR(100) NOT NULL DEFAULT CURRENT_USER,
    performed_at TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
    old_data VARCHAR(4000),
    new_data VARCHAR(4000),
    client_application VARCHAR(150) DEFAULT 'MIGRATION_SCRIPT'
);

COMMIT;

BEGIN;

DROP TABLE IF EXISTS corporate_hr.payroll_runs;
CREATE TABLE corporate_hr.payroll_runs (
    payroll_run_id BIGSERIAL PRIMARY KEY,
    run_period_start DATE NOT NULL,
    run_period_end DATE NOT NULL,
    total_gross_amount NUMERIC(16,2) NOT NULL DEFAULT 0.00,
    total_tax_amount NUMERIC(16,2) NOT NULL DEFAULT 0.00,
    total_net_amount NUMERIC(16,2) NOT NULL DEFAULT 0.00,
    processed_by VARCHAR(100) NOT NULL DEFAULT CURRENT_USER,
    processed_at TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
    run_status VARCHAR(20) NOT NULL DEFAULT 'DRAFT' CHECK (run_status IN ('DRAFT','PROCESSING','COMPLETED','FAILED'))
);

COMMIT;

BEGIN;

GRANT USAGE ON SCHEMA corporate_hr TO hr_admin_role, hr_readonly_role, hr_analyst_role, hr_payroll_role;

GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA corporate_hr TO hr_admin_role;

GRANT SELECT ON ALL TABLES IN SCHEMA corporate_hr TO hr_readonly_role;

GRANT SELECT, INSERT, UPDATE ON corporate_hr.employees TO hr_analyst_role;
GRANT SELECT, INSERT, UPDATE ON corporate_hr.projects TO hr_analyst_role;
GRANT SELECT, INSERT, UPDATE ON corporate_hr.employee_projects TO hr_analyst_role;
GRANT SELECT ON corporate_hr.departments TO hr_analyst_role;

REVOKE ALL PRIVILEGES ON corporate_hr.salary_history FROM hr_analyst_role;
REVOKE ALL PRIVILEGES ON corporate_hr.payroll_runs FROM hr_analyst_role;

GRANT SELECT, INSERT, UPDATE ON corporate_hr.salary_history TO hr_payroll_role;
GRANT SELECT, INSERT, UPDATE ON corporate_hr.payroll_runs TO hr_payroll_role;
GRANT SELECT ON corporate_hr.employees TO hr_payroll_role;

GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA corporate_hr TO hr_admin_role;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA corporate_hr TO hr_analyst_role;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA corporate_hr TO hr_payroll_role;

GRANT INSERT ON corporate_hr.audit_log TO hr_admin_role, hr_analyst_role, hr_payroll_role;

COMMIT;