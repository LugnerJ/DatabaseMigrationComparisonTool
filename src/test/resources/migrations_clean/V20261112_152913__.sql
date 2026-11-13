DROP VIEW IF EXISTS v_employee_project_summary;
DROP TABLE IF EXISTS audit_log;
DROP TABLE IF EXISTS employee_projects;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS app_service_user;
DROP ROLE IF EXISTS app_readwrite;
DROP ROLE IF EXISTS app_readonly;
CREATE ROLE app_readonly NOLOGIN;
CREATE ROLE app_readwrite NOLOGIN;
CREATE USER app_service_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE departments (
    department_id BIGSERIAL PRIMARY KEY,
    department_code VARCHAR(16) NOT NULL UNIQUE,
    department_name VARCHAR(120) NOT NULL,
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE employees (
    employee_id BIGSERIAL PRIMARY KEY,
    department_id BIGINT NOT NULL REFERENCES departments (department_id) ON DELETE RESTRICT ON UPDATE CASCADE,
    first_name VARCHAR(80) NOT NULL,
    last_name VARCHAR(80) NOT NULL,
    email VARCHAR(255) NOT NULL UNIQUE,
    hired_on DATE NOT NULL DEFAULT CURRENT_DATE,
    salary NUMERIC(12, 2) NOT NULL CHECK (salary >= 0),
    is_active BOOLEAN NOT NULL DEFAULT TRUE,
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP
);
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(30);
CREATE TABLE projects (
    project_id BIGSERIAL PRIMARY KEY,
    department_id BIGINT NOT NULL REFERENCES departments (department_id) ON DELETE RESTRICT ON UPDATE CASCADE,
    project_code VARCHAR(20) NOT NULL UNIQUE,
    title VARCHAR(200) NOT NULL,
    budget NUMERIC(14, 2) NOT NULL DEFAULT 0 CHECK (budget >= 0),
    start_date DATE NOT NULL,
    end_date DATE,
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT chk_projects_dates CHECK (end_date IS NULL OR end_date >= start_date)
);
CREATE TABLE employee_projects (
    employee_id BIGINT NOT NULL REFERENCES employees (employee_id) ON DELETE CASCADE ON UPDATE CASCADE,
    project_id BIGINT NOT NULL REFERENCES projects (project_id) ON DELETE CASCADE ON UPDATE CASCADE,
    role_name VARCHAR(60) NOT NULL DEFAULT 'contributor',
    allocation_percent SMALLINT NOT NULL CHECK (allocation_percent BETWEEN 1 AND 100),
    assigned_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (employee_id, project_id)
);
CREATE TABLE audit_log (
    audit_id BIGSERIAL PRIMARY KEY,
    table_name VARCHAR(63) NOT NULL,
    record_key TEXT NOT NULL,
    action_type VARCHAR(10) NOT NULL,
    payload JSONB,
    performed_by TEXT NOT NULL DEFAULT CURRENT_USER,
    performed_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP
);
DROP INDEX IF EXISTS idx_employees_department_id;
CREATE INDEX idx_employees_department_id ON employees (department_id);
DROP INDEX IF EXISTS idx_projects_department_id;
CREATE INDEX idx_projects_department_id ON projects (department_id);
DROP INDEX IF EXISTS idx_projects_date_range;
CREATE INDEX idx_projects_date_range ON projects (start_date, end_date);
DROP INDEX IF EXISTS idx_employee_projects_project_id;
CREATE INDEX idx_employee_projects_project_id ON employee_projects (project_id);
DROP INDEX IF EXISTS idx_audit_log_table_performed;
CREATE INDEX idx_audit_log_table_performed ON audit_log (table_name, performed_at);
INSERT INTO departments (department_code, department_name) VALUES
    ('ENG', 'Engineering'),
    ('FIN', 'Finance'),
    ('HR', 'Human Resources'),
    ('OPS', 'Operations');
INSERT INTO employees (department_id, first_name, last_name, email, hired_on, salary, phone_number) VALUES
    (1, 'Alice', 'Morgan', 'alice.morgan@example.com', '2021-03-15', 98000.00, '+1-555-0101'),
    (1, 'Bruno', 'Keller', 'bruno.keller@example.com', '2022-07-01', 87000.50, '+1-555-0102'),
    (2, 'Chen', 'Wei', 'chen.wei@example.com', '2020-11-20', 92000.00, '+1-555-0103'),
    (3, 'Diana', 'Ruiz', 'diana.ruiz@example.com', '2023-01-09', 61000.75, NULL),
    (4, 'Elif', 'Yildiz', 'elif.yildiz@example.com', '2019-05-27', 74000.00, '+1-555-0105');
INSERT INTO projects (department_id, project_code, title, budget, start_date, end_date) VALUES
    (1, 'PRJ-ENG-001', 'Data Platform Modernization', 250000.00, '2025-01-01', '2026-12-31'),
    (2, 'PRJ-FIN-002', 'Quarterly Reporting Automation', 80000.00, '2025-06-01', NULL),
    (4, 'PRJ-OPS-003', 'Warehouse Logistics Upgrade', 130000.00, '2026-02-01', '2026-09-30');
INSERT INTO employee_projects (employee_id, project_id, role_name, allocation_percent) VALUES
    (1, 1, 'lead', 80),
    (2, 1, 'contributor', 60),
    (3, 2, 'lead', 50),
    (5, 3, 'coordinator', 100);
CREATE VIEW v_employee_project_summary AS
SELECT
    e.employee_id,
    e.first_name || ' ' || e.last_name AS full_name,
    d.department_name,
    COUNT(ep.project_id) AS project_count,
    COALESCE(SUM(ep.allocation_percent), 0) AS total_allocation_percent
FROM employees e
JOIN departments d ON d.department_id = e.department_id
LEFT JOIN employee_projects ep ON ep.employee_id = e.employee_id
GROUP BY e.employee_id, e.first_name, e.last_name, d.department_name;
REVOKE ALL ON departments, employees, projects, employee_projects, audit_log FROM PUBLIC;
GRANT USAGE ON SCHEMA public TO app_readonly, app_readwrite;
GRANT SELECT ON departments, employees, projects, employee_projects TO app_readonly;
GRANT SELECT ON v_employee_project_summary TO app_readonly;
GRANT SELECT, INSERT, UPDATE, DELETE ON departments, employees, projects, employee_projects TO app_readwrite;
GRANT SELECT, INSERT ON audit_log TO app_readwrite;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO app_readwrite;
GRANT app_readonly TO app_readwrite;
GRANT app_readwrite TO app_service_user;