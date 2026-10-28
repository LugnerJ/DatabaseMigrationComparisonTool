DROP TABLE IF EXISTS employee_projects;
DROP TABLE IF EXISTS salaries;
DROP TABLE IF EXISTS audit_logs;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;

CREATE OR REPLACE FUNCTION public.clean_roles() RETURNS void AS $$
BEGIN
    IF EXISTS (SELECT FROM pg_catalog.pg_roles WHERE rolname = 'reporting_user') THEN
        REVOKE ALL PRIVILEGES ON SCHEMA public FROM reporting_user;
        DROP ROLE reporting_user;
    END IF;
    IF EXISTS (SELECT FROM pg_catalog.pg_roles WHERE rolname = 'application_user') THEN
        REVOKE ALL PRIVILEGES ON SCHEMA public FROM application_user;
        DROP ROLE application_user;
    END IF;
    IF EXISTS (SELECT FROM pg_catalog.pg_roles WHERE rolname = 'admin_user') THEN
        REVOKE ALL PRIVILEGES ON SCHEMA public FROM admin_user;
        DROP ROLE admin_user;
    END IF;
END;
$$ LANGUAGE plpgsql;

SELECT public.clean_roles();
DROP FUNCTION public.clean_roles();

CREATE USER reporting_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER application_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER admin_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    department_name VARCHAR(150) NOT NULL UNIQUE,
    cost_center_code VARCHAR(50) NOT NULL,
    budget NUMERIC(15, 2) NOT NULL CHECK (budget >= 0),
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) NOT NULL UNIQUE,
    phone_number VARCHAR(50),
    hire_date DATE NOT NULL,
    job_title VARCHAR(100) NOT NULL,
    department_id INTEGER NOT NULL REFERENCES departments(department_id) ON DELETE CASCADE,
    performance_rating VARCHAR(20) DEFAULT 'Average' CHECK (performance_rating IN ('Excellent', 'Good', 'Average', 'Poor')),
    is_full_time BOOLEAN DEFAULT TRUE,
    notes TEXT,
    created_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(200) NOT NULL UNIQUE,
    description TEXT,
    start_date DATE NOT NULL,
    end_date DATE,
    estimated_cost NUMERIC(15, 2) CHECK (estimated_cost >= 0),
    actual_cost NUMERIC(15, 2) DEFAULT 0 CHECK (actual_cost >= 0),
    project_status VARCHAR(50) DEFAULT 'Planning' CHECK (project_status IN ('Planning', 'In Progress', 'Completed', 'On Hold', 'Cancelled')),
    created_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employee_projects (
    employee_id INTEGER NOT NULL REFERENCES employees(employee_id) ON DELETE CASCADE,
    project_id INTEGER NOT NULL REFERENCES projects(project_id) ON DELETE CASCADE,
    role_in_project VARCHAR(100) NOT NULL,
    allocated_hours_per_week NUMERIC(5, 2) NOT NULL CHECK (allocated_hours_per_week > 0 AND allocated_hours_per_week <= 168),
    assigned_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (employee_id, project_id)
);

CREATE TABLE salaries (
    salary_id SERIAL PRIMARY KEY,
    employee_id INTEGER NOT NULL REFERENCES employees(employee_id) ON DELETE CASCADE,
    base_salary NUMERIC(12, 2) NOT NULL CHECK (base_salary > 0),
    bonus_percentage NUMERIC(5, 2) DEFAULT 0 CHECK (bonus_percentage >= 0 AND bonus_percentage <= 100),
    currency VARCHAR(3) DEFAULT 'USD',
    effective_date DATE NOT NULL,
    is_current BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE audit_logs (
    log_id SERIAL PRIMARY KEY,
    table_name VARCHAR(100) NOT NULL,
    action_type VARCHAR(10) NOT NULL CHECK (action_type IN ('INSERT', 'UPDATE', 'DELETE')),
    old_values VARCHAR(4000),
    new_values VARCHAR(4000),
    performed_by VARCHAR(100) DEFAULT CURRENT_USER,
    performed_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

ALTER TABLE departments ADD COLUMN description VARCHAR(500);
ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);

INSERT INTO departments (department_name, cost_center_code, budget, description) VALUES
('Engineering', 'ENG-001', 1250000.00, 'Software engineering, system architecture, and cloud operations.'),
('Product Management', 'PM-002', 450000.00, 'Product lifecycle, roadmap definition, and business strategy.'),
('Marketing', 'MKT-003', 300000.00, 'Brand awareness, social media, campaign coordination and digital marketing.'),
('Human Resources', 'HR-004', 150000.00, 'Talent acquisition, internal culture, compensation packages and compliance.'),
('Finance', 'FIN-005', 200000.00, 'Internal corporate accounting, tax preparation, cost allocation, and audit coordination.');

WITH dept_lookup AS (
    SELECT department_id, department_name FROM departments
),
raw_employees AS (
    SELECT 'Alice' AS f, 'Smith' AS l, 'alice.smith@company.com' AS e, 'Engineering' AS d, '2020-01-15'::DATE AS h, 'Senior Software Engineer' AS j, 'Excellent' AS r, TRUE AS ft UNION ALL
    SELECT 'Bob', 'Jones', 'bob.jones@company.com', 'Engineering', '2021-03-22', 'QA Automation Engineer', 'Good', TRUE UNION ALL
    SELECT 'Charlie', 'Brown', 'charlie.brown@company.com', 'Product Management', '2019-11-01', 'Lead Product Manager', 'Excellent', TRUE UNION ALL
    SELECT 'Diana', 'Prince', 'diana.prince@company.com', 'Marketing', '2022-06-10', 'Social Media Strategist', 'Average', TRUE UNION ALL
    SELECT 'Evan', 'Wright', 'evan.wright@company.com', 'Human Resources', '2023-01-15', 'HR Specialist', 'Good', FALSE UNION ALL
    SELECT 'Fiona', 'Gallagher', 'fiona.gallagher@company.com', 'Finance', '2021-08-01', 'Senior Accountant', 'Excellent', TRUE
)
INSERT INTO employees (first_name, last_name, email, hire_date, job_title, department_id, performance_rating, is_full_time)
SELECT r.f, r.l, r.e, r.h, r.j, d.department_id, r.r, r.ft
FROM raw_employees r
JOIN dept_lookup d ON r.d = d.department_name;

INSERT INTO projects (project_name, description, start_date, end_date, estimated_cost, project_status) VALUES
('Cloud Migration Phase 2', 'Migrating legacy on-premises databases to secure cloud infrastructure.', '2023-01-10', '2024-06-30', 500000.00, 'In Progress'),
('NextGen Mobile App', 'Developing a cross-platform mobile application using modern frameworks.', '2023-05-15', '2024-12-31', 350000.00, 'In Progress'),
('Q3 Marketing Campaign', 'Promotional outreach across multiple social media and digital platforms.', '2023-07-01', '2023-09-30', 75000.00, 'Completed'),
('HR Portal Upgrade', 'Self-service dashboard implementation for modern benefits tracking.', '2024-02-01', '2024-08-31', 90000.00, 'Planning');

INSERT INTO employee_projects (employee_id, project_id, role_in_project, allocated_hours_per_week)
SELECT 
    e.employee_id, 
    p.project_id, 
    CASE 
        WHEN e.job_title LIKE '%Senior%' THEN 'Technical Lead'
        WHEN e.job_title LIKE '%Lead%' THEN 'Project Manager'
        WHEN e.job_title LIKE '%QA%' THEN 'Quality Assurance Lead'
        ELSE 'Contributor'
    END,
    CASE 
        WHEN e.is_full_time = TRUE THEN 40.00 
        ELSE 20.00 
    END * 0.50
FROM employees e
CROSS JOIN projects p
WHERE 
    (e.job_title LIKE '%Engineer%' AND p.project_name IN ('Cloud Migration Phase 2', 'NextGen Mobile App')) OR
    (e.job_title LIKE '%Product%' AND p.project_name IN ('Cloud Migration Phase 2', 'NextGen Mobile App')) OR
    (e.job_title LIKE '%Marketing%' AND p.project_name = 'Q3 Marketing Campaign') OR
    (e.job_title LIKE '%HR%' AND p.project_name = 'HR Portal Upgrade');

INSERT INTO salaries (employee_id, base_salary, bonus_percentage, currency, effective_date, is_current)
SELECT 
    e.employee_id,
    CASE 
        WHEN d.department_name = 'Engineering' THEN 95000.00 + (EXTRACT(YEAR FROM AGE(CURRENT_DATE, e.hire_date)) * 5000.00)
        WHEN d.department_name = 'Product Management' THEN 105000.00 + (EXTRACT(YEAR FROM AGE(CURRENT_DATE, e.hire_date)) * 6000.00)
        WHEN d.department_name = 'Marketing' THEN 65000.00 + (EXTRACT(YEAR FROM AGE(CURRENT_DATE, e.hire_date)) * 3000.00)
        WHEN d.department_name = 'Human Resources' THEN 60000.00 + (EXTRACT(YEAR FROM AGE(CURRENT_DATE, e.hire_date)) * 2500.00)
        ELSE 70000.00 + (EXTRACT(YEAR FROM AGE(CURRENT_DATE, e.hire_date)) * 4000.00)
    END AS base_salary,
    CASE 
        WHEN e.performance_rating = 'Excellent' THEN 15.00
        WHEN e.performance_rating = 'Good' THEN 8.00
        WHEN e.performance_rating = 'Average' THEN 3.00
        ELSE 0.00
    END AS bonus_percentage,
    'USD',
    e.hire_date,
    TRUE
FROM employees e
JOIN departments d ON e.department_id = d.department_id;

UPDATE projects p
SET actual_cost = COALESCE(
    (
        SELECT SUM(
            (s.base_salary / 2080.00) * ep.allocated_hours_per_week * 52 * 1.15
        )
        FROM employee_projects ep
        JOIN employees e ON ep.employee_id = e.employee_id
        JOIN salaries s ON e.employee_id = s.employee_id
        WHERE ep.project_id = p.project_id AND s.is_current = TRUE
    ), 0
);

INSERT INTO audit_logs (table_name, action_type, old_values, new_values)
SELECT 
    'projects', 
    'UPDATE', 
    'project_name=' || p.project_name || ', old_actual_cost=0', 
    'project_name=' || p.project_name || ', new_actual_cost=' || ROUND(p.actual_cost, 2)::text
FROM projects p
WHERE p.actual_cost > 0;

UPDATE departments d
SET budget = d.budget * 1.10
WHERE d.department_id IN (
    SELECT DISTINCT e.department_id
    FROM employees e
    WHERE e.performance_rating = 'Excellent'
);

INSERT INTO audit_logs (table_name, action_type, old_values, new_values)
WITH salary_projection AS (
    SELECT 
        e.employee_id,
        e.first_name || ' ' || e.last_name AS full_name,
        d.department_name,
        s.base_salary,
        s.bonus_percentage,
        (s.base_salary * (1 + (s.bonus_percentage / 100.0))) AS total_compensation,
        AVG(s.base_salary * (1 + (s.bonus_percentage / 100.0))) OVER (PARTITION BY d.department_id) AS avg_dept_compensation
    FROM employees e
    JOIN departments d ON e.department_id = d.department_id
    JOIN salaries s ON e.employee_id = s.employee_id
    WHERE s.is_current = TRUE
)
SELECT 
    'salaries',
    'INSERT',
    'Simulation evaluation for department: ' || sp.department_name,
    'Employee: ' || sp.full_name || 
    ' (ID: ' || sp.employee_id::text || ') ' ||
    'Total Comp: ' || sp.total_compensation::text || 
    ' vs Dept Avg Comp: ' || ROUND(sp.avg_dept_compensation, 2)::text || 
    ' - Deviation: ' || ROUND(sp.total_compensation - sp.avg_dept_compensation, 2)::text
FROM salary_projection sp;

GRANT USAGE ON SCHEMA public TO PUBLIC;

GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA public TO admin_user;
GRANT ALL PRIVILEGES ON ALL SEQUENCES IN SCHEMA public TO admin_user;

GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE employees TO application_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE departments TO application_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE projects TO application_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE employee_projects TO application_user;
GRANT SELECT, INSERT, UPDATE ON TABLE salaries TO application_user;
GRANT SELECT, INSERT ON TABLE audit_logs TO application_user;

GRANT USAGE, SELECT ON SEQUENCE employees_employee_id_seq TO application_user;
GRANT USAGE, SELECT ON SEQUENCE departments_department_id_seq TO application_user;
GRANT USAGE, SELECT ON SEQUENCE projects_project_id_seq TO application_user;
GRANT USAGE, SELECT ON SEQUENCE salaries_salary_id_seq TO application_user;
GRANT USAGE, SELECT ON SEQUENCE audit_logs_log_id_seq TO application_user;

GRANT SELECT ON TABLE employees TO reporting_user;
GRANT SELECT ON TABLE departments TO reporting_user;
GRANT SELECT ON TABLE projects TO reporting_user;
GRANT SELECT ON TABLE employee_projects TO reporting_user;
GRANT SELECT ON TABLE salaries TO reporting_user;
GRANT SELECT ON TABLE audit_logs TO reporting_user;