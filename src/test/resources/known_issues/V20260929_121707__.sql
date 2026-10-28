DROP VIEW IF EXISTS employee_project_summary;
DROP TABLE IF EXISTS audit_logs;
DROP TABLE IF EXISTS salaries;
DROP TABLE IF EXISTS employee_projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;

DROP USER IF EXISTS migration_readonly;
DROP USER IF EXISTS migration_admin;

CREATE USER migration_readonly WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER migration_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE departments (
    id serial PRIMARY KEY,
    name varchar(150) NOT NULL UNIQUE,
    budget numeric(15, 2) NOT NULL CHECK (budget > 10000.00),
    location varchar(100) NOT NULL,
    created_at timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    id serial PRIMARY KEY,
    first_name varchar(100) NOT NULL,
    last_name varchar(100) NOT NULL,
    email varchar(255) NOT NULL UNIQUE,
    hire_date date NOT NULL CHECK (hire_date > '2000-01-01'),
    department_id integer REFERENCES departments(id) ON DELETE CASCADE,
    status varchar(50) DEFAULT 'Active' CHECK (status IN ('Active', 'On Leave', 'Terminated', 'Suspended')),
    performance_score integer DEFAULT 3 CHECK (performance_score >= 1 AND performance_score <= 5)
);

CREATE TABLE projects (
    id serial PRIMARY KEY,
    title varchar(200) NOT NULL UNIQUE,
    description text,
    start_date date NOT NULL,
    end_date date,
    estimated_cost numeric(12, 2) NOT NULL CHECK (estimated_cost >= 0.00),
    actual_cost numeric(12, 2) DEFAULT 0.00,
    CONSTRAINT chk_project_dates CHECK (end_date IS NULL OR end_date >= start_date)
);

CREATE TABLE employee_projects (
    employee_id integer REFERENCES employees(id) ON DELETE CASCADE,
    project_id integer REFERENCES projects(id) ON DELETE CASCADE,
    role_assigned varchar(100) NOT NULL,
    hours_allocated numeric(5, 2) NOT NULL CHECK (hours_allocated > 0.00 AND hours_allocated <= 168.00),
    assigned_at timestamp DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (employee_id, project_id)
);

CREATE TABLE salaries (
    id serial PRIMARY KEY,
    employee_id integer REFERENCES employees(id) ON DELETE CASCADE,
    base_salary numeric(12, 2) NOT NULL CHECK (base_salary > 0.00),
    bonus numeric(12, 2) DEFAULT 0.00 CHECK (bonus >= 0.00),
    allowance numeric(12, 2) DEFAULT 0.00 CHECK (allowance >= 0.00),
    effective_date date NOT NULL,
    is_active boolean DEFAULT true
);

CREATE TABLE audit_logs (
    id serial PRIMARY KEY,
    table_name varchar(100) NOT NULL,
    action_type varchar(20) NOT NULL CHECK (action_type IN ('INSERT', 'UPDATE', 'DELETE')),
    changed_by varchar(100) NOT NULL,
    changed_at timestamp DEFAULT CURRENT_TIMESTAMP,
    old_values text,
    new_values text
);

ALTER TABLE employees ADD COLUMN notes text;

INSERT INTO departments (name, budget, location) VALUES
('Engineering', 500000.00, 'San Francisco'),
('Marketing', 150000.00, 'New York'),
('Human Resources', 80000.00, 'Chicago'),
('Finance', 250000.00, 'Boston');

INSERT INTO employees (first_name, last_name, email, hire_date, department_id, status, performance_score) VALUES
('John', 'Doe', 'john.doe@company.com', '2018-05-15', (SELECT id FROM departments WHERE name = 'Engineering'), 'Active', 4),
('Jane', 'Smith', 'jane.smith@company.com', '2019-03-10', (SELECT id FROM departments WHERE name = 'Engineering'), 'Active', 5),
('Alice', 'Johnson', 'alice.johnson@company.com', '2020-11-01', (SELECT id FROM departments WHERE name = 'Marketing'), 'Active', 3),
('Bob', 'Brown', 'bob.brown@company.com', '2021-02-15', (SELECT id FROM departments WHERE name = 'Finance'), 'Active', 4),
('Charlie', 'Green', 'charlie.green@company.com', '2015-08-20', (SELECT id FROM departments WHERE name = 'Human Resources'), 'On Leave', 3);

INSERT INTO projects (title, description, start_date, end_date, estimated_cost, actual_cost) VALUES
('Cloud Migration', 'Migrating legacy infrastructure to AWS cloud environment.', '2023-01-10', '2023-12-20', 120000.00, 115000.00),
('Website Redesign', 'Revamping corporate website with modern UI/UX principles.', '2023-06-01', NULL, 45000.00, 12000.00),
('AI Analytics Dashboard', 'Building a predictive analytics engine and dashboard.', '2023-09-15', NULL, 200000.00, 45000.00);

INSERT INTO employee_projects (employee_id, project_id, role_assigned, hours_allocated) VALUES
((SELECT id FROM employees WHERE email = 'john.doe@company.com'), (SELECT id FROM projects WHERE title = 'Cloud Migration'), 'Lead Architect', 40.00),
((SELECT id FROM employees WHERE email = 'jane.smith@company.com'), (SELECT id FROM projects WHERE title = 'Cloud Migration'), 'Senior Developer', 35.00),
((SELECT id FROM employees WHERE email = 'jane.smith@company.com'), (SELECT id FROM projects WHERE title = 'AI Analytics Dashboard'), 'ML Specialist', 20.00),
((SELECT id FROM employees WHERE email = 'alice.johnson@company.com'), (SELECT id FROM projects WHERE title = 'Website Redesign'), 'Content Strategist', 15.00),
((SELECT id FROM employees WHERE email = 'bob.brown@company.com'), (SELECT id FROM projects WHERE title = 'Cloud Migration'), 'Financial Auditor', 10.00);

INSERT INTO salaries (employee_id, base_salary, bonus, allowance, effective_date, is_active) VALUES
((SELECT id FROM employees WHERE email = 'john.doe@company.com'), 115000.00, 12000.00, 500.00, '2023-01-01', true),
((SELECT id FROM employees WHERE email = 'jane.smith@company.com'), 125000.00, 15000.00, 600.00, '2023-01-01', true),
((SELECT id FROM employees WHERE email = 'alice.johnson@company.com'), 75000.00, 3000.00, 200.00, '2023-01-01', true),
((SELECT id FROM employees WHERE email = 'bob.brown@company.com'), 95000.00, 8000.00, 400.00, '2023-01-01', true),
((SELECT id FROM employees WHERE email = 'charlie.green@company.com'), 65000.00, 0.00, 100.00, '2023-01-01', true);

CREATE VIEW employee_project_summary AS
WITH project_aggregates AS (
    SELECT 
        ep.employee_id,
        COUNT(ep.project_id) AS total_projects_assigned,
        SUM(ep.hours_allocated) AS total_hours_allocated,
        STRING_AGG(p.title || ' (' || ep.role_assigned || ')', ', ' ORDER BY p.title) AS projects_list
    FROM employee_projects ep
    JOIN projects p ON ep.project_id = p.id
    GROUP BY ep.employee_id
),
financial_metrics AS (
    SELECT 
        s.employee_id,
        s.base_salary,
        s.bonus,
        s.allowance,
        (s.base_salary + s.bonus + s.allowance) AS total_annual_compensation,
        CASE 
            WHEN s.base_salary > 0 THEN ROUND((s.bonus / s.base_salary) * 100, 2)
            ELSE 0.00
        END AS bonus_to_salary_ratio
    FROM salaries s
    WHERE s.is_active = true
)
SELECT 
    e.id AS employee_id,
    e.first_name || ' ' || e.last_name AS employee_full_name,
    e.email AS employee_email,
    d.name AS department_name,
    d.location AS department_location,
    COALESCE(pa.total_projects_assigned, 0) AS active_projects_count,
    COALESCE(pa.total_hours_allocated, 0.00) AS total_weekly_hours,
    COALESCE(pa.projects_list, 'No active projects') AS project_details,
    fm.base_salary AS basic_pay,
    fm.bonus AS yearly_bonus,
    fm.total_annual_compensation AS overall_compensation,
    fm.bonus_to_salary_ratio AS performance_bonus_percentage,
    CASE 
        WHEN e.performance_score = 5 THEN 'Exceptional'
        WHEN e.performance_score = 4 THEN 'Exceeds Expectations'
        WHEN e.performance_score = 3 THEN 'Meets Expectations'
        ELSE 'Needs Improvement'
    END AS performance_evaluation_grade,
    CASE
        WHEN pa.total_hours_allocated > 40.00 THEN 'Over-allocated'
        WHEN pa.total_hours_allocated BETWEEN 20.00 AND 40.00 THEN 'Optimal Load'
        WHEN pa.total_hours_allocated > 0.00 THEN 'Under-allocated'
        ELSE 'Bench/Idle'
    END AS capacity_status
FROM employees e
JOIN departments d ON e.department_id = d.id
LEFT JOIN project_aggregates pa ON e.id = pa.employee_id
LEFT JOIN financial_metrics fm ON e.id = fm.employee_id
WHERE e.status != 'Terminated';

GRANT USAGE ON SCHEMA public TO migration_readonly;
GRANT USAGE ON SCHEMA public TO migration_admin;

GRANT SELECT ON ALL TABLES IN SCHEMA public TO migration_readonly;
GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO migration_admin;

GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO migration_admin;
GRANT SELECT ON ALL SEQUENCES IN SCHEMA public TO migration_readonly;

REVOKE INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public FROM migration_readonly;