DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS companies;
DROP USER IF EXISTS report_user;
DROP USER IF EXISTS app_user;

CREATE TABLE companies (
    company_id INT PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    tax_id VARCHAR(50) UNIQUE NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE departments (
    department_id INT PRIMARY KEY,
    company_id INT REFERENCES companies(company_id),
    name VARCHAR(100) NOT NULL,
    location VARCHAR(100),
    budget NUMERIC(15, 2)
);

CREATE TABLE employees (
    employee_id INT PRIMARY KEY,
    department_id INT REFERENCES departments(department_id),
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    hire_date DATE,
    salary NUMERIC(15, 2),
    status VARCHAR(50)
);

CREATE TABLE projects (
    project_id INT PRIMARY KEY,
    department_id INT REFERENCES departments(department_id),
    title VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    priority INT
);

CREATE TABLE project_members (
    project_id INT REFERENCES projects(project_id),
    employee_id INT REFERENCES employees(employee_id),
    role VARCHAR(100),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (project_id, employee_id)
);

CREATE TABLE project_tasks (
    task_id INT PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    assigned_to INT REFERENCES employees(employee_id),
    description TEXT,
    deadline TIMESTAMP,
    is_completed BOOLEAN DEFAULT FALSE,
    estimated_hours INT,
    actual_hours INT,
    complexity_level VARCHAR(20),
    phase VARCHAR(50),
    notes TEXT,
    risk_score INT,
    priority_order INT,
    submission_date TIMESTAMP,
    approval_status VARCHAR(50),
    reviewer_id INT REFERENCES employees(employee_id)
);

CREATE USER app_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER report_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON companies TO app_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON departments TO app_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO app_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO app_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_members TO app_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO app_user;

GRANT SELECT ON companies TO report_user;
GRANT SELECT ON departments TO report_user;
GRANT SELECT ON employees TO report_user;
GRANT SELECT ON projects TO report_user;
GRANT SELECT ON project_members TO report_user;
GRANT SELECT ON project_tasks TO report_user;

INSERT INTO companies (company_id, name, tax_id) VALUES (1, 'Tech Global Corp', 'TX-998877');
INSERT INTO departments (department_id, company_id, name, location, budget) VALUES (1, 1, 'Engineering', 'New York', 5000000.00);
INSERT INTO departments (department_id, company_id, name, location, budget) VALUES (2, 1, 'Marketing', 'London', 2500000.00);
INSERT INTO employees (employee_id, department_id, first_name, last_name, email, hire_date, salary, status) VALUES (1, 1, 'John', 'Doe', 'jdoe@tech.com', '2020-01-15', 85000.00, 'Active');
INSERT INTO employees (employee_id, department_id, first_name, last_name, email, hire_date, salary, status) VALUES (2, 1, 'Jane', 'Smith', 'jsmith@tech.com', '2021-03-22', 92000.00, 'Active');
INSERT INTO projects (project_id, department_id, title, start_date, end_date, priority) VALUES (1, 1, 'Cloud Migration', '2023-01-01', '2023-12-31', 1);
INSERT INTO project_tasks (task_id, project_id, assigned_to, description, deadline, complexity_level, phase) VALUES (1, 1, 1, 'Setup VPC', '2023-02-01', 'High', 'Initial');
INSERT INTO project_tasks (task_id, project_id, assigned_to, description, deadline, complexity_level, phase) VALUES (2, 1, 2, 'Database Schema Setup', '2023-02-15', 'Medium', 'Initial');

ALTER TABLE companies ADD COLUMN contact_email VARCHAR(255);
ALTER TABLE departments ADD COLUMN manager_id INT;
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN manager_id INT;
ALTER TABLE project_members ADD COLUMN hours_allocated INT;
ALTER TABLE project_tasks ADD COLUMN impact_rating INT;
ALTER TABLE companies ADD COLUMN region VARCHAR(100);
ALTER TABLE departments ADD COLUMN floor_number INT;
ALTER TABLE employees ADD COLUMN office_building VARCHAR(100);
ALTER TABLE projects ADD COLUMN client_name VARCHAR(255);
ALTER TABLE project_members ADD COLUMN project_role_level VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN verification_code VARCHAR(50);
ALTER TABLE companies ADD COLUMN industry_type VARCHAR(100);
ALTER TABLE departments ADD COLUMN is_remote_friendly BOOLEAN;
ALTER TABLE employees ADD COLUMN certifications TEXT;
ALTER TABLE projects ADD COLUMN budget_currency VARCHAR(10);
ALTER TABLE project_members ADD COLUMN availability_percentage INT;
ALTER TABLE project_tasks ADD COLUMN storage_location VARCHAR(255);
ALTER TABLE companies ADD COLUMN founded_year INT;
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(20);
ALTER TABLE employees ADD COLUMN department_head_id INT;
ALTER TABLE projects ADD COLUMN stage_status VARCHAR(50);
ALTER TABLE project_members ADD COLUMN access_level VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN error_log TEXT;
ALTER TABLE companies ADD COLUMN headquarters_city VARCHAR(100);
ALTER TABLE departments ADD COLUMN total_headcount INT;
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE projects ADD COLUMN financial_code VARCHAR(20);
ALTER TABLE project_members ADD COLUMN is_external BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN dependency_task_id INT;