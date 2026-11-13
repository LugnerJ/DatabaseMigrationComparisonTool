DROP VIEW IF EXISTS v_employee_workload;
DROP TABLE IF EXISTS audit_log;
DROP TABLE IF EXISTS time_entries;
DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS companies;
DROP ROLE IF EXISTS app_service;
DROP ROLE IF EXISTS app_admin;
DROP ROLE IF EXISTS app_writer;
DROP ROLE IF EXISTS app_reader;
CREATE TABLE companies (
    id BIGSERIAL PRIMARY KEY,
    name VARCHAR(160) NOT NULL UNIQUE,
    registration_code VARCHAR(40) NOT NULL UNIQUE,
    country_code CHAR(2) NOT NULL,
    is_active BOOLEAN NOT NULL DEFAULT TRUE,
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT chk_companies_country CHECK (country_code ~ '^[A-Z]{2}$'),
    CONSTRAINT chk_companies_name CHECK (char_length(trim(name)) > 0)
);
CREATE TABLE departments (
    id BIGSERIAL PRIMARY KEY,
    company_id BIGINT NOT NULL REFERENCES companies(id) ON DELETE CASCADE,
    code VARCHAR(20) NOT NULL,
    title VARCHAR(120) NOT NULL,
    budget_cents BIGINT NOT NULL DEFAULT 0,
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT uq_departments_company_code UNIQUE (company_id, code),
    CONSTRAINT chk_departments_budget CHECK (budget_cents >= 0)
);
CREATE TABLE employees (
    id BIGSERIAL PRIMARY KEY,
    company_id BIGINT NOT NULL REFERENCES companies(id) ON DELETE CASCADE,
    department_id BIGINT NOT NULL REFERENCES departments(id) ON DELETE CASCADE,
    email VARCHAR(254) NOT NULL UNIQUE,
    first_name VARCHAR(80) NOT NULL,
    last_name VARCHAR(80) NOT NULL,
    hired_on DATE NOT NULL DEFAULT CURRENT_DATE,
    salary_cents BIGINT,
    status VARCHAR(16) NOT NULL DEFAULT 'ACTIVE',
    profile JSONB NOT NULL DEFAULT '{}'::jsonb,
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT chk_employees_status CHECK (status IN ('ACTIVE', 'ON_LEAVE', 'TERMINATED')),
    CONSTRAINT chk_employees_salary CHECK (salary_cents IS NULL OR salary_cents >= 0),
    CONSTRAINT chk_employees_email CHECK (position('@' IN email) > 1)
);
CREATE TABLE projects (
    id BIGSERIAL PRIMARY KEY,
    company_id BIGINT NOT NULL REFERENCES companies(id) ON DELETE CASCADE,
    created_by_employee_id BIGINT REFERENCES employees(id),
    code VARCHAR(30) NOT NULL,
    title VARCHAR(200) NOT NULL,
    starts_on DATE NOT NULL,
    ends_on DATE,
    budget_cents BIGINT NOT NULL DEFAULT 0,
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT uq_projects_company_code UNIQUE (company_id, code),
    CONSTRAINT chk_projects_dates CHECK (ends_on IS NULL OR ends_on >= starts_on),
    CONSTRAINT chk_projects_budget CHECK (budget_cents >= 0)
);
CREATE TABLE project_assignments (
    id BIGSERIAL PRIMARY KEY,
    project_id BIGINT NOT NULL REFERENCES projects(id) ON DELETE CASCADE,
    employee_id BIGINT NOT NULL REFERENCES employees(id) ON DELETE CASCADE,
    role_name VARCHAR(60) NOT NULL,
    allocation_pct NUMERIC(5, 2) NOT NULL,
    assigned_on DATE NOT NULL DEFAULT CURRENT_DATE,
    CONSTRAINT uq_assignments_project_employee UNIQUE (project_id, employee_id),
    CONSTRAINT chk_assignments_allocation CHECK (allocation_pct > 0 AND allocation_pct <= 100)
);
CREATE TABLE time_entries (
    id BIGSERIAL PRIMARY KEY,
    assignment_id BIGINT NOT NULL REFERENCES project_assignments(id) ON DELETE CASCADE,
    work_date DATE NOT NULL,
    minutes INTEGER NOT NULL,
    note TEXT,
    submitted_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT uq_time_entries_assignment_date UNIQUE (assignment_id, work_date),
    CONSTRAINT chk_time_entries_minutes CHECK (minutes BETWEEN 1 AND 1440)
);
CREATE TABLE audit_log (
    id BIGSERIAL PRIMARY KEY,
    table_name VARCHAR(63) NOT NULL,
    record_id BIGINT NOT NULL,
    action VARCHAR(10) NOT NULL,
    changed_by VARCHAR(100) NOT NULL DEFAULT CURRENT_USER,
    changed_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    payload JSONB NOT NULL DEFAULT '{}'::jsonb,
    CONSTRAINT chk_audit_action CHECK (action IN ('INSERT', 'UPDATE', 'DELETE'))
);
CREATE INDEX idx_departments_company ON departments (company_id);
CREATE INDEX idx_employees_company ON employees (company_id);
CREATE INDEX idx_employees_department ON employees (department_id);
CREATE INDEX idx_projects_company ON projects (company_id);
CREATE INDEX idx_assignments_employee ON project_assignments (employee_id);
CREATE INDEX idx_time_entries_work_date ON time_entries (work_date);
CREATE INDEX idx_audit_table_record ON audit_log (table_name, record_id);
CREATE VIEW v_employee_workload AS
SELECT
    e.id AS employee_id,
    e.company_id,
    e.department_id,
    COUNT(DISTINCT pa.project_id) AS active_projects,
    COALESCE(SUM(pa.allocation_pct), 0) AS total_allocation_pct,
    COALESCE(SUM(te.minutes), 0) AS logged_minutes
FROM employees e
LEFT JOIN project_assignments pa ON pa.employee_id = e.id
LEFT JOIN time_entries te ON te.assignment_id = pa.id
WHERE e.status <> 'TERMINATED'
GROUP BY e.id, e.company_id, e.department_id;
CREATE ROLE app_reader NOLOGIN;
CREATE ROLE app_writer NOLOGIN;
CREATE ROLE app_admin NOLOGIN;
CREATE ROLE app_service LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
GRANT app_reader TO app_writer;
GRANT app_writer TO app_admin;
GRANT app_writer TO app_service;
REVOKE CREATE ON SCHEMA public FROM PUBLIC;
GRANT USAGE ON SCHEMA public TO app_reader;
GRANT USAGE ON SCHEMA public TO app_writer;
GRANT USAGE ON SCHEMA public TO app_admin;
GRANT SELECT ON companies, departments, employees, projects, project_assignments, time_entries, audit_log TO app_reader;
GRANT SELECT ON v_employee_workload TO app_reader;
GRANT SELECT, INSERT, UPDATE, DELETE ON companies, departments, employees, projects, project_assignments, time_entries TO app_writer;
GRANT SELECT, INSERT ON audit_log TO app_writer;
GRANT SELECT ON v_employee_workload TO app_writer;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO app_writer;
GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA public TO app_admin;
GRANT ALL PRIVILEGES ON ALL SEQUENCES IN SCHEMA public TO app_admin;
GRANT SELECT ON v_employee_workload TO app_admin;