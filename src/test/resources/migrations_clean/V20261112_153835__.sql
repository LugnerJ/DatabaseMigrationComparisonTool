DROP VIEW IF EXISTS hr.project_staffing_summary;
DROP VIEW IF EXISTS hr.active_employee_overview;
DROP TABLE IF EXISTS hr.project_assignments;
DROP TABLE IF EXISTS hr.audit_log;
DROP TABLE IF EXISTS hr.employees;
DROP TABLE IF EXISTS hr.projects;
DROP TABLE IF EXISTS hr.departments;
DROP TYPE IF EXISTS hr.project_status;
DROP TYPE IF EXISTS hr.employment_status;
DROP SCHEMA IF EXISTS hr RESTRICT;
DROP ROLE IF EXISTS hr_app_user;
DROP ROLE IF EXISTS hr_report_user;
DROP ROLE IF EXISTS hr_writer;
DROP ROLE IF EXISTS hr_reader;
CREATE SCHEMA hr;
REVOKE ALL ON SCHEMA hr FROM PUBLIC;
CREATE TYPE hr.employment_status AS ENUM ('active', 'on_leave', 'terminated');
CREATE TYPE hr.project_status AS ENUM ('planned', 'in_progress', 'completed', 'cancelled');
CREATE TABLE hr.departments (
    id BIGSERIAL PRIMARY KEY,
    code VARCHAR(16) NOT NULL UNIQUE,
    name VARCHAR(120) NOT NULL,
    budget NUMERIC(14, 2) NOT NULL DEFAULT 0 CHECK (budget >= 0),
    created_at TIMESTAMPTZ NOT NULL DEFAULT now()
);
CREATE TABLE hr.employees (
    id BIGSERIAL PRIMARY KEY,
    department_id BIGINT NOT NULL REFERENCES hr.departments (id) ON DELETE RESTRICT ON UPDATE CASCADE,
    manager_id BIGINT REFERENCES hr.employees (id) ON DELETE RESTRICT ON UPDATE CASCADE,
    email VARCHAR(255) NOT NULL UNIQUE,
    first_name VARCHAR(80) NOT NULL,
    last_name VARCHAR(80) NOT NULL,
    salary NUMERIC(12, 2) NOT NULL CHECK (salary > 0),
    status hr.employment_status NOT NULL DEFAULT 'active',
    hired_on DATE NOT NULL DEFAULT CURRENT_DATE,
    created_at TIMESTAMPTZ NOT NULL DEFAULT now(),
    CONSTRAINT employees_no_self_manager CHECK (manager_id IS NULL OR manager_id <> id),
    CONSTRAINT employees_email_format CHECK (email LIKE '%@%.%')
);
CREATE TABLE hr.projects (
    id BIGSERIAL PRIMARY KEY,
    department_id BIGINT NOT NULL REFERENCES hr.departments (id) ON DELETE RESTRICT ON UPDATE CASCADE,
    code VARCHAR(20) NOT NULL UNIQUE,
    title VARCHAR(200) NOT NULL,
    status hr.project_status NOT NULL DEFAULT 'planned',
    starts_on DATE NOT NULL,
    ends_on DATE,
    budget NUMERIC(14, 2) NOT NULL DEFAULT 0,
    created_at TIMESTAMPTZ NOT NULL DEFAULT now(),
    CONSTRAINT projects_dates_valid CHECK (ends_on IS NULL OR ends_on >= starts_on),
    CONSTRAINT projects_budget_nonnegative CHECK (budget >= 0)
);
CREATE TABLE hr.project_assignments (
    id BIGSERIAL PRIMARY KEY,
    project_id BIGINT NOT NULL REFERENCES hr.projects (id) ON DELETE CASCADE ON UPDATE CASCADE,
    employee_id BIGINT NOT NULL REFERENCES hr.employees (id) ON DELETE CASCADE ON UPDATE CASCADE,
    role_name VARCHAR(60) NOT NULL,
    allocation_pct SMALLINT NOT NULL CHECK (allocation_pct BETWEEN 1 AND 100),
    assigned_at TIMESTAMPTZ NOT NULL DEFAULT now(),
    CONSTRAINT project_assignments_unique UNIQUE (project_id, employee_id)
);
CREATE TABLE hr.audit_log (
    id BIGSERIAL PRIMARY KEY,
    table_name VARCHAR(63) NOT NULL,
    record_id BIGINT NOT NULL,
    action VARCHAR(10) NOT NULL CHECK (action IN ('INSERT', 'UPDATE', 'DELETE')),
    changed_by VARCHAR(63) NOT NULL DEFAULT current_user,
    changed_at TIMESTAMPTZ NOT NULL DEFAULT now(),
    details TEXT
);
CREATE INDEX idx_employees_department ON hr.employees (department_id);
CREATE INDEX idx_employees_manager ON hr.employees (manager_id);
CREATE INDEX idx_projects_department_status ON hr.projects (department_id, status);
CREATE INDEX idx_assignments_employee ON hr.project_assignments (employee_id);
CREATE INDEX idx_audit_table_record ON hr.audit_log (table_name, record_id);
INSERT INTO hr.departments (code, name, budget) VALUES ('ENG', 'Engineering', 1500000.00);
INSERT INTO hr.departments (code, name, budget) VALUES ('OPS', 'Operations', 750000.00);
INSERT INTO hr.departments (code, name, budget) VALUES ('FIN', 'Finance', 500000.00);
INSERT INTO hr.employees (department_id, email, first_name, last_name, salary, status) VALUES ((SELECT id FROM hr.departments WHERE code = 'ENG'), 'alice.roth@example.org', 'Alice', 'Roth', 145000.00, 'active');
INSERT INTO hr.employees (department_id, manager_id, email, first_name, last_name, salary, status) VALUES ((SELECT id FROM hr.departments WHERE code = 'ENG'), (SELECT id FROM hr.employees WHERE email = 'alice.roth@example.org'), 'bruno.keller@example.org', 'Bruno', 'Keller', 98000.00, 'active');
INSERT INTO hr.employees (department_id, manager_id, email, first_name, last_name, salary, status) VALUES ((SELECT id FROM hr.departments WHERE code = 'OPS'), NULL, 'chen.wu@example.org', 'Chen', 'Wu', 112000.00, 'on_leave');
INSERT INTO hr.employees (department_id, email, first_name, last_name, salary, status) VALUES ((SELECT id FROM hr.departments WHERE code = 'FIN'), 'dana.milic@example.org', 'Dana', 'Milic', 105000.00, 'active');
INSERT INTO hr.projects (department_id, code, title, status, starts_on, ends_on, budget) VALUES ((SELECT id FROM hr.departments WHERE code = 'ENG'), 'PRJ-ENG-001', 'Platform Modernization', 'in_progress', DATE '2026-01-15', DATE '2027-06-30', 420000.00);
INSERT INTO hr.projects (department_id, code, title, status, starts_on, ends_on, budget) VALUES ((SELECT id FROM hr.departments WHERE code = 'OPS'), 'PRJ-OPS-002', 'Warehouse Automation', 'planned', DATE '2026-09-01', NULL, 180000.00);
INSERT INTO hr.project_assignments (project_id, employee_id, role_name, allocation_pct) VALUES ((SELECT id FROM hr.projects WHERE code = 'PRJ-ENG-001'), (SELECT id FROM hr.employees WHERE email = 'alice.roth@example.org'), 'Project Lead', 60);
INSERT INTO hr.project_assignments (project_id, employee_id, role_name, allocation_pct) VALUES ((SELECT id FROM hr.projects WHERE code = 'PRJ-ENG-001'), (SELECT id FROM hr.employees WHERE email = 'bruno.keller@example.org'), 'Backend Engineer', 100);
INSERT INTO hr.project_assignments (project_id, employee_id, role_name, allocation_pct) VALUES ((SELECT id FROM hr.projects WHERE code = 'PRJ-OPS-002'), (SELECT id FROM hr.employees WHERE email = 'chen.wu@example.org'), 'Operations Coordinator', 40);
CREATE VIEW hr.active_employee_overview AS
SELECT
    e.id,
    e.first_name || ' ' || e.last_name AS full_name,
    e.email,
    d.name AS department_name,
    m.first_name || ' ' || m.last_name AS manager_name,
    e.salary
FROM hr.employees e
JOIN hr.departments d ON d.id = e.department_id
LEFT JOIN hr.employees m ON m.id = e.manager_id
WHERE e.status = 'active';
CREATE VIEW hr.project_staffing_summary AS
SELECT
    p.id,
    p.code,
    p.title,
    p.status,
    COUNT(pa.employee_id) AS staff_count,
    COALESCE(SUM(pa.allocation_pct), 0) AS total_allocation_pct
FROM hr.projects p
LEFT JOIN hr.project_assignments pa ON pa.project_id = p.id
GROUP BY p.id, p.code, p.title, p.status;
CREATE ROLE hr_reader NOLOGIN;
CREATE ROLE hr_writer NOLOGIN;
CREATE ROLE hr_report_user LOGIN PASSWORD 'iAmAHighlySecure!Password!1' IN ROLE hr_reader;
CREATE ROLE hr_app_user LOGIN PASSWORD 'iAmAHighlySecure!Password!1' IN ROLE hr_writer;
GRANT USAGE ON SCHEMA hr TO hr_reader, hr_writer;
GRANT SELECT ON ALL TABLES IN SCHEMA hr TO hr_reader;
GRANT SELECT, INSERT, UPDATE, DELETE ON hr.departments, hr.employees, hr.projects, hr.project_assignments TO hr_writer;
GRANT SELECT, INSERT ON hr.audit_log TO hr_writer;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA hr TO hr_writer;