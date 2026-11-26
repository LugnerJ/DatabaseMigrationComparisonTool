DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employee_profiles;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS audit_logs;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS data_analyst;

CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    location VARCHAR(255),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employee_profiles (
    employee_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    hire_date DATE,
    salary INTEGER,
    department_id INTEGER REFERENCES departments(department_id)
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    status VARCHAR(50),
    priority INTEGER DEFAULT 1
);

CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employee_profiles(employee_id),
    role_name VARCHAR(100),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title VARCHAR(255),
    description TEXT,
    deadline TIMESTAMP,
    is_completed BOOLEAN DEFAULT FALSE,
    estimated_hours INTEGER
);

CREATE TABLE audit_logs (
    log_id SERIAL PRIMARY KEY,
    event_type VARCHAR(50),
    event_details TEXT,
    user_name VARCHAR(100),
    logged_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER data_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO project_manager;
GRANT SELECT, INSERT, UPDATE ON employee_profiles TO project_manager;
GRANT SELECT, INSERT, UPDATE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_members TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO project_manager;
GRANT SELECT ON audit_logs TO data_analyst;
GRANT SELECT ON departments TO data_analyst;
GRANT SELECT ON employee_profiles TO data_analyst;
GRANT SELECT ON projects TO data_analyst;
GRANT SELECT ON project_tasks TO data_analyst;

INSERT INTO departments (name, location, budget) VALUES ('Engineering', 'Building A', 500000.00);
INSERT INTO departments (name, location, budget) VALUES ('Marketing', 'Building B', 250000.00);
INSERT INTO departments (name, location, budget) VALUES ('HR', 'Building A', 150000.00);
INSERT INTO departments (name, location, budget) VALUES ('Finance', 'Building C', 300000.00);
INSERT INTO departments (name, location, budget) VALUES ('R&D', 'Building D', 750000.00);

INSERT INTO employee_profiles (first_name, last_name, email, hire_date, salary, department_id) VALUES ('Alice', 'Smith', 'alice@example.com', '2020-01-15', 85000, 1);
INSERT INTO employee_profiles (first_name, last_name, email, hire_date, salary, department_id) VALUES ('Bob', 'Johnson', 'bob@example.com', '2019-03-22', 72000, 1);
INSERT INTO employee_profiles (first_name, last_name, email, hire_date, salary, department_id) VALUES ('Charlie', 'Davis', 'charlie@example.com', '2021-06-10', 65000, 2);
INSERT INTO employee_profiles (first_name, last_name, email, hire_date, salary, department_id) VALUES ('Diana', 'Evans', 'diana@example.com', '2018-11-05', 95000, 4);
INSERT INTO employee_profiles (first_name, last_name, email, hire_date, salary, department_id) VALUES ('Edward', 'Wilson', 'edward@example.com', '2022-02-20', 60000, 3);

INSERT INTO projects (title, description, start_date, end_date, status, priority) VALUES ('Cloud Migration', 'Migrate to AWS', '2023-01-01', '2023-12-31', 'Active', 1);
INSERT INTO projects (title, description, start_date, end_date, status, priority) VALUES ('Mobile App', 'Launch iOS version', '2023-05-01', '2024-05-01', 'Planning', 2);
INSERT INTO projects (title, description, start_date, end_date, status, priority) VALUES ('Q3 Audit', 'Internal review', '2023-07-01', '2023-09-30', 'Active', 3);
INSERT INTO projects (title, description, start_date, end_date, status, priority) VALUES ('Security Patch', 'System hardening', '2023-08-01', '2023-08-15', 'Completed', 1);
INSERT INTO projects (title, description, start_date, end_date, status, priority) VALUES ('AI Research', 'Machine learning', '2023-10-01', '2025-10-01', 'Initiated', 2);

INSERT INTO project_members (project_id, employee_id, role_name) VALUES (1, 1, 'Lead Architect');
INSERT INTO project_members (project_id, employee_id, role_name) VALUES (1, 2, 'Developer');
INSERT INTO project_members (project_id, employee_id, role_name) VALUES (2, 3, 'Marketing Lead');
INSERT INTO project_members (project_id, employee_id, role_name) VALUES (3, 4, 'Financial Auditor');
INSERT INTO project_members (project_id, employee_id, role_name) VALUES (5, 1, 'Researcher');

INSERT INTO project_tasks (project_id, title, description, deadline, is_completed, estimated_hours) VALUES (1, 'Setup VPC', 'Configure network', '2023-02-01 17:00:00', TRUE, 40);
INSERT INTO project_tasks (project_id, title, description, deadline, is_completed, estimated_hours) VALUES (1, 'Move DB', 'Data migration', '2023-03-01 17:00:00', FALSE, 120);
INSERT INTO project_tasks (project_id, title, description, deadline, is_completed, estimated_hours) VALUES (2, 'App UI', 'Design interface', '2023-06-01 17:00:00', FALSE, 80);
INSERT INTO project_tasks (project_id, title, description, deadline, is_completed, estimated_hours) VALUES (3, 'Review Logs', 'Audit audit_logs table', '2023-07-15 17:00:00', FALSE, 20);
INSERT INTO project_tasks (project_id, title, description, deadline, is_completed, estimated_hours) VALUES (4, 'Patch Servers', 'Update Linux kernel', '2023-08-05 17:00:00', TRUE, 10);

INSERT INTO audit_logs (event_type, event_details, user_name) VALUES ('INSERT', 'Created new department', 'admin');
INSERT INTO audit_logs (event_type, event_details, user_name) VALUES ('INSERT', 'Onboarded employee', 'admin');
INSERT INTO audit_logs (event_type, event_details, user_name) VALUES ('UPDATE', 'Updated project status', 'project_manager');
INSERT INTO audit_logs (event_type, event_details, user_name) VALUES ('INSERT', 'Added task', 'project_manager');
INSERT INTO audit_logs (event_type, event_details, user_name) VALUES ('DELETE', 'Removed old record', 'admin');

ALTER TABLE projects ADD COLUMN version_number INTEGER DEFAULT 1;
ALTER TABLE employee_profiles ADD COLUMN active BOOLEAN DEFAULT TRUE;
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE project_tasks ADD COLUMN priority_level VARCHAR(20) DEFAULT 'Medium';
ALTER TABLE audit_logs ADD COLUMN severity_level VARCHAR(10) DEFAULT 'INFO';

UPDATE projects SET version_number = 2 WHERE status = 'Completed';
UPDATE employee_profiles SET active = FALSE WHERE hire_date < '2019-01-01';
UPDATE departments SET internal_code = 'ENG-01' WHERE name = 'Engineering';
UPDATE departments SET internal_code = 'MKT-01' WHERE name = 'Marketing';
UPDATE departments SET internal_code = 'HR-01' WHERE name = 'HR';
UPDATE departments SET internal_code = 'FIN-01' WHERE name = 'Finance';
UPDATE departments SET internal_code = 'RD-01' WHERE name = 'R&D';

UPDATE project_tasks SET priority_level = 'High' WHERE estimated_hours > 100;
UPDATE project_tasks SET priority_level = 'Low' WHERE estimated_hours < 20;
UPDATE audit_logs SET severity_level = 'WARNING' WHERE event_type = 'DELETE';
UPDATE audit_logs SET severity_level = 'CRITICAL' WHERE event_type = 'UPDATE';
UPDATE audit_logs SET severity_level = 'INFO' WHERE event_type = 'INSERT';

SELECT * FROM projects;
SELECT * FROM departments;
SELECT * FROM employee_profiles;
SELECT * FROM project_members;
SELECT * FROM project_tasks;
SELECT * FROM audit_logs;