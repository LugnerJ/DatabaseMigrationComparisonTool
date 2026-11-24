DROP USER IF EXISTS app_developer;
DROP USER IF EXISTS app_reporter;
DROP USER IF EXISTS app_maintenance;

CREATE USER app_developer WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_reporter WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_maintenance WITH PASSWORD 'iAmAHighlySecure!Password!1';

DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;

CREATE TABLE departments (
    dept_id SERIAL PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL UNIQUE,
    budget NUMERIC(15, 2) NOT NULL DEFAULT 100000.00,
    created_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    emp_id SERIAL PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) NOT NULL UNIQUE,
    hire_date DATE NOT NULL,
    salary NUMERIC(12, 2) NOT NULL,
    dept_id INT REFERENCES departments(dept_id),
    is_active BOOLEAN DEFAULT TRUE,
    performance_score NUMERIC(3, 2) DEFAULT 3.00
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(150) NOT NULL,
    start_date DATE NOT NULL,
    end_date DATE,
    budget NUMERIC(15, 2) NOT NULL,
    status VARCHAR(30) DEFAULT 'PLANNING',
    risk_assessment_factor NUMERIC(4, 3) DEFAULT 1.000
);

CREATE TABLE project_members (
    project_id INT REFERENCES projects(project_id),
    emp_id INT REFERENCES employees(emp_id),
    role_title VARCHAR(100) DEFAULT 'Contributor',
    joined_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (project_id, emp_id)
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    task_name VARCHAR(200) NOT NULL,
    complexity_score NUMERIC(5, 2) DEFAULT 1.00,
    assigned_to INT REFERENCES employees(emp_id),
    due_date DATE,
    is_completed BOOLEAN DEFAULT FALSE,
    created_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(50);
ALTER TABLE projects ADD COLUMN target_market VARCHAR(100);

INSERT INTO departments (dept_name, budget) VALUES
('Engineering', 500000.00 * (1.0 + 0.15)),
('Marketing', 200000.00 - (5000.00 * 2)),
('Human Resources', 120000.00),
('Finance', 300000.00 * (CASE WHEN 1 = 1 THEN 1.25 ELSE 1.0 END)),
('Executive Support', 450000.00);

INSERT INTO employees (first_name, last_name, email, hire_date, salary, dept_id, performance_score) VALUES
('Alexander', 'Hamilton', 'alexander.hamilton@company.org', '2020-01-15', 120000.00, (SELECT dept_id FROM departments WHERE dept_name = 'Finance'), 4.85),
('Thomas', 'Jefferson', 'thomas.jefferson@company.org', '2020-03-10', 115000.00, (SELECT dept_id FROM departments WHERE dept_name = 'Engineering'), 4.20),
('Elizabeth', 'Schuyler', 'elizabeth.schuyler@company.org', '2021-06-01', 95000.00, (SELECT dept_id FROM departments WHERE dept_name = 'Engineering'), 4.90),
('Aaron', 'Burr', 'aaron.burr@company.org', '2020-02-20', 105000.00, (SELECT dept_id FROM departments WHERE dept_name = 'Finance'), 3.10),
('Angelica', 'Schuyler', 'angelica.schuyler@company.org', '2019-11-12', 130000.00, (SELECT dept_id FROM departments WHERE dept_name = 'Executive Support'), 4.95),
('George', 'Washington', 'george.washington@company.org', '2018-05-01', 180000.00, (SELECT dept_id FROM departments WHERE dept_name = 'Executive Support'), 5.00),
('John', 'Laurens', 'john.laurens@company.org', '2022-02-15', 85000.00, (SELECT dept_id FROM departments WHERE dept_name = 'Marketing'), 3.80),
('Marquis', 'Lafayette', 'marquis.lafayette@company.org', '2021-09-10', 110000.00, (SELECT dept_id FROM departments WHERE dept_name = 'Engineering'), 4.75),
('Hercules', 'Mulligan', 'hercules.mulligan@company.org', '2021-10-05', 90000.00, (SELECT dept_id FROM departments WHERE dept_name = 'Marketing'), 4.15),
('Peggy', 'Schuyler', 'peggy.schuyler@company.org', '2023-01-10', 70000.00, (SELECT dept_id FROM departments WHERE dept_name = 'Human Resources'), 3.50);

INSERT INTO projects (project_name, start_date, end_date, budget, status, risk_assessment_factor) VALUES
('Quantum Leap System', '2024-01-10', '2024-12-31', 250000.00, 'IN_PROGRESS', 1.250),
('Phoenix Phoenix Marketing Campaign', '2024-02-01', '2024-08-31', 80000.00, 'IN_PROGRESS', 0.950),
('Financial Ledger Modernization', '2024-03-01', '2025-03-01', 150000.00, 'PLANNING', 1.100),
('HR Global Onboarding Automation', '2024-05-15', '2024-11-15', 60000.00, 'PLANNING', 0.850);

INSERT INTO project_members (project_id, emp_id, role_title) VALUES
((SELECT project_id FROM projects WHERE project_name = 'Quantum Leap System'), (SELECT emp_id FROM employees WHERE email = 'thomas.jefferson@company.org'), 'Lead Architect'),
((SELECT project_id FROM projects WHERE project_name = 'Quantum Leap System'), (SELECT emp_id FROM employees WHERE email = 'elizabeth.schuyler@company.org'), 'Senior Software Engineer'),
((SELECT project_id FROM projects WHERE project_name = 'Quantum Leap System'), (SELECT emp_id FROM employees WHERE email = 'marquis.lafayette@company.org'), 'Integration Specialist'),
((SELECT project_id FROM projects WHERE project_name = 'Phoenix Phoenix Marketing Campaign'), (SELECT emp_id FROM employees WHERE email = 'john.laurens@company.org'), 'Campaign Coordinator'),
((SELECT project_id FROM projects WHERE project_name = 'Phoenix Phoenix Marketing Campaign'), (SELECT emp_id FROM employees WHERE email = 'hercules.mulligan@company.org'), 'Creative Director'),
((SELECT project_id FROM projects WHERE project_name = 'Financial Ledger Modernization'), (SELECT emp_id FROM employees WHERE email = 'alexander.hamilton@company.org'), 'Principal Financial Analyst'),
((SELECT project_id FROM projects WHERE project_name = 'Financial Ledger Modernization'), (SELECT emp_id FROM employees WHERE email = 'aaron.burr@company.org'), 'Quality Assurance Lead'),
((SELECT project_id FROM projects WHERE project_name = 'HR Global Onboarding Automation'), (SELECT emp_id FROM employees WHERE email = 'peggy.schuyler@company.org'), 'HR Business Partner');

INSERT INTO project_tasks (project_id, task_name, complexity_score, assigned_to, due_date, is_completed) VALUES
((SELECT project_id FROM projects WHERE project_name = 'Quantum Leap System'), 'Design Core Data Architecture Model', 4.50 * 1.2, (SELECT emp_id FROM employees WHERE email = 'thomas.jefferson@company.org'), '2024-03-15', TRUE),
((SELECT project_id FROM projects WHERE project_name = 'Quantum Leap System'), 'Implement Security Middleware Layer', 3.80 * 1.10, (SELECT emp_id FROM employees WHERE email = 'elizabeth.schuyler@company.org'), '2024-06-30', FALSE),
((SELECT project_id FROM projects WHERE project_name = 'Quantum Leap System'), 'Setup Distributed Messaging Bus Services', 4.20 * 1.05, (SELECT emp_id FROM employees WHERE email = 'marquis.lafayette@company.org'), '2024-07-15', FALSE),
((SELECT project_id FROM projects WHERE project_name = 'Phoenix Phoenix Marketing Campaign'), 'Draft Copywriting Assets and Press Release', 2.00, (SELECT emp_id FROM employees WHERE email = 'john.laurens@company.org'), '2024-04-01', TRUE),
((SELECT project_id FROM projects WHERE project_name = 'Phoenix Phoenix Marketing Campaign'), 'Produce Media and Video Promo Assets', 4.10, (SELECT emp_id FROM employees WHERE email = 'hercules.mulligan@company.org'), '2024-05-15', FALSE),
((SELECT project_id FROM projects WHERE project_name = 'Financial Ledger Modernization'), 'Conduct GAAP Compliance Gap Analysis Audit', 4.80, (SELECT emp_id FROM employees WHERE email = 'alexander.hamilton@company.org'), '2024-06-01', FALSE),
((SELECT project_id FROM projects WHERE project_name = 'Financial Ledger Modernization'), 'Validate Transaction Log Integrity Scripts', 3.90, (SELECT emp_id FROM employees WHERE email = 'aaron.burr@company.org'), '2024-08-01', FALSE),
((SELECT project_id FROM projects WHERE project_name = 'HR Global Onboarding Automation'), 'Map Current Lifecycle Workflow Processes', 2.50, (SELECT emp_id FROM employees WHERE email = 'peggy.schuyler@company.org'), '2024-07-01', FALSE);

UPDATE departments
SET budget = budget * (
    SELECT CASE 
        WHEN SUM(employees.salary) > 300000.00 THEN 1.10 
        ELSE 1.05 
    END 
    FROM employees 
    WHERE employees.dept_id = departments.dept_id
)
WHERE EXISTS (
    SELECT 1 
    FROM employees 
    WHERE employees.dept_id = departments.dept_id
);

UPDATE employees
SET salary = salary * (1.00 + (performance_score * 0.015))
WHERE is_active = TRUE AND performance_score >= 4.00;

UPDATE projects
SET budget = budget + (
    SELECT COALESCE(SUM(departments.budget) * 0.05, 10000.00)
    FROM departments
    WHERE departments.dept_name = 'Executive Support'
)
WHERE risk_assessment_factor > 1.100;

REVOKE ALL ON TABLE project_tasks FROM PUBLIC;
REVOKE ALL ON TABLE project_members FROM PUBLIC;
REVOKE ALL ON TABLE projects FROM PUBLIC;
REVOKE ALL ON TABLE employees FROM PUBLIC;
REVOKE ALL ON TABLE departments FROM PUBLIC;

GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE departments TO app_developer;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE employees TO app_developer;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE projects TO app_developer;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE project_members TO app_developer;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE project_tasks TO app_developer;

GRANT SELECT ON TABLE departments TO app_reporter;
GRANT SELECT ON TABLE employees TO app_reporter;
GRANT SELECT ON TABLE projects TO app_reporter;
GRANT SELECT ON TABLE project_members TO app_reporter;
GRANT SELECT ON TABLE project_tasks TO app_reporter;

GRANT SELECT, UPDATE ON TABLE projects TO app_maintenance;
GRANT SELECT, UPDATE ON TABLE project_tasks TO app_maintenance;