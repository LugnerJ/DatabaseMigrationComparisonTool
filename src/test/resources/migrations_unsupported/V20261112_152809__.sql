DROP VIEW IF EXISTS v_project_time_summary;
DROP TABLE IF EXISTS audit_log;
DROP TABLE IF EXISTS time_entries;
DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS organizations;
DROP ROLE IF EXISTS reporting_user;
DROP ROLE IF EXISTS app_service;
DROP ROLE IF EXISTS app_readonly;
DROP ROLE IF EXISTS app_writer;
CREATE TABLE organizations (
    id uuid PRIMARY KEY DEFAULT gen_random_uuid(),
    name text NOT NULL UNIQUE,
    country_code char(2) NOT NULL,
    created_at timestamptz NOT NULL DEFAULT now(),
    CONSTRAINT organizations_name_length CHECK (char_length(name) BETWEEN 2 AND 200)
);
CREATE TABLE departments (
    id bigserial PRIMARY KEY,
    org_id uuid NOT NULL REFERENCES organizations (id) ON DELETE CASCADE,
    name text NOT NULL,
    budget numeric(14,2) NOT NULL DEFAULT 0 CHECK (budget >= 0),
    created_at timestamptz NOT NULL DEFAULT now(),
    CONSTRAINT departments_org_name_key UNIQUE (org_id, name)
);
CREATE TABLE employees (
    id bigserial PRIMARY KEY,
    department_id bigint NOT NULL REFERENCES departments (id) ON DELETE RESTRICT,
    email text NOT NULL UNIQUE CHECK (email LIKE '%@%'),
    full_name text NOT NULL,
    salary numeric(12,2) NOT NULL CHECK (salary >= 0),
    hired_on date NOT NULL DEFAULT CURRENT_DATE,
    is_active boolean NOT NULL DEFAULT true,
    metadata jsonb NOT NULL DEFAULT '{}'::jsonb
);
CREATE TABLE projects (
    id bigserial PRIMARY KEY,
    org_id uuid NOT NULL REFERENCES organizations (id) ON DELETE CASCADE,
    code varchar(20) NOT NULL UNIQUE,
    title text NOT NULL,
    budget numeric(14,2) NOT NULL DEFAULT 0 CHECK (budget >= 0),
    status text NOT NULL DEFAULT 'planned' CHECK (status IN ('planned', 'active', 'on_hold', 'completed', 'cancelled')),
    starts_on date NOT NULL,
    ends_on date,
    CONSTRAINT projects_date_order CHECK (ends_on IS NULL OR ends_on >= starts_on)
);
CREATE TABLE project_assignments (
    project_id bigint NOT NULL REFERENCES projects (id) ON DELETE CASCADE,
    employee_id bigint NOT NULL REFERENCES employees (id) ON DELETE CASCADE,
    role_name text NOT NULL DEFAULT 'contributor',
    allocation_pct smallint NOT NULL DEFAULT 100 CHECK (allocation_pct BETWEEN 1 AND 100),
    assigned_at timestamptz NOT NULL DEFAULT now(),
    PRIMARY KEY (project_id, employee_id)
);
CREATE TABLE time_entries (
    id bigserial PRIMARY KEY,
    project_id bigint NOT NULL,
    employee_id bigint NOT NULL,
    work_date date NOT NULL DEFAULT CURRENT_DATE,
    hours numeric(4,2) NOT NULL CHECK (hours > 0 AND hours <= 24),
    note text,
    logged_at timestamptz NOT NULL DEFAULT now(),
    CONSTRAINT time_entries_assignment_fk FOREIGN KEY (project_id, employee_id) REFERENCES project_assignments (project_id, employee_id) ON DELETE CASCADE,
    CONSTRAINT time_entries_daily_key UNIQUE (employee_id, project_id, work_date)
);
CREATE TABLE audit_log (
    id bigserial PRIMARY KEY,
    table_name text NOT NULL,
    operation text NOT NULL CHECK (operation IN ('INSERT', 'UPDATE', 'DELETE')),
    row_key text NOT NULL,
    actor text NOT NULL DEFAULT current_user,
    changed_at timestamptz NOT NULL DEFAULT clock_timestamp(),
    payload jsonb NOT NULL DEFAULT '{}'::jsonb
);
CREATE INDEX idx_departments_org ON departments (org_id);
CREATE INDEX idx_employees_department ON employees (department_id);
CREATE INDEX idx_employees_metadata ON employees USING gin (metadata);
CREATE INDEX idx_projects_org_status ON projects (org_id, status);
CREATE INDEX idx_assignments_employee ON project_assignments (employee_id);
CREATE INDEX idx_time_entries_work_date ON time_entries (work_date);
CREATE INDEX idx_audit_log_table_time ON audit_log (table_name, changed_at);
INSERT INTO organizations (id, name, country_code) VALUES
('11111111-1111-1111-1111-111111111111', 'Acme Analytics', 'DE'),
('22222222-2222-2222-2222-222222222222', 'Northwind Labs', 'US');
INSERT INTO departments (org_id, name, budget) VALUES
('11111111-1111-1111-1111-111111111111', 'Engineering', 500000.00),
('11111111-1111-1111-1111-111111111111', 'Finance', 150000.00),
('22222222-2222-2222-2222-222222222222', 'Research', 320000.00);
INSERT INTO employees (department_id, email, full_name, salary, metadata) VALUES
((SELECT id FROM departments WHERE org_id = '11111111-1111-1111-1111-111111111111' AND name = 'Engineering'), 'ada@acme.example', 'Ada Lovelace', 98000.00, '{"level": "senior"}'),
((SELECT id FROM departments WHERE org_id = '11111111-1111-1111-1111-111111111111' AND name = 'Engineering'), 'linus@acme.example', 'Linus Torvalds', 105000.00, '{"level": "principal"}'),
((SELECT id FROM departments WHERE org_id = '11111111-1111-1111-1111-111111111111' AND name = 'Finance'), 'grace@acme.example', 'Grace Hopper', 88000.00, '{"level": "mid"}'),
((SELECT id FROM departments WHERE org_id = '22222222-2222-2222-2222-222222222222' AND name = 'Research'), 'alan@northwind.example', 'Alan Turing', 110000.00, '{"level": "principal"}');
INSERT INTO projects (org_id, code, title, budget, status, starts_on, ends_on) VALUES
('11111111-1111-1111-1111-111111111111', 'ACM-001', 'Data Platform Migration', 250000.00, 'active', '2026-01-15', NULL),
('11111111-1111-1111-1111-111111111111', 'ACM-002', 'Ledger Automation', 90000.00, 'planned', '2026-03-01', '2026-12-31'),
('22222222-2222-2222-2222-222222222222', 'NWL-001', 'Sensor Fusion Study', 120000.00, 'on_hold', '2026-02-01', NULL);
INSERT INTO project_assignments (project_id, employee_id, role_name, allocation_pct) VALUES
((SELECT id FROM projects WHERE code = 'ACM-001'), (SELECT id FROM employees WHERE email = 'ada@acme.example'), 'lead', 80),
((SELECT id FROM projects WHERE code = 'ACM-001'), (SELECT id FROM employees WHERE email = 'linus@acme.example'), 'architect', 50),
((SELECT id FROM projects WHERE code = 'ACM-002'), (SELECT id FROM employees WHERE email = 'grace@acme.example'), 'analyst', 60),
((SELECT id FROM projects WHERE code = 'NWL-001'), (SELECT id FROM employees WHERE email = 'alan@northwind.example'), 'lead', 100);
INSERT INTO time_entries (project_id, employee_id, work_date, hours, note) VALUES
((SELECT id FROM projects WHERE code = 'ACM-001'), (SELECT id FROM employees WHERE email = 'ada@acme.example'), '2026-11-02', 6.50, 'Schema design'),
((SELECT id FROM projects WHERE code = 'ACM-001'), (SELECT id FROM employees WHERE email = 'linus@acme.example'), '2026-11-02', 4.00, 'Code review'),
((SELECT id FROM projects WHERE code = 'ACM-002'), (SELECT id FROM employees WHERE email = 'grace@acme.example'), '2026-11-03', 7.25, 'Reconciliation rules'),
((SELECT id FROM projects WHERE code = 'NWL-001'), (SELECT id FROM employees WHERE email = 'alan@northwind.example'), '2026-11-04', 3.75, 'Literature review');
INSERT INTO audit_log (table_name, operation, row_key, actor, payload) VALUES
('projects', 'INSERT', 'ACM-001', 'migration', '{"source": "seed"}'),
('projects', 'INSERT', 'ACM-002', 'migration', '{"source": "seed"}'),
('projects', 'INSERT', 'NWL-001', 'migration', '{"source": "seed"}');
CREATE VIEW v_project_time_summary AS
SELECT
    p.id AS project_id,
    p.code,
    p.title,
    p.status,
    COUNT(DISTINCT pa.employee_id) AS assigned_employees,
    COALESCE(SUM(te.hours), 0)::numeric(10,2) AS total_hours,
    p.budget,
    ROUND(p.budget / NULLIF(COALESCE(SUM(te.hours), 0), 0), 2) AS budget_per_hour
FROM projects p
LEFT JOIN project_assignments pa ON pa.project_id = p.id
LEFT JOIN time_entries te ON te.project_id = pa.project_id AND te.employee_id = pa.employee_id
GROUP BY p.id, p.code, p.title, p.status, p.budget;
CREATE ROLE app_readonly NOLOGIN;
CREATE ROLE app_writer NOLOGIN;
CREATE ROLE reporting_user LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE app_service LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
GRANT app_readonly TO reporting_user;
GRANT app_writer TO app_service;
GRANT app_readonly TO app_service;
GRANT SELECT ON organizations, departments, employees, projects, project_assignments, time_entries, audit_log, v_project_time_summary TO app_readonly;
GRANT SELECT, INSERT, UPDATE, DELETE ON organizations, departments, employees, projects, project_assignments, time_entries TO app_writer;
GRANT INSERT ON audit_log TO app_writer;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO app_writer;