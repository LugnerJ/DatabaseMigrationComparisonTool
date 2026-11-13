DROP VIEW IF EXISTS v_project_staffing;
DROP VIEW IF EXISTS v_employee_directory;
DROP TABLE IF EXISTS audit_log;
DROP TABLE IF EXISTS employee_projects;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS app_writer;
DROP ROLE IF EXISTS app_reader;
CREATE ROLE app_reader LOGIN PASSWORD 'iAmAHighlySecure!Password!1' NOSUPERUSER NOCREATEDB NOCREATEROLE NOINHERIT;
CREATE ROLE app_writer LOGIN PASSWORD 'iAmAHighlySecure!Password!1' NOSUPERUSER NOCREATEDB NOCREATEROLE NOINHERIT;
CREATE TABLE departments (
    department_id BIGSERIAL PRIMARY KEY,
    code VARCHAR(16) NOT NULL UNIQUE,
    name VARCHAR(120) NOT NULL,
    location VARCHAR(120),
    budget NUMERIC(14,2) NOT NULL DEFAULT 0 CHECK (budget >= 0),
    created_at TIMESTAMPTZ NOT NULL DEFAULT now()
);
CREATE TABLE employees (
    employee_id BIGSERIAL PRIMARY KEY,
    department_id BIGINT NOT NULL REFERENCES departments (department_id) ON DELETE CASCADE,
    manager_id BIGINT,
    email VARCHAR(255) NOT NULL UNIQUE,
    first_name VARCHAR(80) NOT NULL,
    last_name VARCHAR(80) NOT NULL,
    job_title VARCHAR(120) NOT NULL,
    salary NUMERIC(12,2) NOT NULL CHECK (salary >= 0),
    hired_on DATE NOT NULL DEFAULT CURRENT_DATE,
    is_active BOOLEAN NOT NULL DEFAULT TRUE,
    created_at TIMESTAMPTZ NOT NULL DEFAULT now(),
    updated_at TIMESTAMPTZ NOT NULL DEFAULT now(),
    CONSTRAINT chk_employees_no_self_manager CHECK (manager_id IS NULL OR manager_id <> employee_id)
);
ALTER TABLE employees ADD CONSTRAINT fk_employees_manager FOREIGN KEY (manager_id) REFERENCES employees (employee_id);
ALTER TABLE employees ADD COLUMN IF NOT EXISTS phone VARCHAR(32);
CREATE TABLE projects (
    project_id BIGSERIAL PRIMARY KEY,
    department_id BIGINT NOT NULL REFERENCES departments (department_id) ON DELETE CASCADE,
    project_code VARCHAR(32) NOT NULL UNIQUE,
    title VARCHAR(200) NOT NULL,
    status VARCHAR(16) NOT NULL DEFAULT 'planned' CHECK (status IN ('planned', 'active', 'on_hold', 'completed', 'archived')),
    budget NUMERIC(14,2) NOT NULL DEFAULT 0 CHECK (budget >= 0),
    start_date DATE NOT NULL,
    end_date DATE,
    created_at TIMESTAMPTZ NOT NULL DEFAULT now(),
    CONSTRAINT chk_projects_dates CHECK (end_date IS NULL OR end_date >= start_date)
);
ALTER TABLE projects ADD COLUMN IF NOT EXISTS priority SMALLINT NOT NULL DEFAULT 3;
CREATE TABLE employee_projects (
    employee_id BIGINT NOT NULL REFERENCES employees (employee_id) ON DELETE CASCADE,
    project_id BIGINT NOT NULL REFERENCES projects (project_id) ON DELETE CASCADE,
    assignment_role VARCHAR(60) NOT NULL DEFAULT 'contributor',
    allocation_percent SMALLINT NOT NULL CHECK (allocation_percent BETWEEN 1 AND 100),
    assigned_on DATE NOT NULL DEFAULT CURRENT_DATE,
    PRIMARY KEY (employee_id, project_id)
);
CREATE TABLE audit_log (
    audit_id BIGSERIAL PRIMARY KEY,
    table_name VARCHAR(64) NOT NULL,
    record_key VARCHAR(128) NOT NULL,
    action VARCHAR(16) NOT NULL CHECK (action IN ('INSERT', 'CHANGE', 'DELETE')),
    changed_by VARCHAR(100) NOT NULL DEFAULT current_user,
    changed_at TIMESTAMPTZ NOT NULL DEFAULT now(),
    payload TEXT
);
CREATE INDEX idx_employees_department ON employees (department_id);
CREATE INDEX idx_employees_manager ON employees (manager_id);
CREATE INDEX idx_employees_name ON employees (last_name, first_name);
CREATE INDEX idx_projects_department_status ON projects (department_id, status);
CREATE INDEX idx_employee_projects_project ON employee_projects (project_id);
CREATE INDEX idx_audit_log_table_time ON audit_log (table_name, changed_at DESC);
INSERT INTO departments (code, name, location, budget) VALUES
    ('ENG', 'Engineering', 'Berlin', 2500000.00),
    ('OPS', 'Operations', 'Hamburg', 900000.00),
    ('HR', 'Human Resources', 'Munich', 350000.00);
INSERT INTO employees (department_id, manager_id, email, first_name, last_name, job_title, salary, phone) VALUES
    (1, NULL, 'anna.schmidt@example.com', 'Anna', 'Schmidt', 'Head of Engineering', 145000.00, '+49 30 1000001');
INSERT INTO employees (department_id, manager_id, email, first_name, last_name, job_title, salary, phone) VALUES
    (1, 1, 'lukas.meyer@example.com', 'Lukas', 'Meyer', 'Senior Backend Engineer', 98000.00, '+49 30 1000002'),
    (1, 1, 'mia.becker@example.com', 'Mia', 'Becker', 'Frontend Engineer', 86000.00, '+49 30 1000003'),
    (2, NULL, 'paul.wagner@example.com', 'Paul', 'Wagner', 'Operations Lead', 105000.00, '+49 40 2000001'),
    (3, NULL, 'sara.hoffmann@example.com', 'Sara', 'Hoffmann', 'HR Manager', 92000.00, '+49 89 3000001');
INSERT INTO projects (department_id, project_code, title, status, budget, start_date, end_date, priority) VALUES
    (1, 'ENG-2026-001', 'Platform Migration', 'active', 480000.00, DATE '2026-01-15', NULL, 1),
    (1, 'ENG-2026-002', 'Customer Portal Redesign', 'planned', 225000.00, DATE '2026-03-01', DATE '2026-12-31', 2),
    (2, 'OPS-2026-001', 'Warehouse Automation', 'on_hold', 310000.00, DATE '2025-11-01', NULL, 2);
INSERT INTO employee_projects (employee_id, project_id, assignment_role, allocation_percent, assigned_on) VALUES
    (2, 1, 'technical lead', 80, DATE '2026-01-15'),
    (3, 1, 'frontend developer', 60, DATE '2026-01-20'),
    (3, 2, 'frontend developer', 40, DATE '2026-03-01'),
    (4, 3, 'project owner', 50, DATE '2025-11-01');
CREATE VIEW v_employee_directory AS
    SELECT e.employee_id,
           e.first_name || ' ' || e.last_name AS full_name,
           e.email,
           e.job_title,
           d.name AS department_name,
           m.first_name || ' ' || m.last_name AS manager_name
    FROM employees e
    JOIN departments d ON d.department_id = e.department_id
    LEFT JOIN employees m ON m.employee_id = e.manager_id
    WHERE e.is_active;
CREATE VIEW v_project_staffing AS
    SELECT p.project_id,
           p.project_code,
           p.title,
           p.status,
           COUNT(ep.employee_id) AS staff_count,
           COALESCE(SUM(ep.allocation_percent), 0) AS total_allocation
    FROM projects p
    LEFT JOIN employee_projects ep ON ep.project_id = p.project_id
    GROUP BY p.project_id, p.project_code, p.title, p.status;
REVOKE ALL ON departments, employees, projects, employee_projects, audit_log FROM PUBLIC;
REVOKE ALL ON v_employee_directory, v_project_staffing FROM PUBLIC;
GRANT USAGE ON SCHEMA public TO app_reader, app_writer;
GRANT SELECT ON departments, employees, projects, employee_projects, audit_log TO app_reader;
GRANT SELECT ON v_employee_directory, v_project_staffing TO app_reader;
GRANT SELECT, INSERT, UPDATE, DELETE ON departments, employees, projects, employee_projects TO app_writer;
GRANT SELECT, INSERT ON audit_log TO app_writer;
GRANT SELECT ON v_employee_directory, v_project_staffing TO app_writer;
GRANT USAGE, SELECT ON SEQUENCE departments_department_id_seq, employees_employee_id_seq, projects_project_id_seq, audit_log_audit_id_seq TO app_writer;