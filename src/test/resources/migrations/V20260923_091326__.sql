DROP TABLE IF EXISTS employee_projects;
DROP TABLE IF EXISTS financial_records;
DROP TABLE IF EXISTS audit_logs;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;

DROP ROLE IF EXISTS reporting_user;
DROP ROLE IF EXISTS admin_user;
DROP ROLE IF EXISTS app_developer;

CREATE ROLE reporting_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE admin_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE app_developer WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE departments (
    dept_id SERIAL PRIMARY KEY,
    name VARCHAR(150) NOT NULL UNIQUE,
    description TEXT,
    budget NUMERIC(15, 2) NOT NULL DEFAULT 100000.00,
    is_active BOOLEAN NOT NULL DEFAULT TRUE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    emp_id SERIAL PRIMARY KEY,
    dept_id INTEGER REFERENCES departments(dept_id) ON DELETE CASCADE,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) NOT NULL UNIQUE,
    salary NUMERIC(12, 2) NOT NULL DEFAULT 30000.00,
    hire_date DATE NOT NULL DEFAULT CURRENT_DATE,
    status VARCHAR(50) DEFAULT 'ACTIVE',
    performance_score INTEGER DEFAULT 3,
    notes TEXT,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    name VARCHAR(200) NOT NULL UNIQUE,
    budget NUMERIC(15, 2) NOT NULL DEFAULT 0.00,
    start_date DATE NOT NULL,
    end_date DATE,
    priority VARCHAR(20) DEFAULT 'MEDIUM',
    is_completed BOOLEAN DEFAULT FALSE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employee_projects (
    emp_id INTEGER REFERENCES employees(emp_id) ON DELETE CASCADE,
    project_id INTEGER REFERENCES projects(project_id) ON DELETE CASCADE,
    assigned_role VARCHAR(100) DEFAULT 'Contributor',
    hours_allocated NUMERIC(5, 2) DEFAULT 40.00,
    assigned_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (emp_id, project_id)
);

CREATE TABLE financial_records (
    record_id SERIAL PRIMARY KEY,
    dept_id INTEGER REFERENCES departments(dept_id) ON DELETE CASCADE,
    amount NUMERIC(15, 2) NOT NULL,
    transaction_type VARCHAR(10) NOT NULL,
    transaction_date TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    approved_by VARCHAR(100),
    description TEXT
);

CREATE TABLE audit_logs (
    log_id SERIAL PRIMARY KEY,
    table_name VARCHAR(100) NOT NULL,
    action_performed VARCHAR(50) NOT NULL,
    performed_by VARCHAR(100) DEFAULT CURRENT_USER,
    old_value TEXT,
    new_value TEXT,
    execution_timestamp TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

ALTER TABLE departments ADD COLUMN code VARCHAR(10) UNIQUE;
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN target_revenue NUMERIC(15, 2) DEFAULT 0.00;

INSERT INTO departments (name, description, budget, code) VALUES
('Human Resources', 'Handles employee relations, payroll, and recruitment within the corporate infrastructure.', 250000.00, 'HR'),
('Engineering', 'Responsible for product development, code quality, and core platform technologies.', 1500000.00, 'ENG'),
('Marketing', 'Drives brand awareness, advertising campaigns, and strategic public relations.', 450000.00, 'MKTG'),
('Finance', 'Manages corporate liquidity, accounting compliance, and strategic fiscal planning.', 300000.00, 'FIN'),
('Customer Success', 'Ensures customer satisfaction, customer retention, and onboarding support.', 350000.00, 'CS');

INSERT INTO employees (dept_id, first_name, last_name, email, salary, hire_date, status, performance_score)
SELECT
    dept_id,
    'John' || dept_id AS first_name,
    'Doe' || dept_id AS last_name,
    'john.doe.' || dept_id || '@company.com' AS email,
    CASE
        WHEN name = 'Engineering' THEN 115000.00
        WHEN name = 'Finance' THEN 95000.00
        ELSE 60000.00
    END AS salary,
    CURRENT_DATE - INTERVAL '3 years' AS hire_date,
    'ACTIVE',
    5
FROM departments;

INSERT INTO employees (dept_id, first_name, last_name, email, salary, hire_date, status, performance_score)
SELECT
    dept_id,
    'Jane' || dept_id AS first_name,
    'Smith' || dept_id AS last_name,
    'jane.smith.' || dept_id || '@company.com' AS email,
    CASE
        WHEN name = 'Engineering' THEN 125000.00
        ELSE 68000.00
    END AS salary,
    CURRENT_DATE - INTERVAL '18 months' AS hire_date,
    'ACTIVE',
    4
FROM departments;

INSERT INTO projects (name, budget, start_date, end_date, priority, target_revenue) VALUES
('Project Apollo', 500000.00, CURRENT_DATE - INTERVAL '6 months', CURRENT_DATE + INTERVAL '6 months', 'HIGH', 1200000.00),
('Project Bravo', 250000.00, CURRENT_DATE - INTERVAL '2 months', CURRENT_DATE + INTERVAL '10 months', 'MEDIUM', 600000.00),
('Project Charlie', 100000.00, CURRENT_DATE, CURRENT_DATE + INTERVAL '3 months', 'LOW', 200000.00),
('Project Delta', 800000.00, CURRENT_DATE - INTERVAL '1 year', CURRENT_DATE - INTERVAL '1 month', 'HIGH', 2500000.00);

WITH ProjectAssignments AS (
    SELECT
        e.emp_id,
        p.project_id,
        (e.salary / 2500.0) * (p.budget / 150000.0) AS calc_hours,
        CASE
            WHEN e.performance_score >= 4 THEN 'Lead Architect'
            WHEN e.performance_score = 3 THEN 'Senior Specialist'
            ELSE 'Junior Developer'
        END AS calculated_role
    FROM employees e
    CROSS JOIN projects p
    WHERE e.status = 'ACTIVE'
)
INSERT INTO employee_projects (emp_id, project_id, assigned_role, hours_allocated)
SELECT
    emp_id,
    project_id,
    calculated_role,
    LEAST(GREATEST(calc_hours, 10.00), 60.00)
FROM ProjectAssignments;

INSERT INTO financial_records (dept_id, amount, transaction_type, approved_by, description)
SELECT
    d.dept_id,
    (d.budget * 0.05) + COALESCE((SELECT SUM(salary) FROM employees WHERE dept_id = d.dept_id), 0.00) * 0.12 AS amount,
    CASE
        WHEN d.budget > 500000.00 THEN 'RECURRING'
        ELSE 'ONETIME'
    END AS transaction_type,
    'SYSTEM_FIN_PROV',
    'Automatic financial provision for department ' || d.name || ' (Code: ' || COALESCE(d.code, 'N/A') || ') calculated based on budget overhead.'
FROM departments d;

INSERT INTO audit_logs (table_name, action_performed, old_value, new_value)
VALUES
('departments', 'INSERT', NULL, 'Bulk initialization of departments completed successfully.'),
('employees', 'INSERT', NULL, 'Bulk employee generation completed for all active structural entities.'),
('projects', 'INSERT', NULL, 'Standard active corporate projects registered with assigned financial targets.');

GRANT USAGE ON SCHEMA public TO reporting_user;
GRANT USAGE ON SCHEMA public TO admin_user;
GRANT USAGE ON SCHEMA public TO app_developer;

GRANT SELECT ON TABLE departments TO reporting_user;
GRANT SELECT ON TABLE employees TO reporting_user;
GRANT SELECT ON TABLE projects TO reporting_user;
GRANT SELECT ON TABLE employee_projects TO reporting_user;
GRANT SELECT ON TABLE audit_logs TO reporting_user;

GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE departments TO app_developer;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE employees TO app_developer;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE projects TO app_developer;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE employee_projects TO app_developer;
GRANT SELECT, INSERT ON TABLE financial_records TO app_developer;
GRANT SELECT, INSERT ON TABLE audit_logs TO app_developer;

GRANT ALL PRIVILEGES ON TABLE departments TO admin_user;
GRANT ALL PRIVILEGES ON TABLE employees TO admin_user;
GRANT ALL PRIVILEGES ON TABLE projects TO admin_user;
GRANT ALL PRIVILEGES ON TABLE employee_projects TO admin_user;
GRANT ALL PRIVILEGES ON TABLE financial_records TO admin_user;
GRANT ALL PRIVILEGES ON TABLE audit_logs TO admin_user;

GRANT USAGE, SELECT ON SEQUENCE departments_dept_id_seq TO app_developer, admin_user;
GRANT USAGE, SELECT ON SEQUENCE employees_emp_id_seq TO app_developer, admin_user;
GRANT USAGE, SELECT ON SEQUENCE projects_project_id_seq TO app_developer, admin_user;
GRANT USAGE, SELECT ON SEQUENCE financial_records_record_id_seq TO app_developer, admin_user;
GRANT USAGE, SELECT ON SEQUENCE audit_logs_log_id_seq TO app_developer, admin_user;