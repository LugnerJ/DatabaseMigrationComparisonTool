BEGIN;
DROP VIEW IF EXISTS hr.v_employee_workload;
DROP VIEW IF EXISTS hr.v_project_summary;
DROP TABLE IF EXISTS hr.time_entries;
DROP TABLE IF EXISTS hr.task_assignments;
DROP TABLE IF EXISTS hr.tasks;
DROP TABLE IF EXISTS hr.project_assignments;
DROP TABLE IF EXISTS hr.projects;
DROP TABLE IF EXISTS hr.employees;
DROP TABLE IF EXISTS hr.departments;
DROP TABLE IF EXISTS hr.audit_log;
DROP SCHEMA IF EXISTS hr;
DROP ROLE IF EXISTS hr_reader;
DROP ROLE IF EXISTS hr_writer;
CREATE ROLE hr_writer LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE hr_reader LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE SCHEMA hr;
REVOKE ALL ON SCHEMA hr FROM PUBLIC;
GRANT USAGE ON SCHEMA hr TO hr_writer, hr_reader;
CREATE TABLE hr.departments (
    department_id BIGSERIAL PRIMARY KEY,
    department_code VARCHAR(16) NOT NULL UNIQUE,
    department_name VARCHAR(120) NOT NULL,
    cost_center VARCHAR(32),
    created_at TIMESTAMPTZ NOT NULL DEFAULT now(),
    updated_at TIMESTAMPTZ NOT NULL DEFAULT now()
);
CREATE TABLE hr.employees (
    employee_id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    department_id BIGINT NOT NULL REFERENCES hr.departments (department_id) ON DELETE RESTRICT,
    manager_id UUID REFERENCES hr.employees (employee_id) ON DELETE RESTRICT,
    first_name VARCHAR(80) NOT NULL,
    last_name VARCHAR(80) NOT NULL,
    email VARCHAR(255) NOT NULL UNIQUE,
    job_title VARCHAR(120) NOT NULL,
    hired_on DATE NOT NULL,
    hourly_rate NUMERIC(10,2) NOT NULL DEFAULT 0 CHECK (hourly_rate >= 0),
    is_active BOOLEAN NOT NULL DEFAULT TRUE,
    profile JSONB NOT NULL DEFAULT '{}'::jsonb,
    created_at TIMESTAMPTZ NOT NULL DEFAULT now(),
    updated_at TIMESTAMPTZ NOT NULL DEFAULT now()
);
CREATE TABLE hr.projects (
    project_id BIGSERIAL PRIMARY KEY,
    project_code VARCHAR(32) NOT NULL UNIQUE,
    title VARCHAR(200) NOT NULL,
    owner_id UUID REFERENCES hr.employees (employee_id) ON DELETE RESTRICT,
    budget NUMERIC(14,2) NOT NULL DEFAULT 0 CHECK (budget >= 0),
    status VARCHAR(20) NOT NULL DEFAULT 'planned' CHECK (status IN ('planned', 'active', 'on_hold', 'completed', 'cancelled')),
    starts_on DATE,
    ends_on DATE,
    created_at TIMESTAMPTZ NOT NULL DEFAULT now(),
    CHECK (ends_on IS NULL OR starts_on IS NULL OR ends_on >= starts_on)
);
CREATE TABLE hr.project_assignments (
    assignment_id BIGSERIAL PRIMARY KEY,
    project_id BIGINT NOT NULL REFERENCES hr.projects (project_id) ON DELETE CASCADE,
    employee_id UUID NOT NULL REFERENCES hr.employees (employee_id) ON DELETE CASCADE,
    role_name VARCHAR(60) NOT NULL,
    allocation_pct NUMERIC(5,2) NOT NULL CHECK (allocation_pct BETWEEN 0 AND 100),
    assigned_on DATE NOT NULL DEFAULT CURRENT_DATE,
    UNIQUE (project_id, employee_id)
);
CREATE TABLE hr.tasks (
    task_id BIGSERIAL PRIMARY KEY,
    project_id BIGINT NOT NULL REFERENCES hr.projects (project_id) ON DELETE CASCADE,
    parent_task_id BIGINT REFERENCES hr.tasks (task_id) ON DELETE CASCADE,
    title VARCHAR(200) NOT NULL,
    priority SMALLINT NOT NULL DEFAULT 3 CHECK (priority BETWEEN 1 AND 5),
    estimate_hours NUMERIC(6,2) CHECK (estimate_hours IS NULL OR estimate_hours >= 0),
    state VARCHAR(20) NOT NULL DEFAULT 'open' CHECK (state IN ('open', 'in_progress', 'blocked', 'done')),
    due_on DATE,
    created_at TIMESTAMPTZ NOT NULL DEFAULT now()
);
CREATE TABLE hr.task_assignments (
    task_id BIGINT NOT NULL REFERENCES hr.tasks (task_id) ON DELETE CASCADE,
    employee_id UUID NOT NULL REFERENCES hr.employees (employee_id) ON DELETE CASCADE,
    assigned_at TIMESTAMPTZ NOT NULL DEFAULT now(),
    PRIMARY KEY (task_id, employee_id)
);
CREATE TABLE hr.time_entries (
    entry_id BIGSERIAL PRIMARY KEY,
    employee_id UUID NOT NULL REFERENCES hr.employees (employee_id) ON DELETE CASCADE,
    task_id BIGINT NOT NULL REFERENCES hr.tasks (task_id) ON DELETE CASCADE,
    work_date DATE NOT NULL,
    minutes INTEGER NOT NULL CHECK (minutes > 0 AND minutes <= 1440),
    note TEXT,
    billable BOOLEAN NOT NULL DEFAULT TRUE,
    recorded_at TIMESTAMPTZ NOT NULL DEFAULT now()
);
CREATE TABLE hr.audit_log (
    audit_id BIGSERIAL PRIMARY KEY,
    entity_name VARCHAR(64) NOT NULL,
    entity_key TEXT NOT NULL,
    action VARCHAR(16) NOT NULL,
    payload JSONB NOT NULL DEFAULT '{}'::jsonb,
    actor VARCHAR(128) NOT NULL DEFAULT current_user,
    occurred_at TIMESTAMPTZ NOT NULL DEFAULT now()
);
CREATE INDEX idx_employees_department ON hr.employees (department_id);
CREATE INDEX idx_employees_manager ON hr.employees (manager_id);
CREATE INDEX idx_projects_status ON hr.projects (status);
CREATE INDEX idx_project_assignments_employee ON hr.project_assignments (employee_id);
CREATE INDEX idx_tasks_project ON hr.tasks (project_id);
CREATE INDEX idx_tasks_parent ON hr.tasks (parent_task_id);
CREATE INDEX idx_time_entries_employee_date ON hr.time_entries (employee_id, work_date DESC);
CREATE INDEX idx_time_entries_task ON hr.time_entries (task_id);
CREATE INDEX idx_audit_entity ON hr.audit_log (entity_name, entity_key);
INSERT INTO hr.departments (department_code, department_name, cost_center) VALUES
    ('ENG', 'Engineering', 'CC-1000'),
    ('OPS', 'Operations', 'CC-2000'),
    ('FIN', 'Finance', 'CC-3000');
INSERT INTO hr.employees (employee_id, department_id, manager_id, first_name, last_name, email, job_title, hired_on, hourly_rate, profile) VALUES
    ('11111111-1111-1111-1111-111111111111', 1, NULL, 'Alice', 'Morgan', 'alice.morgan@example.com', 'Head of Engineering', '2019-03-01', 95.00, '{"level": "principal", "remote": true}'::jsonb),
    ('22222222-2222-2222-2222-222222222222', 1, '11111111-1111-1111-1111-111111111111', 'Bruno', 'Keller', 'bruno.keller@example.com', 'Senior Developer', '2020-07-15', 70.00, '{"level": "senior", "remote": false}'::jsonb),
    ('33333333-3333-3333-3333-333333333333', 2, NULL, 'Chen', 'Wei', 'chen.wei@example.com', 'Operations Lead', '2021-01-10', 60.00, '{"level": "lead", "remote": false}'::jsonb),
    ('44444444-4444-4444-4444-444444444444', 3, NULL, 'Dana', 'Silva', 'dana.silva@example.com', 'Financial Analyst', '2022-05-20', 55.00, '{"level": "mid", "remote": true}'::jsonb);
INSERT INTO hr.projects (project_code, title, owner_id, budget, status, starts_on, ends_on) VALUES
    ('PRJ-001', 'Platform Modernization', '11111111-1111-1111-1111-111111111111', 250000.00, 'active', '2026-01-05', '2026-12-31'),
    ('PRJ-002', 'Warehouse Automation', '33333333-3333-3333-3333-333333333333', 480000.00, 'planned', '2027-02-01', NULL);
INSERT INTO hr.project_assignments (project_id, employee_id, role_name, allocation_pct) VALUES
    (1, '11111111-1111-1111-1111-111111111111', 'Technical Lead', 40.00),
    (1, '22222222-2222-2222-2222-222222222222', 'Developer', 80.00),
    (2, '33333333-3333-3333-3333-333333333333', 'Program Manager', 50.00);
INSERT INTO hr.tasks (project_id, parent_task_id, title, priority, estimate_hours, state, due_on) VALUES
    (1, NULL, 'Design new API gateway', 1, 40.00, 'in_progress', '2026-06-30'),
    (1, 1, 'Implement authentication layer', 2, 24.00, 'open', '2026-08-31'),
    (2, NULL, 'Requirements workshop', 3, 16.00, 'open', '2027-03-15');
INSERT INTO hr.task_assignments (task_id, employee_id) VALUES
    (1, '11111111-1111-1111-1111-111111111111'),
    (2, '22222222-2222-2222-2222-222222222222'),
    (3, '33333333-3333-3333-3333-333333333333');
INSERT INTO hr.time_entries (employee_id, task_id, work_date, minutes, note, billable) VALUES
    ('11111111-1111-1111-1111-111111111111', 1, '2026-11-02', 240, 'Gateway architecture review', TRUE),
    ('22222222-2222-2222-2222-222222222222', 2, '2026-11-03', 480, 'Token validation prototype', TRUE),
    ('33333333-3333-3333-3333-333333333333', 3, '2026-11-04', 120, 'Stakeholder interviews', FALSE);
INSERT INTO hr.audit_log (entity_name, entity_key, action, payload) VALUES
    ('projects', 'PRJ-001', 'INSERT', '{"status": "active"}'::jsonb),
    ('projects', 'PRJ-002', 'INSERT', '{"status": "planned"}'::jsonb),
    ('employees', 'alice.morgan@example.com', 'INSERT', '{"department": "ENG"}'::jsonb);
CREATE VIEW hr.v_project_summary AS
SELECT
    p.project_id,
    p.project_code,
    p.title,
    p.status,
    p.budget,
    (SELECT COUNT(*) FROM hr.project_assignments pa WHERE pa.project_id = p.project_id) AS staff_count,
    (SELECT COALESCE(SUM(te.minutes), 0) / 60.0
       FROM hr.tasks t
       JOIN hr.time_entries te ON te.task_id = t.task_id
      WHERE t.project_id = p.project_id) AS logged_hours
FROM hr.projects p;
CREATE VIEW hr.v_employee_workload AS
SELECT
    e.employee_id,
    e.email,
    COALESCE(SUM(pa.allocation_pct), 0) AS total_allocation_pct,
    COUNT(pa.project_id) AS project_count
FROM hr.employees e
LEFT JOIN hr.project_assignments pa ON pa.employee_id = e.employee_id
GROUP BY e.employee_id, e.email;
REVOKE ALL ON ALL TABLES IN SCHEMA hr FROM PUBLIC;
GRANT SELECT ON ALL TABLES IN SCHEMA hr TO hr_reader;
GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA hr TO hr_writer;
REVOKE UPDATE, DELETE ON hr.audit_log FROM hr_writer;
GRANT USAGE, SELECT, UPDATE ON ALL SEQUENCES IN SCHEMA hr TO hr_writer;
COMMIT;