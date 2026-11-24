DROP TABLE IF EXISTS audit_logs;
DROP TABLE IF EXISTS performance_reviews;
DROP TABLE IF EXISTS salaries;
DROP TABLE IF EXISTS employee_projects;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;

DROP USER IF EXISTS reporting_user;
DROP USER IF EXISTS app_developer;

CREATE USER reporting_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_developer WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    department_name VARCHAR(100) NOT NULL UNIQUE,
    budget NUMERIC(15, 2) NOT NULL DEFAULT 100000.00,
    creation_date DATE NOT NULL DEFAULT CURRENT_DATE,
    description TEXT,
    is_active BOOLEAN NOT NULL DEFAULT TRUE
);

CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    phone_number VARCHAR(20),
    hire_date DATE NOT NULL DEFAULT CURRENT_DATE,
    job_title VARCHAR(100) NOT NULL,
    department_id INT REFERENCES departments(department_id),
    salary_grade INT DEFAULT 1,
    status VARCHAR(20) DEFAULT 'Active'
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(150) NOT NULL,
    start_date DATE NOT NULL,
    end_date DATE,
    estimated_budget NUMERIC(15, 2),
    actual_cost NUMERIC(15, 2) DEFAULT 0.00,
    project_status VARCHAR(50) DEFAULT 'Planning',
    risk_level VARCHAR(10) DEFAULT 'Low',
    notes TEXT
);

CREATE TABLE employee_projects (
    employee_id INT REFERENCES employees(employee_id),
    project_id INT REFERENCES projects(project_id),
    role_in_project VARCHAR(100),
    assigned_date DATE DEFAULT CURRENT_DATE,
    hours_allocated NUMERIC(5, 2) DEFAULT 0.00,
    PRIMARY KEY (employee_id, project_id)
);

CREATE TABLE salaries (
    salary_id SERIAL PRIMARY KEY,
    employee_id INT REFERENCES employees(employee_id),
    base_salary NUMERIC(12, 2) NOT NULL,
    bonus NUMERIC(12, 2) DEFAULT 0.00,
    allowance NUMERIC(12, 2) DEFAULT 0.00,
    deductions NUMERIC(12, 2) DEFAULT 0.00,
    effective_date DATE NOT NULL,
    is_current BOOLEAN DEFAULT TRUE
);

CREATE TABLE performance_reviews (
    review_id SERIAL PRIMARY KEY,
    employee_id INT REFERENCES employees(employee_id),
    reviewer_id INT REFERENCES employees(employee_id),
    review_date DATE NOT NULL,
    rating INT CHECK (rating >= 1 AND rating <= 5),
    comments TEXT,
    next_review_date DATE
);

CREATE TABLE audit_logs (
    log_id SERIAL PRIMARY KEY,
    table_name VARCHAR(100) NOT NULL,
    operation_type VARCHAR(10) NOT NULL,
    changed_by VARCHAR(100) NOT NULL DEFAULT CURRENT_USER,
    changed_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    old_value TEXT,
    new_value TEXT
);

INSERT INTO departments (department_name, budget, description)
VALUES
('Human Resources', 150000.00, 'Responsible for personnel, talent acquisition, and employee relations'),
('Engineering', 1200000.00, 'Core software development, architecture, and infrastructure management'),
('Marketing', 450000.00, 'Brand identity, marketing campaigns, and market analysis'),
('Sales', 600000.00, 'Enterprise client acquisition and relationship management'),
('Finance', 300000.00, 'Accounting, financial compliance, and budget planning');

INSERT INTO employees (first_name, last_name, email, phone_number, hire_date, job_title, department_id, salary_grade, status)
VALUES
('Alice', 'Smith', LOWER('Alice' || '.' || 'Smith' || '@company.com'), '555-0101', '2020-01-15', 'HR Director', 1, 5, 'Active'),
('Bob', 'Johnson', LOWER('Bob' || '.' || 'Johnson' || '@company.com'), '555-0102', '2021-03-22', 'Senior Software Engineer', 2, 4, 'Active'),
('Charlie', 'Williams', LOWER('Charlie' || '.' || 'Williams' || '@company.com'), '555-0103', '2019-07-10', 'Engineering Manager', 2, 5, 'Active'),
('Diana', 'Brown', LOWER('Diana' || '.' || 'Brown' || '@company.com'), '555-0104', '2022-05-11', 'Marketing Specialist', 3, 2, 'Active'),
('Evan', 'Jones', LOWER('Evan' || '.' || 'Jones' || '@company.com'), '555-0105', '2020-11-01', 'Sales Executive', 4, 3, 'Active'),
('Fiona', 'Garcia', LOWER('Fiona' || '.' || 'Garcia' || '@company.com'), '555-0106', '2021-09-18', 'Financial Analyst', 5, 3, 'Active'),
('George', 'Miller', LOWER('George' || '.' || 'Miller' || '@company.com'), '555-0107', '2023-01-10', 'Junior Developer', 2, 1, 'Active'),
('Hannah', 'Davis', LOWER('Hannah' || '.' || 'Davis' || '@company.com'), '555-0108', '2022-08-15', 'UX Designer', 2, 3, 'Active');

INSERT INTO projects (project_name, start_date, end_date, estimated_budget, actual_cost, project_status, risk_level, notes)
VALUES
('Project Alpha', '2023-01-01', '2023-12-31', 500000.00, 480000.00, 'Completed', 'Medium', 'Successfully delivered microservices overhaul'),
('Project Beta', '2023-06-01', '2024-06-01', 350000.00, 120000.00, 'In Progress', 'Low', 'Frontend interface redesign initiative'),
('Project Gamma', '2024-01-15', NULL, 750000.00, 10000.00, 'Planning', 'High', 'Next-generation machine learning pipeline');

INSERT INTO employee_projects (employee_id, project_id, role_in_project, assigned_date, hours_allocated)
SELECT
    e.employee_id,
    p.project_id,
    CASE
        WHEN e.job_title LIKE '%Manager%' THEN 'Project Lead'
        WHEN e.job_title LIKE '%Senior%' THEN 'Technical Architect'
        ELSE 'Contributor'
    END,
    CURRENT_DATE - INTERVAL '45 days',
    CASE
        WHEN e.job_title LIKE '%Manager%' THEN 15.00
        WHEN e.job_title LIKE '%Senior%' THEN 35.00
        ELSE 40.00
    END
FROM employees e
CROSS JOIN projects p
WHERE (e.department_id = 2 AND p.project_name IN ('Project Alpha', 'Project Beta'))
   OR (e.department_id = 3 AND p.project_name = 'Project Beta');

INSERT INTO salaries (employee_id, base_salary, bonus, allowance, deductions, effective_date, is_current)
SELECT
    employee_id,
    CASE
        WHEN salary_grade = 1 THEN 55000.00
        WHEN salary_grade = 2 THEN 75000.00
        WHEN salary_grade = 3 THEN 95000.00
        WHEN salary_grade = 4 THEN 125000.00
        WHEN salary_grade = 5 THEN 165000.00
        ELSE 45000.00
    END,
    CASE
        WHEN salary_grade >= 4 THEN 18000.00
        ELSE 6000.00
    END,
    3000.00,
    2000.00,
    hire_date,
    TRUE
FROM employees;

INSERT INTO performance_reviews (employee_id, reviewer_id, review_date, rating, comments, next_review_date)
SELECT
    e.employee_id,
    (SELECT employee_id FROM employees WHERE job_title = 'HR Director' LIMIT 1),
    CURRENT_DATE - INTERVAL '60 days',
    CASE
        WHEN e.salary_grade >= 4 THEN 5
        WHEN e.salary_grade = 3 THEN 4
        ELSE 3
    END,
    'Demonstrates values aligned with institutional guidelines and professional metrics.',
    CURRENT_DATE + INTERVAL '300 days'
FROM employees e
WHERE e.job_title NOT LIKE '%Director%';

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(50);
ALTER TABLE employees ADD COLUMN full_name_cached VARCHAR(150);

UPDATE employees
SET full_name_cached = COALESCE(first_name, '') ||
                       CASE WHEN middle_name IS NOT NULL THEN ' ' || middle_name ELSE '' END ||
                       ' ' || COALESCE(last_name, '');

UPDATE projects p
SET actual_cost = p.actual_cost + COALESCE((
    SELECT SUM(ep.hours_allocated * (s.base_salary / 1920.00) * 1.35)
    FROM employee_projects ep
    JOIN salaries s ON ep.employee_id = s.employee_id
    WHERE ep.project_id = p.project_id AND s.is_current = TRUE
), 0.00)
WHERE p.project_status = 'In Progress';

INSERT INTO audit_logs (table_name, operation_type, old_value, new_value)
VALUES
('departments', 'INSERT', NULL, 'Populated 5 foundational operational departments'),
('employees', 'INSERT', NULL, 'Registered initial 8 personnel records with matching emails'),
('projects', 'INSERT', NULL, 'Established Alpha, Beta, and Gamma organizational timelines'),
('employee_projects', 'INSERT', NULL, 'Allocated developers and designers to structural projects'),
('salaries', 'INSERT', NULL, 'Derived baseline system compensation structures from grade levels'),
('performance_reviews', 'INSERT', NULL, 'Logged baseline managerial feedback performance records');

REVOKE ALL ON SCHEMA public FROM PUBLIC;
GRANT USAGE ON SCHEMA public TO reporting_user;
GRANT USAGE ON SCHEMA public TO app_developer;

GRANT SELECT ON departments TO reporting_user;
GRANT SELECT ON employees TO reporting_user;
GRANT SELECT ON projects TO reporting_user;
GRANT SELECT ON employee_projects TO reporting_user;
GRANT SELECT ON performance_reviews TO reporting_user;

GRANT SELECT, INSERT, UPDATE, DELETE ON departments TO app_developer;
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO app_developer;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO app_developer;
GRANT SELECT, INSERT, UPDATE, DELETE ON employee_projects TO app_developer;
GRANT SELECT, INSERT, UPDATE, DELETE ON salaries TO app_developer;
GRANT SELECT, INSERT, UPDATE, DELETE ON performance_reviews TO app_developer;
GRANT SELECT, INSERT ON audit_logs TO app_developer;

GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO app_developer;