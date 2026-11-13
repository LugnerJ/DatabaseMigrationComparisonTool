DROP VIEW IF EXISTS app_core.v_project_staffing;
DROP TABLE IF EXISTS app_core.audit_log;
DROP TABLE IF EXISTS app_core.project_assignments;
DROP TABLE IF EXISTS app_core.projects;
DROP TABLE IF EXISTS app_core.employees;
DROP TABLE IF EXISTS app_core.departments;
DROP SCHEMA IF EXISTS app_core;
DROP ROLE IF EXISTS app_admin;
DROP ROLE IF EXISTS app_service;
DROP ROLE IF EXISTS app_auditor;
DROP ROLE IF EXISTS app_writer;
DROP ROLE IF EXISTS app_reader;
CREATE ROLE app_reader NOLOGIN;
CREATE ROLE app_writer NOLOGIN;
CREATE ROLE app_auditor NOLOGIN;
CREATE ROLE app_service LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE app_admin LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE SCHEMA app_core;
CREATE TABLE app_core.departments (
    id BIGSERIAL PRIMARY KEY,
    code VARCHAR(16) NOT NULL UNIQUE,
    name VARCHAR(120) NOT NULL,
    budget NUMERIC(14,2) NOT NULL DEFAULT 0,
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT chk_departments_budget CHECK (budget >= 0)
);
CREATE TABLE app_core.employees (
    id BIGSERIAL PRIMARY KEY,
    department_id BIGINT NOT NULL REFERENCES app_core.departments (id) ON DELETE RESTRICT ON UPDATE CASCADE,
    manager_id BIGINT REFERENCES app_core.employees (id) ON DELETE RESTRICT,
    email VARCHAR(255) NOT NULL UNIQUE,
    first_name VARCHAR(80) NOT NULL,
    last_name VARCHAR(80) NOT NULL,
    job_title VARCHAR(120) NOT NULL,
    salary NUMERIC(12,2) NOT NULL,
    hired_on DATE NOT NULL DEFAULT CURRENT_DATE,
    is_active BOOLEAN NOT NULL DEFAULT TRUE,
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT chk_employees_salary CHECK (salary > 0),
    CONSTRAINT chk_employees_no_self_manager CHECK (manager_id IS NULL OR manager_id <> id)
);
CREATE TABLE app_core.projects (
    id BIGSERIAL PRIMARY KEY,
    department_id BIGINT NOT NULL REFERENCES app_core.departments (id) ON DELETE RESTRICT ON UPDATE CASCADE,
    code VARCHAR(32) NOT NULL UNIQUE,
    title VARCHAR(200) NOT NULL,
    status VARCHAR(20) NOT NULL DEFAULT 'planned',
    starts_on DATE NOT NULL,
    ends_on DATE,
    budget NUMERIC(14,2) NOT NULL DEFAULT 0,
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT chk_projects_status CHECK (status IN ('planned', 'active', 'on_hold', 'completed', 'cancelled')),
    CONSTRAINT chk_projects_dates CHECK (ends_on IS NULL OR ends_on >= starts_on),
    CONSTRAINT chk_projects_budget CHECK (budget >= 0)
);
CREATE TABLE app_core.project_assignments (
    id BIGSERIAL PRIMARY KEY,
    project_id BIGINT NOT NULL REFERENCES app_core.projects (id) ON DELETE CASCADE,
    employee_id BIGINT NOT NULL REFERENCES app_core.employees (id) ON DELETE CASCADE,
    role_name VARCHAR(80) NOT NULL,
    allocation_percent NUMERIC(5,2) NOT NULL,
    assigned_on DATE NOT NULL DEFAULT CURRENT_DATE,
    released_on DATE,
    CONSTRAINT uq_project_assignments UNIQUE (project_id, employee_id, assigned_on),
    CONSTRAINT chk_assignments_allocation CHECK (allocation_percent > 0 AND allocation_percent <= 100),
    CONSTRAINT chk_assignments_dates CHECK (released_on IS NULL OR released_on >= assigned_on)
);
CREATE TABLE app_core.audit_log (
    id BIGSERIAL PRIMARY KEY,
    table_name VARCHAR(63) NOT NULL,
    record_id BIGINT NOT NULL,
    action VARCHAR(10) NOT NULL,
    actor_name VARCHAR(63) NOT NULL DEFAULT CURRENT_USER,
    changed_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    payload TEXT,
    CONSTRAINT chk_audit_action CHECK (action IN ('INSERT', 'UPDATE', 'DELETE'))
);
CREATE INDEX idx_employees_department ON app_core.employees (department_id);
CREATE INDEX idx_employees_manager ON app_core.employees (manager_id);
CREATE INDEX idx_projects_department_status ON app_core.projects (department_id, status);
CREATE INDEX idx_assignments_employee ON app_core.project_assignments (employee_id);
CREATE INDEX idx_assignments_project ON app_core.project_assignments (project_id);
CREATE INDEX idx_audit_table_record ON app_core.audit_log (table_name, record_id);
CREATE INDEX idx_audit_changed_at ON app_core.audit_log (changed_at);
INSERT INTO app_core.departments (code, name, budget) VALUES
    ('ENG', 'Engineering', 1500000.00),
    ('FIN', 'Finance', 750000.00),
    ('OPS', 'Operations', 920000.50);
INSERT INTO app_core.employees (department_id, manager_id, email, first_name, last_name, job_title, salary, hired_on) VALUES
    ((SELECT id FROM app_core.departments WHERE code = 'ENG'), NULL, 'alice.morgan@example.com', 'Alice', 'Morgan', 'Head of Engineering', 145000.00, DATE '2019-03-01'),
    ((SELECT id FROM app_core.departments WHERE code = 'FIN'), NULL, 'brian.cole@example.com', 'Brian', 'Cole', 'Finance Lead', 128000.00, DATE '2020-07-15'),
    ((SELECT id FROM app_core.departments WHERE code = 'OPS'), NULL, 'carla.diaz@example.com', 'Carla', 'Diaz', 'Operations Manager', 117500.00, DATE '2021-01-10');
INSERT INTO app_core.employees (department_id, manager_id, email, first_name, last_name, job_title, salary, hired_on) VALUES
    ((SELECT id FROM app_core.departments WHERE code = 'ENG'), (SELECT id FROM app_core.employees WHERE email = 'alice.morgan@example.com'), 'dan.weber@example.com', 'Dan', 'Weber', 'Senior Developer', 112000.00, DATE '2022-05-02'),
    ((SELECT id FROM app_core.departments WHERE code = 'ENG'), (SELECT id FROM app_core.employees WHERE email = 'alice.morgan@example.com'), 'eva.novak@example.com', 'Eva', 'Novak', 'Data Engineer', 104000.00, DATE '2023-02-20'),
    ((SELECT id FROM app_core.departments WHERE code = 'FIN'), (SELECT id FROM app_core.employees WHERE email = 'brian.cole@example.com'), 'felix.roth@example.com', 'Felix', 'Roth', 'Financial Analyst', 84000.00, DATE '2023-09-11');
INSERT INTO app_core.projects (department_id, code, title, status, starts_on, ends_on, budget) VALUES
    ((SELECT id FROM app_core.departments WHERE code = 'ENG'), 'PRJ-ERP-01', 'ERP Modernization', 'active', DATE '2026-01-05', NULL, 420000.00),
    ((SELECT id FROM app_core.departments WHERE code = 'FIN'), 'PRJ-FIN-02', 'Quarterly Reporting Automation', 'planned', DATE '2026-12-01', DATE '2027-03-31', 95000.00),
    ((SELECT id FROM app_core.departments WHERE code = 'OPS'), 'PRJ-OPS-03', 'Warehouse Scheduling', 'on_hold', DATE '2026-04-15', NULL, 180000.00);
INSERT INTO app_core.project_assignments (project_id, employee_id, role_name, allocation_percent, assigned_on) VALUES
    ((SELECT id FROM app_core.projects WHERE code = 'PRJ-ERP-01'), (SELECT id FROM app_core.employees WHERE email = 'dan.weber@example.com'), 'Tech Lead', 80.00, DATE '2026-01-05'),
    ((SELECT id FROM app_core.projects WHERE code = 'PRJ-ERP-01'), (SELECT id FROM app_core.employees WHERE email = 'eva.novak@example.com'), 'Data Integration', 60.00, DATE '2026-01-05'),
    ((SELECT id FROM app_core.projects WHERE code = 'PRJ-FIN-02'), (SELECT id FROM app_core.employees WHERE email = 'felix.roth@example.com'), 'Analyst', 50.00, DATE '2026-12-01');
CREATE VIEW app_core.v_project_staffing AS
SELECT
    p.id AS project_id,
    p.code AS project_code,
    p.title AS project_title,
    p.status AS project_status,
    d.name AS department_name,
    p.budget AS project_budget,
    COUNT(pa.id) AS assigned_members,
    COALESCE(SUM(pa.allocation_percent), 0) AS total_allocation
FROM app_core.projects p
JOIN app_core.departments d ON d.id = p.department_id
LEFT JOIN app_core.project_assignments pa ON pa.project_id = p.id AND pa.released_on IS NULL
GROUP BY p.id, p.code, p.title, p.status, d.name, p.budget;
COMMENT ON TABLE app_core.departments IS 'Organizational departments and their annual budgets';
COMMENT ON TABLE app_core.employees IS 'Employee master data with reporting hierarchy';
COMMENT ON TABLE app_core.projects IS 'Projects owned by departments';
COMMENT ON TABLE app_core.project_assignments IS 'Allocation of employees to projects';
COMMENT ON TABLE app_core.audit_log IS 'Append-only change history for core tables';
REVOKE ALL ON app_core.departments, app_core.employees, app_core.projects, app_core.project_assignments, app_core.audit_log FROM PUBLIC;
GRANT USAGE ON SCHEMA app_core TO app_reader, app_writer, app_auditor;
GRANT SELECT ON app_core.departments, app_core.employees, app_core.projects, app_core.project_assignments, app_core.v_project_staffing TO app_reader;
GRANT SELECT, INSERT, UPDATE, DELETE ON app_core.departments, app_core.employees, app_core.projects, app_core.project_assignments TO app_writer;
GRANT SELECT, INSERT ON app_core.audit_log TO app_writer;
GRANT SELECT ON app_core.audit_log TO app_auditor;
GRANT USAGE, SELECT ON SEQUENCE app_core.departments_id_seq, app_core.employees_id_seq, app_core.projects_id_seq, app_core.project_assignments_id_seq, app_core.audit_log_id_seq TO app_writer;
GRANT app_reader TO app_writer;
GRANT app_reader TO app_service;
GRANT app_writer TO app_admin;
GRANT app_auditor TO app_admin;