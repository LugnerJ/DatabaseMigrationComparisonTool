DROP VIEW IF EXISTS view_department_payroll;
DROP VIEW IF EXISTS view_employee_project_summary;

DROP TABLE IF EXISTS audit_logs;
DROP TABLE IF EXISTS payrolls;
DROP TABLE IF EXISTS employee_projects;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;

DROP USER IF EXISTS hr_manager;
DROP USER IF EXISTS payroll_clerk;
DROP USER IF EXISTS analyst_user;

CREATE USER hr_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER payroll_clerk WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER analyst_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    department_name VARCHAR(150) NOT NULL UNIQUE,
    budget NUMERIC(15, 2) NOT NULL DEFAULT 100000.00,
    cost_center_code VARCHAR(50) NOT NULL UNIQUE,
    created_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    department_id INT NOT NULL,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) NOT NULL UNIQUE,
    hire_date DATE NOT NULL DEFAULT CURRENT_DATE,
    salary NUMERIC(12, 2) NOT NULL,
    performance_rating INT,
    is_active BOOLEAN NOT NULL DEFAULT TRUE,
    CONSTRAINT fk_employee_department FOREIGN KEY (department_id) REFERENCES departments (department_id),
    CONSTRAINT chk_salary_positive CHECK (salary > 0),
    CONSTRAINT chk_performance_rating CHECK (performance_rating >= 1 AND performance_rating <= 5)
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(200) NOT NULL,
    start_date DATE NOT NULL,
    end_date DATE,
    allocated_budget NUMERIC(15, 2) NOT NULL,
    status VARCHAR(50) NOT NULL DEFAULT 'PLANNING',
    CONSTRAINT chk_project_dates CHECK (end_date IS NULL OR end_date >= start_date)
);

CREATE TABLE employee_projects (
    employee_id INT NOT NULL,
    project_id INT NOT NULL,
    role_at_project VARCHAR(100) NOT NULL,
    hours_per_week NUMERIC(4, 2) NOT NULL DEFAULT 40.00,
    assigned_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT pk_employee_projects PRIMARY KEY (employee_id, project_id),
    CONSTRAINT fk_emp_proj_employee FOREIGN KEY (employee_id) REFERENCES employees (employee_id) ON DELETE CASCADE,
    CONSTRAINT fk_emp_proj_project FOREIGN KEY (project_id) REFERENCES projects (project_id) ON DELETE CASCADE,
    CONSTRAINT chk_hours CHECK (hours_per_week > 0.00 AND hours_per_week <= 168.00)
);

CREATE TABLE payrolls (
    payroll_id SERIAL PRIMARY KEY,
    employee_id INT NOT NULL,
    pay_period_start DATE NOT NULL,
    pay_period_end DATE NOT NULL,
    gross_pay NUMERIC(12, 2) NOT NULL,
    tax_rate NUMERIC(4, 3) NOT NULL DEFAULT 0.200,
    deductions NUMERIC(12, 2) NOT NULL DEFAULT 0.00,
    net_pay NUMERIC(12, 2) NOT NULL,
    payment_status VARCHAR(50) NOT NULL DEFAULT 'PENDING',
    processed_at TIMESTAMP WITHOUT TIME ZONE,
    CONSTRAINT fk_payroll_employee FOREIGN KEY (employee_id) REFERENCES employees (employee_id) ON DELETE CASCADE,
    CONSTRAINT chk_pay_period CHECK (pay_period_end >= pay_period_start),
    CONSTRAINT chk_net_pay CHECK (net_pay = ROUND((gross_pay * (1.000 - tax_rate)) - deductions, 2))
);

CREATE TABLE audit_logs (
    log_id SERIAL PRIMARY KEY,
    table_name VARCHAR(100) NOT NULL,
    operation_type VARCHAR(10) NOT NULL,
    record_id INT NOT NULL,
    old_values TEXT,
    new_values TEXT,
    performed_by VARCHAR(100) DEFAULT CURRENT_USER,
    performed_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE INDEX idx_employees_department ON employees(department_id);
CREATE INDEX idx_employees_email ON employees(email);
CREATE INDEX idx_employee_projects_proj ON employee_projects(project_id);
CREATE INDEX idx_payrolls_employee ON payrolls(employee_id);
CREATE INDEX idx_payrolls_dates ON payrolls(pay_period_start, pay_period_end);

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN notes TEXT;
ALTER TABLE departments ADD COLUMN description TEXT;

INSERT INTO departments (department_name, budget, cost_center_code, description) VALUES
('Human Resources', 250000.00, 'CC-HR-01', 'Handles recruitment, employee relations, benefits, and training.'),
('Engineering', 1200000.00, 'CC-ENG-02', 'Responsible for software development, systems engineering, and operations.'),
('Finance', 400000.00, 'CC-FIN-03', 'Manages company financial planning, tracking, budgeting, and financial risk.'),
('Sales and Marketing', 800000.00, 'CC-MKT-04', 'Drives external awareness, outreach, customer acquisitions, and sales campaigns.'),
('Executive', 600000.00, 'CC-EXEC-05', 'High-level strategic planning, operational alignment, and executive management.');

INSERT INTO employees (department_id, first_name, last_name, email, hire_date, salary, performance_rating) VALUES
((SELECT department_id FROM departments WHERE cost_center_code = 'CC-EXEC-05'), 'Alice', 'Smith', 'alice.smith@enterprise.com', '2015-01-15', 180000.00, 5),
((SELECT department_id FROM departments WHERE cost_center_code = 'CC-ENG-02'), 'Bob', 'Jones', 'bob.jones@enterprise.com', '2018-03-12', 120000.00, 4),
((SELECT department_id FROM departments WHERE cost_center_code = 'CC-ENG-02'), 'Charlie', 'Brown', 'charlie.brown@enterprise.com', '2019-06-01', 115000.00, 4),
((SELECT department_id FROM departments WHERE cost_center_code = 'CC-HR-01'), 'Diana', 'Prince', 'diana.prince@enterprise.com', '2017-07-19', 95000.00, 5),
((SELECT department_id FROM departments WHERE cost_center_code = 'CC-FIN-03'), 'Evan', 'Wright', 'evan.wright@enterprise.com', '2020-11-01', 105000.00, 3),
((SELECT department_id FROM departments WHERE cost_center_code = 'CC-MKT-04'), 'Fiona', 'Gallagher', 'fiona.gallagher@enterprise.com', '2021-02-15', 85000.00, 3);

INSERT INTO projects (project_name, start_date, end_date, allocated_budget, status) VALUES
('Apollo Platform Upgrade', '2023-01-01', '2023-12-31', 500000.00, 'COMPLETED'),
('Athena Analytics Dashboard', '2023-06-01', '2024-06-01', 300000.00, 'ACTIVE'),
('Hermes Marketing Campaign', '2024-02-01', NULL, 150000.00, 'ACTIVE');

INSERT INTO employee_projects (employee_id, project_id, role_at_project, hours_per_week)
SELECT
    e.employee_id,
    p.project_id,
    CASE
        WHEN e.last_name = 'Jones' THEN 'Lead Architect'
        WHEN e.last_name = 'Brown' AND p.project_name = 'Apollo Platform Upgrade' THEN 'Senior Developer'
        WHEN e.last_name = 'Brown' AND p.project_name = 'Athena Analytics Dashboard' THEN 'UI Specialist'
        WHEN e.last_name = 'Gallagher' THEN 'Marketing Strategist'
        ELSE 'Technical Consultant'
    END,
    CASE
        WHEN e.last_name = 'Jones' THEN 35.00
        WHEN e.last_name = 'Brown' THEN 40.00
        ELSE 20.00
    END
FROM employees e
CROSS JOIN projects p
WHERE (e.last_name = 'Jones' AND p.project_name = 'Apollo Platform Upgrade')
   OR (e.last_name = 'Brown' AND p.project_name = 'Apollo Platform Upgrade')
   OR (e.last_name = 'Brown' AND p.project_name = 'Athena Analytics Dashboard')
   OR (e.last_name = 'Gallagher' AND p.project_name = 'Hermes Marketing Campaign')
   OR (e.last_name = 'Wright' AND p.project_name = 'Athena Analytics Dashboard');

INSERT INTO payrolls (employee_id, pay_period_start, pay_period_end, gross_pay, tax_rate, deductions, net_pay, payment_status, processed_at)
SELECT
    employee_id,
    '2024-01-01'::DATE,
    '2024-01-31'::DATE,
    ROUND(salary / 12.00, 2) AS gross_pay,
    0.200 AS tax_rate,
    100.00 AS deductions,
    ROUND((ROUND(salary / 12.00, 2) * 0.800) - 100.00, 2) AS net_pay,
    'PAID',
    CURRENT_TIMESTAMP
FROM employees
WHERE is_active = TRUE;

INSERT INTO audit_logs (table_name, operation_type, record_id, old_values, new_values, performed_by)
SELECT
    'employees',
    'INSERT',
    employee_id,
    'NONE',
    'Initialized employee: ' || first_name || ' ' || last_name || ' with base salary ' || salary::TEXT,
    'migration_agent'
FROM employees;

CREATE VIEW view_employee_project_summary AS
SELECT
    e.employee_id,
    e.first_name || ' ' || e.last_name AS employee_full_name,
    d.department_name,
    COUNT(ep.project_id) AS active_projects_count,
    COALESCE(SUM(ep.hours_per_week), 0.00) AS total_weekly_hours,
    STRING_AGG(p.project_name || ' (' || ep.role_at_project || ')', '; ' ORDER BY p.project_name) AS projects_list
FROM employees e
JOIN departments d ON e.department_id = d.department_id
LEFT JOIN employee_projects ep ON e.employee_id = ep.employee_id
LEFT JOIN projects p ON ep.project_id = p.project_id
WHERE e.is_active = TRUE
GROUP BY e.employee_id, e.first_name, e.last_name, d.department_name;

CREATE VIEW view_department_payroll AS
WITH dept_payroll_stats AS (
    SELECT
        d.department_id,
        d.department_name,
        d.budget AS department_annual_budget,
        COUNT(DISTINCT e.employee_id) AS total_employees,
        COALESCE(SUM(p.gross_pay), 0.00) AS total_gross_paid,
        COALESCE(SUM(p.deductions), 0.00) AS total_deductions,
        COALESCE(SUM(p.net_pay), 0.00) AS total_net_paid,
        AVG(e.salary) AS average_annual_salary
    FROM departments d
    LEFT JOIN employees e ON d.department_id = e.department_id
    LEFT JOIN payrolls p ON e.employee_id = p.employee_id
    GROUP BY d.department_id, d.department_name, d.budget
)
SELECT
    department_id,
    department_name,
    department_annual_budget,
    total_employees,
    total_gross_paid,
    total_deductions,
    total_net_paid,
    average_annual_salary,
    ROUND((department_annual_budget / 12.00) - total_gross_paid, 2) AS monthly_budget_variance,
    CASE
        WHEN total_employees = 0 THEN 0.00
        ELSE ROUND(total_net_paid / total_employees, 2)
    END AS average_net_paid_per_employee
FROM dept_payroll_stats;

REVOKE ALL ON ALL TABLES IN SCHEMA public FROM PUBLIC;

GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO hr_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON departments TO hr_manager;
GRANT SELECT ON view_employee_project_summary TO hr_manager;

GRANT SELECT, INSERT, UPDATE ON payrolls TO payroll_clerk;
GRANT SELECT ON employees TO payroll_clerk;
GRANT SELECT ON view_department_payroll TO payroll_clerk;

GRANT SELECT ON view_employee_project_summary TO analyst_user;
GRANT SELECT ON view_department_payroll TO analyst_user;
GRANT SELECT ON projects TO analyst_user;
GRANT SELECT ON employee_projects TO analyst_user;