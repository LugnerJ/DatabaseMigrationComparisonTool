DROP VIEW IF EXISTS v_employee_hours;
DROP VIEW IF EXISTS v_active_projects;
DROP TABLE IF EXISTS audit_log;
DROP TABLE IF EXISTS time_entries;
DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS organizations;
DROP TYPE IF EXISTS project_status;
DROP TYPE IF EXISTS employee_role;
DROP ROLE IF EXISTS reporting_user;
DROP ROLE IF EXISTS app_service;
DROP ROLE IF EXISTS app_readwrite;
DROP ROLE IF EXISTS app_readonly;
CREATE TYPE employee_role AS ENUM ('admin', 'manager', 'engineer', 'analyst', 'intern');
CREATE TYPE project_status AS ENUM ('planned', 'active', 'on_hold', 'completed', 'archived');
CREATE TABLE organizations (
    id BIGSERIAL PRIMARY KEY,
    name VARCHAR(150) NOT NULL UNIQUE,
    country_code CHAR(2) NOT NULL,
    created_at TIMESTAMPTZ NOT NULL DEFAULT now(),
    settings JSONB NOT NULL DEFAULT '{}'::jsonb
);
CREATE TABLE departments (
    id BIGSERIAL PRIMARY KEY,
    organization_id BIGINT NOT NULL REFERENCES organizations (id) ON DELETE CASCADE,
    name VARCHAR(120) NOT NULL,
    budget NUMERIC(14, 2) NOT NULL DEFAULT 0,
    created_at TIMESTAMPTZ NOT NULL DEFAULT now(),
    CONSTRAINT uq_departments_org_name UNIQUE (organization_id, name)
);
CREATE TABLE employees (
    id BIGSERIAL PRIMARY KEY,
    department_id BIGINT NOT NULL REFERENCES departments (id) ON DELETE CASCADE,
    email VARCHAR(255) NOT NULL UNIQUE,
    full_name VARCHAR(200) NOT NULL,
    role employee_role NOT NULL DEFAULT 'engineer',
    hired_on DATE NOT NULL DEFAULT CURRENT_DATE,
    salary NUMERIC(12, 2),
    is_active BOOLEAN NOT NULL DEFAULT TRUE,
    profile JSONB NOT NULL DEFAULT '{}'::jsonb,
    created_at TIMESTAMPTZ NOT NULL DEFAULT now()
);
CREATE TABLE projects (
    id BIGSERIAL PRIMARY KEY,
    organization_id BIGINT NOT NULL REFERENCES organizations (id) ON DELETE CASCADE,
    code VARCHAR(20) NOT NULL UNIQUE,
    title VARCHAR(200) NOT NULL,
    status project_status NOT NULL DEFAULT 'planned',
    starts_on DATE NOT NULL,
    ends_on DATE,
    budget_hours NUMERIC(10, 2) NOT NULL DEFAULT 0,
    CONSTRAINT ck_projects_dates CHECK (ends_on IS NULL OR ends_on >= starts_on),
    CONSTRAINT ck_projects_budget CHECK (budget_hours >= 0)
);
CREATE TABLE project_assignments (
    project_id BIGINT NOT NULL REFERENCES projects (id) ON DELETE CASCADE,
    employee_id BIGINT NOT NULL REFERENCES employees (id) ON DELETE CASCADE,
    assignment_role VARCHAR(50) NOT NULL DEFAULT 'contributor',
    allocation_percent SMALLINT NOT NULL CHECK (allocation_percent BETWEEN 1 AND 100),
    assigned_at TIMESTAMPTZ NOT NULL DEFAULT now(),
    PRIMARY KEY (project_id, employee_id)
);
CREATE TABLE time_entries (
    id BIGSERIAL PRIMARY KEY,
    employee_id BIGINT NOT NULL REFERENCES employees (id) ON DELETE CASCADE,
    project_id BIGINT NOT NULL REFERENCES projects (id) ON DELETE RESTRICT,
    work_date DATE NOT NULL,
    hours NUMERIC(4, 2) NOT NULL CHECK (hours > 0 AND hours <= 24),
    note TEXT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT now(),
    CONSTRAINT uq_time_entries_day UNIQUE (employee_id, project_id, work_date)
);
CREATE TABLE audit_log (
    id BIGSERIAL PRIMARY KEY,
    table_name VARCHAR(63) NOT NULL,
    record_id BIGINT NOT NULL,
    action VARCHAR(10) NOT NULL,
    changed_by VARCHAR(100) NOT NULL DEFAULT CURRENT_USER,
    changed_at TIMESTAMPTZ NOT NULL DEFAULT now(),
    payload JSONB
);
CREATE INDEX idx_departments_organization ON departments (organization_id);
CREATE INDEX idx_employees_department ON employees (department_id);
CREATE INDEX idx_projects_organization_status ON projects (organization_id, status);
CREATE INDEX idx_assignments_employee ON project_assignments (employee_id);
CREATE INDEX idx_time_entries_work_date ON time_entries (work_date);
CREATE INDEX idx_time_entries_project ON time_entries (project_id);
CREATE INDEX idx_audit_log_table_changed ON audit_log (table_name, changed_at);
INSERT INTO organizations (name, country_code, settings) VALUES
    ('Northwind Analytics', 'DE', '{"tier": "enterprise"}'),
    ('Contoso Labs', 'US', '{"tier": "startup"}');
INSERT INTO departments (organization_id, name, budget) VALUES
    (1, 'Engineering', 500000),
    (1, 'Data Science', 320000),
    (2, 'Research', 150000);
INSERT INTO employees (department_id, email, full_name, role, hired_on, salary, profile) VALUES
    (1, 'ada@northwind.example', 'Ada Lovelace', 'manager', '2019-03-01', 125000, '{"skills": ["sql", "python"]}'),
    (1, 'alan@northwind.example', 'Alan Turing', 'engineer', '2020-07-15', 98000, '{}'),
    (2, 'grace@northwind.example', 'Grace Hopper', 'analyst', '2021-01-10', 91000, '{}'),
    (3, 'linus@contoso.example', 'Linus Torvalds', 'admin', '2018-05-20', 140000, '{}');
INSERT INTO projects (organization_id, code, title, status, starts_on, ends_on, budget_hours) VALUES
    (1, 'NW-100', 'Warehouse Migration', 'active', '2026-01-05', NULL, 1200),
    (1, 'NW-200', 'Forecasting Engine', 'planned', '2026-09-01', '2027-03-31', 800),
    (2, 'CT-300', 'Kernel Tooling', 'completed', '2025-02-01', '2025-12-15', 2000);
INSERT INTO project_assignments (project_id, employee_id, assignment_role, allocation_percent) VALUES
    (1, 1, 'lead', 50),
    (1, 2, 'contributor', 80),
    (2, 3, 'analyst', 60),
    (3, 4, 'lead', 100);
INSERT INTO time_entries (employee_id, project_id, work_date, hours, note) VALUES
    (1, 1, '2026-11-02', 6.50, 'Architecture review'),
    (2, 1, '2026-11-02', 7.00, 'ETL pipelines'),
    (2, 1, '2026-11-03', 5.25, NULL),
    (3, 2, '2026-11-04', 4.00, 'Model baseline');
CREATE VIEW v_active_projects AS
SELECT p.id,
       p.code,
       p.title,
       o.name AS organization_name,
       p.status,
       p.starts_on,
       p.ends_on,
       p.budget_hours,
       COUNT(pa.employee_id) AS team_size,
       COALESCE(SUM(pa.allocation_percent), 0) AS total_allocation
FROM projects p
JOIN organizations o ON o.id = p.organization_id
LEFT JOIN project_assignments pa ON pa.project_id = p.id
WHERE p.status = 'active'
GROUP BY p.id, p.code, p.title, o.name, p.status, p.starts_on, p.ends_on, p.budget_hours;
CREATE VIEW v_employee_hours AS
SELECT e.id AS employee_id,
       e.full_name,
       d.name AS department_name,
       p.code AS project_code,
       SUM(t.hours) AS total_hours,
       MIN(t.work_date) AS first_day,
       MAX(t.work_date) AS last_day
FROM time_entries t
JOIN employees e ON e.id = t.employee_id
JOIN departments d ON d.id = e.department_id
JOIN projects p ON p.id = t.project_id
GROUP BY e.id, e.full_name, d.name, p.code;
CREATE ROLE app_readonly NOLOGIN;
CREATE ROLE app_readwrite NOLOGIN;
CREATE ROLE app_service LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE reporting_user LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
REVOKE CREATE ON SCHEMA public FROM PUBLIC;
GRANT USAGE ON SCHEMA public TO app_readonly, app_readwrite;
REVOKE ALL ON audit_log FROM PUBLIC;
GRANT SELECT ON organizations, departments, employees, projects, project_assignments, time_entries, audit_log, v_active_projects, v_employee_hours TO app_readonly;
GRANT SELECT, INSERT, UPDATE, DELETE ON organizations, departments, employees, projects, project_assignments, time_entries TO app_readwrite;
GRANT SELECT, INSERT ON audit_log TO app_readwrite;
GRANT USAGE, SELECT ON SEQUENCE organizations_id_seq, departments_id_seq, employees_id_seq, projects_id_seq, time_entries_id_seq, audit_log_id_seq TO app_readwrite;
GRANT app_readonly TO reporting_user;
GRANT app_readwrite TO app_service;