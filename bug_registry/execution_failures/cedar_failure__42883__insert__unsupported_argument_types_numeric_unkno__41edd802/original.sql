DROP TABLE IF EXISTS audit_logs;
DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;

DROP ROLE IF EXISTS analyst_user;
DROP ROLE IF EXISTS manager_user;

CREATE ROLE analyst_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE manager_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE departments (
    dept_id SERIAL PRIMARY KEY,
    dept_name VARCHAR(150) NOT NULL UNIQUE,
    budget NUMERIC(15, 2) NOT NULL,
    creation_date DATE NOT NULL,
    is_active BOOLEAN DEFAULT TRUE,
    last_updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    emp_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) NOT NULL UNIQUE,
    salary NUMERIC(12, 2) NOT NULL,
    hire_date DATE NOT NULL,
    dept_id INT REFERENCES departments(dept_id)
);

CREATE TABLE projects (
    proj_id SERIAL PRIMARY KEY,
    proj_name VARCHAR(200) NOT NULL,
    start_date DATE NOT NULL,
    target_end_date DATE NOT NULL,
    actual_end_date DATE,
    budget NUMERIC(15, 2) NOT NULL,
    status VARCHAR(50) NOT NULL
);

CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    proj_id INT REFERENCES projects(proj_id),
    task_name VARCHAR(250) NOT NULL,
    duration_days INT NOT NULL,
    complexity_score NUMERIC(5, 2) NOT NULL,
    is_completed BOOLEAN DEFAULT FALSE
);

CREATE TABLE project_assignments (
    emp_id INT REFERENCES employees(emp_id),
    proj_id INT REFERENCES projects(proj_id),
    role_title VARCHAR(100) NOT NULL,
    allocation_percentage NUMERIC(5, 2) NOT NULL,
    PRIMARY KEY (emp_id, proj_id)
);

ALTER TABLE project_assignments ADD COLUMN assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP;

CREATE TABLE audit_logs (
    log_id SERIAL PRIMARY KEY,
    log_date TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    severity VARCHAR(50) NOT NULL,
    message TEXT NOT NULL
);

INSERT INTO departments (dept_name, budget, creation_date, is_active)
VALUES
('Engineering', 1000000.00 * ABS(SIN(1.5)), CURRENT_DATE - INTERVAL '1825 days', TRUE),
('Marketing', 500000.00 * COS(0.2), CURRENT_DATE - INTERVAL '1095 days', TRUE),
('Sales', 750000.00 * (EXP(0.5)), CURRENT_DATE - INTERVAL '1460 days', TRUE),
('Human Resources', 300000.00 * SQRT(3.0), CURRENT_DATE - INTERVAL '2190 days', TRUE),
('Research and Development', 1800000.00 * LN(5.0), CURRENT_DATE - INTERVAL '730 days', TRUE);

INSERT INTO employees (first_name, last_name, email, salary, hire_date, dept_id)
SELECT
    sub.first_name,
    sub.last_name,
    LOWER(sub.first_name || '.' || sub.last_name || '@company.com') AS email,
    sub.base_salary * (1.0 + (sub.experience_years * 0.05)),
    CURRENT_DATE - (sub.experience_years * 365) * INTERVAL '1 day',
    (SELECT dept_id FROM departments WHERE dept_name = sub.dept_name)
FROM (
    VALUES
    ('John', 'Doe', 85000.00, 5, 'Engineering'),
    ('Jane', 'Smith', 95000.00, 7, 'Engineering'),
    ('Alice', 'Johnson', 110000.00, 10, 'Research and Development'),
    ('Bob', 'Brown', 60000.00, 3, 'Marketing'),
    ('Charlie', 'Davis', 70000.00, 4, 'Sales'),
    ('Diana', 'Evans', 55000.00, 2, 'Human Resources'),
    ('Evan', 'Foster', 125000.00, 12, 'Research and Development'),
    ('Fiona', 'Green', 65000.00, 3, 'Sales'),
    ('George', 'Harris', 90000.00, 6, 'Engineering'),
    ('Helena', 'Jackson', 72000.00, 5, 'Marketing')
) AS sub(first_name, last_name, base_salary, experience_years, dept_name);

INSERT INTO projects (proj_name, start_date, target_end_date, actual_end_date, budget, status)
VALUES
('Apollo Initiative', CURRENT_DATE - INTERVAL '120 days', CURRENT_DATE + INTERVAL '240 days', NULL, 500000.00, 'IN_PROGRESS'),
('Horizon Upgrade', CURRENT_DATE - INTERVAL '90 days', CURRENT_DATE - INTERVAL '10 days', CURRENT_DATE - INTERVAL '15 days', 150000.00, 'COMPLETED'),
('Zephyr Outreach', CURRENT_DATE - INTERVAL '30 days', CURRENT_DATE + INTERVAL '60 days', NULL, 80000.00, 'IN_PROGRESS'),
('Titan Infrastructure', CURRENT_DATE - INTERVAL '365 days', CURRENT_DATE + INTERVAL '180 days', NULL, 1200000.00, 'IN_PROGRESS'),
('Athena HR Portal', CURRENT_DATE - INTERVAL '60 days', CURRENT_DATE + INTERVAL '30 days', NULL, 45000.00, 'SUSPENDED');

INSERT INTO tasks (proj_id, task_name, duration_days, complexity_score, is_completed)
SELECT
    p.proj_id,
    t.task_name,
    t.dur,
    t.comp,
    t.completed
FROM (
    VALUES
    ('Apollo Initiative', 'Architecture Design', 30, 4.5, TRUE),
    ('Apollo Initiative', 'Core Development', 120, 8.5, FALSE),
    ('Apollo Initiative', 'Security Audit', 15, 7.0, FALSE),
    ('Horizon Upgrade', 'Database Migration', 20, 6.5, TRUE),
    ('Horizon Upgrade', 'UI Refresh', 45, 5.0, TRUE),
    ('Zephyr Outreach', 'Campaign Planning', 15, 3.0, TRUE),
    ('Zephyr Outreach', 'Social Media Execution', 45, 4.0, FALSE),
    ('Titan Infrastructure', 'Server Procurement', 60, 5.0, TRUE),
    ('Titan Infrastructure', 'Data Center Sync', 180, 9.5, FALSE),
    ('Athena HR Portal', 'Requirements Gathering', 15, 3.5, TRUE),
    ('Athena HR Portal', 'Prototype Design', 30, 4.5, FALSE)
) AS t(proj_name, task_name, dur, comp, completed)
JOIN projects p ON p.proj_name = t.proj_name;
commit;
INSERT INTO project_assignments (emp_id, proj_id, role_title, allocation_percentage)
SELECT
    e.emp_id,
    p.proj_id,
    a.role,
    a.alloc
FROM (
    VALUES
    ('John', 'Doe', 'Apollo Initiative', 'Lead Architect', 60.00),
    ('Jane', 'Smith', 'Apollo Initiative', 'Senior Developer', 80.00),
    ('George', 'Harris', 'Apollo Initiative', 'QA Engineer', 40.00),
    ('Alice', 'Johnson', 'Titan Infrastructure', 'Principal Engineer', 100.00),
    ('Evan', 'Foster', 'Titan Infrastructure', 'Solutions Architect', 50.00),
    ('Bob', 'Brown', 'Zephyr Outreach', 'Marketing Specialist', 75.00),
    ('Helena', 'Jackson', 'Zephyr Outreach', 'Campaign Manager', 50.00),
    ('Charlie', 'Davis', 'Zephyr Outreach', 'Sales Coordinator', 30.00),
    ('Diana', 'Evans', 'Athena HR Portal', 'HR Liaison', 40.00)
) AS a(first_name, last_name, proj_name, role, alloc)
JOIN employees e ON e.first_name = a.first_name AND e.last_name = a.last_name
JOIN projects p ON p.proj_name = a.proj_name;

UPDATE employees AS emp
SET salary = emp.salary * (1.0 + (
    SELECT COALESCE(SUM(t.complexity_score) * 0.001, 0.0)
    FROM project_assignments pa
    JOIN tasks t ON pa.proj_id = t.proj_id
    WHERE pa.emp_id = emp.emp_id
))
WHERE emp.emp_id IN (
    SELECT DISTINCT emp_id FROM project_assignments
);

WITH ProjectTaskStats AS (
    SELECT
        proj_id,
        COUNT(task_id) AS total_tasks,
        SUM(duration_days) AS total_duration,
        AVG(complexity_score) AS avg_complexity
    FROM tasks
    GROUP BY proj_id
)
UPDATE projects p
SET budget = p.budget + (pts.total_duration * pts.avg_complexity * 150.00)
FROM ProjectTaskStats pts
WHERE p.proj_id = pts.proj_id;

WITH DeptStats AS (
    SELECT
        dept_id,
        COUNT(emp_id) AS emp_count,
        SUM(salary) AS total_salary
    FROM employees
    GROUP BY dept_id
)
UPDATE departments d
SET budget = d.budget + (ds.total_salary * 0.15) + (ds.emp_count * 12000.00)
FROM DeptStats ds
WHERE d.dept_id = ds.dept_id;

INSERT INTO audit_logs (severity, message)
WITH RECURSIVE DepartmentHierarchy AS (
    SELECT
        d.dept_id,
        d.dept_name,
        d.budget,
        1 AS depth,
        d.dept_name::TEXT AS path
    FROM departments d
    WHERE d.is_active = TRUE
    UNION ALL
    SELECT
        d2.dept_id,
        d2.dept_name,
        d2.budget,
        dh.depth + 1,
        dh.path || ' -> ' || d2.dept_name
    FROM departments d2
    INNER JOIN DepartmentHierarchy dh ON d2.dept_id = dh.dept_id + 1
    WHERE dh.depth < 3 AND d2.is_active = TRUE
),
SalaryOutliers AS (
    SELECT
        e.emp_id,
        e.first_name,
        e.last_name,
        e.salary,
        d.dept_name,
        AVG(e.salary) OVER (PARTITION BY e.dept_id) as avg_dept_salary,
        STDDEV(e.salary) OVER (PARTITION BY e.dept_id) as std_dept_salary
    FROM employees e
    JOIN departments d ON e.dept_id = d.dept_id
)
SELECT
    CASE
        WHEN so.salary > (so.avg_dept_salary + COALESCE(so.std_dept_salary, 0.0) * 1.5) THEN 'WARNING'
        ELSE 'INFO'
    END AS severity,
    'Employee ' || so.first_name || ' ' || so.last_name || ' in ' || so.dept_name ||
    ' has a salary of ' || TO_CHAR(so.salary, 'FM999,999.00') ||
    ' (Dept Avg: ' || TO_CHAR(so.avg_dept_salary, 'FM999,999.00') || '). Hierarchy Path: ' || COALESCE(dh.path, 'Unknown')
FROM SalaryOutliers so
LEFT JOIN DepartmentHierarchy dh ON dh.dept_name = so.dept_name;
commit;
GRANT SELECT ON departments TO analyst_user;
GRANT SELECT ON employees TO analyst_user;
GRANT SELECT ON projects TO analyst_user;
GRANT SELECT ON tasks TO analyst_user;
GRANT SELECT ON project_assignments TO analyst_user;
GRANT SELECT ON audit_logs TO analyst_user;

GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA public TO manager_user;