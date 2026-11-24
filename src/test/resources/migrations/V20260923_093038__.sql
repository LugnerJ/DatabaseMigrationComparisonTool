DROP TABLE IF EXISTS employee_projects;
DROP TABLE IF EXISTS salaries;
DROP TABLE IF EXISTS performance_reviews;
DROP TABLE IF EXISTS audit_logs;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;

DROP USER IF EXISTS migration_app_admin;
DROP USER IF EXISTS migration_app_writer;
DROP USER IF EXISTS migration_app_reader;

CREATE USER migration_app_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER migration_app_writer WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER migration_app_reader WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    department_name VARCHAR(150) NOT NULL UNIQUE,
    budget NUMERIC(15, 2) NOT NULL DEFAULT 100000.00,
    cost_center_code VARCHAR(50) NOT NULL UNIQUE,
    is_active BOOLEAN NOT NULL DEFAULT TRUE,
    created_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(200) NOT NULL,
    start_date DATE NOT NULL,
    end_date DATE,
    estimated_cost NUMERIC(15, 2) NOT NULL,
    actual_cost NUMERIC(15, 2) DEFAULT 0.00,
    project_status VARCHAR(50) DEFAULT 'PLANNING',
    metadata JSONB,
    created_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) NOT NULL UNIQUE,
    hire_date DATE NOT NULL,
    job_title VARCHAR(100) NOT NULL,
    department_id INT REFERENCES departments(department_id),
    manager_id INT REFERENCES employees(employee_id) ON DELETE RESTRICT,
    is_full_time BOOLEAN DEFAULT TRUE,
    skills TEXT[],
    salary_grade CHAR(2) DEFAULT 'A1',
    created_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE salaries (
    salary_id SERIAL PRIMARY KEY,
    employee_id INT NOT NULL REFERENCES employees(employee_id) ON DELETE CASCADE,
    base_salary NUMERIC(12, 2) NOT NULL,
    bonus NUMERIC(12, 2) DEFAULT 0.00,
    effective_date DATE NOT NULL,
    is_current BOOLEAN DEFAULT TRUE,
    payment_frequency VARCHAR(50) DEFAULT 'MONTHLY',
    created_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employee_projects (
    employee_id INT NOT NULL REFERENCES employees(employee_id) ON DELETE CASCADE,
    project_id INT NOT NULL REFERENCES projects(project_id) ON DELETE CASCADE,
    role_in_project VARCHAR(100) DEFAULT 'Contributor',
    allocated_hours_per_week INT DEFAULT 40,
    assigned_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (employee_id, project_id)
);

CREATE TABLE performance_reviews (
    review_id SERIAL PRIMARY KEY,
    employee_id INT NOT NULL REFERENCES employees(employee_id) ON DELETE CASCADE,
    reviewer_id INT NOT NULL REFERENCES employees(employee_id) ON DELETE RESTRICT,
    review_date DATE NOT NULL,
    rating INT NOT NULL,
    comments TEXT,
    created_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE audit_logs (
    log_id SERIAL PRIMARY KEY,
    table_name VARCHAR(100) NOT NULL,
    operation_type VARCHAR(20) NOT NULL,
    changed_by VARCHAR(100) DEFAULT CURRENT_USER,
    changed_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    old_value JSON,
    new_value JSON
);

INSERT INTO departments (department_name, budget, cost_center_code, is_active)
VALUES
('Engineering', 1500000.00, 'ENG-001', TRUE),
('Human Resources', 300000.00, 'HR-002', TRUE),
('Marketing', 500000.00, 'MKT-003', TRUE),
('Sales', 1200000.00, 'SAL-004', TRUE),
('Research and Development', 2000000.00, 'RD-005', TRUE);

INSERT INTO employees (first_name, last_name, email, hire_date, job_title, department_id, manager_id, is_full_time, skills, salary_grade)
VALUES
('Alice', 'Smith', 'alice.smith@company.com', '2020-01-15', 'VP Engineering', (SELECT department_id FROM departments WHERE department_name = 'Engineering'), NULL, TRUE, ARRAY['Management', 'Architecture', 'Go', 'PostgreSQL'], 'E1'),
('Bob', 'Jones', 'bob.jones@company.com', '2020-03-01', 'HR Director', (SELECT department_id FROM departments WHERE department_name = 'Human Resources'), NULL, TRUE, ARRAY['Recruiting', 'Conflict Resolution', 'People Ops'], 'M2'),
('Carol', 'White', 'carol.white@company.com', '2021-06-01', 'Chief Marketing Officer', (SELECT department_id FROM departments WHERE department_name = 'Marketing'), NULL, TRUE, ARRAY['SEO', 'Branding', 'Analytics'], 'E2'),
('Dave', 'Brown', 'dave.brown@company.com', '2019-11-12', 'VP Sales', (SELECT department_id FROM departments WHERE department_name = 'Sales'), NULL, TRUE, ARRAY['Negotiation', 'Enterprise Sales', 'Strategy'], 'E1'),
('Eve', 'Davis', 'eve.davis@company.com', '2018-05-20', 'Head of R&D', (SELECT department_id FROM departments WHERE department_name = 'Research and Development'), NULL, TRUE, ARRAY['Quantum Computing', 'Physics', 'C++'], 'E3');

INSERT INTO employees (first_name, last_name, email, hire_date, job_title, department_id, manager_id, is_full_time, skills, salary_grade)
SELECT
    source.fname, 
    source.lname, 
    LOWER(source.fname || '.' || source.lname || '@company.com'), 
    '2022-02-01'::DATE, 
    source.title, 
    d.department_id, 
    mgr.employee_id, 
    TRUE, 
    source.skills_list, 
    'A1'
FROM (
    VALUES
    ('John', 'Doe', 'Software Engineer', 'Engineering', 'Alice', 'Smith', ARRAY['Python', 'Django', 'SQL']),
    ('Jane', 'Miller', 'Senior Engineer', 'Engineering', 'Alice', 'Smith', ARRAY['Rust', 'WebAssembly', 'Linux']),
    ('Frank', 'Wilson', 'HR Coordinator', 'Human Resources', 'Bob', 'Jones', ARRAY['Excel', 'Onboarding']),
    ('Grace', 'Taylor', 'Marketing Specialist', 'Marketing', 'Carol', 'White', ARRAY['Copywriting', 'AdWords']),
    ('Henry', 'Thomas', 'Account Executive', 'Sales', 'Dave', 'Brown', ARRAY['Cold Calling', 'Salesforce']),
    ('Ivy', 'Martin', 'Research Scientist', 'Research and Development', 'Eve', 'Davis', ARRAY['Python', 'PyTorch', 'Linear Algebra'])
) AS source(fname, lname, title, dept_name, mgr_fname, mgr_lname, skills_list)
JOIN departments d ON d.department_name = source.dept_name
JOIN employees mgr ON mgr.first_name = source.mgr_fname AND mgr.last_name = source.mgr_lname;

INSERT INTO projects (project_name, start_date, end_date, estimated_cost, actual_cost, project_status, metadata)
VALUES
('Project Alpha', '2023-01-01', '2023-12-31', 500000.00, 480000.00, 'COMPLETED', '{"tags": ["internal", "infrastructure"], "priority": "high"}'::jsonb),
('Project Beta', '2023-06-01', '2024-06-01', 750000.00, 250000.00, 'IN_PROGRESS', '{"tags": ["client-facing", "mobile"], "priority": "medium"}'::jsonb),
('Project Gamma', '2024-01-15', NULL, 1200000.00, 0.00, 'PLANNING', '{"tags": ["research", "AI"], "priority": "critical"}'::jsonb);

INSERT INTO salaries (employee_id, base_salary, bonus, effective_date, is_current, payment_frequency)
SELECT
    employee_id,
    CASE
        WHEN job_title LIKE 'VP%' OR job_title LIKE 'Chief%' OR job_title LIKE 'Head%' THEN 150000.00 + (EXTRACT(YEAR FROM AGE(CURRENT_DATE, hire_date)) * 5000.00)
        WHEN job_title LIKE 'Senior%' THEN 110000.00 + (EXTRACT(YEAR FROM AGE(CURRENT_DATE, hire_date)) * 3000.00)
        ELSE 70000.00 + (EXTRACT(YEAR FROM AGE(CURRENT_DATE, hire_date)) * 2000.00)
    END,
    CASE
        WHEN salary_grade IN ('E1', 'E2', 'E3') THEN 25000.00
        ELSE 5000.00
    END,
    hire_date,
    TRUE,
    'MONTHLY'
FROM employees;

INSERT INTO employee_projects (employee_id, project_id, role_in_project, allocated_hours_per_week)
SELECT
    e.employee_id,
    p.project_id,
    CASE
        WHEN e.job_title LIKE 'VP%' OR e.job_title LIKE 'Chief%' THEN 'Steering Committee'
        WHEN e.job_title LIKE 'Senior%' THEN 'Tech Lead'
        ELSE 'Developer'
    END,
    CASE
        WHEN e.job_title LIKE 'VP%' THEN 5
        ELSE 35
    END
FROM employees e
CROSS JOIN projects p
WHERE
    (p.project_name = 'Project Alpha' AND e.department_id IN (SELECT department_id FROM departments WHERE department_name IN ('Engineering', 'Marketing')))
    OR
    (p.project_name = 'Project Beta' AND e.department_id IN (SELECT department_id FROM departments WHERE department_name IN ('Engineering', 'Research and Development')))
    OR
    (p.project_name = 'Project Gamma' AND e.department_id IN (SELECT department_id FROM departments WHERE department_name IN ('Research and Development')));

INSERT INTO performance_reviews (employee_id, reviewer_id, review_date, rating, comments)
SELECT
    e.employee_id,
    e.manager_id,
    '2023-12-15'::DATE,
    CASE
        WHEN e.job_title LIKE '%Senior%' THEN 5
        WHEN e.job_title LIKE '%VP%' THEN 4
        ELSE 3
    END,
    'Overall performance is aligned with expectations and corporate metrics established for this fiscal year.'
FROM employees e
WHERE e.manager_id IS NOT NULL;

UPDATE projects
SET actual_cost = estimated_cost * 0.95
WHERE project_status = 'COMPLETED';

UPDATE projects
SET actual_cost = (
    SELECT COALESCE(SUM(s.base_salary * (ep.allocated_hours_per_week / 40.0) * 0.1), 0)
    FROM employee_projects ep
    JOIN employees e ON e.employee_id = ep.employee_id
    JOIN salaries s ON s.employee_id = e.employee_id
    WHERE ep.project_id = projects.project_id
)
WHERE project_status = 'IN_PROGRESS';

INSERT INTO audit_logs (table_name, operation_type, old_value, new_value)
VALUES 
('projects', 'UPDATE', '{"status": "PLANNING"}'::json, '{"status": "IN_PROGRESS"}'::json);

REVOKE ALL ON ALL TABLES IN SCHEMA public FROM public, migration_app_admin, migration_app_writer, migration_app_reader;

GRANT USAGE ON SCHEMA public TO migration_app_reader;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO migration_app_reader;

GRANT USAGE ON SCHEMA public TO migration_app_writer;
GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO migration_app_writer;
GRANT USAGE, SELECT, UPDATE ON ALL SEQUENCES IN SCHEMA public TO migration_app_writer;

GRANT USAGE, CREATE ON SCHEMA public TO migration_app_admin;
GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA public TO migration_app_admin;
GRANT ALL PRIVILEGES ON ALL SEQUENCES IN SCHEMA public TO migration_app_admin;