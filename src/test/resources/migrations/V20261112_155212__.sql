CREATE SCHEMA IF NOT EXISTS app_core;
DROP VIEW IF EXISTS app_core.v_open_tasks;
DROP TABLE IF EXISTS app_core.task_comments;
DROP TABLE IF EXISTS app_core.tasks;
DROP TABLE IF EXISTS app_core.project_assignments;
DROP TABLE IF EXISTS app_core.projects;
DROP TABLE IF EXISTS app_core.employees;
DROP TABLE IF EXISTS app_core.departments;
DROP TABLE IF EXISTS app_core.audit_log;
DROP SCHEMA IF EXISTS app_core;
DROP ROLE IF EXISTS app_service_user;
DROP ROLE IF EXISTS app_readwrite;
DROP ROLE IF EXISTS app_readonly;
CREATE SCHEMA app_core;
CREATE ROLE app_readonly NOLOGIN;
CREATE ROLE app_readwrite NOLOGIN;
CREATE ROLE app_service_user LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
GRANT app_readwrite TO app_service_user;
CREATE TABLE IF NOT EXISTS app_core.departments (
    department_id BIGSERIAL PRIMARY KEY,
    department_code VARCHAR(16) NOT NULL UNIQUE,
    department_name VARCHAR(120) NOT NULL,
    budget_cents BIGINT NOT NULL DEFAULT 0 CHECK (budget_cents >= 0),
    created_at TIMESTAMPTZ NOT NULL DEFAULT now()
);
CREATE TABLE IF NOT EXISTS app_core.employees (
    employee_id BIGSERIAL PRIMARY KEY,
    department_id BIGINT NOT NULL REFERENCES app_core.departments (department_id) ON DELETE CASCADE,
    manager_id BIGINT REFERENCES app_core.employees (employee_id) ON DELETE CASCADE,
    work_email VARCHAR(255) NOT NULL UNIQUE,
    first_name VARCHAR(80) NOT NULL,
    last_name VARCHAR(80) NOT NULL,
    hired_on DATE NOT NULL,
    salary_cents BIGINT CHECK (salary_cents IS NULL OR salary_cents > 0),
    is_active BOOLEAN NOT NULL DEFAULT TRUE,
    profile JSONB NOT NULL DEFAULT '{}'::jsonb,
    created_at TIMESTAMPTZ NOT NULL DEFAULT now()
);
CREATE TABLE IF NOT EXISTS app_core.projects (
    project_id BIGSERIAL PRIMARY KEY,
    owner_id BIGINT NOT NULL REFERENCES app_core.employees (employee_id) ON DELETE CASCADE,
    project_code VARCHAR(32) NOT NULL UNIQUE,
    title VARCHAR(200) NOT NULL,
    starts_on DATE NOT NULL,
    ends_on DATE,
    status VARCHAR(20) NOT NULL DEFAULT 'planned' CHECK (status IN ('planned', 'active', 'on_hold', 'closed')),
    created_at TIMESTAMPTZ NOT NULL DEFAULT now(),
    CHECK (ends_on IS NULL OR ends_on >= starts_on)
);
CREATE TABLE IF NOT EXISTS app_core.project_assignments (
    project_id BIGINT NOT NULL REFERENCES app_core.projects (project_id) ON DELETE CASCADE,
    employee_id BIGINT NOT NULL REFERENCES app_core.employees (employee_id) ON DELETE CASCADE,
    role_name VARCHAR(60) NOT NULL,
    allocation_pct NUMERIC(5, 2) NOT NULL CHECK (allocation_pct > 0 AND allocation_pct <= 100),
    assigned_at TIMESTAMPTZ NOT NULL DEFAULT now(),
    PRIMARY KEY (project_id, employee_id)
);
CREATE TABLE IF NOT EXISTS app_core.tasks (
    task_id BIGSERIAL PRIMARY KEY,
    project_id BIGINT NOT NULL REFERENCES app_core.projects (project_id) ON DELETE CASCADE,
    assignee_id BIGINT NOT NULL REFERENCES app_core.employees (employee_id) ON DELETE CASCADE,
    title VARCHAR(200) NOT NULL,
    description TEXT,
    priority SMALLINT NOT NULL DEFAULT 3 CHECK (priority BETWEEN 1 AND 5),
    state VARCHAR(20) NOT NULL DEFAULT 'open' CHECK (state IN ('open', 'in_progress', 'blocked', 'done')),
    estimate_hours NUMERIC(6, 2) CHECK (estimate_hours IS NULL OR estimate_hours >= 0),
    due_at TIMESTAMPTZ,
    created_at TIMESTAMPTZ NOT NULL DEFAULT now(),
    updated_at TIMESTAMPTZ NOT NULL DEFAULT now()
);
CREATE TABLE IF NOT EXISTS app_core.task_comments (
    comment_id BIGSERIAL PRIMARY KEY,
    task_id BIGINT NOT NULL REFERENCES app_core.tasks (task_id) ON DELETE CASCADE,
    author_id BIGINT NOT NULL REFERENCES app_core.employees (employee_id) ON DELETE CASCADE,
    body TEXT NOT NULL CHECK (length(body) > 0),
    posted_at TIMESTAMPTZ NOT NULL DEFAULT now()
);
CREATE TABLE IF NOT EXISTS app_core.audit_log (
    audit_id BIGSERIAL PRIMARY KEY,
    table_name VARCHAR(63) NOT NULL,
    row_key TEXT NOT NULL,
    action VARCHAR(10) NOT NULL CHECK (action IN ('INSERT', 'UPDATE', 'DELETE')),
    changed_by VARCHAR(63) NOT NULL DEFAULT current_user,
    payload JSONB NOT NULL DEFAULT '{}'::jsonb,
    changed_at TIMESTAMPTZ NOT NULL DEFAULT clock_timestamp()
);
CREATE INDEX IF NOT EXISTS idx_employees_department ON app_core.employees (department_id);
CREATE INDEX IF NOT EXISTS idx_employees_manager ON app_core.employees (manager_id);
CREATE INDEX IF NOT EXISTS idx_employees_profile_gin ON app_core.employees USING GIN (profile);
CREATE INDEX IF NOT EXISTS idx_projects_owner ON app_core.projects (owner_id);
CREATE INDEX IF NOT EXISTS idx_assignments_employee ON app_core.project_assignments (employee_id);
CREATE INDEX IF NOT EXISTS idx_tasks_project_state ON app_core.tasks (project_id, state);
CREATE INDEX IF NOT EXISTS idx_tasks_assignee ON app_core.tasks (assignee_id);
CREATE INDEX IF NOT EXISTS idx_tasks_due_open ON app_core.tasks (due_at) WHERE state <> 'done';
CREATE INDEX IF NOT EXISTS idx_comments_task ON app_core.task_comments (task_id);
CREATE INDEX IF NOT EXISTS idx_comments_author ON app_core.task_comments (author_id);
CREATE INDEX IF NOT EXISTS idx_audit_table_changed ON app_core.audit_log (table_name, changed_at DESC);
CREATE OR REPLACE VIEW app_core.v_open_tasks AS
SELECT
    t.task_id,
    p.project_code,
    t.title,
    t.state,
    t.priority,
    e.last_name AS assignee_last_name,
    t.due_at
FROM app_core.tasks AS t
JOIN app_core.projects AS p ON p.project_id = t.project_id
JOIN app_core.employees AS e ON e.employee_id = t.assignee_id
WHERE t.state <> 'done';
INSERT INTO app_core.departments (department_code, department_name, budget_cents) VALUES
    ('ENG', 'Engineering', 150000000),
    ('OPS', 'Operations', 80000000),
    ('HR', 'Human Resources', 30000000);
INSERT INTO app_core.employees (department_id, manager_id, work_email, first_name, last_name, hired_on, salary_cents, profile) VALUES
    (1, NULL, 'lead.engineer@example.com', 'Ada', 'Lovelace', DATE '2020-01-15', 1500000, '{"level": "principal", "skills": ["sql", "python"]}'::jsonb),
    (1, 1, 'dev.one@example.com', 'Alan', 'Turing', DATE '2021-03-01', 1100000, '{"level": "senior", "skills": ["go", "sql"]}'::jsonb),
    (2, NULL, 'ops.lead@example.com', 'Grace', 'Hopper', DATE '2019-07-22', 1300000, '{"level": "lead", "skills": ["linux", "bash"]}'::jsonb),
    (3, NULL, 'hr.manager@example.com', 'Margaret', 'Hamilton', DATE '2018-11-05', 950000, '{"level": "manager", "skills": ["recruiting"]}'::jsonb);
INSERT INTO app_core.projects (owner_id, project_code, title, starts_on, ends_on, status) VALUES
    (1, 'PRJ-001', 'Data Platform Migration', DATE '2026-01-01', NULL, 'active'),
    (3, 'PRJ-002', 'Datacenter Upgrade', DATE '2026-03-01', DATE '2026-12-31', 'planned');
INSERT INTO app_core.project_assignments (project_id, employee_id, role_name, allocation_pct) VALUES
    (1, 1, 'Tech Lead', 50.00),
    (1, 2, 'Developer', 100.00),
    (2, 3, 'Project Manager', 40.00);
INSERT INTO app_core.tasks (project_id, assignee_id, title, description, priority, state, estimate_hours, due_at) VALUES
    (1, 2, 'Design schema', 'Define core tables and constraints', 1, 'in_progress', 16.00, TIMESTAMPTZ '2026-12-01 17:00:00+00'),
    (1, 1, 'Review permissions model', 'Validate role hierarchy', 2, 'open', 4.50, TIMESTAMPTZ '2026-11-30 12:00:00+00'),
    (2, 3, 'Schedule maintenance window', NULL, 3, 'blocked', 8.00, NULL);
INSERT INTO app_core.task_comments (task_id, author_id, body) VALUES
    (1, 1, 'Please add an index on the assignee column.'),
    (2, 2, 'Role hierarchy looks correct.');
GRANT USAGE ON SCHEMA app_core TO app_readonly, app_readwrite;
GRANT SELECT ON ALL TABLES IN SCHEMA app_core TO app_readonly;
GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA app_core TO app_readwrite;
REVOKE UPDATE, DELETE ON app_core.audit_log FROM app_readwrite;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA app_core TO app_readwrite;
REVOKE ALL ON SCHEMA public FROM PUBLIC;
REVOKE CREATE ON SCHEMA public FROM PUBLIC