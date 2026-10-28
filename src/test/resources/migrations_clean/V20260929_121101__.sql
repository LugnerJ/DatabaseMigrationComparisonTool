DROP VIEW IF EXISTS project_budget_view;
DROP VIEW IF EXISTS employee_details_view;

DROP TABLE IF EXISTS performance_reviews;
DROP TABLE IF EXISTS salaries;
DROP TABLE IF EXISTS employee_projects;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS department_metadata;
DROP TABLE IF EXISTS audit_logs;

DROP USER IF EXISTS migration_reader;
DROP USER IF EXISTS migration_writer;

CREATE USER migration_reader WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER migration_writer WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE audit_logs (
    log_id SERIAL PRIMARY KEY,
    action VARCHAR(255) NOT NULL,
    table_name VARCHAR(255) NOT NULL,
    acted_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    details TEXT NOT NULL
);

CREATE TABLE department_metadata (
    meta_id SERIAL PRIMARY KEY,
    budget_code VARCHAR(100) NOT NULL UNIQUE,
    is_active BOOLEAN NOT NULL DEFAULT TRUE,
    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    notes TEXT
);

CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    name VARCHAR(150) NOT NULL,
    code VARCHAR(10) NOT NULL UNIQUE,
    meta_id INTEGER NOT NULL REFERENCES department_metadata(meta_id) ON DELETE CASCADE,
    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) NOT NULL UNIQUE,
    hire_date DATE NOT NULL,
    department_id INTEGER REFERENCES departments(department_id) ON DELETE CASCADE,
    is_active BOOLEAN NOT NULL DEFAULT TRUE,
    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2) NOT NULL,
    start_date DATE NOT NULL,
    end_date DATE,
    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT chk_dates CHECK (end_date IS NULL OR end_date >= start_date)
);

CREATE TABLE employee_projects (
    employee_id INTEGER NOT NULL REFERENCES employees(employee_id) ON DELETE CASCADE,
    project_id INTEGER NOT NULL REFERENCES projects(project_id) ON DELETE CASCADE,
    role VARCHAR(150) NOT NULL,
    assigned_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    allocation_percentage NUMERIC(5, 2) NOT NULL DEFAULT 100.00,
    PRIMARY KEY (employee_id, project_id),
    CONSTRAINT chk_allocation CHECK (allocation_percentage > 0.00 AND allocation_percentage <= 100.00)
);

CREATE TABLE salaries (
    salary_id SERIAL PRIMARY KEY,
    employee_id INTEGER NOT NULL REFERENCES employees(employee_id) ON DELETE CASCADE,
    amount NUMERIC(12, 2) NOT NULL,
    effective_date DATE NOT NULL,
    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT chk_amount CHECK (amount > 0)
);

CREATE TABLE performance_reviews (
    review_id SERIAL PRIMARY KEY,
    employee_id INTEGER NOT NULL REFERENCES employees(employee_id) ON DELETE CASCADE,
    reviewer_id INTEGER NOT NULL REFERENCES employees(employee_id) ON DELETE CASCADE,
    rating INTEGER NOT NULL,
    comments TEXT,
    review_date DATE NOT NULL,
    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT chk_rating CHECK (rating >= 1 AND rating <= 5)
);

CREATE VIEW employee_details_view AS
SELECT 
    e.employee_id,
    e.first_name,
    e.last_name,
    e.email,
    e.hire_date,
    d.name AS department_name,
    d.code AS department_code,
    COALESCE(s.amount, 0.00) AS current_salary,
    CASE 
        WHEN e.is_active = TRUE THEN 'Active'
        ELSE 'Inactive'
    END AS employee_status
FROM employees e
LEFT JOIN departments d ON e.department_id = d.department_id
LEFT JOIN (
    SELECT DISTINCT ON (employee_id) employee_id, amount
    FROM salaries
    ORDER BY employee_id, effective_date DESC, created_at DESC
) s ON e.employee_id = s.employee_id;

CREATE VIEW project_budget_view AS
SELECT 
    p.project_id,
    p.title AS project_title,
    p.budget AS total_budget,
    COUNT(ep.employee_id) AS assigned_employees,
    COALESCE(SUM(s.amount * (ep.allocation_percentage / 100.00)), 0.00) AS estimated_allocated_cost,
    p.budget - COALESCE(SUM(s.amount * (ep.allocation_percentage / 100.00)), 0.00) AS remaining_budget,
    CASE 
        WHEN (p.budget - COALESCE(SUM(s.amount * (ep.allocation_percentage / 100.00)), 0.00)) < 0 THEN 'OVER BUDGET'
        WHEN (p.budget - COALESCE(SUM(s.amount * (ep.allocation_percentage / 100.00)), 0.00)) < (p.budget * 0.1) THEN 'WARNING: LOW BUDGET'
        ELSE 'OK'
    END AS budget_status
FROM projects p
LEFT JOIN employee_projects ep ON p.project_id = ep.project_id
LEFT JOIN (
    SELECT DISTINCT ON (employee_id) employee_id, amount
    FROM salaries
    ORDER BY employee_id, effective_date DESC, created_at DESC
) s ON ep.employee_id = s.employee_id
GROUP BY p.project_id, p.title, p.budget;

INSERT INTO department_metadata (budget_code, is_active, notes) VALUES
('BC-ENG-01', TRUE, 'Engineering Division Primary Budget'),
('BC-HR-02', TRUE, 'Human Resources Operating Budget'),
('BC-MKT-03', TRUE, 'Marketing and Campaigns Operating Budget');

INSERT INTO departments (name, code, meta_id) VALUES
('Engineering', 'ENG', (SELECT meta_id FROM department_metadata WHERE budget_code = 'BC-ENG-01')),
('Human Resources', 'HR', (SELECT meta_id FROM department_metadata WHERE budget_code = 'BC-HR-02')),
('Marketing', 'MKT', (SELECT meta_id FROM department_metadata WHERE budget_code = 'BC-MKT-03'));

INSERT INTO employees (first_name, last_name, email, hire_date, department_id, is_active) VALUES
('Alice', 'Smith', 'alice.smith@organization.com', '2021-03-15', (SELECT department_id FROM departments WHERE code = 'ENG'), TRUE),
('Bob', 'Johnson', 'bob.johnson@organization.com', '2020-11-01', (SELECT department_id FROM departments WHERE code = 'ENG'), TRUE),
('Charlie', 'Brown', 'charlie.brown@organization.com', '2022-06-20', (SELECT department_id FROM departments WHERE code = 'HR'), TRUE),
('Diana', 'Prince', 'diana.prince@organization.com', '2019-01-10', (SELECT department_id FROM departments WHERE code = 'MKT'), TRUE);

INSERT INTO salaries (employee_id, amount, effective_date) VALUES
((SELECT employee_id FROM employees WHERE email = 'alice.smith@organization.com'), 95000.00, '2021-03-15'),
((SELECT employee_id FROM employees WHERE email = 'alice.smith@organization.com'), 102000.00, '2022-03-15'),
((SELECT employee_id FROM employees WHERE email = 'bob.johnson@organization.com'), 115000.00, '2020-11-01'),
((SELECT employee_id FROM employees WHERE email = 'charlie.brown@organization.com'), 65000.00, '2022-06-20'),
((SELECT employee_id FROM employees WHERE email = 'diana.prince@organization.com'), 85000.00, '2019-01-10');

INSERT INTO projects (title, budget, start_date, end_date) VALUES
('Enterprise Cloud Migration', 500000.00, '2023-01-01', '2024-12-31'),
('Talent Acquisition Redesign', 45000.00, '2023-05-01', '2023-11-30'),
('Global Brand Refresh', 120000.00, '2023-08-01', NULL);

INSERT INTO employee_projects (employee_id, project_id, role, allocation_percentage) VALUES
((SELECT employee_id FROM employees WHERE email = 'alice.smith@organization.com'), (SELECT project_id FROM projects WHERE title = 'Enterprise Cloud Migration'), 'Lead Architect', 80.00),
((SELECT employee_id FROM employees WHERE email = 'bob.johnson@organization.com'), (SELECT project_id FROM projects WHERE title = 'Enterprise Cloud Migration'), 'Principal Engineer', 100.00),
((SELECT employee_id FROM employees WHERE email = 'charlie.brown@organization.com'), (SELECT project_id FROM projects WHERE title = 'Talent Acquisition Redesign'), 'HR Coordinator', 50.00),
((SELECT employee_id FROM employees WHERE email = 'diana.prince@organization.com'), (SELECT project_id FROM projects WHERE title = 'Global Brand Refresh'), 'Marketing Director', 90.00);

INSERT INTO performance_reviews (employee_id, reviewer_id, rating, comments, review_date) VALUES
(
    (SELECT employee_id FROM employees WHERE email = 'alice.smith@organization.com'),
    (SELECT employee_id FROM employees WHERE email = 'bob.johnson@organization.com'),
    5,
    'Exceptional leadership during the initial phases of the Cloud Migration project. Delivered all milestones ahead of schedule.',
    '2023-12-15'
),
(
    (SELECT employee_id FROM employees WHERE email = 'bob.johnson@organization.com'),
    (SELECT employee_id FROM employees WHERE email = 'alice.smith@organization.com'),
    4,
    'Solid contributions to infrastructure design. Exhibits great mentorship to junior team members.',
    '2023-12-16'
);

INSERT INTO audit_logs (action, table_name, details)
SELECT 
    'INITIAL_DATA_SEED',
    'ALL',
    'Database successfully migrated, created primary tables and views, and seeded initial records. Total departments: ' || COUNT(*) || '.'
FROM departments;

WITH updated_projects AS (
    UPDATE projects
    SET budget = budget * 1.15
    WHERE start_date >= '2023-01-01'
    RETURNING project_id, title, budget
)
INSERT INTO audit_logs (action, table_name, details)
SELECT 
    'PROJECT_BUDGET_ADJUSTMENT',
    'projects',
    'Increased budget by 15% for project: ' || title || ' (ID: ' || project_id || ') to new amount of ' || budget || '.'
FROM updated_projects;

GRANT SELECT ON ALL TABLES IN SCHEMA public TO migration_reader;
GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO migration_writer;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO migration_writer;