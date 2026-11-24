DROP VIEW IF EXISTS employee_summary_view;
DROP VIEW IF EXISTS department_financial_view;

ALTER TABLE IF EXISTS employee_projects DROP CONSTRAINT IF EXISTS fk_ep_employee;
ALTER TABLE IF EXISTS employee_projects DROP CONSTRAINT IF EXISTS employee_projects_employee_id_fkey;
ALTER TABLE IF EXISTS employee_projects DROP CONSTRAINT IF EXISTS fk_ep_project;
ALTER TABLE IF EXISTS employee_projects DROP CONSTRAINT IF EXISTS employee_projects_project_id_fkey;
ALTER TABLE IF EXISTS financial_records DROP CONSTRAINT IF EXISTS fk_fr_department;
ALTER TABLE IF EXISTS financial_records DROP CONSTRAINT IF EXISTS financial_records_department_id_fkey;
ALTER TABLE IF EXISTS departments DROP CONSTRAINT IF EXISTS fk_departments_manager;
ALTER TABLE IF EXISTS employees DROP CONSTRAINT IF EXISTS fk_department;
ALTER TABLE IF EXISTS employees DROP CONSTRAINT IF EXISTS employees_department_id_fkey;

DROP TABLE IF EXISTS employee_projects;
DROP TABLE IF EXISTS financial_records;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS projects;

DROP USER IF EXISTS reporting_user;
DROP USER IF EXISTS admin_user;
DROP USER IF EXISTS finance_user;

CREATE USER reporting_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER admin_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER finance_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE departments (
    department_id INT PRIMARY KEY,
    department_name VARCHAR(150) NOT NULL UNIQUE,
    budget NUMERIC(15, 2) NOT NULL CHECK (budget > 0.00),
    created_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    employee_id INT PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) NOT NULL UNIQUE,
    hire_date DATE NOT NULL,
    job_title VARCHAR(100) NOT NULL,
    salary NUMERIC(12, 2) NOT NULL CHECK (salary > 10000.00),
    department_id INT,
    is_active BOOLEAN DEFAULT TRUE,
    performance_score INT CHECK (performance_score >= 1 AND performance_score <= 5),
    extra_benefits JSONB,
    CONSTRAINT fk_department FOREIGN KEY (department_id) REFERENCES departments(department_id)
);

CREATE TABLE projects (
    project_id INT PRIMARY KEY,
    project_name VARCHAR(200) NOT NULL,
    start_date DATE NOT NULL,
    end_date DATE,
    estimated_cost NUMERIC(15, 2) NOT NULL,
    actual_cost NUMERIC(15, 2) DEFAULT 0.00,
    status VARCHAR(50) DEFAULT 'PLANNING' CHECK (status IN ('PLANNING', 'ACTIVE', 'COMPLETED', 'ON_HOLD', 'CANCELLED')),
    CONSTRAINT chk_dates CHECK (end_date IS NULL OR end_date >= start_date)
);

CREATE TABLE employee_projects (
    employee_id INT,
    project_id INT,
    role_assigned VARCHAR(100) NOT NULL,
    hours_allocated NUMERIC(5, 2) CHECK (hours_allocated > 0.0),
    assigned_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (employee_id, project_id),
    CONSTRAINT fk_ep_employee FOREIGN KEY (employee_id) REFERENCES employees(employee_id),
    CONSTRAINT fk_ep_project FOREIGN KEY (project_id) REFERENCES projects(project_id)
);

CREATE TABLE financial_records (
    record_id INT PRIMARY KEY,
    department_id INT,
    fiscal_year INT NOT NULL CHECK (fiscal_year >= 2000 AND fiscal_year <= 2100),
    quarter INT NOT NULL CHECK (quarter >= 1 AND quarter <= 4),
    revenue NUMERIC(15, 2) DEFAULT 0.00,
    expenses NUMERIC(15, 2) DEFAULT 0.00,
    net_profit NUMERIC(15, 2) DEFAULT 0.00,
    audit_status VARCHAR(50) DEFAULT 'PENDING' CHECK (audit_status IN ('PENDING', 'APPROVED', 'REJECTED')),
    notes TEXT,
    metadata JSONB,
    CONSTRAINT fk_fr_department FOREIGN KEY (department_id) REFERENCES departments(department_id)
);

ALTER TABLE departments ADD COLUMN manager_id INT;
ALTER TABLE departments ADD CONSTRAINT fk_departments_manager FOREIGN KEY (manager_id) REFERENCES employees(employee_id);

CREATE VIEW employee_summary_view AS
SELECT 
    e.employee_id,
    e.first_name || ' ' || e.last_name AS full_name,
    e.email,
    e.job_title,
    e.salary,
    d.department_name,
    d.budget AS dept_budget,
    (SELECT COUNT(*) FROM employee_projects ep WHERE ep.employee_id = e.employee_id) AS active_projects_count,
    CASE 
        WHEN e.performance_score = 5 THEN 'Excellent'
        WHEN e.performance_score = 4 THEN 'Very Good'
        WHEN e.performance_score = 3 THEN 'Good'
        WHEN e.performance_score = 2 THEN 'Needs Improvement'
        WHEN e.performance_score = 1 THEN 'Unsatisfactory'
        ELSE 'Not Evaluated'
    END AS performance_rating,
    (e.salary * 12) + COALESCE((
        SELECT SUM(p.estimated_cost * 0.01) 
        FROM projects p 
        JOIN employee_projects ep ON ep.project_id = p.project_id 
        WHERE ep.employee_id = e.employee_id
    ), 0.00) AS estimated_annual_cost_to_company,
    EXTRACT(YEAR FROM AGE(CURRENT_DATE, e.hire_date)) * 12 + EXTRACT(MONTH FROM AGE(CURRENT_DATE, e.hire_date)) AS tenure_in_months
FROM employees e
LEFT JOIN departments d ON e.department_id = d.department_id;

CREATE VIEW department_financial_view AS
SELECT 
    d.department_id,
    d.department_name,
    d.budget,
    COALESCE(SUM(fr.revenue), 0.00) AS total_revenue,
    COALESCE(SUM(fr.expenses), 0.00) AS total_expenses,
    COALESCE(SUM(fr.revenue - fr.expenses), 0.00) AS net_operating_income,
    CASE 
        WHEN d.budget > 0 THEN (COALESCE(SUM(fr.expenses), 0.00) / d.budget) * 100 
        ELSE 0.00 
    END AS budget_utilization_percentage,
    (
        SELECT COUNT(DISTINCT ep.employee_id)
        FROM employee_projects ep
        JOIN employees emp ON ep.employee_id = emp.employee_id
        WHERE emp.department_id = d.department_id
    ) AS staff_on_projects
FROM departments d
LEFT JOIN financial_records fr ON d.department_id = fr.department_id
GROUP BY d.department_id, d.department_name, d.budget;

INSERT INTO departments (department_id, department_name, budget) VALUES
(1, 'Engineering and Core Infrastructure Services', 1500000.00),
(2, 'Human Resources and Talent Acquisition', 350000.00),
(3, 'Corporate Finance, Tax and Auditing', 500000.00),
(4, 'Marketing, Public Relations and Sales', 750000.00);

INSERT INTO employees (employee_id, first_name, last_name, email, hire_date, job_title, salary, department_id, performance_score, extra_benefits) VALUES
(101, 'Alexander', 'Hamilton', 'a.hamilton@corporate.com', '2020-01-15', 'Principal Software Architect', 145000.00, 1, 5, '{"health_tier": "gold", "commuter_stipend": true}'::jsonb),
(102, 'Elizabeth', 'Schuyler', 'e.schuyler@corporate.com', '2021-03-22', 'Senior HR Specialist', 65000.00, 2, 4, '{"health_tier": "silver", "gym_membership": true}'::jsonb),
(103, 'Angelica', 'Church', 'a.church@corporate.com', '2019-07-10', 'Chief Financial Analyst', 120000.00, 3, 5, '{"health_tier": "gold", "parking_pass": true}'::jsonb),
(104, 'John', 'Laurens', 'j.laurens@corporate.com', '2022-11-01', 'DevOps Engineer', 95000.00, 1, 3, '{"health_tier": "silver"}'::jsonb),
(105, 'Marquis', 'Lafayette', 'm.lafayette@corporate.com', '2018-05-14', 'VP of Marketing Services', 135000.00, 4, 4, '{"health_tier": "gold", "remote_allowance": true}'::jsonb);

UPDATE departments SET manager_id = 101 WHERE department_id = 1;
UPDATE departments SET manager_id = 102 WHERE department_id = 2;
UPDATE departments SET manager_id = 103 WHERE department_id = 3;
UPDATE departments SET manager_id = 105 WHERE department_id = 4;

INSERT INTO projects (project_id, project_name, start_date, end_date, estimated_cost, actual_cost, status) VALUES
(501, 'NextGen Enterprise Cloud Platform Migration', '2023-01-10', '2024-06-30', 850000.00, 720000.00, 'ACTIVE'),
(502, 'Automated Recruitment and Onboarding Pipeline', '2023-03-01', '2023-09-15', 120000.00, 115000.00, 'COMPLETED'),
(503, 'Global Financial Audit and Tax Alignment 2024', '2024-01-01', NULL, 250000.00, 45000.00, 'ACTIVE'),
(504, 'Direct-to-Consumer Digital Ad Campaign V3', '2023-08-15', '2023-12-20', 300000.00, 310000.00, 'COMPLETED');

INSERT INTO employee_projects (employee_id, project_id, role_assigned, hours_allocated) VALUES
(101, 501, 'Lead Architect and Infrastructure Coordinator', 40.0),
(104, 501, 'Senior Cloud and DevOps Deployer', 35.0),
(102, 502, 'HR Coordinator and Stakeholder Manager', 20.0),
(103, 503, 'Principal Internal Auditor and Reporter', 30.0),
(105, 504, 'Campaign Director and Creative Lead', 25.0);

INSERT INTO financial_records (record_id, department_id, fiscal_year, quarter, revenue, expenses, net_profit, audit_status, notes, metadata) VALUES
(901, 1, 2023, 1, 0.00, 350000.00, -350000.00, 'APPROVED', 'Heavy upfront cloud hosting cost allocations', '{"auditor_id": 103}'::jsonb),
(902, 1, 2023, 2, 0.00, 320000.00, -320000.00, 'APPROVED', 'Standard developer salary and operational cost', '{"auditor_id": 103}'::jsonb),
(903, 3, 2023, 1, 1200000.00, 100000.00, 1100000.00, 'APPROVED', 'Licensing fees collected corporate wide', '{"auditor_id": 103}'::jsonb),
(904, 4, 2023, 3, 950000.00, 250000.00, 700000.00, 'APPROVED', 'Q3 Direct marketing sales and conversions', '{"auditor_id": 103}'::jsonb),
(905, 4, 2023, 4, 1100000.00, 400000.00, 700000.00, 'PENDING', 'Pending final validation of Q4 sales commissions', '{"auditor_id": null}'::jsonb);

REVOKE ALL ON ALL TABLES IN SCHEMA public FROM public;

GRANT ALL PRIVILEGES ON TABLE departments TO admin_user;
GRANT ALL PRIVILEGES ON TABLE employees TO admin_user;
GRANT ALL PRIVILEGES ON TABLE projects TO admin_user;
GRANT ALL PRIVILEGES ON TABLE employee_projects TO admin_user;
GRANT ALL PRIVILEGES ON TABLE financial_records TO admin_user;
GRANT ALL PRIVILEGES ON TABLE employee_summary_view TO admin_user;
GRANT ALL PRIVILEGES ON TABLE department_financial_view TO admin_user;

GRANT SELECT ON TABLE employee_summary_view TO reporting_user;
GRANT SELECT ON TABLE department_financial_view TO reporting_user;
GRANT SELECT ON TABLE departments TO reporting_user;
GRANT SELECT ON TABLE projects TO reporting_user;

GRANT SELECT, INSERT, UPDATE ON TABLE financial_records TO finance_user;
GRANT SELECT, UPDATE ON TABLE departments TO finance_user;
GRANT SELECT ON TABLE department_financial_view TO finance_user;