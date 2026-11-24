DROP VIEW IF EXISTS v_employee_overview;
DROP TABLE IF EXISTS audit_log;
DROP TABLE IF EXISTS employee_projects;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP TYPE IF EXISTS employee_status;
DROP TYPE IF EXISTS project_status;
DROP ROLE IF EXISTS app_user;
DROP ROLE IF EXISTS app_readonly;
CREATE TYPE employee_status AS ENUM ('active', 'on_leave', 'terminated');
CREATE TYPE project_status AS ENUM ('planned', 'in_progress', 'completed', 'archived');
CREATE TABLE departments (
    id BIGSERIAL PRIMARY KEY,
    name VARCHAR(120) NOT NULL UNIQUE,
    code CHAR(6) NOT NULL UNIQUE,
    budget NUMERIC(14, 2) NOT NULL DEFAULT 0 CHECK (budget >= 0),
    created_at TIMESTAMPTZ NOT NULL DEFAULT now()
);
CREATE TABLE employees (
    id BIGSERIAL PRIMARY KEY,
    department_id BIGINT NOT NULL REFERENCES departments (id) ON DELETE RESTRICT,
    manager_id BIGINT REFERENCES employees (id) ON DELETE RESTRICT,
    first_name VARCHAR(80) NOT NULL,
    last_name VARCHAR(80) NOT NULL,
    email VARCHAR(255) NOT NULL UNIQUE,
    salary NUMERIC(12, 2) NOT NULL CHECK (salary >= 0),
    status employee_status NOT NULL DEFAULT 'active',
    hired_on DATE NOT NULL DEFAULT CURRENT_DATE,
    updated_at TIMESTAMPTZ NOT NULL DEFAULT now(),
    CONSTRAINT chk_employees_not_own_manager CHECK (manager_id IS NULL OR manager_id <> id)
);
CREATE TABLE projects (
    id BIGSERIAL PRIMARY KEY,
    department_id BIGINT NOT NULL REFERENCES departments (id) ON DELETE RESTRICT,
    title VARCHAR(200) NOT NULL,
    status project_status NOT NULL DEFAULT 'planned',
    start_date DATE,
    end_date DATE,
    budget NUMERIC(14, 2) NOT NULL DEFAULT 0 CHECK (budget >= 0),
    CONSTRAINT chk_projects_dates CHECK (end_date IS NULL OR start_date IS NULL OR end_date >= start_date)
);
CREATE TABLE employee_projects (
    employee_id BIGINT NOT NULL REFERENCES employees (id) ON DELETE RESTRICT,
    project_id BIGINT NOT NULL REFERENCES projects (id) ON DELETE RESTRICT,
    role VARCHAR(60) NOT NULL DEFAULT 'contributor',
    allocation_pct SMALLINT NOT NULL CHECK (allocation_pct BETWEEN 1 AND 100),
    assigned_at TIMESTAMPTZ NOT NULL DEFAULT now(),
    PRIMARY KEY (employee_id, project_id)
);
CREATE TABLE audit_log (
    id BIGSERIAL PRIMARY KEY,
    table_name TEXT NOT NULL,
    row_key TEXT NOT NULL,
    action VARCHAR(10) NOT NULL CHECK (action IN ('INSERT', 'UPDATE', 'DELETE')),
    changed_by TEXT NOT NULL DEFAULT current_user,
    changed_at TIMESTAMPTZ NOT NULL DEFAULT clock_timestamp(),
    payload TEXT
);
CREATE INDEX idx_employees_department ON employees (department_id);
CREATE INDEX idx_employees_manager ON employees (manager_id);
CREATE INDEX idx_projects_department ON projects (department_id);
CREATE INDEX idx_employee_projects_project ON employee_projects (project_id);
CREATE INDEX idx_audit_log_table_changed ON audit_log (table_name, changed_at);
INSERT INTO departments (name, code, budget) VALUES
    ('Engineering', 'ENG001', 1500000.00),
    ('Human Resources', 'HRS002', 300000.00),
    ('Finance', 'FIN003', 450000.00);
INSERT INTO employees (department_id, manager_id, first_name, last_name, email, salary, status, hired_on) VALUES
    (1, NULL, 'Ada', 'Lovelace', 'ada.lovelace@example.com', 150000.00, 'active', DATE '2020-01-15'),
    (1, 1, 'Alan', 'Turing', 'alan.turing@example.com', 135000.00, 'active', DATE '2021-03-01'),
    (2, NULL, 'Grace', 'Hopper', 'grace.hopper@example.com', 120000.00, 'on_leave', DATE '2019-07-22'),
    (3, NULL, 'Edsger', 'Dijkstra', 'edsger.dijkstra@example.com', 128000.00, 'terminated', DATE '2018-11-05');
INSERT INTO projects (department_id, title, status, start_date, end_date, budget) VALUES
    (1, 'Core Platform Rewrite', 'in_progress', DATE '2026-01-10', DATE '2027-06-30', 750000.00),
    (1, 'Developer Tooling', 'planned', DATE '2026-09-01', NULL, 120000.00),
    (3, 'Quarterly Close Automation', 'completed', DATE '2025-10-01', DATE '2026-02-28', 90000.00);
INSERT INTO employee_projects (employee_id, project_id, role, allocation_pct) VALUES
    (1, 1, 'lead', 60),
    (2, 1, 'contributor', 100),
    (2, 2, 'contributor', 40);
CREATE VIEW v_employee_overview AS
SELECT
    e.id,
    e.first_name || ' ' || e.last_name AS full_name,
    d.name AS department,
    e.status,
    COUNT(ep.project_id) AS active_projects
FROM employees e
JOIN departments d ON d.id = e.department_id
LEFT JOIN employee_projects ep ON ep.employee_id = e.id
GROUP BY e.id, e.first_name, e.last_name, d.name, e.status;
CREATE ROLE app_readonly NOLOGIN;
CREATE ROLE app_user LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
REVOKE CREATE ON SCHEMA public FROM PUBLIC;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO app_readonly;
GRANT SELECT, INSERT, UPDATE, DELETE ON departments, employees, projects, employee_projects TO app_user;
GRANT SELECT, INSERT ON audit_log TO app_user;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO app_user;
ALTER TABLE employees ENABLE ROW LEVEL SECURITY;
CREATE POLICY employees_app_all ON employees FOR ALL TO app_user USING (true) WITH CHECK (true);
CREATE POLICY employees_readonly_visible ON employees FOR SELECT TO app_readonly USING (status <> 'terminated');