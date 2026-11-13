DROP TABLE IF EXISTS audit_log;
DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS report_reader;
DROP ROLE IF EXISTS app_writer;
DROP ROLE IF EXISTS app_readwrite;
DROP ROLE IF EXISTS app_readonly;
CREATE ROLE app_readonly NOLOGIN;
CREATE ROLE app_readwrite NOLOGIN;
CREATE ROLE report_reader LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE app_writer LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
GRANT app_readonly TO app_readwrite;
GRANT app_readonly TO report_reader;
GRANT app_readwrite TO app_writer;
CREATE TABLE departments (
    id bigserial PRIMARY KEY,
    code varchar(16) NOT NULL UNIQUE,
    name varchar(120) NOT NULL,
    budget numeric(14,2) NOT NULL DEFAULT 0,
    created_at timestamptz NOT NULL DEFAULT now(),
    updated_at timestamptz NOT NULL DEFAULT now(),
    CONSTRAINT departments_budget_non_negative CHECK (budget >= 0),
    CONSTRAINT departments_code_format CHECK (code ~ '^[A-Z0-9_-]{2,16}$')
);
CREATE TABLE employees (
    id bigserial PRIMARY KEY,
    department_id bigint NOT NULL REFERENCES departments(id) ON DELETE RESTRICT ON UPDATE CASCADE,
    manager_id bigint REFERENCES employees(id) ON DELETE RESTRICT ON UPDATE CASCADE,
    email varchar(254) NOT NULL UNIQUE,
    first_name varchar(80) NOT NULL,
    last_name varchar(80) NOT NULL,
    hired_on date NOT NULL DEFAULT CURRENT_DATE,
    salary numeric(12,2) NOT NULL,
    is_active boolean NOT NULL DEFAULT true,
    created_at timestamptz NOT NULL DEFAULT now(),
    updated_at timestamptz NOT NULL DEFAULT now(),
    CONSTRAINT employees_salary_positive CHECK (salary > 0),
    CONSTRAINT employees_not_own_manager CHECK (manager_id IS NULL OR manager_id <> id),
    CONSTRAINT employees_email_format CHECK (email LIKE '%@%')
);
CREATE TABLE projects (
    id bigserial PRIMARY KEY,
    department_id bigint NOT NULL REFERENCES departments(id) ON DELETE RESTRICT ON UPDATE CASCADE,
    code varchar(20) NOT NULL UNIQUE,
    title varchar(200) NOT NULL,
    status varchar(20) NOT NULL DEFAULT 'planned',
    starts_on date NOT NULL,
    ends_on date,
    budget numeric(14,2) NOT NULL DEFAULT 0,
    created_at timestamptz NOT NULL DEFAULT now(),
    updated_at timestamptz NOT NULL DEFAULT now(),
    CONSTRAINT projects_status_valid CHECK (status IN ('planned', 'active', 'on_hold', 'completed', 'cancelled')),
    CONSTRAINT projects_dates_valid CHECK (ends_on IS NULL OR ends_on >= starts_on),
    CONSTRAINT projects_budget_non_negative CHECK (budget >= 0)
);
CREATE TABLE project_assignments (
    id bigserial PRIMARY KEY,
    project_id bigint NOT NULL REFERENCES projects(id) ON DELETE CASCADE ON UPDATE CASCADE,
    employee_id bigint NOT NULL REFERENCES employees(id) ON DELETE CASCADE ON UPDATE CASCADE,
    role_name varchar(60) NOT NULL DEFAULT 'contributor',
    allocation_pct numeric(5,2) NOT NULL,
    assigned_at timestamptz NOT NULL DEFAULT now(),
    CONSTRAINT project_assignments_unique UNIQUE (project_id, employee_id),
    CONSTRAINT project_assignments_alloc CHECK (allocation_pct > 0 AND allocation_pct <= 100)
);
CREATE TABLE audit_log (
    id bigserial PRIMARY KEY,
    table_name varchar(63) NOT NULL,
    record_id bigint NOT NULL,
    action varchar(10) NOT NULL,
    changed_by varchar(63) NOT NULL DEFAULT current_user,
    changed_at timestamptz NOT NULL DEFAULT clock_timestamp(),
    payload text,
    CONSTRAINT audit_log_action_valid CHECK (action IN ('INSERT', 'UPDATE', 'DELETE'))
);
CREATE INDEX idx_employees_department ON employees (department_id);
CREATE INDEX idx_employees_manager ON employees (manager_id);
CREATE INDEX idx_employees_active_lastname ON employees (is_active, last_name);
CREATE INDEX idx_projects_department ON projects (department_id);
CREATE INDEX idx_projects_status_dates ON projects (status, starts_on, ends_on);
CREATE INDEX idx_assignments_employee ON project_assignments (employee_id);
CREATE INDEX idx_audit_table_record ON audit_log (table_name, record_id);
CREATE INDEX idx_audit_changed_at ON audit_log (changed_at);
ALTER TABLE employees ADD COLUMN IF NOT EXISTS phone varchar(32);
ALTER TABLE projects ADD COLUMN IF NOT EXISTS priority smallint NOT NULL DEFAULT 3;
ALTER TABLE projects ADD COLUMN IF NOT EXISTS description text;
COMMENT ON TABLE departments IS 'Organizational departments with budget tracking';
COMMENT ON TABLE employees IS 'Employee master data with reporting hierarchy';
COMMENT ON TABLE projects IS 'Projects owned by departments';
COMMENT ON TABLE project_assignments IS 'Allocation of employees to projects';
COMMENT ON TABLE audit_log IS 'Generic audit trail for data changes';
INSERT INTO departments (code, name, budget) VALUES
    ('ENG', 'Engineering', 1500000.00),
    ('OPS', 'Operations', 750000.00),
    ('FIN', 'Finance', 420000.50),
    ('HR', 'Human Resources', 310000.00);
INSERT INTO employees (department_id, manager_id, email, first_name, last_name, hired_on, salary) VALUES
    ((SELECT id FROM departments WHERE code = 'ENG'), NULL, 'alice.morgan@example.com', 'Alice', 'Morgan', '2019-03-01', 152000.00),
    ((SELECT id FROM departments WHERE code = 'ENG'), 1, 'bruno.silva@example.com', 'Bruno', 'Silva', '2021-07-15', 118500.00),
    ((SELECT id FROM departments WHERE code = 'OPS'), NULL, 'chen.wei@example.com', 'Chen', 'Wei', '2018-11-20', 134000.00),
    ((SELECT id FROM departments WHERE code = 'FIN'), NULL, 'dana.kowalski@example.com', 'Dana', 'Kowalski', '2020-05-04', 126000.00),
    ((SELECT id FROM departments WHERE code = 'HR'), 4, 'eli.haddad@example.com', 'Eli', 'Haddad', '2022-09-12', 87000.00);
INSERT INTO projects (department_id, code, title, status, starts_on, ends_on, budget, priority) VALUES
    ((SELECT id FROM departments WHERE code = 'ENG'), 'PRJ-ENG-001', 'Platform Modernization', 'active', '2026-01-10', '2027-06-30', 480000.00, 1),
    ((SELECT id FROM departments WHERE code = 'OPS'), 'PRJ-OPS-002', 'Warehouse Automation', 'planned', '2026-09-01', NULL, 210000.00, 2),
    ((SELECT id FROM departments WHERE code = 'FIN'), 'PRJ-FIN-003', 'Year-End Reporting Revamp', 'on_hold', '2026-04-15', '2026-12-31', 75000.00, 3);
INSERT INTO project_assignments (project_id, employee_id, role_name, allocation_pct) VALUES
    (1, 1, 'lead', 50.00),
    (1, 2, 'contributor', 80.00),
    (2, 3, 'lead', 60.00),
    (3, 4, 'lead', 40.00),
    (3, 5, 'analyst', 25.50);
REVOKE ALL ON departments, employees, projects, project_assignments, audit_log FROM PUBLIC;
GRANT SELECT ON departments, employees, projects, project_assignments, audit_log TO app_readonly;
GRANT SELECT, INSERT, UPDATE, DELETE ON departments, projects, project_assignments TO app_readwrite;
GRANT SELECT, INSERT, DELETE ON employees TO app_readwrite;
GRANT UPDATE (first_name, last_name, manager_id, is_active, phone, updated_at) ON employees TO app_readwrite;
GRANT INSERT ON audit_log TO app_readwrite;
GRANT USAGE, SELECT ON SEQUENCE departments_id_seq, employees_id_seq, projects_id_seq, project_assignments_id_seq, audit_log_id_seq TO app_readwrite;