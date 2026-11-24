DROP VIEW IF EXISTS employee_workload;
DROP TABLE IF EXISTS audit_log;
DROP TABLE IF EXISTS timesheets;
DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS app_reader;
DROP ROLE IF EXISTS app_writer;
DROP ROLE IF EXISTS app_admin;
CREATE ROLE app_admin LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE app_writer LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE app_reader LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(100) NOT NULL UNIQUE,
    location VARCHAR(150) NOT NULL DEFAULT 'Headquarters',
    created_at TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT now()
);
CREATE TABLE employees (
    id BIGSERIAL PRIMARY KEY,
    department_id INTEGER NOT NULL REFERENCES departments (id),
    first_name VARCHAR(80) NOT NULL,
    last_name VARCHAR(80) NOT NULL,
    email VARCHAR(255) NOT NULL UNIQUE,
    hired_on DATE NOT NULL,
    salary NUMERIC(12, 2) NOT NULL CHECK (salary >= 0),
    is_active BOOLEAN NOT NULL DEFAULT TRUE,
    created_at TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT now()
);
CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    department_id INTEGER NOT NULL REFERENCES departments (id),
    title VARCHAR(200) NOT NULL,
    budget NUMERIC(14, 2) NOT NULL DEFAULT 0 CHECK (budget >= 0),
    starts_on DATE NOT NULL,
    ends_on DATE,
    CONSTRAINT projects_dates_valid CHECK (ends_on IS NULL OR ends_on >= starts_on)
);
CREATE TABLE project_assignments (
    project_id INTEGER NOT NULL REFERENCES projects (id),
    employee_id BIGINT NOT NULL REFERENCES employees (id),
    role_name VARCHAR(50) NOT NULL,
    allocation_pct SMALLINT NOT NULL CHECK (allocation_pct BETWEEN 1 AND 100),
    assigned_at TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT now(),
    PRIMARY KEY (project_id, employee_id)
);
CREATE TABLE timesheets (
    id BIGSERIAL PRIMARY KEY,
    employee_id BIGINT NOT NULL REFERENCES employees (id),
    project_id INTEGER NOT NULL REFERENCES projects (id),
    work_date DATE NOT NULL,
    hours NUMERIC(4, 2) NOT NULL CHECK (hours > 0 AND hours <= 24),
    note TEXT,
    submitted_at TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT now(),
    CONSTRAINT timesheets_unique_entry UNIQUE (employee_id, project_id, work_date)
);
CREATE TABLE audit_log (
    id BIGSERIAL PRIMARY KEY,
    table_name VARCHAR(63) NOT NULL,
    operation VARCHAR(10) NOT NULL,
    record_key TEXT NOT NULL,
    details TEXT,
    changed_by VARCHAR(63) NOT NULL DEFAULT current_user,
    changed_at TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT now()
);
CREATE INDEX idx_employees_department ON employees (department_id);
CREATE INDEX idx_employees_active_last_name ON employees (is_active, last_name);
CREATE INDEX idx_projects_department ON projects (department_id);
CREATE INDEX idx_projects_dates ON projects (starts_on, ends_on);
CREATE INDEX idx_assignments_employee ON project_assignments (employee_id);
CREATE INDEX idx_timesheets_project_date ON timesheets (project_id, work_date);
CREATE INDEX idx_audit_table_changed ON audit_log (table_name, changed_at);
INSERT INTO departments (name, location) VALUES
    ('Engineering', 'Berlin'),
    ('Finance', 'Munich'),
    ('Human Resources', 'Hamburg'),
    ('Research', 'Frankfurt');
INSERT INTO employees (department_id, first_name, last_name, email, hired_on, salary, is_active) VALUES
    (1, 'Lena', 'Schmidt', 'lena.schmidt@example.com', '2019-03-01', 85000.00, TRUE),
    (1, 'Max', 'Weber', 'max.weber@example.com', '2021-07-15', 72000.00, TRUE),
    (2, 'Anna', 'Fischer', 'anna.fischer@example.com', '2018-11-20', 79000.00, TRUE),
    (3, 'Paul', 'Wagner', 'paul.wagner@example.com', '2022-01-10', 61000.00, TRUE),
    (4, 'Sophie', 'Becker', 'sophie.becker@example.com', '2020-05-05', 91000.00, FALSE);
INSERT INTO projects (department_id, title, budget, starts_on, ends_on) VALUES
    (1, 'Platform Migration', 250000.00, '2026-01-05', NULL),
    (1, 'Internal API Gateway', 120000.00, '2025-09-01', '2026-03-31'),
    (2, 'Quarterly Close Automation', 45000.00, '2026-02-01', '2026-12-31'),
    (4, 'Battery Research Pilot', 310000.00, '2026-04-01', NULL);
INSERT INTO project_assignments (project_id, employee_id, role_name, allocation_pct) VALUES
    (1, 1, 'Tech Lead', 80),
    (1, 2, 'Backend Developer', 100),
    (2, 2, 'Developer', 40),
    (3, 3, 'Analyst', 60),
    (4, 5, 'Principal Researcher', 50);
INSERT INTO timesheets (employee_id, project_id, work_date, hours, note) VALUES
    (1, 1, '2026-10-05', 7.50, 'Architecture review'),
    (1, 1, '2026-10-06', 8.00, 'Migration planning'),
    (2, 1, '2026-10-05', 6.25, 'API refactoring'),
    (3, 3, '2026-10-07', 5.00, 'Close checklist automation');
CREATE VIEW employee_workload AS
SELECT
    e.id AS employee_id,
    e.first_name || ' ' || e.last_name AS full_name,
    d.name AS department_name,
    COALESCE(SUM(pa.allocation_pct), 0) AS total_allocation_pct,
    COUNT(DISTINCT pa.project_id) AS active_project_count
FROM employees e
JOIN departments d ON d.id = e.department_id
LEFT JOIN project_assignments pa ON pa.employee_id = e.id
WHERE e.is_active = TRUE
GROUP BY e.id, e.first_name, e.last_name, d.name;
GRANT SELECT, INSERT, UPDATE, DELETE ON departments, employees, projects, project_assignments, timesheets, audit_log TO app_admin;
GRANT USAGE, SELECT ON SEQUENCE departments_id_seq, employees_id_seq, projects_id_seq, timesheets_id_seq, audit_log_id_seq TO app_admin;
GRANT SELECT, INSERT, UPDATE ON departments, employees, projects, project_assignments, timesheets TO app_writer;
GRANT SELECT, INSERT ON audit_log TO app_writer;
GRANT USAGE, SELECT ON SEQUENCE employees_id_seq, projects_id_seq, timesheets_id_seq, audit_log_id_seq TO app_writer;
GRANT SELECT ON departments, employees, projects, project_assignments, timesheets, audit_log, employee_workload TO app_reader;