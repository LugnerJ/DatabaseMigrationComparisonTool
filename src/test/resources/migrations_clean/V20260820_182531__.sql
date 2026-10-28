DROP ROLE IF EXISTS finance_manager;
DROP ROLE IF EXISTS hr_manager;
DROP ROLE IF EXISTS auditor;

CREATE USER finance_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER hr_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER auditor WITH PASSWORD 'iAmAHighlySecure!Password!1';

DROP TABLE IF EXISTS audit_logs CASCADE;
DROP TABLE IF EXISTS employee_projects CASCADE;
DROP TABLE IF EXISTS projects CASCADE;
DROP TABLE IF EXISTS employees CASCADE;
DROP TABLE IF EXISTS departments CASCADE;

CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    department_code VARCHAR(20) NOT NULL UNIQUE,
    department_name VARCHAR(100) NOT NULL,
    budget NUMERIC(15, 2) DEFAULT 0.00,
    created_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    location_city VARCHAR(100),
    location_country VARCHAR(100)
);

CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    department_id INTEGER REFERENCES departments(department_id),
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(150) NOT NULL UNIQUE,
    phone_number VARCHAR(30),
    hire_date DATE NOT NULL,
    salary NUMERIC(12, 2) NOT NULL,
    commission_pct NUMERIC(4, 2),
    job_title VARCHAR(100) NOT NULL,
    performance_rating INTEGER DEFAULT 3,
    is_remote BOOLEAN DEFAULT FALSE,
    updated_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    department_id INTEGER REFERENCES departments(department_id),
    project_name VARCHAR(150) NOT NULL,
    project_code VARCHAR(50) NOT NULL UNIQUE,
    start_date DATE NOT NULL,
    end_date DATE,
    estimated_budget NUMERIC(14, 2),
    actual_cost NUMERIC(14, 2) DEFAULT 0.00,
    status VARCHAR(30) DEFAULT 'PLANNED',
    priority_level VARCHAR(20) DEFAULT 'MEDIUM'
);

CREATE TABLE employee_projects (
    assignment_id SERIAL PRIMARY KEY,
    employee_id INTEGER REFERENCES employees(employee_id),
    project_id INTEGER REFERENCES projects(project_id),
    assigned_date DATE NOT NULL DEFAULT CURRENT_DATE,
    role_in_project VARCHAR(100) NOT NULL,
    weekly_hours INTEGER DEFAULT 40
);

CREATE TABLE audit_logs (
    log_id SERIAL PRIMARY KEY,
    table_name VARCHAR(50) NOT NULL,
    operation_type VARCHAR(10) NOT NULL,
    record_id INTEGER NOT NULL,
    performed_by VARCHAR(100) DEFAULT CURRENT_USER,
    performed_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    details TEXT
);

INSERT INTO departments (department_code, department_name, budget, location_city, location_country) VALUES
('FIN-01', 'Corporate Finance', 1250000.00, 'New York', 'USA'),
('HR-02', 'Human Resources', 450000.00, 'Chicago', 'USA'),
('ENG-03', 'Software Engineering', 3500000.00, 'San Francisco', 'USA'),
('MKT-04', 'Global Marketing', 800000.00, 'New York', 'USA'),
('SAL-05', 'Enterprise Sales', 2100000.00, 'Austin', 'USA');

INSERT INTO employees (department_id, first_name, last_name, email, phone_number, hire_date, salary, commission_pct, job_title, performance_rating, is_remote) VALUES
(1, 'Alice', 'Smith', 'alice.smith@enterprise.com', '555-0101', '2015-06-12', 95000.00, NULL, 'Senior Financial Analyst', 4, FALSE),
(1, 'Bob', 'Jones', 'bob.jones@enterprise.com', '555-0102', '2018-03-22', 72000.00, NULL, 'Accountant', 3, TRUE),
(2, 'Charlie', 'Brown', 'charlie.brown@enterprise.com', '555-0103', '2019-11-05', 68000.00, NULL, 'HR Specialist', 3, FALSE),
(2, 'Diana', 'Prince', 'diana.prince@enterprise.com', '555-0104', '2014-01-15', 110000.00, NULL, 'HR Director', 5, FALSE),
(3, 'Evan', 'Wright', 'evan.wright@enterprise.com', '555-0105', '2020-07-19', 135000.00, NULL, 'Lead Software Engineer', 4, TRUE),
(3, 'Fiona', 'Gallagher', 'fiona.gallagher@enterprise.com', '555-0106', '2021-02-10', 120000.00, NULL, 'Backend Developer', 4, TRUE),
(4, 'George', 'Clooney', 'george.clooney@enterprise.com', '555-0107', '2017-09-30', 90000.00, 0.05, 'Marketing Specialist', 3, FALSE),
(5, 'Hannah', 'Montana', 'hannah.montana@enterprise.com', '555-0108', '2019-05-14', 85000.00, 0.15, 'Account Executive', 4, FALSE);

INSERT INTO projects (department_id, project_name, project_code, start_date, end_date, estimated_budget, actual_cost, status, priority_level) VALUES
(3, 'Cloud Migration Phase 1', 'PROJ-ENG-001', '2023-01-10', '2023-06-30', 500000.00, 480000.00, 'COMPLETED', 'HIGH'),
(3, 'Microservices Refactoring', 'PROJ-ENG-002', '2023-07-01', '2024-12-31', 1200000.00, 650000.00, 'IN_PROGRESS', 'CRITICAL'),
(4, 'Global Brand Refresh', 'PROJ-MKT-001', '2023-03-01', '2023-11-30', 300000.00, 290000.00, 'COMPLETED', 'MEDIUM'),
(5, 'Q4 Enterprise Expansion', 'PROJ-SAL-001', '2023-10-01', '2024-03-31', 450000.00, 150000.00, 'IN_PROGRESS', 'HIGH');

INSERT INTO employee_projects (employee_id, project_id, assigned_date, role_in_project, weekly_hours) VALUES
(5, 1, '2023-01-10', 'Architect', 40),
(6, 1, '2023-01-15', 'Developer', 40),
(5, 2, '2023-07-01', 'Lead Architect', 30),
(6, 2, '2023-07-01', 'Senior Developer', 40),
(7, 3, '2023-03-01', 'Campaign Manager', 40),
(8, 4, '2023-10-01', 'Sales Lead', 40);

INSERT INTO audit_logs (table_name, operation_type, record_id, details) VALUES
('departments', 'INSERT', 1, 'Initial seed of Corporate Finance'),
('departments', 'INSERT', 2, 'Initial seed of Human Resources'),
('employees', 'INSERT', 1, 'Initial seed for Alice Smith'),
('employees', 'INSERT', 2, 'Initial seed for Bob Jones');

GRANT USAGE ON SCHEMA public TO finance_manager;
GRANT USAGE ON SCHEMA public TO hr_manager;
GRANT USAGE ON SCHEMA public TO auditor;

GRANT SELECT, INSERT, UPDATE ON departments TO finance_manager;
GRANT SELECT, INSERT, UPDATE ON employees TO finance_manager;
GRANT SELECT ON projects TO finance_manager;
GRANT SELECT ON employee_projects TO finance_manager;

GRANT SELECT, INSERT, UPDATE ON employees TO hr_manager;
GRANT SELECT ON departments TO hr_manager;
GRANT SELECT ON employee_projects TO hr_manager;

GRANT SELECT ON ALL TABLES IN SCHEMA public TO auditor;

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(50);
ALTER TABLE employees ALTER COLUMN middle_name SET DEFAULT '';

ALTER TABLE projects ADD COLUMN completion_percentage INTEGER;
ALTER TABLE projects ALTER COLUMN completion_percentage SET DEFAULT 0;

UPDATE employees SET middle_name = 'Marie' WHERE first_name = 'Alice';
UPDATE employees SET middle_name = 'Lee' WHERE first_name = 'Bob';
UPDATE projects SET completion_percentage = 100 WHERE status = 'COMPLETED';
UPDATE projects SET completion_percentage = 45 WHERE status = 'IN_PROGRESS';

DROP VIEW IF EXISTS active_employee_overview;
CREATE VIEW active_employee_overview AS
SELECT 
    e.employee_id,
    e.first_name || ' ' || e.last_name AS full_name,
    e.email,
    e.job_title,
    e.salary,
    d.department_name,
    d.location_city
FROM employees e
JOIN departments d ON e.department_id = d.department_id
WHERE d.is_active = TRUE;

GRANT SELECT ON active_employee_overview TO hr_manager;
GRANT SELECT ON active_employee_overview TO auditor;

ALTER TABLE audit_logs ADD COLUMN severity_level VARCHAR(20);
ALTER TABLE audit_logs ALTER COLUMN severity_level SET DEFAULT 'INFO';

UPDATE audit_logs SET severity_level = 'WARNING' WHERE operation_type = 'UPDATE';
UPDATE audit_logs SET severity_level = 'INFO' WHERE operation_type = 'INSERT';

DROP TABLE IF EXISTS department_archives CASCADE;
CREATE TABLE department_archives (
    archive_id SERIAL PRIMARY KEY,
    original_department_id INTEGER,
    department_code VARCHAR(20),
    department_name VARCHAR(100),
    archived_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

INSERT INTO department_archives (original_department_id, department_code, department_name)
SELECT department_id, department_code, department_name 
FROM departments 
WHERE is_active = FALSE;

DROP TABLE IF EXISTS project_milestones CASCADE;
CREATE TABLE project_milestones (
    milestone_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    milestone_name VARCHAR(150) NOT NULL,
    due_date DATE NOT NULL,
    is_completed BOOLEAN DEFAULT FALSE
);

INSERT INTO project_milestones (project_id, milestone_name, due_date, is_completed) VALUES
(1, 'Infrastructure Setup', '2023-02-15', TRUE),
(1, 'Data Migration', '2023-05-30', TRUE),
(2, 'API Redesign', '2023-10-15', TRUE),
(2, 'Load Testing', '2024-06-30', FALSE),
(3, 'Design Concept Approval', '2023-04-15', TRUE),
(4, 'Partner Onboarding', '2024-01-15', FALSE);

DROP VIEW IF EXISTS high_salary_employees;
CREATE VIEW high_salary_employees AS
SELECT 
    employee_id,
    first_name,
    last_name,
    salary,
    job_title
FROM employees
WHERE salary > 90000.00;

GRANT SELECT ON high_salary_employees TO finance_manager;
GRANT SELECT ON high_salary_employees TO auditor;

ALTER TABLE employees ADD COLUMN workspace_desk_number VARCHAR(20);
ALTER TABLE employees ALTER COLUMN workspace_desk_number SET DEFAULT 'TBD';

UPDATE employees SET workspace_desk_number = 'NYC-FL3-01' WHERE department_id = 1;
UPDATE employees SET workspace_desk_number = 'CHI-FL2-04' WHERE department_id = 2;
UPDATE employees SET workspace_desk_number = 'SFO-FL4-12' WHERE department_id = 3;
UPDATE employees SET workspace_desk_number = 'NYC-FL5-08' WHERE department_id = 4;
UPDATE employees SET workspace_desk_number = 'AUS-FL1-09' WHERE department_id = 5;

DROP TABLE IF EXISTS company_assets CASCADE;
CREATE TABLE company_assets (
    asset_id SERIAL PRIMARY KEY,
    asset_tag VARCHAR(50) NOT NULL UNIQUE,
    asset_type VARCHAR(50) NOT NULL,
    assigned_employee_id INTEGER REFERENCES employees(employee_id),
    purchase_date DATE NOT NULL,
    purchase_cost NUMERIC(10, 2) NOT NULL,
    is_operational BOOLEAN DEFAULT TRUE
);

INSERT INTO company_assets (asset_tag, asset_type, assigned_employee_id, purchase_date, purchase_cost, is_operational) VALUES
('AST-LAP-001', 'Laptop', 5, '2020-08-15', 2400.00, TRUE),
('AST-LAP-002', 'Laptop', 6, '2021-03-10', 2200.00, TRUE),
('AST-MON-001', 'Monitor', 5, '2020-08-15', 450.00, TRUE),
('AST-PHN-001', 'Mobile Phone', 8, '2022-01-20', 950.00, TRUE);

GRANT SELECT, INSERT, UPDATE ON company_assets TO hr_manager;
GRANT SELECT ON company_assets TO auditor;

ALTER TABLE projects ADD COLUMN risk_assessment_notes TEXT;
ALTER TABLE projects ALTER COLUMN risk_assessment_notes SET DEFAULT 'None';

UPDATE projects SET risk_assessment_notes = 'Low latency risk on cloud transition' WHERE project_code = 'PROJ-ENG-001';
UPDATE projects SET risk_assessment_notes = 'High complexity with distributed databases' WHERE project_code = 'PROJ-ENG-002';
UPDATE projects SET risk_assessment_notes = 'Potential delay in third-party vendor assets' WHERE project_code = 'PROJ-MKT-001';
UPDATE projects SET risk_assessment_notes = 'Market fluctuation could impact conversion' WHERE project_code = 'PROJ-SAL-001';

DROP VIEW IF EXISTS department_budget_summary;
CREATE VIEW department_budget_summary AS
SELECT 
    d.department_code,
    d.department_name,
    d.budget,
    COALESCE(SUM(p.actual_cost), 0.00) AS total_project_cost,
    d.budget - COALESCE(SUM(p.actual_cost), 0.00) AS remaining_budget
FROM departments d
LEFT JOIN projects p ON d.department_id = p.department_id
GROUP BY d.department_id, d.department_code, d.department_name, d.budget;

GRANT SELECT ON department_budget_summary TO finance_manager;
GRANT SELECT ON department_budget_summary TO auditor;

INSERT INTO audit_logs (table_name, operation_type, record_id, details, severity_level) VALUES
('projects', 'UPDATE', 1, 'Completed milestone checks and risk assessments', 'INFO'),
('employees', 'UPDATE', 5, 'Assigned new desk number and updated workspace info', 'INFO')