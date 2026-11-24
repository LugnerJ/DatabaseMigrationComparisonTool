DROP VIEW IF EXISTS v_employee_performance_history;
DROP VIEW IF EXISTS v_department_financial_summary;
DROP VIEW IF EXISTS v_project_utilization;
DROP VIEW IF EXISTS v_employee_details;

DROP TABLE IF EXISTS audit_logs;
DROP TABLE IF EXISTS performance_reviews;
DROP TABLE IF EXISTS salaries_history;
DROP TABLE IF EXISTS employee_projects;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;

DROP USER IF EXISTS migration_admin;
DROP USER IF EXISTS report_reader;
DROP USER IF EXISTS app_developer;

CREATE USER migration_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER report_reader WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_developer WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE departments (
    dept_id SERIAL PRIMARY KEY,
    name VARCHAR(150) NOT NULL UNIQUE,
    code VARCHAR(10) NOT NULL UNIQUE,
    budget NUMERIC(15, 2) NOT NULL DEFAULT 0.00,
    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    emp_id SERIAL PRIMARY KEY,
    dept_id INTEGER NOT NULL REFERENCES departments(dept_id),
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) NOT NULL UNIQUE,
    phone VARCHAR(50),
    salary NUMERIC(12, 2) NOT NULL,
    hire_date DATE NOT NULL DEFAULT CURRENT_DATE,
    is_active BOOLEAN NOT NULL DEFAULT TRUE,
    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    name VARCHAR(200) NOT NULL,
    code VARCHAR(20) NOT NULL UNIQUE,
    budget NUMERIC(15, 2) NOT NULL DEFAULT 0.00,
    start_date DATE NOT NULL,
    end_date DATE,
    status VARCHAR(50) NOT NULL DEFAULT 'PLANNING',
    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employee_projects (
    emp_id INTEGER NOT NULL REFERENCES employees(emp_id) ON DELETE CASCADE,
    project_id INTEGER NOT NULL REFERENCES projects(project_id) ON DELETE CASCADE,
    role_in_project VARCHAR(100) NOT NULL,
    hours_allocated NUMERIC(5, 2) NOT NULL DEFAULT 0.00,
    assigned_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (emp_id, project_id)
);

CREATE TABLE salaries_history (
    history_id SERIAL PRIMARY KEY,
    emp_id INTEGER NOT NULL REFERENCES employees(emp_id) ON DELETE CASCADE,
    old_salary NUMERIC(12, 2) NOT NULL,
    new_salary NUMERIC(12, 2) NOT NULL,
    change_reason VARCHAR(255),
    changed_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE performance_reviews (
    review_id SERIAL PRIMARY KEY,
    emp_id INTEGER NOT NULL REFERENCES employees(emp_id) ON DELETE CASCADE,
    reviewer_id INTEGER NOT NULL REFERENCES employees(emp_id),
    review_date DATE NOT NULL,
    rating INTEGER NOT NULL,
    feedback TEXT,
    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE audit_logs (
    log_id SERIAL PRIMARY KEY,
    action_type VARCHAR(50) NOT NULL,
    target_table VARCHAR(100) NOT NULL,
    record_id INTEGER,
    changed_by VARCHAR(100) NOT NULL,
    old_values TEXT,
    new_values TEXT,
    logged_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
);

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE projects ADD COLUMN description TEXT;

DROP INDEX IF EXISTS idx_employees_dept;
DROP INDEX IF EXISTS idx_employees_email;
DROP INDEX IF EXISTS idx_employee_projects_proj;
DROP INDEX IF EXISTS idx_performance_reviews_emp;

CREATE INDEX idx_employees_dept ON employees(dept_id);
CREATE INDEX idx_employees_email ON employees(email);
CREATE INDEX idx_employee_projects_proj ON employee_projects(project_id);
CREATE INDEX idx_performance_reviews_emp ON performance_reviews(emp_id);

CREATE VIEW v_employee_details AS
SELECT 
    e.emp_id,
    e.first_name,
    e.last_name,
    (e.first_name || ' ' || COALESCE(e.middle_name, '') || ' ' || e.last_name) AS full_name,
    e.email,
    e.salary,
    d.name AS department_name,
    d.code AS department_code,
    e.hire_date,
    (CURRENT_DATE - e.hire_date) AS tenure_days,
    CASE 
        WHEN e.salary < 30000 THEN 'Entry Level'
        WHEN e.salary >= 30000 AND e.salary < 60000 THEN 'Mid Level'
        WHEN e.salary >= 60000 AND e.salary < 100000 THEN 'Senior Level'
        ELSE 'Executive Level'
    END AS career_tier,
    CASE 
        WHEN e.is_active = TRUE THEN 'Active'
        ELSE 'Inactive'
    END AS status_label
FROM employees e
JOIN departments d ON e.dept_id = d.dept_id;

CREATE VIEW v_project_utilization AS
SELECT 
    p.project_id,
    p.name AS project_name,
    p.code AS project_code,
    p.budget AS project_budget,
    p.status AS project_status,
    COALESCE(SUM(ep.hours_allocated), 0) AS total_hours_allocated,
    COUNT(ep.emp_id) AS team_size,
    COALESCE(SUM(e.salary * (ep.hours_allocated / 40.0)), 0) AS estimated_weekly_cost,
    CASE 
        WHEN p.budget > 0 THEN 
            ROUND((COALESCE(SUM(e.salary * (ep.hours_allocated / 40.0)), 0) / p.budget) * 100, 2)
        ELSE 0.00
    END AS budget_utilization_percentage
FROM projects p
LEFT JOIN employee_projects ep ON p.project_id = ep.project_id
LEFT JOIN employees e ON ep.emp_id = e.emp_id
GROUP BY p.project_id, p.name, p.code, p.budget, p.status;

CREATE VIEW v_department_financial_summary AS
SELECT 
    d.dept_id,
    d.name AS department_name,
    d.budget AS department_budget,
    COUNT(e.emp_id) AS total_employees,
    COALESCE(SUM(e.salary), 0) AS annual_salary_expenditure,
    d.budget - COALESCE(SUM(e.salary), 0) AS remaining_budget,
    CASE 
        WHEN d.budget > 0 AND COALESCE(SUM(e.salary), 0) > d.budget THEN 'OVER BUDGET'
        WHEN d.budget > 0 AND COALESCE(SUM(e.salary), 0) >= d.budget * 0.9 THEN 'WARNING'
        ELSE 'OK'
    END AS financial_status,
    AVG(e.salary) AS average_salary
FROM departments d
LEFT JOIN employees e ON d.dept_id = e.dept_id AND e.is_active = TRUE
GROUP BY d.dept_id, d.name, d.budget;

CREATE VIEW v_employee_performance_history AS
SELECT 
    e.emp_id,
    e.first_name || ' ' || e.last_name AS employee_name,
    r.review_date,
    r.rating,
    reviewer.first_name || ' ' || reviewer.last_name AS reviewer_name,
    r.feedback,
    CASE 
        WHEN r.rating = 5 THEN 'Outstanding'
        WHEN r.rating = 4 THEN 'Exceeds Expectations'
        WHEN r.rating = 3 THEN 'Meets Expectations'
        WHEN r.rating = 2 THEN 'Needs Improvement'
        ELSE 'Unsatisfactory'
    END AS rating_description
FROM performance_reviews r
JOIN employees e ON r.emp_id = e.emp_id
JOIN employees reviewer ON r.reviewer_id = reviewer.emp_id;

INSERT INTO departments (name, code, budget) VALUES 
('Engineering', 'ENG', 1500000.00),
('Product Management', 'PM', 500000.00),
('Human Resources', 'HR', 250000.00),
('Sales and Marketing', 'SALES', 1200000.00),
('Finance', 'FIN', 400000.00);

INSERT INTO employees (dept_id, first_name, middle_name, last_name, email, phone, salary, hire_date, is_active) VALUES 
((SELECT dept_id FROM departments WHERE code = 'HR'), 'Alice', 'Marie', 'Smith', 'alice.smith@company.com', '+1-555-0199', 75000.00, '2020-01-15', TRUE),
((SELECT dept_id FROM departments WHERE code = 'ENG'), 'Bob', 'Arthur', 'Jones', 'bob.jones@company.com', '+1-555-0122', 110000.00, '2021-03-22', TRUE),
((SELECT dept_id FROM departments WHERE code = 'ENG'), 'Charlie', 'Dean', 'Brown', 'charlie.brown@company.com', '+1-555-0144', 95000.00, '2021-06-01', TRUE),
((SELECT dept_id FROM departments WHERE code = 'PM'), 'Diana', 'Grace', 'Prince', 'diana.prince@company.com', '+1-555-0177', 125000.00, '2019-11-12', TRUE),
((SELECT dept_id FROM departments WHERE code = 'SALES'), 'Edward', 'Roy', 'Nigma', 'edward.nigma@company.com', '+1-555-0188', 85000.00, '2022-02-10', TRUE);

INSERT INTO projects (name, code, budget, start_date, end_date, status, description) VALUES 
('NextGen Platform', 'PROJ-ENG01', 750000.00, '2023-01-01', '2024-12-31', 'IN_PROGRESS', 'Rebuilding core platform engine for hyper-scale performance'),
('HR Portal Upgrade', 'PROJ-HR02', 50000.00, '2023-06-01', '2023-12-31', 'COMPLETED', 'Upgrading core personnel administration platform'),
('Global Marketing Campaign', 'PROJ-MKT03', 300000.00, '2024-02-01', NULL, 'PLANNING', 'Coordinated global marketing release strategy');

INSERT INTO employee_projects (emp_id, project_id, role_in_project, hours_allocated) VALUES 
(
    (SELECT emp_id FROM employees WHERE email = 'bob.jones@company.com'),
    (SELECT project_id FROM projects WHERE code = 'PROJ-ENG01'),
    'Lead Architect',
    35.00
),
(
    (SELECT emp_id FROM employees WHERE email = 'charlie.brown@company.com'),
    (SELECT project_id FROM projects WHERE code = 'PROJ-ENG01'),
    'Backend Engineer',
    40.00
),
(
    (SELECT emp_id FROM employees WHERE email = 'diana.prince@company.com'),
    (SELECT project_id FROM projects WHERE code = 'PROJ-ENG01'),
    'Product Owner',
    10.00
),
(
    (SELECT emp_id FROM employees WHERE email = 'alice.smith@company.com'),
    (SELECT project_id FROM projects WHERE code = 'PROJ-HR02'),
    'HR Lead Coordinator',
    20.00
);

INSERT INTO audit_logs (action_type, target_table, record_id, changed_by, old_values, new_values) VALUES
('INITIAL_SEED', 'departments', NULL, 'migration_admin', NULL, 'Seeded 5 base departments'),
('INITIAL_SEED', 'employees', NULL, 'migration_admin', NULL, 'Seeded 5 baseline personnel files'),
('INITIAL_SEED', 'projects', NULL, 'migration_admin', NULL, 'Established initial structural portfolio');

REVOKE ALL PRIVILEGES ON ALL TABLES IN SCHEMA public FROM public;

GRANT SELECT ON TABLE departments TO report_reader;
GRANT SELECT ON TABLE employees TO report_reader;
GRANT SELECT ON TABLE projects TO report_reader;
GRANT SELECT ON TABLE employee_projects TO report_reader;
GRANT SELECT ON TABLE salaries_history TO report_reader;
GRANT SELECT ON TABLE performance_reviews TO report_reader;
GRANT SELECT ON TABLE audit_logs TO report_reader;

GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE departments TO app_developer;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE employees TO app_developer;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE projects TO app_developer;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE employee_projects TO app_developer;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE salaries_history TO app_developer;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE performance_reviews TO app_developer;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE audit_logs TO app_developer;

GRANT SELECT ON v_department_financial_summary TO report_reader;
GRANT SELECT ON v_project_utilization TO report_reader;
GRANT SELECT ON v_employee_performance_history TO report_reader;
GRANT SELECT ON v_employee_details TO report_reader;

GRANT SELECT ON v_department_financial_summary TO app_developer;
GRANT SELECT ON v_project_utilization TO app_developer;
GRANT SELECT ON v_employee_performance_history TO app_developer;
GRANT SELECT ON v_employee_details TO app_developer;