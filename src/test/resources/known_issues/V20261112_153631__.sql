DROP VIEW IF EXISTS employee_project_summary;
DROP INDEX IF EXISTS idx_time_entries_assignment;
DROP INDEX IF EXISTS idx_time_entries_work_date;
DROP INDEX IF EXISTS idx_project_assignments_employee;
DROP INDEX IF EXISTS idx_project_assignments_project;
DROP INDEX IF EXISTS idx_projects_department;
DROP INDEX IF EXISTS idx_employees_department;
DROP INDEX IF EXISTS idx_employees_manager;
DROP INDEX IF EXISTS idx_audit_log_table_changed;
DROP TABLE IF EXISTS time_entries;
DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS audit_log;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS app_reader_user;
DROP ROLE IF EXISTS app_writer_user;
DROP ROLE IF EXISTS app_readonly;
DROP ROLE IF EXISTS app_readwrite;
CREATE ROLE app_readonly NOLOGIN;
CREATE ROLE app_readwrite NOLOGIN;
CREATE ROLE app_reader_user LOGIN PASSWORD 'iAmAHighlySecure!Password!1' CONNECTION LIMIT 20;
CREATE ROLE app_writer_user LOGIN PASSWORD 'iAmAHighlySecure!Password!1' CONNECTION LIMIT 10;
GRANT app_readonly TO app_reader_user;
GRANT app_readwrite TO app_writer_user;
CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    code VARCHAR(16) NOT NULL UNIQUE,
    name VARCHAR(120) NOT NULL,
    budget NUMERIC(14,2) NOT NULL DEFAULT 0 CHECK (budget >= 0),
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    department_id INTEGER NOT NULL REFERENCES departments (id) ON DELETE RESTRICT,
    manager_id INTEGER REFERENCES employees (id) ON DELETE RESTRICT,
    email VARCHAR(255) NOT NULL UNIQUE CHECK (POSITION('@' IN email) > 1),
    first_name VARCHAR(80) NOT NULL,
    last_name VARCHAR(80) NOT NULL,
    hired_on DATE NOT NULL DEFAULT CURRENT_DATE,
    salary NUMERIC(12,2) CHECK (salary IS NULL OR salary > 0),
    is_active BOOLEAN NOT NULL DEFAULT TRUE,
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    code VARCHAR(20) NOT NULL UNIQUE,
    title VARCHAR(200) NOT NULL,
    department_id INTEGER NOT NULL REFERENCES departments (id) ON DELETE RESTRICT,
    status VARCHAR(20) NOT NULL DEFAULT 'planned' CHECK (status IN ('planned', 'active', 'on_hold', 'completed', 'archived')),
    budget NUMERIC(14,2) NOT NULL DEFAULT 0 CHECK (budget >= 0),
    start_date DATE,
    end_date DATE,
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CHECK (end_date IS NULL OR start_date IS NULL OR end_date >= start_date)
);
CREATE TABLE project_assignments (
    id SERIAL PRIMARY KEY,
    project_id INTEGER NOT NULL REFERENCES projects (id) ON DELETE RESTRICT,
    employee_id INTEGER NOT NULL REFERENCES employees (id) ON DELETE RESTRICT,
    role_name VARCHAR(60) NOT NULL,
    allocation_pct SMALLINT NOT NULL CHECK (allocation_pct BETWEEN 1 AND 100),
    assigned_on DATE NOT NULL DEFAULT CURRENT_DATE,
    UNIQUE (project_id, employee_id, role_name)
);
CREATE TABLE time_entries (
    id BIGSERIAL PRIMARY KEY,
    assignment_id INTEGER NOT NULL REFERENCES project_assignments (id) ON DELETE RESTRICT,
    work_date DATE NOT NULL,
    hours NUMERIC(4,2) NOT NULL CHECK (hours > 0 AND hours <= 24),
    note TEXT,
    approved BOOLEAN NOT NULL DEFAULT FALSE,
    approved_by INTEGER REFERENCES employees (id) ON DELETE RESTRICT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    UNIQUE (assignment_id, work_date)
);
CREATE TABLE audit_log (
    id BIGSERIAL PRIMARY KEY,
    table_name VARCHAR(63) NOT NULL,
    operation VARCHAR(10) NOT NULL CHECK (operation IN ('INSERT', 'UPDATE', 'DELETE')),
    row_key TEXT NOT NULL,
    changed_by VARCHAR(63) NOT NULL DEFAULT CURRENT_USER,
    changed_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    payload JSONB
);
CREATE INDEX idx_employees_department ON employees (department_id);
CREATE INDEX idx_employees_manager ON employees (manager_id);
CREATE INDEX idx_projects_department ON projects (department_id);
CREATE INDEX idx_project_assignments_project ON project_assignments (project_id);
CREATE INDEX idx_project_assignments_employee ON project_assignments (employee_id);
CREATE INDEX idx_time_entries_assignment ON time_entries (assignment_id);
CREATE INDEX idx_time_entries_work_date ON time_entries (work_date);
CREATE INDEX idx_audit_log_table_changed ON audit_log (table_name, changed_at);
INSERT INTO departments (code, name, budget)
VALUES
    ('ENG', 'Engineering', 500000.00),
    ('OPS', 'Operations', 250000.00),
    ('FIN', 'Finance', 150000.00),
    ('HR', 'Human Resources', 90000.00);
INSERT INTO employees (department_id, manager_id, email, first_name, last_name, hired_on, salary, is_active)
VALUES
    ((SELECT id FROM departments WHERE code = 'ENG'), NULL, 'alice.smith@example.com', 'Alice', 'Smith', '2020-01-15', 120000.00, TRUE),
    ((SELECT id FROM departments WHERE code = 'ENG'), 1, 'bob.jones@example.com', 'Bob', 'Jones', '2021-03-01', 95000.00, TRUE),
    ((SELECT id FROM departments WHERE code = 'OPS'), NULL, 'carol.white@example.com', 'Carol', 'White', '2019-07-22', 105000.00, TRUE),
    ((SELECT id FROM departments WHERE code = 'FIN'), NULL, 'dan.brown@example.com', 'Dan', 'Brown', '2022-11-10', 88000.00, TRUE),
    ((SELECT id FROM departments WHERE code = 'HR'), NULL, 'eve.davis@example.com', 'Eve', 'Davis', '2023-05-05', 76000.00, FALSE);
INSERT INTO projects (code, title, department_id, status, budget, start_date, end_date)
VALUES
    ('PRJ-001', 'Customer Portal Rewrite', (SELECT id FROM departments WHERE code = 'ENG'), 'active', 320000.00, '2026-01-05', '2027-06-30'),
    ('PRJ-002', 'Warehouse Automation', (SELECT id FROM departments WHERE code = 'OPS'), 'planned', 180000.00, '2026-09-01', NULL),
    ('PRJ-003', 'Year-End Audit Prep', (SELECT id FROM departments WHERE code = 'FIN'), 'on_hold', 45000.00, '2026-10-01', '2026-12-31');
INSERT INTO project_assignments (project_id, employee_id, role_name, allocation_pct, assigned_on)
VALUES
    ((SELECT id FROM projects WHERE code = 'PRJ-001'), (SELECT id FROM employees WHERE email = 'alice.smith@example.com'), 'Tech Lead', 60, '2026-01-05'),
    ((SELECT id FROM projects WHERE code = 'PRJ-001'), (SELECT id FROM employees WHERE email = 'bob.jones@example.com'), 'Backend Developer', 80, '2026-01-05'),
    ((SELECT id FROM projects WHERE code = 'PRJ-002'), (SELECT id FROM employees WHERE email = 'carol.white@example.com'), 'Project Manager', 40, '2026-09-01');
INSERT INTO time_entries (assignment_id, work_date, hours, note, approved, approved_by)
VALUES
    (1, '2026-11-02', 6.50, 'Architecture review', TRUE, NULL),
    (2, '2026-11-02', 7.25, 'API endpoints for orders', TRUE, 1),
    (2, '2026-11-03', 8.00, 'Integration tests', FALSE, NULL);
CREATE VIEW employee_project_summary AS
SELECT
    e.id AS employee_id,
    e.first_name || ' ' || e.last_name AS full_name,
    d.name AS department_name,
    (SELECT COUNT(*) FROM project_assignments pa WHERE pa.employee_id = e.id) AS assignment_count,
    (SELECT COALESCE(SUM(pa.allocation_pct), 0) FROM project_assignments pa WHERE pa.employee_id = e.id) AS total_allocation_pct,
    (SELECT COALESCE(SUM(te.hours), 0)
       FROM time_entries te
       JOIN project_assignments pa ON pa.id = te.assignment_id
      WHERE pa.employee_id = e.id AND te.approved = TRUE) AS approved_hours
FROM employees e
JOIN departments d ON d.id = e.department_id;
REVOKE ALL ON departments, employees, projects, project_assignments, time_entries, audit_log FROM PUBLIC;
GRANT SELECT ON departments, employees, projects, project_assignments, time_entries, audit_log TO app_readonly;
GRANT SELECT ON employee_project_summary TO app_readonly;
GRANT SELECT, INSERT, UPDATE, DELETE ON departments, employees, projects, project_assignments, time_entries TO app_readwrite;
GRANT SELECT, INSERT ON audit_log TO app_readwrite;
GRANT USAGE, SELECT ON SEQUENCE departments_id_seq, employees_id_seq, projects_id_seq, project_assignments_id_seq, time_entries_id_seq, audit_log_id_seq TO app_readwrite;