DROP TABLE IF EXISTS employee_projects;
DROP TABLE IF EXISTS salaries_history;
DROP TABLE IF EXISTS audit_logs;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;

DROP USER IF EXISTS app_developer;
DROP USER IF EXISTS reporting_user;

CREATE USER app_developer WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER reporting_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    department_name VARCHAR(150) NOT NULL UNIQUE,
    cost_center_code VARCHAR(50) NOT NULL,
    budget NUMERIC(15, 2) NOT NULL DEFAULT 1000.00,
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT chk_dept_budget CHECK (budget >= 0.00)
);

CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    department_id INTEGER NOT NULL REFERENCES departments(department_id) ON DELETE CASCADE,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) NOT NULL UNIQUE,
    phone_number VARCHAR(50),
    hire_date DATE NOT NULL,
    job_title VARCHAR(100) NOT NULL,
    salary NUMERIC(12, 2) NOT NULL,
    manager_id INTEGER REFERENCES employees(employee_id) ON DELETE CASCADE,
    performance_rating VARCHAR(50) DEFAULT 'Average',
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT chk_emp_salary CHECK (salary > 0.00)
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(200) NOT NULL UNIQUE,
    description TEXT,
    start_date DATE NOT NULL,
    target_end_date DATE,
    actual_end_date DATE,
    project_status VARCHAR(50) DEFAULT 'Planned',
    budget NUMERIC(15, 2) DEFAULT 0.00,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT chk_project_dates CHECK (target_end_date IS NULL OR target_end_date >= start_date)
);

CREATE TABLE employee_projects (
    employee_id INTEGER NOT NULL REFERENCES employees(employee_id) ON DELETE CASCADE,
    project_id INTEGER NOT NULL REFERENCES projects(project_id) ON DELETE CASCADE,
    role_assigned VARCHAR(100) NOT NULL,
    allocation_percentage NUMERIC(5, 2) DEFAULT 100.00,
    assigned_date DATE DEFAULT CURRENT_DATE,
    PRIMARY KEY (employee_id, project_id),
    CONSTRAINT chk_allocation CHECK (allocation_percentage >= 0.00 AND allocation_percentage <= 100.00)
);

CREATE TABLE salaries_history (
    history_id SERIAL PRIMARY KEY,
    employee_id INTEGER NOT NULL REFERENCES employees(employee_id) ON DELETE CASCADE,
    previous_salary NUMERIC(12, 2) NOT NULL,
    new_salary NUMERIC(12, 2) NOT NULL,
    change_reason TEXT,
    approved_by VARCHAR(150),
    change_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT chk_salaries CHECK (previous_salary >= 0.00 AND new_salary >= 0.00)
);

CREATE TABLE audit_logs (
    log_id SERIAL PRIMARY KEY,
    table_name VARCHAR(100) NOT NULL,
    action_performed VARCHAR(50) NOT NULL,
    old_data TEXT,
    new_data TEXT,
    performed_by VARCHAR(100) DEFAULT CURRENT_USER,
    timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

ALTER TABLE departments ADD COLUMN notes_and_remarks TEXT;

INSERT INTO departments (department_name, cost_center_code, budget, is_active, notes_and_remarks)
VALUES
('Executive', 'EXEC-101', 5000000.00, TRUE, 'Top-tier management administrative oversight division.'),
('Research and Development', 'RND-202', 12500000.50, TRUE, 'Core technological development and platform engineering division.'),
('Customer Success', 'CS-303', 450000.00, TRUE, 'Client relations, technical support, and happiness engineering.'),
('Sales and Marketing', 'MKT-404', 3200000.00, TRUE, 'Brand management, advertising outreach, and lead generation.'),
('Human Resources', 'HR-505', 350000.00, TRUE, 'Talent acquisition, benefit programs, and employee development.');

INSERT INTO employees (department_id, first_name, last_name, email, phone_number, hire_date, job_title, salary, manager_id, performance_rating, is_active)
VALUES
(
    (SELECT department_id FROM departments WHERE department_name = 'Executive' LIMIT 1),
    'Jane', 'Doe', 'jane.doe@company.corp', '+1-555-0100', '2015-01-15'::DATE, 'Chief Executive Officer', 245000.00, NULL, 'Excellent', TRUE
);

INSERT INTO employees (department_id, first_name, last_name, email, phone_number, hire_date, job_title, salary, manager_id, performance_rating, is_active)
VALUES
(
    (SELECT department_id FROM departments WHERE department_name = 'Executive' LIMIT 1),
    'John', 'Smith', 'john.smith@company.corp', '+1-555-0101', '2016-03-01'::DATE, 'Chief Technology Officer', 195000.00,
    (SELECT employee_id FROM employees WHERE email = 'jane.doe@company.corp' LIMIT 1), 'Excellent', TRUE
);

INSERT INTO employees (department_id, first_name, last_name, email, phone_number, hire_date, job_title, salary, manager_id, performance_rating, is_active)
VALUES
(
    (SELECT department_id FROM departments WHERE department_name = 'Research and Development' LIMIT 1),
    'Alice', 'Wunderland', 'alice.w@company.corp', '+1-555-0200', '2018-06-12'::DATE, 'Principal Software Engineer', 155000.00,
    (SELECT employee_id FROM employees WHERE email = 'john.smith@company.corp' LIMIT 1), 'Excellent', TRUE
),
(
    (SELECT department_id FROM departments WHERE department_name = 'Research and Development' LIMIT 1),
    'Bob', 'Builder', 'bob.b@company.corp', '+1-555-0201', '2019-11-20'::DATE, 'Senior Software Engineer', 120000.00,
    (SELECT employee_id FROM employees WHERE email = 'john.smith@company.corp' LIMIT 1), 'Good', TRUE
),
(
    (SELECT department_id FROM departments WHERE department_name = 'Customer Success' LIMIT 1),
    'Charlie', 'Brown', 'charlie.b@company.corp', '+1-555-0300', '2020-02-15'::DATE, 'Customer Success Lead', 85000.00,
    (SELECT employee_id FROM employees WHERE email = 'jane.doe@company.corp' LIMIT 1), 'Average', TRUE
);

INSERT INTO projects (project_name, description, start_date, target_end_date, project_status, budget)
VALUES
('Project Apollo', 'Next-generation core platform rewrite using modern architecture paradigms and cloud services.', '2023-01-01'::DATE, '2024-06-30'::DATE, 'In Progress', 1500000.00),
('Project Hermes', 'Omni-channel real-time notifications framework built using reliable message queues and event streaming.', '2023-05-15'::DATE, '2023-12-31'::DATE, 'Completed', 450000.00),
('Project Zeus', 'Enterprise-grade search and analytics telemetry aggregator for deep performance evaluation.', '2024-02-01'::DATE, '2024-12-31'::DATE, 'Planned', 850000.00);

INSERT INTO employee_projects (employee_id, project_id, role_assigned, allocation_percentage, assigned_date)
VALUES
(
    (SELECT employee_id FROM employees WHERE email = 'alice.w@company.corp' LIMIT 1),
    (SELECT project_id FROM projects WHERE project_name = 'Project Apollo' LIMIT 1),
    'Lead Architect', 75.00, '2023-01-01'::DATE
),
(
    (SELECT employee_id FROM employees WHERE email = 'bob.b@company.corp' LIMIT 1),
    (SELECT project_id FROM projects WHERE project_name = 'Project Apollo' LIMIT 1),
    'Backend Engineer', 100.00, '2023-01-01'::DATE
),
(
    (SELECT employee_id FROM employees WHERE email = 'alice.w@company.corp' LIMIT 1),
    (SELECT project_id FROM projects WHERE project_name = 'Project Zeus' LIMIT 1),
    'Technical Advisor', 25.00, '2024-02-01'::DATE
);

INSERT INTO salaries_history (employee_id, previous_salary, new_salary, change_reason, approved_by)
VALUES
(
    (SELECT employee_id FROM employees WHERE email = 'alice.w@company.corp' LIMIT 1),
    140000.00, 155000.00, 'Annual performance adjustment following outstanding project delivery achievements.', 'John Smith (CTO)'
),
(
    (SELECT employee_id FROM employees WHERE email = 'bob.b@company.corp' LIMIT 1),
    110000.00, 120000.00, 'Market alignment rate adjustment approved during mid-year budget reallocation cycles.', 'John Smith (CTO)'
);

UPDATE departments d
SET budget = budget + (
    SELECT COALESCE(SUM(e.salary) * 1.5, 0)
    FROM employees e
    WHERE e.department_id = d.department_id
)
WHERE d.is_active = TRUE;

INSERT INTO audit_logs (table_name, action_performed, old_data, new_data)
VALUES
(
    'departments',
    'UPDATE_BUDGETS',
    'All budgets were updated using an algorithmic aggregate salary multiple adjustment of 150%.',
    'New active state budget sums successfully computed and committed to departments table.'
);

WITH salary_ranks AS (
    SELECT
        employee_id,
        salary,
        DENSE_RANK() OVER (PARTITION BY department_id ORDER BY salary DESC) as rank_in_dept
    FROM employees
)
UPDATE employees
SET performance_rating = CASE
    WHEN employee_id IN (SELECT employee_id FROM salary_ranks WHERE rank_in_dept = 1) THEN 'Exceptional'
    WHEN salary > 120000.00 THEN 'Exceeds'
    ELSE 'Meets'
END
WHERE is_active = TRUE;

UPDATE projects
SET project_status = CASE
    WHEN actual_end_date IS NOT NULL THEN 'Completed'
    WHEN target_end_date < CURRENT_DATE AND actual_end_date IS NULL THEN 'Delayed'
    WHEN start_date <= CURRENT_DATE AND (target_end_date IS NULL OR target_end_date >= CURRENT_DATE) THEN 'In Progress'
    ELSE 'Planned'
END;

GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE departments TO app_developer;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE employees TO app_developer;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE projects TO app_developer;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE employee_projects TO app_developer;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE salaries_history TO app_developer;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE audit_logs TO app_developer;

GRANT SELECT, UPDATE ON SEQUENCE departments_department_id_seq TO app_developer;
GRANT SELECT, UPDATE ON SEQUENCE employees_employee_id_seq TO app_developer;
GRANT SELECT, UPDATE ON SEQUENCE projects_project_id_seq TO app_developer;
GRANT SELECT, UPDATE ON SEQUENCE salaries_history_history_id_seq TO app_developer;
GRANT SELECT, UPDATE ON SEQUENCE audit_logs_log_id_seq TO app_developer;

GRANT SELECT ON TABLE departments TO reporting_user;
GRANT SELECT ON TABLE employees TO reporting_user;
GRANT SELECT ON TABLE projects TO reporting_user;
GRANT SELECT ON TABLE employee_projects TO reporting_user;
GRANT SELECT ON TABLE salaries_history TO reporting_user;