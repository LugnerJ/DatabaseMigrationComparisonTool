DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS junior_developer;
CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    location VARCHAR(255),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    manager_name VARCHAR(255),
    department_code CHAR(5)
);
CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    department_id INTEGER REFERENCES departments(id),
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    salary INTEGER,
    hire_date DATE,
    role VARCHAR(50),
    years_of_experience INTEGER,
    performance_rating FLOAT,
    office_phone VARCHAR(20),
    emergency_contact VARCHAR(100)
);
CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    priority INTEGER,
    budget_allocation NUMERIC(15, 2),
    status VARCHAR(50),
    owner_id INTEGER REFERENCES employees(id),
    description TEXT,
    is_internal BOOLEAN,
    client_name VARCHAR(255),
    risk_factor FLOAT,
    documentation_url VARCHAR(500)
);
CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    title VARCHAR(255),
    estimated_hours INTEGER,
    actual_hours INTEGER,
    assigned_to INTEGER REFERENCES employees(id),
    due_date DATE,
    is_completed BOOLEAN,
    complexity_level INTEGER,
    notes TEXT,
    dependency_task_id INTEGER,
    created_at TIMESTAMP WITH TIME ZONE,
    updated_at TIMESTAMP WITH TIME ZONE
);
CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER junior_developer WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE ON departments TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO project_manager;
GRANT SELECT ON departments TO junior_developer;
GRANT SELECT, UPDATE(actual_hours, notes) ON project_tasks TO junior_developer;
ALTER TABLE departments ADD COLUMN internal_notes TEXT;
ALTER TABLE departments ADD COLUMN contact_email VARCHAR(255);
ALTER TABLE departments ADD COLUMN last_audit_date DATE;
ALTER TABLE departments ADD COLUMN is_remote_friendly BOOLEAN;
ALTER TABLE departments ADD COLUMN core_focus VARCHAR(255);
ALTER TABLE departments ADD COLUMN secondary_location VARCHAR(255);
ALTER TABLE employees ADD COLUMN ssn_hash VARCHAR(100);
ALTER TABLE employees ADD COLUMN bank_account_number VARCHAR(50);
ALTER TABLE employees ADD COLUMN health_insurance_id VARCHAR(50);
ALTER TABLE employees ADD COLUMN vacation_days_remaining INTEGER;
ALTER TABLE employees ADD COLUMN supervisor_id INTEGER;
ALTER TABLE employees ADD COLUMN work_station_id VARCHAR(50);
ALTER TABLE projects ADD COLUMN version_number INTEGER;
ALTER TABLE projects ADD COLUMN approval_date DATE;
ALTER TABLE projects ADD COLUMN compliance_standard VARCHAR(50);
ALTER TABLE projects ADD COLUMN funding_source VARCHAR(100);
ALTER TABLE projects ADD COLUMN technical_stack TEXT;
ALTER TABLE projects ADD COLUMN environment_type VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN priority_score INTEGER;
ALTER TABLE project_tasks ADD COLUMN error_log_path VARCHAR(500);
ALTER TABLE project_tasks ADD COLUMN peer_reviewed BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN reviewer_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN milestone_marker BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN ticket_reference VARCHAR(50);
INSERT INTO departments (name, budget, location, department_code) VALUES ('Engineering', 500000.00, 'New York', 'ENG01');
INSERT INTO departments (name, budget, location, department_code) VALUES ('Human Resources', 150000.00, 'Chicago', 'HR001');
INSERT INTO employees (first_name, last_name, email, salary, role) VALUES ('John', 'Doe', 'john.doe@corp.com', 85000, 'Lead Dev');
INSERT INTO employees (first_name, last_name, email, salary, role) VALUES ('Jane', 'Smith', 'jane.smith@corp.com', 95000, 'Manager');
INSERT INTO projects (name, status, priority) VALUES ('Alpha migration', 'In Progress', 1);
INSERT INTO project_tasks (title, estimated_hours, actual_hours, project_id) VALUES ('Database Schema Update', 20, 15, 1);
UPDATE employees SET salary = 90000 WHERE first_name = 'John';
UPDATE projects SET status = 'Completed' WHERE name = 'Alpha migration';
UPDATE departments SET is_active = TRUE WHERE department_code = 'ENG01';
UPDATE project_tasks SET is_completed = TRUE WHERE title = 'Database Schema Update';
UPDATE employees SET vacation_days_remaining = 20 WHERE email = 'john.doe@corp.com';
UPDATE projects SET risk_factor = 0.5 WHERE name = 'Alpha migration';
UPDATE departments SET core_focus = 'Infrastructure' WHERE name = 'Engineering';
UPDATE employees SET years_of_experience = 5 WHERE first_name = 'John';
UPDATE project_tasks SET complexity_level = 3 WHERE title = 'Database Schema Update';
UPDATE projects SET version_number = 1 WHERE name = 'Alpha migration';
UPDATE departments SET internal_notes = 'High priority department' WHERE name = 'Engineering';
UPDATE employees SET performance_rating = 4.5 WHERE email = 'jane.smith@corp.com';
UPDATE projects SET environment_type = 'Production' WHERE name = 'Alpha migration';
UPDATE project_tasks SET peer_reviewed = TRUE WHERE title = 'Database Schema Update';
UPDATE departments SET is_remote_friendly = TRUE WHERE name = 'Engineering';
UPDATE employees SET work_station_id = 'WS-101' WHERE email = 'john.doe@corp.com';
UPDATE projects SET compliance_standard = 'ISO27001' WHERE name = 'Alpha migration';
UPDATE project_tasks SET ticket_reference = 'JIRA-101' WHERE title = 'Database Schema Update';
UPDATE departments SET last_audit_date = '2023-01-01' WHERE name = 'Engineering';
UPDATE employees SET supervisor_id = 2 WHERE email = 'john.doe@corp.com';
UPDATE projects SET technical_stack = 'PostgreSQL, Express, React, Node' WHERE name = 'Alpha migration';
UPDATE project_tasks SET milestone_marker = TRUE WHERE title = 'Database Schema Update';
UPDATE departments SET secondary_location = 'San Francisco' WHERE name = 'Engineering';
UPDATE employees SET health_insurance_id = 'H-9988' WHERE email = 'john.doe@corp.com';
UPDATE projects SET funding_source = 'Internal Capital' WHERE name = 'Alpha migration';
UPDATE project_tasks SET error_log_path = '/logs/task1.log' WHERE title = 'Database Schema Update';
UPDATE departments SET contact_email = 'eng-lead@corp.com' WHERE name = 'Engineering';
UPDATE employees SET ssn_hash = 'sha256-abc12345' WHERE email = 'john.doe@corp.com';
UPDATE projects SET approval_date = '2023-06-01' WHERE name = 'Alpha migration';
UPDATE project_tasks SET reviewer_id = 2 WHERE title = 'Database Schema Update';
UPDATE departments SET budget = 600000.00 WHERE name = 'Engineering';
UPDATE employees SET bank_account_number = 'DE123456789' WHERE email = 'john.doe@corp.com';
UPDATE projects SET description = 'Main database backend transition' WHERE name = 'Alpha migration';
UPDATE project_tasks SET priority_score = 10 WHERE title = 'Database Schema Update';