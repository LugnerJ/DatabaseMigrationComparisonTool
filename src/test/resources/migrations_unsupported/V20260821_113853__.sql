BEGIN;

DROP ROLE IF EXISTS app_admin;
CREATE ROLE app_admin WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1' CREATEDB CREATEROLE VALID UNTIL 'infinity';

DROP ROLE IF EXISTS app_readonly;
CREATE ROLE app_readonly WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1' CONNECTION LIMIT 20;

DROP ROLE IF EXISTS app_readwrite;
CREATE ROLE app_readwrite WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1' CONNECTION LIMIT 50;

DROP ROLE IF EXISTS app_auditor;
CREATE ROLE app_auditor WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1' CONNECTION LIMIT 5;

COMMIT;

DROP DATABASE IF EXISTS corporate_analytics_platform;
CREATE DATABASE corporate_analytics_platform WITH OWNER = app_admin ENCODING = 'UTF8' TEMPLATE = template0;

BEGIN;

DROP SCHEMA IF EXISTS hr_reporting;
CREATE SCHEMA hr_reporting;

COMMIT;

BEGIN;

DROP TABLE IF EXISTS employee_projects;
DROP TABLE IF EXISTS salaries;
DROP TABLE IF EXISTS audit_log;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;

CREATE TABLE departments (
    department_id serial PRIMARY KEY,
    department_name varchar(150) NOT NULL UNIQUE,
    department_code varchar(20) NOT NULL UNIQUE,
    department_budget numeric(14,2) NOT NULL DEFAULT 0.00 CHECK (department_budget >= 0),
    is_active boolean NOT NULL DEFAULT true,
    created_at timestamp NOT NULL DEFAULT now(),
    updated_at timestamp NOT NULL DEFAULT now()
);

CREATE TABLE employees (
    employee_id serial PRIMARY KEY,
    first_name varchar(100) NOT NULL,
    last_name varchar(100) NOT NULL,
    email varchar(255) NOT NULL UNIQUE,
    hire_date date NOT NULL DEFAULT CURRENT_DATE,
    job_title varchar(150) NOT NULL DEFAULT 'Unassigned Employee Role Pending Review',
    department_id integer REFERENCES departments (department_id),
    manager_id integer REFERENCES employees (employee_id),
    is_terminated boolean NOT NULL DEFAULT false,
    termination_date date,
    performance_score numeric(5,2) DEFAULT 0.00 CHECK (performance_score BETWEEN 0 AND 100),
    created_at timestamp NOT NULL DEFAULT now(),
    updated_at timestamp NOT NULL DEFAULT now()
);

COMMIT;

BEGIN;

CREATE TABLE projects (
    project_id serial PRIMARY KEY,
    project_name varchar(200) NOT NULL,
    project_description text NOT NULL DEFAULT 'No description has been provided for this particular project entry at the time of its creation within the system',
    start_date date NOT NULL DEFAULT CURRENT_DATE,
    end_date date,
    project_budget numeric(16,2) NOT NULL DEFAULT 0.00 CHECK (project_budget >= 0),
    lead_department_id integer REFERENCES departments (department_id),
    project_status varchar(50) NOT NULL DEFAULT 'PLANNING' CHECK (project_status IN ('PLANNING','ACTIVE','ON_HOLD','COMPLETED','CANCELLED')),
    created_at timestamp NOT NULL DEFAULT now(),
    updated_at timestamp NOT NULL DEFAULT now()
);

CREATE TABLE employee_projects (
    employee_id integer NOT NULL REFERENCES employees (employee_id),
    project_id integer NOT NULL REFERENCES projects (project_id),
    role_on_project varchar(150) NOT NULL DEFAULT 'Contributor',
    allocation_percentage numeric(5,2) NOT NULL DEFAULT 100.00 CHECK (allocation_percentage BETWEEN 0 AND 100),
    assigned_on timestamp NOT NULL DEFAULT now(),
    PRIMARY KEY (employee_id, project_id)
);

CREATE TABLE salaries (
    salary_id serial PRIMARY KEY,
    employee_id integer NOT NULL REFERENCES employees (employee_id),
    base_salary numeric(14,2) NOT NULL CHECK (base_salary >= 0),
    bonus_amount numeric(14,2) NOT NULL DEFAULT 0.00 CHECK (bonus_amount >= 0),
    currency_code varchar(10) NOT NULL DEFAULT 'USD',
    effective_from date NOT NULL DEFAULT CURRENT_DATE,
    effective_to date,
    created_at timestamp NOT NULL DEFAULT now()
);

CREATE TABLE audit_log (
    audit_id serial PRIMARY KEY,
    table_name varchar(100) NOT NULL,
    operation_type varchar(20) NOT NULL CHECK (operation_type IN ('INSERT','UPDATE','DELETE')),
    changed_by varchar(150) NOT NULL DEFAULT current_user,
    employee_id integer REFERENCES employees (employee_id),
    change_summary text NOT NULL DEFAULT 'An automated change record has been generated to reflect a modification made to the underlying data set for compliance purposes',
    changed_at timestamp NOT NULL DEFAULT now()
);

COMMIT;

BEGIN;

DROP VIEW IF EXISTS hr_reporting.employee_department_overview;
CREATE VIEW hr_reporting.employee_department_overview AS
SELECT
    e.employee_id,
    e.first_name || ' ' || e.last_name AS full_name,
    e.job_title,
    d.department_name,
    d.department_budget,
    e.performance_score,
    e.hire_date,
    e.is_terminated
FROM employees e
LEFT JOIN departments d ON d.department_id = e.department_id;

DROP VIEW IF EXISTS hr_reporting.project_staffing_summary;
CREATE VIEW hr_reporting.project_staffing_summary AS
SELECT
    p.project_id,
    p.project_name,
    p.project_status,
    COUNT(ep.employee_id) AS total_assigned_employees,
    SUM(ep.allocation_percentage) AS total_allocation_percentage
FROM projects p
LEFT JOIN employee_projects ep ON ep.project_id = p.project_id
GROUP BY p.project_id, p.project_name, p.project_status;

COMMIT;

BEGIN;

REVOKE ALL ON SCHEMA public FROM PUBLIC;
REVOKE ALL ON SCHEMA hr_reporting FROM PUBLIC;

GRANT ALL PRIVILEGES ON SCHEMA public TO app_admin;
GRANT ALL PRIVILEGES ON SCHEMA hr_reporting TO app_admin;

GRANT USAGE ON SCHEMA public TO app_readonly, app_readwrite, app_auditor;
GRANT USAGE ON SCHEMA hr_reporting TO app_readonly, app_readwrite, app_auditor;

GRANT SELECT ON ALL TABLES IN SCHEMA public TO app_readonly;
GRANT SELECT ON ALL TABLES IN SCHEMA hr_reporting TO app_readonly;

GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO app_readwrite;
GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA hr_reporting TO app_readwrite;

GRANT SELECT ON audit_log TO app_auditor;
GRANT SELECT ON employees TO app_auditor;
GRANT SELECT ON salaries TO app_auditor;

GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO app_readwrite;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO app_admin;

GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA public TO app_admin;
GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA hr_reporting TO app_admin;

COMMIT;

BEGIN;

ALTER TABLE employees ADD CONSTRAINT chk_termination_date_logic CHECK (termination_date IS NULL OR termination_date >= hire_date);
ALTER TABLE salaries ADD CONSTRAINT chk_salary_date_range CHECK (effective_to IS NULL OR effective_to >= effective_from);
ALTER TABLE projects ADD CONSTRAINT chk_project_date_range CHECK (end_date IS NULL OR end_date >= start_date);

COMMIT;