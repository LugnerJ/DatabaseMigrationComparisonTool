DROP TABLE IF EXISTS audit_logs;
DROP TABLE IF EXISTS employee_projects;
DROP TABLE IF EXISTS salaries;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;

DROP USER IF EXISTS app_developer;
DROP USER IF EXISTS app_report_user;
DROP USER IF EXISTS app_read_only;

CREATE USER app_developer WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_report_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_read_only WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(100) NOT NULL UNIQUE,
    code VARCHAR(10) NOT NULL UNIQUE,
    budget NUMERIC(15, 2) NOT NULL DEFAULT 100000.00,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    department_id INTEGER REFERENCES departments(id),
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    hire_date DATE NOT NULL,
    job_title VARCHAR(100) NOT NULL,
    status VARCHAR(20) DEFAULT 'ACTIVE',
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    name VARCHAR(150) NOT NULL,
    description TEXT,
    start_date DATE NOT NULL,
    end_date DATE,
    estimated_budget NUMERIC(15, 2),
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employee_projects (
    employee_id INTEGER REFERENCES employees(id),
    project_id INTEGER REFERENCES projects(id),
    role_in_project VARCHAR(100) DEFAULT 'Contributor',
    hours_allocated NUMERIC(5, 2) DEFAULT 40.00,
    assigned_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (employee_id, project_id)
);

CREATE TABLE salaries (
    id SERIAL PRIMARY KEY,
    employee_id INTEGER REFERENCES employees(id),
    amount NUMERIC(15, 2) NOT NULL,
    effective_date DATE NOT NULL,
    bonus NUMERIC(15, 2) DEFAULT 0.00,
    allowances NUMERIC(15, 2) DEFAULT 0.00,
    deductions NUMERIC(15, 2) DEFAULT 0.00,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE audit_logs (
    id SERIAL PRIMARY KEY,
    table_name VARCHAR(100) NOT NULL,
    action VARCHAR(50) NOT NULL,
    old_values TEXT,
    new_values TEXT,
    performed_by VARCHAR(100) DEFAULT CURRENT_USER,
    performed_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(50);
ALTER TABLE projects ADD COLUMN actual_cost NUMERIC(15, 2) DEFAULT 0.00;

INSERT INTO departments (name, code, budget)
VALUES
(
    'Human Resources',
    'HR',
    (100000.00 * 1.5) + (5000.00 * (SELECT COUNT(*) FROM (VALUES (1), (2), (3)) AS temp))
);

INSERT INTO departments (name, code, budget)
VALUES
(
    'Engineering',
    'ENG',
    (500000.00 * 2.25) - (25000.00 / (SELECT COUNT(*) FROM (VALUES (1), (2)) AS temp))
);

INSERT INTO departments (name, code, budget)
VALUES
(
    'Marketing',
    'MKTG',
    (200000.00 * 1.75) + 12500.25
);

INSERT INTO departments (name, code, budget)
VALUES
(
    'Finance',
    'FIN',
    (300000.00 * 1.10) - 5000.50
);

WITH generated_raw_employees AS (
    SELECT 'John' AS fn, 'Doe' AS ln, 'ENG' AS dep, 'Software Engineer' AS jt, 1200 AS offset_days
    UNION ALL
    SELECT 'Jane' AS fn, 'Smith' AS ln, 'ENG' AS dep, 'Senior Developer' AS jt, 850 AS offset_days
    UNION ALL
    SELECT 'Alice' AS fn, 'Johnson' AS ln, 'HR' AS dep, 'HR Manager' AS jt, 1500 AS offset_days
    UNION ALL
    SELECT 'Bob' AS fn, 'Brown' AS ln, 'MKTG' AS dep, 'Marketing Specialist' AS jt, 300 AS offset_days
    UNION ALL
    SELECT 'Charlie' AS fn, 'Davis' AS ln, 'FIN' AS dep, 'Financial Analyst' AS jt, 500 AS offset_days
    UNION ALL
    SELECT 'Eva' AS fn, 'White' AS ln, 'ENG' AS dep, 'Junior QA' AS jt, 100 AS offset_days
),
matched_departments AS (
    SELECT
        gre.fn,
        gre.ln,
        gre.jt,
        gre.offset_days,
        d.id AS dept_id,
        d.code AS dept_code
    FROM generated_raw_employees gre
    JOIN departments d ON d.code = gre.dep
)
INSERT INTO employees (department_id, first_name, last_name, email, hire_date, job_title, status)
SELECT
    md.dept_id,
    md.fn,
    md.ln,
    LOWER(md.fn) || '.' || LOWER(md.ln) || '@company_' || LOWER(md.dept_code) || '.org',
    CURRENT_DATE - (md.offset_days * INTERVAL '1 day'),
    md.jt,
    CASE
        WHEN md.offset_days > 1000 THEN 'SENIOR'
        WHEN md.offset_days > 500 THEN 'MID_LEVEL'
        ELSE 'JUNIOR'
    END
FROM matched_departments md;

WITH salary_calculations AS (
    SELECT
        e.id AS emp_id,
        e.job_title,
        EXTRACT(YEAR FROM AGE(CURRENT_DATE, e.hire_date)) AS years_exp,
        CASE
            WHEN e.job_title = 'Senior Developer' THEN 95000.00
            WHEN e.job_title = 'Software Engineer' THEN 75000.00
            WHEN e.job_title = 'HR Manager' THEN 80000.00
            WHEN e.job_title = 'Marketing Specialist' THEN 60000.00
            WHEN e.job_title = 'Financial Analyst' THEN 70000.00
            ELSE 45000.00
        END AS base_salary
    FROM employees e
)
INSERT INTO salaries (employee_id, amount, effective_date, bonus, allowances, deductions)
SELECT
    sc.emp_id,
    sc.base_salary + (sc.years_exp * 2000.00),
    CURRENT_DATE - INTERVAL '365 days',
    CASE
        WHEN sc.years_exp > 3 THEN 15000.00
        WHEN sc.years_exp > 1 THEN 8000.00
        ELSE 3000.00
    END,
    2500.00,
    (sc.base_salary * 0.05)
FROM salary_calculations sc;

INSERT INTO projects (name, description, start_date, end_date, estimated_budget)
VALUES
(
    'Enterprise ERP Migration',
    'Comprehensive core systems migration program targeting higher operational velocity and structural synergy',
    CURRENT_DATE - INTERVAL '180 days',
    CURRENT_DATE + INTERVAL '180 days',
    (50000.00 * 5)
),
(
    'NextGen Mobile App',
    'Flagship mobile interface focusing on modular architecture, offline synchronization, and rapid responsive actions',
    CURRENT_DATE - INTERVAL '90 days',
    CURRENT_DATE + INTERVAL '90 days',
    (25000.00 * 6)
),
(
    'Global Marketing Campaign 2024',
    'Omni-channel brand amplification program executing across multi-regional consumer pools',
    CURRENT_DATE - INTERVAL '30 days',
    CURRENT_DATE + INTERVAL '120 days',
    (15000.00 * 5)
);

WITH assignment_rules AS (
    SELECT
        e.id AS emp_id,
        e.job_title,
        p.id AS proj_id,
        p.name AS proj_name
    FROM employees e
    CROSS JOIN projects p
)
INSERT INTO employee_projects (employee_id, project_id, role_in_project, hours_allocated)
SELECT
    ar.emp_id,
    ar.proj_id,
    CASE
        WHEN ar.job_title = 'Senior Developer' AND ar.proj_name = 'Enterprise ERP Migration' THEN 'Principal Architect'
        WHEN ar.job_title = 'Senior Developer' AND ar.proj_name = 'NextGen Mobile App' THEN 'Tech Lead'
        WHEN ar.job_title = 'Software Engineer' THEN 'Fullstack Developer'
        WHEN ar.job_title = 'Junior QA' THEN 'Quality Engineer'
        WHEN ar.job_title = 'HR Manager' THEN 'Resource Allocator'
        ELSE 'Contributor'
    END,
    CASE
        WHEN ar.job_title = 'Senior Developer' THEN 35.00
        WHEN ar.job_title = 'Software Engineer' THEN 40.00
        ELSE 20.00
    END
FROM assignment_rules ar
WHERE
    (ar.proj_name = 'Enterprise ERP Migration' AND ar.job_title IN ('Software Engineer', 'Senior Developer', 'HR Manager'))
    OR
    (ar.proj_name = 'NextGen Mobile App' AND ar.job_title IN ('Senior Developer', 'Junior QA'))
    OR
    (ar.proj_name = 'Global Marketing Campaign 2024' AND ar.job_title IN ('Marketing Specialist', 'Financial Analyst'));

INSERT INTO audit_logs (table_name, action, old_values, new_values)
SELECT
    'employees',
    'INITIAL_MIGRATION',
    '{}',
    'Initialized employee: ' || first_name || ' ' || last_name || ' with job title: ' || job_title || ' and email: ' || email
FROM employees;

REVOKE ALL ON TABLE departments FROM PUBLIC;
REVOKE ALL ON TABLE employees FROM PUBLIC;
REVOKE ALL ON TABLE projects FROM PUBLIC;
REVOKE ALL ON TABLE employee_projects FROM PUBLIC;
REVOKE ALL ON TABLE salaries FROM PUBLIC;
REVOKE ALL ON TABLE audit_logs FROM PUBLIC;

GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE departments TO app_developer;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE employees TO app_developer;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE projects TO app_developer;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE employee_projects TO app_developer;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE salaries TO app_developer;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE audit_logs TO app_developer;

GRANT SELECT ON TABLE departments TO app_report_user;
GRANT SELECT ON TABLE employees TO app_report_user;
GRANT SELECT ON TABLE projects TO app_report_user;
GRANT SELECT ON TABLE salaries TO app_report_user;

GRANT SELECT ON TABLE departments TO app_read_only;
GRANT SELECT ON TABLE employees TO app_read_only;
GRANT SELECT ON TABLE projects TO app_read_only;
GRANT SELECT ON TABLE employee_projects TO app_read_only;