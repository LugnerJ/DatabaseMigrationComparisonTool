DROP VIEW IF EXISTS employee_summary_view;

DROP TABLE IF EXISTS employee_projects;
DROP TABLE IF EXISTS salaries;
DROP TABLE IF EXISTS department_budgets;
DROP TABLE IF EXISTS audit_logs;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;

DROP USER IF EXISTS migration_app_user;
DROP USER IF EXISTS migration_report_user;
DROP USER IF EXISTS migration_admin;

CREATE USER migration_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER migration_report_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER migration_app_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE departments (
    dept_id SERIAL PRIMARY KEY,
    dept_name VARCHAR(100) UNIQUE NOT NULL,
    manager_id INTEGER,
    budget NUMERIC(15, 2) DEFAULT 100000.00,
    is_active BOOLEAN DEFAULT TRUE,
    metadata JSONB DEFAULT '{}'::jsonb,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    emp_id SERIAL PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    phone_number VARCHAR(20),
    hire_date DATE NOT NULL,
    job_title VARCHAR(100) NOT NULL,
    salary_grade VARCHAR(10) DEFAULT 'G1',
    dept_id INTEGER REFERENCES departments(dept_id) ON DELETE CASCADE,
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(150) NOT NULL,
    start_date DATE,
    end_date DATE,
    status VARCHAR(50) DEFAULT 'PLANNING',
    estimated_cost NUMERIC(15, 2) DEFAULT 0.00,
    actual_cost NUMERIC(15, 2) DEFAULT 0.00,
    description TEXT
);

CREATE TABLE employee_projects (
    emp_id INTEGER REFERENCES employees(emp_id) ON DELETE CASCADE,
    project_id INTEGER REFERENCES projects(project_id) ON DELETE CASCADE,
    role_in_project VARCHAR(100) DEFAULT 'Contributor',
    hours_allocated NUMERIC(5, 2) DEFAULT 0.00,
    assigned_date DATE DEFAULT CURRENT_DATE,
    PRIMARY KEY (emp_id, project_id)
);

CREATE TABLE salaries (
    salary_id SERIAL PRIMARY KEY,
    emp_id INTEGER REFERENCES employees(emp_id) ON DELETE CASCADE,
    base_salary NUMERIC(12, 2) NOT NULL,
    bonus NUMERIC(12, 2) DEFAULT 0.00,
    effective_date DATE NOT NULL,
    payment_frequency VARCHAR(20) DEFAULT 'MONTHLY'
);

CREATE TABLE department_budgets (
    budget_id SERIAL PRIMARY KEY,
    dept_id INTEGER REFERENCES departments(dept_id) ON DELETE CASCADE,
    fiscal_year INTEGER NOT NULL,
    allocated_amount NUMERIC(15, 2) NOT NULL,
    spent_amount NUMERIC(15, 2) DEFAULT 0.00,
    remaining_amount NUMERIC(15, 2) DEFAULT 0.00
);

CREATE TABLE audit_logs (
    log_id BIGSERIAL PRIMARY KEY,
    table_name VARCHAR(100) NOT NULL,
    operation VARCHAR(10) NOT NULL,
    old_value JSONB DEFAULT '{}'::jsonb,
    new_value JSONB DEFAULT '{}'::jsonb,
    performed_by VARCHAR(100) DEFAULT CURRENT_USER,
    performed_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

ALTER TABLE departments ADD COLUMN temp_migration_flag BOOLEAN DEFAULT FALSE;

INSERT INTO departments (dept_name, manager_id, budget, is_active, metadata)
VALUES 
('Human Resources', 1, 150000.00, TRUE, '{"location": "Building A", "headcount_limit": 10}'),
('Engineering', 2, 850000.00, TRUE, '{"location": "Building B", "headcount_limit": 50, "tech_stack": ["PostgreSQL", "Go"]}'),
('Sales & Marketing', 3, 300000.00, TRUE, '{"location": "Building C", "headcount_limit": 25}');

INSERT INTO employees (first_name, last_name, email, phone_number, hire_date, job_title, salary_grade, dept_id)
VALUES 
('Alice', 'Smith', 'alice.smith@enterprise.com', '+15550101', '2020-01-15', 'HR Director', 'G5', 1),
('Bob', 'Jones', 'bob.jones@enterprise.com', '+15550102', '2019-03-22', 'Chief Architect', 'G9', 2),
('Charlie', 'Brown', 'charlie.brown@enterprise.com', '+15550103', '2021-06-01', 'Sales Lead', 'G4', 3),
('David', 'Miller', 'david.miller@enterprise.com', '+15550104', '2020-11-10', 'Senior Software Engineer', 'G6', 2),
('Eve', 'Davis', 'eve.davis@enterprise.com', '+15550105', '2022-02-15', 'QA Automation Engineer', 'G3', 2);

INSERT INTO projects (project_name, start_date, end_date, status, estimated_cost, actual_cost, description)
VALUES 
('Project Orion', '2023-01-01', '2023-12-31', 'COMPLETED', 250000.00, 245000.00, 'Cloud infrastructure migration and optimization.'),
('Project Helios', '2024-02-01', '2024-11-30', 'ACTIVE', 500000.00, 120000.00, 'Next-generation application microservices backend platform.'),
('Project Odyssey', '2024-05-15', NULL, 'PLANNING', 150000.00, 0.00, 'Strategic expansion of brand marketing channels.');

INSERT INTO employee_projects (emp_id, project_id, role_in_project, hours_allocated, assigned_date)
VALUES 
(2, 1, 'Lead Architect', 40.00, '2023-01-01'),
(4, 1, 'Senior Developer', 35.00, '2023-01-15'),
(2, 2, 'Technical Director', 20.00, '2024-01-15'),
(4, 2, 'Lead Developer', 40.00, '2024-02-01'),
(5, 2, 'Quality Engineer', 30.50, '2024-02-10'),
(3, 3, 'Marketing Strategist', 15.00, '2024-05-01');

INSERT INTO salaries (emp_id, base_salary, bonus, effective_date, payment_frequency)
VALUES 
(1, 95000.00, 5000.00, '2023-01-01', 'MONTHLY'),
(2, 160000.00, 15000.00, '2023-01-01', 'MONTHLY'),
(3, 85000.00, 25000.00, '2023-01-01', 'MONTHLY'),
(4, 120000.00, 8000.00, '2023-01-01', 'MONTHLY'),
(5, 80000.00, 4000.00, '2023-01-01', 'MONTHLY');

INSERT INTO department_budgets (dept_id, fiscal_year, allocated_amount, spent_amount, remaining_amount)
VALUES 
(1, 2024, 150000.00, 35000.00, 115000.00),
(2, 2024, 850000.00, 420000.00, 430000.00),
(3, 2024, 300000.00, 150000.00, 150000.00);

CREATE VIEW employee_summary_view AS
SELECT 
    e.emp_id AS employee_identifier,
    UPPER(e.last_name) || ', ' || e.first_name AS full_name,
    e.email AS corporate_email,
    e.job_title,
    d.dept_name AS department_name,
    s.base_salary,
    s.bonus AS earned_bonus,
    (s.base_salary + s.bonus) AS total_compensation,
    COALESCE(
        (SELECT STRING_AGG(p.project_name || ' (' || ep.role_in_project || ')', '; ')
         FROM employee_projects ep
         JOIN projects p ON ep.project_id = p.project_id
         WHERE ep.emp_id = e.emp_id
        ), 'No Active Projects'
    ) AS project_allocation,
    CASE 
        WHEN (s.base_salary + s.bonus) >= 150000.00 THEN 'HIGH COMP'
        WHEN (s.base_salary + s.bonus) >= 100000.00 THEN 'MID COMP'
        ELSE 'STANDARD COMP'
    END AS compensation_tier,
    RANK() OVER (PARTITION BY e.dept_id ORDER BY (s.base_salary + s.bonus) DESC) AS rank_in_department,
    AVG(s.base_salary) OVER (PARTITION BY e.dept_id) AS average_department_base_salary
FROM employees e
JOIN departments d ON e.dept_id = d.dept_id
LEFT JOIN salaries s ON e.emp_id = s.emp_id AND s.effective_date = (
    SELECT MAX(sub_s.effective_date) 
    FROM salaries sub_s 
    WHERE sub_s.emp_id = e.emp_id
);

REVOKE ALL ON ALL TABLES IN SCHEMA public FROM public;

GRANT USAGE ON SCHEMA public TO migration_admin;
GRANT USAGE ON SCHEMA public TO migration_report_user;
GRANT USAGE ON SCHEMA public TO migration_app_user;

GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO migration_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO migration_app_user;

GRANT SELECT ON employee_summary_view TO migration_report_user;
GRANT SELECT ON departments TO migration_report_user;
GRANT SELECT ON department_budgets TO migration_report_user;