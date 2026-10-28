DROP VIEW IF EXISTS employee_financial_summary;
DROP VIEW IF EXISTS project_allocation_details;

DROP TABLE IF EXISTS salaries_history;
DROP TABLE IF EXISTS employee_projects;
DROP TABLE IF EXISTS audit_logs;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;

DROP ROLE IF EXISTS app_developer;
DROP ROLE IF EXISTS reporting_analyst;
DROP ROLE IF EXISTS audit_inspector;

CREATE ROLE app_developer WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE reporting_analyst WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE audit_inspector WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE departments (
    dept_id INT NOT NULL,
    dept_name VARCHAR(150) NOT NULL,
    manager_name VARCHAR(100),
    budget NUMERIC(15, 2) NOT NULL,
    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT pk_departments PRIMARY KEY (dept_id)
);

CREATE TABLE employees (
    emp_id INT NOT NULL,
    dept_id INT,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) NOT NULL,
    salary NUMERIC(12, 2) NOT NULL,
    hire_date DATE NOT NULL,
    CONSTRAINT pk_employees PRIMARY KEY (emp_id),
    CONSTRAINT fk_employees_departments FOREIGN KEY (dept_id) REFERENCES departments(dept_id),
    CONSTRAINT uq_employees_email UNIQUE (email)
);

CREATE TABLE projects (
    project_id INT NOT NULL,
    project_name VARCHAR(150) NOT NULL,
    budget NUMERIC(15, 2) NOT NULL,
    start_date DATE NOT NULL,
    end_date DATE,
    CONSTRAINT pk_projects PRIMARY KEY (project_id)
);

CREATE TABLE employee_projects (
    emp_id INT NOT NULL,
    project_id INT NOT NULL,
    allocation_percentage INT NOT NULL,
    role_description VARCHAR(255),
    CONSTRAINT pk_employee_projects PRIMARY KEY (emp_id, project_id),
    CONSTRAINT fk_emp_proj_employee FOREIGN KEY (emp_id) REFERENCES employees(emp_id),
    CONSTRAINT fk_emp_proj_project FOREIGN KEY (project_id) REFERENCES projects(project_id)
);

CREATE TABLE salaries_history (
    history_id INT NOT NULL,
    emp_id INT NOT NULL,
    old_salary NUMERIC(12, 2) NOT NULL,
    new_salary NUMERIC(12, 2) NOT NULL,
    change_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    approved_by VARCHAR(100),
    CONSTRAINT pk_salaries_history PRIMARY KEY (history_id),
    CONSTRAINT fk_salaries_history_employee FOREIGN KEY (emp_id) REFERENCES employees(emp_id)
);

CREATE TABLE audit_logs (
    log_id INT NOT NULL,
    action_type VARCHAR(50) NOT NULL,
    table_name VARCHAR(100) NOT NULL,
    record_id INT NOT NULL,
    action_timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    performed_by VARCHAR(100),
    payload_json JSONB,
    CONSTRAINT pk_audit_logs PRIMARY KEY (log_id)
);

INSERT INTO departments (dept_id, dept_name, manager_name, budget)
VALUES 
(1, 'Engineering & Architecture', 'Alice Smith', 500000.00 + (12500.50 * 4)),
(2, 'Sales & Global Marketing', 'Bob Jones', (1000000.00 / 2) - 50000.00),
(3, 'Human Resources & Talent', 'Charlie Brown', 150000.00 + (5000.00 * 2)),
(4, 'Finance & Corporate Compliance', 'Diana Prince', 300000.00 + 75000.00),
(5, 'Research, Innovation and Development', 'Evan Wright', 800000.00 - (15000.00 * 10));

INSERT INTO employees (emp_id, dept_id, first_name, last_name, email, salary, hire_date)
VALUES
(101, 1, 'John', 'Doe', LOWER('John') || '.' || LOWER('Doe') || '@enterprise-corp.com', 85000.00 + (1500 * 2), '2020-01-15'::DATE),
(102, 1, 'Jane', 'Miller', LOWER('Jane') || '.' || LOWER('Miller') || '@enterprise-corp.com', 95000.00 - (500 * 3), '2019-03-22'::DATE),
(103, 2, 'Michael', 'Johnson', LOWER('Michael') || '.' || LOWER('Johnson') || '@enterprise-corp.com', 75000.00 + (250 * 10), '2021-06-01'::DATE),
(104, 3, 'Sarah', 'Connor', LOWER('Sarah') || '.' || LOWER('Connor') || '@enterprise-corp.com', 65000.00 + 1200.50, '2018-11-12'::DATE),
(105, 4, 'David', 'Clark', LOWER('David') || '.' || LOWER('Clark') || '@enterprise-corp.com', 110000.00 - 5000.00, '2017-05-30'::DATE),
(106, 5, 'Elena', 'Rostova', LOWER('Elena') || '.' || LOWER('Rostova') || '@enterprise-corp.com', 120000.00 + (1000 * 5), '2022-02-10'::DATE);

INSERT INTO projects (project_id, project_name, budget, start_date, end_date)
VALUES
(501, 'Project Titan - Cloud Migration', 250000.00, '2023-01-01'::DATE, '2023-12-31'::DATE),
(502, 'Project Apollo - Marketing Overhaul', 120000.00, '2023-03-15'::DATE, NULL),
(503, 'Project Hermes - Logistics Platform', 180000.00, '2023-06-01'::DATE, '2024-06-01'::DATE),
(504, 'Project Athena - R&D Next-Gen AI', 450000.00, '2023-09-01'::DATE, NULL);

INSERT INTO employee_projects (emp_id, project_id, allocation_percentage, role_description)
VALUES
(101, 501, 60, 'Lead Architect for Cloud Solutions'),
(101, 503, 40, 'Support Developer for Integration'),
(102, 501, 100, 'Senior DevOps Engineer and Release Manager'),
(103, 502, 80, 'Campaign Strategist and Analytics Lead'),
(105, 503, 50, 'Financial Auditor & Cost Controller'),
(106, 504, 100, 'Principal AI Research Scientist');

INSERT INTO salaries_history (history_id, emp_id, old_salary, new_salary, change_date, approved_by)
VALUES
(1, 101, 80000.00, 88000.00, '2021-01-15 09:00:00'::TIMESTAMP, 'Alice Smith'),
(2, 102, 90000.00, 93500.00, '2020-03-22 10:30:00'::TIMESTAMP, 'Alice Smith'),
(3, 103, 70000.00, 77500.00, '2022-06-01 11:15:00'::TIMESTAMP, 'Bob Jones'),
(4, 105, 100000.00, 105000.00, '2019-05-30 08:00:00'::TIMESTAMP, 'Diana Prince');

INSERT INTO audit_logs (log_id, action_type, table_name, record_id, action_timestamp, performed_by, payload_json)
VALUES
(1, 'INSERT', 'departments', 1, '2023-01-01 08:00:00'::TIMESTAMP, 'system_migration', '{"dept_name": "Engineering & Architecture", "budget": 550002.00}'::jsonb),
(2, 'INSERT', 'employees', 101, '2023-01-01 08:30:00'::TIMESTAMP, 'system_migration', '{"first_name": "John", "last_name": "Doe", "email": "john.doe@enterprise-corp.com"}'::jsonb),
(3, 'UPDATE', 'employees', 101, '2023-06-15 14:22:11'::TIMESTAMP, 'hr_admin', '{"salary_adjustment": "standard cost of living alignment"}'::jsonb);

CREATE VIEW employee_financial_summary AS
SELECT 
    e.emp_id,
    UPPER(e.last_name || ', ' || e.first_name) AS employee_full_name,
    d.dept_name,
    e.salary AS current_salary,
    COALESCE(
        (SELECT MAX(sh.new_salary) - MIN(sh.old_salary) 
         FROM salaries_history sh 
         WHERE sh.emp_id = e.emp_id), 
        0.00
    ) AS total_career_growth,
    ROUND(
        (e.salary / d.budget) * 100, 
        2
    ) AS salary_percentage_of_department_budget,
    CASE 
        WHEN e.salary >= 100000.00 THEN 'Tier 1 - Executive'
        WHEN e.salary >= 80000.00 AND e.salary < 100000.00 THEN 'Tier 2 - Senior Professional'
        ELSE 'Tier 3 - Professional / Associate'
    END AS compensation_tier
FROM employees e
INNER JOIN departments d ON e.dept_id = d.dept_id;

CREATE VIEW project_allocation_details AS
SELECT 
    p.project_id,
    p.project_name,
    p.budget AS total_project_budget,
    COUNT(ep.emp_id) AS total_allocated_staff,
    SUM(ep.allocation_percentage) AS total_allocation_percentage,
    COALESCE(
        SUM(e.salary * (ep.allocation_percentage::NUMERIC / 100.00)), 
        0.00
    ) AS aggregated_pro_rated_salary_cost,
    ROUND(
        p.budget - COALESCE(SUM(e.salary * (ep.allocation_percentage::NUMERIC / 100.00)), 0.00), 
        2
    ) AS remaining_budget_headroom,
    STRING_AGG(e.first_name || ' ' || e.last_name || ' (' || ep.allocation_percentage || '%)', ', ') AS team_roster
FROM projects p
LEFT JOIN employee_projects ep ON p.project_id = ep.project_id
LEFT JOIN employees e ON ep.emp_id = e.emp_id
GROUP BY p.project_id, p.project_name, p.budget;

GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE departments TO app_developer;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE employees TO app_developer;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE projects TO app_developer;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE employee_projects TO app_developer;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE salaries_history TO app_developer;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE audit_logs TO app_developer;

GRANT SELECT ON TABLE employee_financial_summary TO reporting_analyst;
GRANT SELECT ON TABLE project_allocation_details TO reporting_analyst;

GRANT SELECT ON TABLE audit_logs TO audit_inspector;

UPDATE departments
SET budget = budget * 1.05
WHERE dept_id IN (
    SELECT dept_id 
    FROM employees 
    GROUP BY dept_id 
    HAVING AVG(salary) > 80000.00
);

UPDATE projects
SET budget = budget + (
    SELECT COALESCE(SUM(salary * 0.10), 0.00)
    FROM employees e
    JOIN employee_projects ep ON e.emp_id = ep.emp_id
    WHERE ep.project_id = projects.project_id
)
WHERE project_id IN (
    SELECT DISTINCT project_id 
    FROM employee_projects
);