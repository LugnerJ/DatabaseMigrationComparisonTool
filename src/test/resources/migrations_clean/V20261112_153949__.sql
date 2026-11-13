DROP VIEW IF EXISTS v_project_staffing;
DROP FUNCTION IF EXISTS calculate_department_payroll(BIGINT);
DROP TABLE IF EXISTS audit_log;
DROP TABLE IF EXISTS employee_projects;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS app_auditor;
DROP ROLE IF EXISTS app_writer;
DROP ROLE IF EXISTS app_reader;
CREATE ROLE app_reader LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE app_writer LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE app_auditor LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE departments (
    department_id BIGSERIAL PRIMARY KEY,
    department_code VARCHAR(16) NOT NULL UNIQUE,
    department_name VARCHAR(120) NOT NULL,
    budget_amount NUMERIC(14,2) NOT NULL CHECK (budget_amount >= 0),
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE employees (
    employee_id BIGSERIAL PRIMARY KEY,
    department_id BIGINT NOT NULL REFERENCES departments (department_id) ON DELETE RESTRICT ON UPDATE CASCADE,
    manager_id BIGINT REFERENCES employees (employee_id) ON DELETE RESTRICT ON UPDATE CASCADE,
    first_name VARCHAR(80) NOT NULL,
    last_name VARCHAR(80) NOT NULL,
    email_address VARCHAR(254) NOT NULL UNIQUE,
    hire_date DATE NOT NULL DEFAULT CURRENT_DATE,
    salary_amount NUMERIC(12,2) NOT NULL CHECK (salary_amount > 0),
    employment_status VARCHAR(20) NOT NULL DEFAULT 'active' CHECK (employment_status IN ('active', 'on_leave', 'terminated')),
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT chk_employees_hire_date CHECK (hire_date >= DATE '1970-01-01'),
    CONSTRAINT chk_employees_not_own_manager CHECK (manager_id IS NULL OR manager_id <> employee_id)
);
CREATE TABLE projects (
    project_id BIGSERIAL PRIMARY KEY,
    department_id BIGINT NOT NULL REFERENCES departments (department_id) ON DELETE RESTRICT ON UPDATE CASCADE,
    project_code VARCHAR(20) NOT NULL UNIQUE,
    project_title VARCHAR(200) NOT NULL,
    start_date DATE NOT NULL,
    end_date DATE,
    project_budget NUMERIC(14,2) NOT NULL DEFAULT 0 CHECK (project_budget >= 0),
    project_state VARCHAR(20) NOT NULL DEFAULT 'planned' CHECK (project_state IN ('planned', 'active', 'on_hold', 'completed', 'cancelled')),
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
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
    operation_type VARCHAR(10) NOT NULL CHECK (operation_type IN ('INSERT', 'UPDATE', 'DELETE')),
    record_key TEXT NOT NULL,
    performed_by VARCHAR(63) NOT NULL DEFAULT CURRENT_USER,
    performed_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    change_details TEXT
);
CREATE INDEX idx_employees_department_id ON employees (department_id);
CREATE INDEX idx_employees_manager_id ON employees (manager_id);
CREATE INDEX idx_employees_status_hire_date ON employees (employment_status, hire_date);
CREATE INDEX idx_projects_department_state ON projects (department_id, project_state);
CREATE INDEX idx_employee_projects_project_id ON employee_projects (project_id);
CREATE INDEX idx_audit_log_table_performed ON audit_log (table_name, performed_at);
INSERT INTO departments (department_code, department_name, budget_amount) VALUES
    ('ENG', 'Engineering', 1500000.00),
    ('FIN', 'Finance', 450000.00),
    ('HRS', 'Human Resources', 300000.00),
    ('MKT', 'Marketing', 620000.00);
INSERT INTO employees (department_id, first_name, last_name, email_address, hire_date, salary_amount, employment_status) VALUES
    (1, 'Ada', 'Lovelace', 'ada.lovelace@example.com', DATE '2018-03-01', 185000.00, 'active'),
    (2, 'Grace', 'Hopper', 'grace.hopper@example.com', DATE '2019-06-15', 162000.00, 'active'),
    (3, 'Alan', 'Turing', 'alan.turing@example.com', DATE '2020-01-10', 128000.00, 'on_leave'),
    (4, 'Margaret', 'Hamilton', 'margaret.hamilton@example.com', DATE '2021-09-20', 141000.00, 'active');
UPDATE employees SET manager_id = 1 WHERE email_address = 'alan.turing@example.com';
UPDATE employees SET manager_id = 1 WHERE email_address = 'grace.hopper@example.com';
INSERT INTO projects (department_id, project_code, project_title, start_date, end_date, project_budget, project_state) VALUES
    (1, 'PRJ-ENG-001', 'Core Platform Rewrite', DATE '2026-01-15', NULL, 900000.00, 'active'),
    (2, 'PRJ-FIN-002', 'Quarterly Close Automation', DATE '2026-03-01', DATE '2026-09-30', 120000.00, 'completed'),
    (4, 'PRJ-MKT-003', 'Brand Refresh Campaign', DATE '2026-07-01', NULL, 250000.00, 'planned');
INSERT INTO employee_projects (employee_id, project_id, role_name, allocation_percent) VALUES
    (1, 1, 'lead_engineer', 80),
    (3, 1, 'qa_engineer', 50),
    (2, 2, 'project_owner', 60),
    (4, 3, 'campaign_lead', 70);
CREATE FUNCTION calculate_department_payroll(p_department_id BIGINT)
RETURNS NUMERIC
LANGUAGE SQL
STABLE
AS $$
    SELECT COALESCE(SUM(e.salary_amount), 0)
    FROM employees AS e
    WHERE e.department_id = p_department_id
      AND e.employment_status IN ('active', 'on_leave')
$$;
CREATE VIEW v_project_staffing AS
SELECT
    p.project_id,
    p.project_code,
    p.project_title,
    p.project_state,
    d.department_name,
    COUNT(ep.employee_id) AS staff_count,
    COALESCE(SUM(ep.allocation_percent), 0) AS total_allocation_percent
FROM projects AS p
INNER JOIN departments AS d ON d.department_id = p.department_id
LEFT JOIN employee_projects AS ep ON ep.project_id = p.project_id
GROUP BY p.project_id, p.project_code, p.project_title, p.project_state, d.department_name;
REVOKE CREATE ON SCHEMA public FROM PUBLIC;
REVOKE ALL ON audit_log FROM PUBLIC;
GRANT USAGE ON SCHEMA public TO app_reader, app_writer, app_auditor;
GRANT SELECT ON departments, employees, projects, employee_projects TO app_reader;
GRANT SELECT ON v_project_staffing TO app_reader, app_writer;
GRANT SELECT, INSERT, UPDATE ON departments, employees, projects TO app_writer;
GRANT SELECT, INSERT, UPDATE, DELETE ON employee_projects TO app_writer;
GRANT INSERT ON audit_log TO app_writer;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO app_writer;
GRANT SELECT ON audit_log TO app_auditor;
GRANT SELECT ON departments, employees, projects, employee_projects, v_project_staffing TO app_auditor;
GRANT EXECUTE ON FUNCTION calculate_department_payroll(BIGINT) TO app_reader, app_writer, app_auditor;