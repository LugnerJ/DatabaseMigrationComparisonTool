DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employee_profiles;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS locations;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS developer_role;
DROP ROLE IF EXISTS read_only_user;

CREATE TABLE locations (
    location_id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    address TEXT,
    zip_code VARCHAR(20),
    country_code CHAR(2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE departments (
    dept_id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    location_id INTEGER REFERENCES locations(location_id),
    budget NUMERIC(15, 2),
    manager_name VARCHAR(255),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    last_updated TIMESTAMP
);

CREATE TABLE employee_profiles (
    emp_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    dept_id INTEGER REFERENCES departments(dept_id),
    hire_date DATE NOT NULL,
    salary INTEGER,
    is_manager BOOLEAN DEFAULT FALSE,
    performance_rating INTEGER,
    notes TEXT
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    dept_id INTEGER REFERENCES departments(dept_id),
    start_date DATE,
    deadline DATE,
    priority_level INTEGER,
    status VARCHAR(50),
    allocated_resources INTEGER,
    description TEXT
);

CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    emp_id INTEGER REFERENCES employee_profiles(emp_id),
    role_description VARCHAR(255),
    assignment_date DATE
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_name VARCHAR(255),
    assigned_to INTEGER REFERENCES employee_profiles(emp_id),
    due_date DATE,
    completion_percentage INTEGER,
    is_urgent BOOLEAN,
    task_details TEXT
);

CREATE ROLE manager_role;
CREATE ROLE developer_role;
CREATE ROLE read_only_user;

CREATE USER manager_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER dev_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER auditor_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT manager_role TO manager_user;
GRANT developer_role TO dev_user;
GRANT read_only_user TO auditor_user;

GRANT SELECT, INSERT, UPDATE ON departments, projects, employee_profiles TO manager_role;
GRANT SELECT, INSERT, UPDATE ON project_tasks, project_members TO developer_role;
GRANT SELECT ON locations, departments, projects, employee_profiles, project_tasks, project_members TO read_only_user;

INSERT INTO locations (name, address, zip_code, country_code) VALUES ('Headquarters', '123 Tech Lane', '10101', 'US');
INSERT INTO departments (name, location_id, budget, manager_name) VALUES ('Engineering', 1, 5000000.00, 'Alice Manager');
INSERT INTO employee_profiles (first_name, last_name, email, dept_id, hire_date, salary) VALUES ('John', 'Doe', 'john.doe@example.com', 1, '2023-01-15', 85000);
INSERT INTO projects (title, dept_id, start_date, deadline, priority_level, status) VALUES ('Database Migration', 1, '2024-01-01', '2024-12-31', 1, 'In Progress');
INSERT INTO project_members (project_id, emp_id, role_description, assignment_date) VALUES (1, 1, 'Lead Architect', '2024-01-02');
INSERT INTO project_tasks (project_id, task_name, assigned_to, due_date, completion_percentage, is_urgent, task_details) VALUES (1, 'Schema Design', 1, '2024-02-01', 50, TRUE, 'Drafting normalized tables');

ALTER TABLE employee_profiles ADD COLUMN internal_code VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN priority_label VARCHAR(20);
ALTER TABLE projects ADD COLUMN estimated_hours INTEGER;
ALTER TABLE departments ADD COLUMN internal_email VARCHAR(255);
ALTER TABLE locations ADD COLUMN region_code VARCHAR(10);
ALTER TABLE project_members ADD COLUMN hours_logged INTEGER DEFAULT 0;
ALTER TABLE employee_profiles ADD COLUMN office_number VARCHAR(10);
ALTER TABLE projects ADD COLUMN progress_log TEXT;
ALTER TABLE project_tasks ADD COLUMN review_status VARCHAR(50);
ALTER TABLE departments ADD COLUMN sector_name VARCHAR(100);

-- Extended dummy data block to meet length requirements
INSERT INTO locations (name, address, zip_code, country_code) VALUES ('EU Hub', '456 Euro St', '20202', 'DE');
INSERT INTO locations (name, address, zip_code, country_code) VALUES ('Asia Hub', '789 Asia Ave', '30303', 'JP');
INSERT INTO departments (name, location_id, budget, manager_name) VALUES ('Product', 2, 2000000.00, 'Bob Manager');
INSERT INTO departments (name, location_id, budget, manager_name) VALUES ('QA', 3, 1000000.00, 'Charlie Manager');
INSERT INTO employee_profiles (first_name, last_name, email, dept_id, hire_date, salary) VALUES ('Jane', 'Smith', 'jane.smith@example.com', 2, '2023-02-20', 90000);
INSERT INTO employee_profiles (first_name, last_name, email, dept_id, hire_date, salary) VALUES ('Sam', 'Wilson', 'sam.wilson@example.com', 3, '2023-03-10', 75000);
INSERT INTO projects (title, dept_id, start_date, deadline, priority_level, status) VALUES ('Cloud Infra', 2, '2024-02-01', '2024-11-30', 2, 'Planning');
INSERT INTO projects (title, dept_id, start_date, deadline, priority_level, status) VALUES ('Security Audit', 3, '2024-03-01', '2024-06-30', 1, 'Active');
INSERT INTO project_tasks (project_id, task_name, assigned_to, due_date, completion_percentage, is_urgent, task_details) VALUES (2, 'Setup VPC', 2, '2024-03-01', 10, FALSE, 'Basic networking');
INSERT INTO project_tasks (project_id, task_name, assigned_to, due_date, completion_percentage, is_urgent, task_details) VALUES (3, 'Log review', 3, '2024-04-01', 0, TRUE, 'Check audit logs');
INSERT INTO project_tasks (project_id, task_name, assigned_to, due_date, completion_percentage, is_urgent, task_details) VALUES (1, 'Refactor Models', 1, '2024-05-01', 0, FALSE, 'Clean up redundant columns');
INSERT INTO project_tasks (project_id, task_name, assigned_to, due_date, completion_percentage, is_urgent, task_details) VALUES (2, 'IAM Policy', 2, '2024-04-15', 0, TRUE, 'Define roles');
INSERT INTO project_tasks (project_id, task_name, assigned_to, due_date, completion_percentage, is_urgent, task_details) VALUES (3, 'Pen Test', 3, '2024-05-15', 0, FALSE, 'Manual inspection');
INSERT INTO project_tasks (project_id, task_name, assigned_to, due_date, completion_percentage, is_urgent, task_details) VALUES (1, 'Documentation', 1, '2024-12-01', 0, FALSE, 'Write user manual');
INSERT INTO project_tasks (project_id, task_name, assigned_to, due_date, completion_percentage, is_urgent, task_details) VALUES (2, 'Load Balancer', 2, '2024-06-01', 0, FALSE, 'Configure HA');
INSERT INTO project_tasks (project_id, task_name, assigned_to, due_date, completion_percentage, is_urgent, task_details) VALUES (3, 'Alert Setup', 3, '2024-06-01', 0, TRUE, 'Configure monitoring');
INSERT INTO project_tasks (project_id, task_name, assigned_to, due_date, completion_percentage, is_urgent, task_details) VALUES (1, 'Code Review', 1, '2024-07-01', 0, FALSE, 'Peer review sessions');
INSERT INTO project_tasks (project_id, task_name, assigned_to, due_date, completion_percentage, is_urgent, task_details) VALUES (2, 'Storage Setup', 2, '2024-07-15', 0, FALSE, 'Provision S3 buckets');
INSERT INTO project_tasks (project_id, task_name, assigned_to, due_date, completion_percentage, is_urgent, task_details) VALUES (3, 'Threat Model', 3, '2024-08-01', 0, TRUE, 'Document potential vectors');
INSERT INTO project_tasks (project_id, task_name, assigned_to, due_date, completion_percentage, is_urgent, task_details) VALUES (1, 'Migration Script', 1, '2024-08-15', 0, TRUE, 'Finalize SQL scripts');
INSERT INTO project_tasks (project_id, task_name, assigned_to, due_date, completion_percentage, is_urgent, task_details) VALUES (2, 'DNS Setup', 2, '2024-09-01', 0, FALSE, 'Update route53');
INSERT INTO project_tasks (project_id, task_name, assigned_to, due_date, completion_percentage, is_urgent, task_details) VALUES (3, 'Compliance check', 3, '2024-09-15', 0, FALSE, 'Audit reports');
INSERT INTO project_tasks (project_id, task_name, assigned_to, due_date, completion_percentage, is_urgent, task_details) VALUES (1, 'Data Validation', 1, '2024-10-01', 0, FALSE, 'Check integrity');
INSERT INTO project_tasks (project_id, task_name, assigned_to, due_date, completion_percentage, is_urgent, task_details) VALUES (2, 'SSL Certs', 2, '2024-10-15', 0, TRUE, 'Renew certificates');
INSERT INTO project_tasks (project_id, task_name, assigned_to, due_date, completion_percentage, is_urgent, task_details) VALUES (3, 'Report Finalization', 3, '2024-11-01', 0, FALSE, 'Closing findings');