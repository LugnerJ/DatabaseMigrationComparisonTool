DROP VIEW IF EXISTS employee_project_details_view;
DROP VIEW IF EXISTS department_financial_summary_view;

DROP TABLE IF EXISTS audit_logs;
DROP TABLE IF EXISTS assignments;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;

CREATE TABLE departments (
    dept_id SERIAL PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL UNIQUE,
    budget NUMERIC(15, 2) NOT NULL DEFAULT 100000.00,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT chk_department_budget CHECK (budget >= 0)
);

CREATE TABLE employees (
    emp_id SERIAL PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) NOT NULL UNIQUE,
    hire_date DATE NOT NULL DEFAULT CURRENT_DATE,
    salary NUMERIC(12, 2) NOT NULL,
    dept_id INTEGER NOT NULL REFERENCES departments(dept_id),
    CONSTRAINT chk_employee_salary CHECK (salary > 0)
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(150) NOT NULL UNIQUE,
    start_date DATE NOT NULL,
    end_date DATE,
    budget NUMERIC(15, 2) NOT NULL,
    status VARCHAR(50) DEFAULT 'Planning',
    CONSTRAINT chk_project_dates CHECK (end_date IS NULL OR end_date >= start_date),
    CONSTRAINT chk_project_budget CHECK (budget > 0)
);

CREATE TABLE assignments (
    emp_id INTEGER NOT NULL REFERENCES employees(emp_id),
    project_id INTEGER NOT NULL REFERENCES projects(project_id),
    role_name VARCHAR(100) NOT NULL,
    hours_per_week NUMERIC(5, 2) NOT NULL DEFAULT 40.00,
    assigned_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (emp_id, project_id),
    CONSTRAINT chk_assignment_hours CHECK (hours_per_week > 0 AND hours_per_week <= 168)
);

CREATE TABLE audit_logs (
    log_id SERIAL PRIMARY KEY,
    target_table VARCHAR(100) NOT NULL,
    operation_type VARCHAR(50) NOT NULL,
    performed_by VARCHAR(100) DEFAULT CURRENT_USER,
    timestamp TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    payload_before TEXT,
    payload_after TEXT
);

INSERT INTO departments (dept_name, budget) VALUES 
('Engineering', 500000.00 * 1.25),
('Product Management', (300000.00 + 50000.00) * 0.90),
('Quality Assurance', 150000.00 + (25000.00 * 2)),
('Human Resources', 100000.00),
('Sales & Marketing', 450000.00 * 1.10),
('Executive Office', 1000000.00 * 0.85);

INSERT INTO employees (first_name, last_name, email, hire_date, salary, dept_id) VALUES 
('John', 'Doe', 'john.doe@company.com', '2021-01-15', 95000.00, 1),
('Jane', 'Smith', 'jane.smith@company.com', '2021-03-22', 110000.00, 1),
('Alice', 'Johnson', 'alice.johnson@company.com', '2022-06-01', 85000.00, 2),
('Bob', 'Brown', 'bob.brown@company.com', '2022-09-10', 75000.00, 3),
('Charlie', 'Green', 'charlie.green@company.com', '2023-01-10', 60000.00, 4),
('Emily', 'White', 'emily.white@company.com', '2020-11-01', 125000.00, 1),
('David', 'Black', 'david.black@company.com', '2019-05-15', 130000.00, 5),
('Sophia', 'Blue', 'sophia.blue@company.com', '2018-04-01', 180000.00, 6);

INSERT INTO projects (project_name, start_date, end_date, budget, status) VALUES 
('Project Phoenix', '2023-01-01', '2023-12-31', 250000.00, 'Active'),
('Project Apollo', '2023-03-01', '2024-06-30', 500000.00, 'Active'),
('Project Hermes', '2024-01-15', NULL, 150000.00, 'Planning'),
('Project Zeus', '2022-06-01', '2023-05-31', 300000.00, 'Completed'),
('Project Kronos', '2024-02-01', NULL, 750000.00, 'Planning');

INSERT INTO assignments (emp_id, project_id, role_name, hours_per_week) VALUES 
(1, 1, 'Lead Developer', 35.00),
(1, 2, 'Senior Engineer', 10.00),
(2, 2, 'Architect', 40.00),
(3, 1, 'Product Owner', 20.00),
(3, 3, 'Product Owner', 20.00),
(4, 1, 'QA Lead', 30.00),
(6, 2, 'Project Manager', 40.00),
(8, 5, 'Executive Sponsor', 15.00);

INSERT INTO audit_logs (target_table, operation_type, payload_before, payload_after) VALUES 
('departments', 'INSERT', NULL, '{"dept_name": "Engineering", "budget": 625000.00}'),
('employees', 'INSERT', NULL, '{"first_name": "John", "last_name": "Doe", "email": "john.doe@company.com"}'),
('projects', 'INSERT', NULL, '{"project_name": "Project Phoenix", "budget": 250000.00}');

CREATE VIEW employee_project_details_view AS
SELECT 
    e.emp_id,
    UPPER(e.last_name || ', ' || e.first_name) AS employee_full_name,
    e.email AS employee_email,
    d.dept_name AS department_name,
    p.project_name,
    p.status AS project_status,
    a.role_name AS assignment_role,
    a.hours_per_week AS weekly_hours,
    (e.salary / 52 / 40) * a.hours_per_week AS estimated_weekly_cost,
    CASE 
        WHEN a.hours_per_week > 35 THEN 'Full-Time Dedicated'
        WHEN a.hours_per_week BETWEEN 20 AND 35 THEN 'Part-Time Primary'
        ELSE 'Support / Advisory'
    END AS allocation_intensity
FROM employees e
INNER JOIN departments d ON e.dept_id = d.dept_id
INNER JOIN assignments a ON e.emp_id = a.emp_id
INNER JOIN projects p ON a.project_id = p.project_id;

CREATE VIEW department_financial_summary_view AS
SELECT 
    d.dept_id,
    d.dept_name,
    d.budget AS total_allocated_budget,
    COALESCE(SUM(e.salary), 0) AS total_employee_salaries,
    COUNT(e.emp_id) AS total_employee_count,
    CASE 
        WHEN COUNT(e.emp_id) = 0 THEN 0
        ELSE ROUND(COALESCE(SUM(e.salary), 0) / COUNT(e.emp_id), 2)
    END AS average_salary,
    (COALESCE(SUM(e.salary), 0) / d.budget) * 100 AS salary_to_budget_percentage,
    (
        SELECT COALESCE(SUM(p.budget), 0)
        FROM projects p
        INNER JOIN assignments a ON p.project_id = a.project_id
        INNER JOIN employees emp ON a.emp_id = emp.emp_id
        WHERE emp.dept_id = d.dept_id
    ) AS project_budgets_involved
FROM departments d
LEFT JOIN employees e ON d.dept_id = e.dept_id
GROUP BY d.dept_id, d.dept_name, d.budget;

DROP ROLE IF EXISTS migration_analyst_user;
CREATE ROLE migration_analyst_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT ON departments TO migration_analyst_user;
GRANT SELECT ON employees TO migration_analyst_user;
GRANT SELECT ON projects TO migration_analyst_user;
GRANT SELECT ON assignments TO migration_analyst_user;
GRANT SELECT ON employee_project_details_view TO migration_analyst_user;
GRANT SELECT ON department_financial_summary_view TO migration_analyst_user;

REVOKE INSERT, UPDATE, DELETE ON departments FROM migration_analyst_user;
REVOKE INSERT, UPDATE, DELETE ON employees FROM migration_analyst_user;
REVOKE INSERT, UPDATE, DELETE ON projects FROM migration_analyst_user;
REVOKE INSERT, UPDATE, DELETE ON assignments FROM migration_analyst_user;
REVOKE INSERT, UPDATE, DELETE ON audit_logs FROM migration_analyst_user;

DROP ROLE IF EXISTS compliance_auditor_user;
CREATE ROLE compliance_auditor_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT ON audit_logs TO compliance_auditor_user;
GRANT SELECT ON employee_project_details_view TO compliance_auditor_user;
REVOKE ALL PRIVILEGES ON TABLE departments FROM compliance_auditor_user;
REVOKE ALL PRIVILEGES ON TABLE employees FROM compliance_auditor_user;
REVOKE ALL PRIVILEGES ON TABLE projects FROM compliance_auditor_user;
REVOKE ALL PRIVILEGES ON TABLE assignments FROM compliance_auditor_user;

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(50) DEFAULT NULL;
ALTER TABLE employees ADD COLUMN last_modified_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP;

ALTER TABLE departments ADD COLUMN active_status BOOLEAN DEFAULT TRUE;

UPDATE employees 
SET middle_name = 'James',
    last_modified_at = CURRENT_TIMESTAMP
WHERE first_name = 'John' AND last_name = 'Doe';

UPDATE employees 
SET middle_name = 'Marie',
    last_modified_at = CURRENT_TIMESTAMP
WHERE first_name = 'Jane' AND last_name = 'Smith';

UPDATE employees 
SET salary = salary * 1.05,
    last_modified_at = CURRENT_TIMESTAMP
WHERE hire_date < '2022-01-01';

UPDATE departments
SET active_status = FALSE,
    budget = budget * 0.80
WHERE dept_id NOT IN (SELECT DISTINCT dept_id FROM employees);