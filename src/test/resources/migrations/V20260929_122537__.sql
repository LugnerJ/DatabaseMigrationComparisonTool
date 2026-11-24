DROP TABLE IF EXISTS audit_logs;
DROP TABLE IF EXISTS employee_projects;
DROP TABLE IF EXISTS salaries;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;

DROP USER IF EXISTS app_admin;
DROP USER IF EXISTS app_writer;
DROP USER IF EXISTS app_reader;

CREATE USER app_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_writer WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_reader WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    department_name VARCHAR(100) NOT NULL UNIQUE,
    cost_center VARCHAR(50) NOT NULL,
    created_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) NOT NULL UNIQUE,
    middle_name VARCHAR(50),
    performance_rating VARCHAR(50),
    hire_date DATE NOT NULL,
    department_id INT REFERENCES departments(department_id),
    status VARCHAR(20) DEFAULT 'Active',
    salary_grade INT DEFAULT 1,
    created_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(100) NOT NULL UNIQUE,
    budget NUMERIC(15, 2) NOT NULL,
    start_date DATE NOT NULL,
    end_date DATE,
    is_active BOOLEAN DEFAULT TRUE,
    priority_level VARCHAR(20) DEFAULT 'Medium',
    created_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employee_projects (
    employee_id INT REFERENCES employees(employee_id),
    project_id INT REFERENCES projects(project_id),
    role_in_project VARCHAR(50) NOT NULL,
    hours_allocated NUMERIC(5, 2) DEFAULT 0.00,
    assigned_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (employee_id, project_id)
);

CREATE TABLE salaries (
    salary_id SERIAL PRIMARY KEY,
    employee_id INT REFERENCES employees(employee_id),
    base_salary NUMERIC(12, 2) NOT NULL,
    bonus NUMERIC(12, 2) DEFAULT 0.00,
    effective_date DATE NOT NULL,
    is_current BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE audit_logs (
    log_id SERIAL PRIMARY KEY,
    table_name VARCHAR(100) NOT NULL,
    action_type VARCHAR(20) NOT NULL,
    performed_by VARCHAR(100) DEFAULT CURRENT_USER,
    performed_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    old_values VARCHAR(1000),
    new_values VARCHAR(1000)
);

INSERT INTO departments (department_name, cost_center) VALUES
('Engineering', 'ENG-001'),
('Human Resources', 'HR-002'),
('Marketing', 'MKT-003'),
('Sales', 'SLS-004'),
('Finance', 'FIN-005'),
('Legal', 'LEG-006'),
('Operations', 'OPS-007'),
('Research and Development', 'RD-008'),
('Customer Success', 'CS-009'),
('Security', 'SEC-010');

INSERT INTO employees (first_name, last_name, email, hire_date, department_id, status, salary_grade, middle_name, performance_rating)
SELECT
    'John' || i AS first_name,
    'Doe' || i AS last_name,
    'john.doe.' || i || '@company.internal' AS email,
    CURRENT_DATE - (i * 15 || ' days')::INTERVAL AS hire_date,
    (SELECT department_id FROM departments WHERE department_name = 'Engineering') AS department_id,
    CASE WHEN i % 10 = 0 THEN 'Inactive' ELSE 'Active' END AS status,
    (i % 5) + 1 AS salary_grade,
    'M' || i AS middle_name,
    CASE WHEN i % 3 = 0 THEN 'Exceeds' ELSE 'Meets' END AS performance_rating
FROM generate_series(1, 20) AS i;

INSERT INTO employees (first_name, last_name, email, hire_date, department_id, status, salary_grade, middle_name, performance_rating)
SELECT
    'Jane' || i AS first_name,
    'Smith' || i AS last_name,
    'jane.smith.' || i || '@company.internal' AS email,
    CURRENT_DATE - (i * 12 || ' days')::INTERVAL AS hire_date,
    (SELECT department_id FROM departments WHERE department_name = 'Marketing') AS department_id,
    'Active' AS status,
    (i % 4) + 1 AS salary_grade,
    'A' || i AS middle_name,
    'Meets' AS performance_rating
FROM generate_series(1, 15) AS i;

INSERT INTO employees (first_name, last_name, email, hire_date, department_id, status, salary_grade, middle_name, performance_rating)
SELECT
    'Robert' || i AS first_name,
    'Johnson' || i AS last_name,
    'robert.johnson.' || i || '@company.internal' AS email,
    CURRENT_DATE - (i * 8 || ' days')::INTERVAL AS hire_date,
    (SELECT department_id FROM departments WHERE department_name = 'Sales') AS department_id,
    'Active' AS status,
    (i % 3) + 2 AS salary_grade,
    'B' || i AS middle_name,
    'Needs Improvement' AS performance_rating
FROM generate_series(1, 15) AS i;

INSERT INTO projects (project_name, budget, start_date, end_date, is_active, priority_level)
SELECT
    'Project Alpha ' || i AS project_name,
    150000.00 + (i * 25000.00) AS budget,
    CURRENT_DATE - (i * 30 || ' days')::INTERVAL AS start_date,
    CURRENT_DATE + (i * 90 || ' days')::INTERVAL AS end_date,
    TRUE AS is_active,
    CASE WHEN i % 3 = 0 THEN 'High' ELSE 'Medium' END AS priority_level
FROM generate_series(1, 8) AS i;

INSERT INTO projects (project_name, budget, start_date, end_date, is_active, priority_level)
SELECT
    'Legacy Initiative ' || i AS project_name,
    50000.00 + (i * 10000.00) AS budget,
    CURRENT_DATE - (i * 120 || ' days')::INTERVAL AS start_date,
    CURRENT_DATE - (i * 10 || ' days')::INTERVAL AS end_date,
    FALSE AS is_active,
    'Low' AS priority_level
FROM generate_series(1, 4) AS i;

INSERT INTO employee_projects (employee_id, project_id, role_in_project, hours_allocated)
SELECT
    e.employee_id,
    p.project_id,
    CASE WHEN e.employee_id % 5 = 0 THEN 'Project Manager' ELSE 'Software Engineer' END AS role_in_project,
    20.50 AS hours_allocated
FROM employees e
CROSS JOIN projects p
WHERE (e.employee_id + p.project_id) % 6 = 0;

INSERT INTO salaries (employee_id, base_salary, bonus, effective_date, is_current)
SELECT
    e.employee_id,
    45000.00 + (e.salary_grade * 12000.00) AS base_salary,
    CASE WHEN e.performance_rating = 'Exceeds' THEN 5000.00 ELSE 1000.00 END AS bonus,
    e.hire_date AS effective_date,
    TRUE AS is_current
FROM employees e;

INSERT INTO audit_logs (table_name, action_type, old_values, new_values)
VALUES ('departments', 'migration_seed', NULL, '{"count": 10, "status": "completed"}');

INSERT INTO audit_logs (table_name, action_type, old_values, new_values)
VALUES ('employees', 'migration_seed', NULL, '{"count": 50, "status": "completed"}');

INSERT INTO audit_logs (table_name, action_type, old_values, new_values)
VALUES ('projects', 'migration_seed', NULL, '{"count": 12, "status": "completed"}');

GRANT USAGE ON SCHEMA public TO app_admin;
GRANT USAGE ON SCHEMA public TO app_writer;
GRANT USAGE ON SCHEMA public TO app_reader;

GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO app_admin;
GRANT SELECT, INSERT, UPDATE ON ALL TABLES IN SCHEMA public TO app_writer;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO app_reader;

GRANT USAGE, SELECT, UPDATE ON ALL SEQUENCES IN SCHEMA public TO app_admin;
GRANT USAGE, SELECT, UPDATE ON ALL SEQUENCES IN SCHEMA public TO app_writer;
GRANT SELECT ON ALL SEQUENCES IN SCHEMA public TO app_reader;