DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS company_departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS data_analyst;

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER data_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    hire_date DATE DEFAULT CURRENT_DATE,
    is_active BOOLEAN DEFAULT TRUE,
    salary NUMERIC(15, 2),
    department_id INTEGER
);

CREATE TABLE company_departments (
    department_id SERIAL PRIMARY KEY,
    department_name VARCHAR(100) NOT NULL,
    location_code VARCHAR(10)
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(200) NOT NULL,
    start_date DATE,
    end_date DATE,
    budget NUMERIC(15, 2),
    status VARCHAR(50)
);

CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    role_description VARCHAR(100)
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_title VARCHAR(255) NOT NULL,
    assigned_to INTEGER REFERENCES employees(employee_id),
    due_date DATE,
    priority_level INTEGER
);

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE employees ADD COLUMN last_login TIMESTAMP;
ALTER TABLE employees ADD COLUMN office_phone VARCHAR(20);
ALTER TABLE employees ADD COLUMN employee_type VARCHAR(20);
ALTER TABLE employees ADD COLUMN shift_pattern VARCHAR(50);
ALTER TABLE employees ADD COLUMN primary_skill VARCHAR(100);
ALTER TABLE employees ADD COLUMN secondary_skill VARCHAR(100);
ALTER TABLE employees ADD COLUMN certification_status VARCHAR(50);
ALTER TABLE employees ADD COLUMN security_clearance VARCHAR(50);
ALTER TABLE projects ADD COLUMN client_name VARCHAR(255);
ALTER TABLE projects ADD COLUMN project_lead INTEGER;
ALTER TABLE projects ADD COLUMN contract_number VARCHAR(100);
ALTER TABLE projects ADD COLUMN priority_score INTEGER;
ALTER TABLE projects ADD COLUMN is_confidential BOOLEAN;
ALTER TABLE projects ADD COLUMN documentation_url TEXT;
ALTER TABLE projects ADD COLUMN billing_cycle VARCHAR(50);
ALTER TABLE projects ADD COLUMN risk_assessment_score INTEGER;
ALTER TABLE projects ADD COLUMN audit_trail_id VARCHAR(50);
ALTER TABLE projects ADD COLUMN regional_code VARCHAR(10);

GRANT SELECT, INSERT, UPDATE ON employees TO project_manager;
GRANT SELECT, INSERT, UPDATE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_members TO project_manager;
GRANT SELECT, INSERT, UPDATE ON company_departments TO project_manager;

GRANT SELECT ON employees TO data_analyst;
GRANT SELECT ON projects TO data_analyst;
GRANT SELECT ON project_tasks TO data_analyst;
GRANT SELECT ON project_members TO data_analyst;
GRANT SELECT ON company_departments TO data_analyst;

INSERT INTO company_departments (department_name, location_code) VALUES ('Engineering', 'HQ-01');
INSERT INTO company_departments (department_name, location_code) VALUES ('Sales', 'HQ-02');
INSERT INTO company_departments (department_name, location_code) VALUES ('Human Resources', 'HQ-03');
INSERT INTO company_departments (department_name, location_code) VALUES ('Research', 'LAB-01');
INSERT INTO company_departments (department_name, location_code) VALUES ('Logistics', 'WH-01');

INSERT INTO employees (first_name, last_name, email, department_id, salary) VALUES ('John', 'Doe', 'jdoe@corp.com', 1, 85000.00);
INSERT INTO employees (first_name, last_name, email, department_id, salary) VALUES ('Jane', 'Smith', 'jsmith@corp.com', 2, 92000.00);
INSERT INTO employees (first_name, last_name, email, department_id, salary) VALUES ('Alice', 'Brown', 'abrown@corp.com', 3, 75000.00);
INSERT INTO employees (first_name, last_name, email, department_id, salary) VALUES ('Bob', 'White', 'bwhite@corp.com', 4, 98000.00);
INSERT INTO employees (first_name, last_name, email, department_id, salary) VALUES ('Charlie', 'Davis', 'cdavis@corp.com', 5, 65000.00);

INSERT INTO projects (project_name, budget, status) VALUES ('Alpha Migration', 500000.00, 'In Progress');
INSERT INTO projects (project_name, budget, status) VALUES ('Beta Integration', 750000.00, 'Planned');
INSERT INTO projects (project_name, budget, status) VALUES ('Gamma Research', 1200000.00, 'Active');
INSERT INTO projects (project_name, budget, status) VALUES ('Delta Infrastructure', 300000.00, 'Completed');
INSERT INTO projects (project_name, budget, status) VALUES ('Epsilon Expansion', 450000.00, 'Paused');

INSERT INTO project_tasks (project_id, task_title, priority_level) VALUES (1, 'Database Schema Setup', 1);
INSERT INTO project_tasks (project_id, task_title, priority_level) VALUES (1, 'Migration Scripting', 2);
INSERT INTO project_tasks (project_id, task_title, priority_level) VALUES (2, 'API Documentation', 3);
INSERT INTO project_tasks (project_id, task_title, priority_level) VALUES (3, 'Initial Data Collection', 1);
INSERT INTO project_tasks (project_id, task_title, priority_level) VALUES (4, 'Server Decommission', 5);