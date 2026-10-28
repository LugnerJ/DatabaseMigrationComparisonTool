DROP TABLE IF EXISTS audit_logs;
DROP TABLE IF EXISTS salaries;
DROP TABLE IF EXISTS employee_projects;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;

DROP USER IF EXISTS migration_admin;
DROP USER IF EXISTS migration_app_user;
DROP USER IF EXISTS migration_read_only;

CREATE USER migration_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER migration_app_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER migration_read_only WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    department_name VARCHAR(100) NOT NULL UNIQUE,
    cost_center VARCHAR(50) NOT NULL,
    budget NUMERIC(15, 2) NOT NULL DEFAULT 0.00,
    is_active BOOLEAN NOT NULL DEFAULT TRUE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) NOT NULL UNIQUE,
    phone_number VARCHAR(20),
    hire_date DATE NOT NULL,
    job_title VARCHAR(100) NOT NULL,
    department_id INTEGER REFERENCES departments(department_id) ON DELETE CASCADE,
    is_active BOOLEAN NOT NULL DEFAULT TRUE,
    meta_data JSONB,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(150) NOT NULL UNIQUE,
    description TEXT,
    start_date DATE NOT NULL,
    end_date DATE,
    status VARCHAR(50) NOT NULL DEFAULT 'Planning',
    estimated_budget NUMERIC(15, 2) NOT NULL DEFAULT 0.00,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employee_projects (
    employee_id INTEGER REFERENCES employees(employee_id) ON DELETE CASCADE,
    project_id INTEGER REFERENCES projects(project_id) ON DELETE CASCADE,
    role_on_project VARCHAR(100) NOT NULL,
    hours_allocated NUMERIC(5, 2) DEFAULT 0.00,
    assigned_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (employee_id, project_id)
);

CREATE TABLE salaries (
    salary_id SERIAL PRIMARY KEY,
    employee_id INTEGER REFERENCES employees(employee_id) ON DELETE CASCADE,
    base_salary NUMERIC(12, 2) NOT NULL,
    bonus NUMERIC(12, 2) DEFAULT 0.00,
    effective_date DATE NOT NULL,
    is_current BOOLEAN NOT NULL DEFAULT TRUE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE audit_logs (
    log_id SERIAL PRIMARY KEY,
    table_name VARCHAR(100) NOT NULL,
    operation_type VARCHAR(10) NOT NULL,
    record_id INTEGER NOT NULL,
    old_values JSONB,
    new_values JSONB,
    performed_by VARCHAR(100) DEFAULT CURRENT_USER,
    performed_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

INSERT INTO departments (department_name, cost_center, budget, is_active) VALUES
('Engineering', 'ENG-001', 1500000.00, TRUE),
('Marketing', 'MKT-002', 500000.00, TRUE),
('Human Resources', 'HR-003', 250000.00, TRUE),
('Finance', 'FIN-004', 400000.00, TRUE),
('Research and Development', 'RD-005', 800000.00, TRUE);

INSERT INTO employees (first_name, last_name, email, phone_number, hire_date, job_title, department_id, is_active, meta_data) VALUES
('John', 'Doe', 'john.doe@company.com', '555-0101', '2020-01-15', 'Principal Engineer', 1, TRUE, '{"skills": ["Go", "PostgreSQL", "Kubernetes"], "languages": ["English"]}'::jsonb),
('Jane', 'Smith', 'jane.smith@company.com', '555-0102', '2021-03-10', 'Senior Marketing Manager', 2, TRUE, '{"skills": ["SEO", "AdWords", "Branding"], "languages": ["English", "Spanish"]}'::jsonb),
('Robert', 'Johnson', 'robert.johnson@company.com', '555-0103', '2019-06-01', 'HR Director', 3, TRUE, '{"skills": ["Recruitment", "Conflict Resolution"], "languages": ["English"]}'::jsonb),
('Emily', 'Davis', 'emily.davis@company.com', '555-0104', '2022-08-22', 'Financial Analyst', 4, TRUE, '{"skills": ["Excel", "Forecasting", "SAP"], "languages": ["English", "French"]}'::jsonb),
('Michael', 'Brown', 'michael.brown@company.com', '555-0105', '2023-01-05', 'Software Engineer', 1, TRUE, '{"skills": ["Python", "React", "Docker"], "languages": ["English"]}'::jsonb),
('Alice', 'Wilson', 'alice.wilson@company.com', '555-0106', '2021-11-15', 'R&D Researcher', 5, TRUE, '{"skills": ["Machine Learning", "Data Science"], "languages": ["English", "German"]}'::jsonb);

INSERT INTO projects (project_name, description, start_date, end_date, status, estimated_budget) VALUES
('Project Apollo', 'Next-generation cloud architecture development', '2023-02-01', '2024-06-30', 'In Progress', 750000.00),
('Project Aurora', 'Global rebranding campaign', '2023-05-15', '2023-12-31', 'Completed', 150000.00),
('Project Phoenix', 'Automating financial auditing tools', '2024-01-10', '2024-12-31', 'Planning', 300000.00),
('Project Titan', 'Quantum computing research initiatives', '2023-09-01', NULL, 'In Progress', 500000.00);

INSERT INTO employee_projects (employee_id, project_id, role_on_project, hours_allocated) VALUES
(1, 1, 'Lead Architect', 30.00),
(5, 1, 'Full Stack Developer', 40.00),
(2, 2, 'Campaign Coordinator', 25.00),
(4, 3, 'Lead Auditor', 20.00),
(6, 4, 'Primary Investigator', 40.00),
(1, 4, 'Consulting Systems Engineer', 10.00);

INSERT INTO salaries (employee_id, base_salary, bonus, effective_date, is_current) VALUES
(1, 130000.00, 15000.00, '2020-01-15', FALSE),
(1, 145000.00, 20000.00, '2022-01-15', TRUE),
(2, 95000.00, 8000.00, '2021-03-10', TRUE),
(3, 110000.00, 10000.00, '2019-06-01', TRUE),
(4, 85000.00, 5000.00, '2022-08-22', TRUE),
(5, 90000.00, 7000.00, '2023-01-05', TRUE),
(6, 120000.00, 12000.00, '2021-11-15', TRUE);

ALTER TABLE departments ADD COLUMN last_audited TIMESTAMP WITH TIME ZONE;

WITH dep_audit AS (
    SELECT department_id, MAX(created_at) as max_date
    FROM employees
    GROUP BY department_id
)
UPDATE departments d
SET last_audited = da.max_date
FROM dep_audit da
WHERE d.department_id = da.department_id;

INSERT INTO audit_logs (table_name, operation_type, record_id, old_values, new_values)
WITH employee_stats AS (
    SELECT
        e.employee_id,
        e.first_name || ' ' || e.last_name AS full_name,
        d.department_name,
        s.base_salary,
        COALESCE(s.bonus, 0.00) AS bonus,
        SUM(ep.hours_allocated) OVER (PARTITION BY e.employee_id) AS total_project_hours,
        COUNT(ep.project_id) OVER (PARTITION BY e.employee_id) AS total_projects,
        AVG(s.base_salary) OVER (PARTITION BY e.department_id) AS avg_dept_salary
    FROM employees e
    INNER JOIN departments d ON e.department_id = d.department_id
    LEFT JOIN salaries s ON e.employee_id = s.employee_id AND s.is_current = TRUE
    LEFT JOIN employee_projects ep ON e.employee_id = ep.employee_id
)
SELECT
    'employees' AS table_name,
    'ANALYZE' AS operation_type,
    es.employee_id AS record_id,
    NULL AS old_values,
    ('{"full_name": "' || es.full_name ||
     '", "department": "' || es.department_name ||
     '", "salary": ' || es.base_salary::text ||
     ', "total_projects": ' || es.total_projects::text ||
     ', "allocated_hours": ' || COALESCE(es.total_project_hours, 0.00)::text ||
     ', "dept_avg_salary": ' || ROUND(es.avg_dept_salary, 2)::text || '}')::jsonb AS new_values
FROM employee_stats es;

REVOKE ALL ON SCHEMA public FROM PUBLIC;

GRANT USAGE ON SCHEMA public TO migration_admin;
GRANT USAGE ON SCHEMA public TO migration_app_user;
GRANT USAGE ON SCHEMA public TO migration_read_only;

GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA public TO migration_admin;
GRANT ALL PRIVILEGES ON ALL SEQUENCES IN SCHEMA public TO migration_admin;

GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE departments TO migration_app_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE employees TO migration_app_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE projects TO migration_app_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE employee_projects TO migration_app_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE salaries TO migration_app_user;
GRANT SELECT, INSERT ON TABLE audit_logs TO migration_app_user;

GRANT USAGE, SELECT, UPDATE ON ALL SEQUENCES IN SCHEMA public TO migration_app_user;

GRANT SELECT ON TABLE departments TO migration_read_only;
GRANT SELECT ON TABLE employees TO migration_read_only;
GRANT SELECT ON TABLE projects TO migration_read_only;
GRANT SELECT ON TABLE employee_projects TO migration_read_only;
GRANT SELECT ON TABLE salaries TO migration_read_only;
GRANT SELECT ON TABLE audit_logs TO migration_read_only;