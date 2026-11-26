DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS audit_logs;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employee_profiles;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS developer_role;
DROP ROLE IF EXISTS alice_user;
DROP ROLE IF EXISTS bob_user;

CREATE ROLE manager_role;
CREATE ROLE developer_role;
CREATE ROLE alice_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE bob_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

GRANT manager_role TO alice_user;
GRANT developer_role TO bob_user;

CREATE TABLE departments (
    dept_id SERIAL PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    location_city VARCHAR(100),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employee_profiles (
    emp_id SERIAL PRIMARY KEY,
    first_name VARCHAR(50),
    last_name VARCHAR(50),
    email VARCHAR(150) UNIQUE,
    dept_id INTEGER REFERENCES departments(dept_id),
    hire_date DATE,
    salary INTEGER
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(200) NOT NULL,
    start_date DATE,
    end_date DATE,
    priority_level INTEGER
);

CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    emp_id INTEGER REFERENCES employee_profiles(emp_id),
    role_assigned VARCHAR(50)
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title VARCHAR(255),
    description TEXT,
    status VARCHAR(20),
    due_date TIMESTAMP
);

CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(task_id),
    emp_id INTEGER REFERENCES employee_profiles(emp_id),
    comment_text TEXT,
    posted_at TIMESTAMP
);

CREATE TABLE audit_logs (
    log_id SERIAL PRIMARY KEY,
    action_type VARCHAR(50),
    table_name VARCHAR(50),
    performed_by VARCHAR(50),
    executed_at TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_id INTEGER REFERENCES project_tasks(task_id),
    assigned_to INTEGER REFERENCES employee_profiles(emp_id),
    active BOOLEAN DEFAULT TRUE
);

GRANT SELECT, INSERT, UPDATE ON departments TO manager_role;
GRANT SELECT, INSERT ON employee_profiles TO manager_role;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO manager_role;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_members TO manager_role;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO manager_role;
GRANT SELECT, INSERT ON task_comments TO manager_role;
GRANT SELECT ON audit_logs TO manager_role;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO manager_role;

GRANT SELECT ON departments TO developer_role;
GRANT SELECT ON employee_profiles TO developer_role;
GRANT SELECT ON projects TO developer_role;
GRANT SELECT ON project_members TO developer_role;
GRANT SELECT, UPDATE (status) ON project_tasks TO developer_role;
GRANT SELECT, INSERT ON task_comments TO developer_role;

INSERT INTO departments (dept_name, location_city, budget) VALUES ('Engineering', 'Berlin', 500000.00);
INSERT INTO departments (dept_name, location_city, budget) VALUES ('Marketing', 'Paris', 250000.00);
INSERT INTO departments (dept_name, location_city, budget) VALUES ('HR', 'London', 150000.00);

INSERT INTO employee_profiles (first_name, last_name, email, dept_id, hire_date, salary) VALUES ('John', 'Doe', 'john@example.com', 1, '2020-01-15', 75000);
INSERT INTO employee_profiles (first_name, last_name, email, dept_id, hire_date, salary) VALUES ('Jane', 'Smith', 'jane@example.com', 2, '2021-03-22', 65000);
INSERT INTO employee_profiles (first_name, last_name, email, dept_id, hire_date, salary) VALUES ('Mike', 'Brown', 'mike@example.com', 1, '2022-06-10', 80000);

INSERT INTO projects (project_name, start_date, end_date, priority_level) VALUES ('Database Migration', '2023-01-01', '2023-12-31', 1);
INSERT INTO projects (project_name, start_date, end_date, priority_level) VALUES ('Cloud Infrastructure', '2023-05-01', '2024-05-01', 2);

INSERT INTO project_members (project_id, emp_id, role_assigned) VALUES (1, 1, 'Lead');
INSERT INTO project_members (project_id, emp_id, role_assigned) VALUES (1, 3, 'Contributor');
INSERT INTO project_members (project_id, emp_id, role_assigned) VALUES (2, 2, 'Lead');

INSERT INTO project_tasks (project_id, title, description, status, due_date) VALUES (1, 'Schema Design', 'Create tables', 'Done', '2023-02-01');
INSERT INTO project_tasks (project_id, title, description, status, due_date) VALUES (1, 'User Management', 'Setup roles', 'In Progress', '2023-03-01');
INSERT INTO project_tasks (project_id, title, description, status, due_date) VALUES (2, 'Networking', 'VPC setup', 'Pending', '2023-06-01');

INSERT INTO task_comments (task_id, emp_id, comment_text, posted_at) VALUES (1, 1, 'Completed initial structure', CURRENT_TIMESTAMP);
INSERT INTO task_comments (task_id, emp_id, comment_text, posted_at) VALUES (2, 3, 'Waiting for security audit', CURRENT_TIMESTAMP);

INSERT INTO audit_logs (action_type, table_name, performed_by, executed_at) VALUES ('INSERT', 'departments', 'system', CURRENT_TIMESTAMP);
INSERT INTO audit_logs (action_type, table_name, performed_by, executed_at) VALUES ('INSERT', 'projects', 'system', CURRENT_TIMESTAMP);

INSERT INTO project_assignments (project_id, task_id, assigned_to, active) VALUES (1, 1, 1, TRUE);
INSERT INTO project_assignments (project_id, task_id, assigned_to, active) VALUES (1, 2, 3, TRUE);
INSERT INTO project_assignments (project_id, task_id, assigned_to, active) VALUES (2, 3, 2, TRUE);

ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE employee_profiles ADD COLUMN active_status BOOLEAN DEFAULT TRUE;
ALTER TABLE projects ADD COLUMN progress_percentage INTEGER DEFAULT 0;
ALTER TABLE project_tasks ADD COLUMN priority_label VARCHAR(10);
ALTER TABLE audit_logs ADD COLUMN severity_level INTEGER DEFAULT 1;

UPDATE departments SET internal_code = 'ENG-01' WHERE dept_id = 1;
UPDATE departments SET internal_code = 'MKT-01' WHERE dept_id = 2;
UPDATE departments SET internal_code = 'HR-01' WHERE dept_id = 3;

UPDATE projects SET progress_percentage = 50 WHERE project_id = 1;
UPDATE projects SET progress_percentage = 10 WHERE project_id = 2;

UPDATE project_tasks SET priority_label = 'High' WHERE status = 'Done';
UPDATE project_tasks SET priority_label = 'Medium' WHERE status = 'In Progress';
UPDATE project_tasks SET priority_label = 'Low' WHERE status = 'Pending';

UPDATE employee_profiles SET active_status = TRUE;

UPDATE audit_logs SET severity_level = 2 WHERE action_type = 'INSERT';

ALTER TABLE employee_profiles ADD COLUMN emergency_contact VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE projects ADD COLUMN client_name VARCHAR(100);
ALTER TABLE departments ADD COLUMN manager_id INTEGER;
ALTER TABLE project_members ADD COLUMN joined_date DATE;

UPDATE employee_profiles SET emergency_contact = 'Not Provided';
UPDATE project_tasks SET estimated_hours = 40;
UPDATE projects SET client_name = 'Internal Ops';
UPDATE departments SET manager_id = 1 WHERE dept_id = 1;
UPDATE project_members SET joined_date = CURRENT_DATE;

ALTER TABLE task_comments ADD COLUMN is_flagged BOOLEAN DEFAULT FALSE;
ALTER TABLE audit_logs ADD COLUMN ip_address VARCHAR(45);
ALTER TABLE project_assignments ADD COLUMN notes TEXT;
ALTER TABLE departments ADD COLUMN region VARCHAR(50);
ALTER TABLE employee_profiles ADD COLUMN office_number VARCHAR(10);

UPDATE task_comments SET is_flagged = FALSE;
UPDATE audit_logs SET ip_address = '127.0.0.1';
UPDATE project_assignments SET notes = 'Assigned by system';
UPDATE departments SET region = 'EMEA';
UPDATE employee_profiles SET office_number = 'A101';

ALTER TABLE projects ADD COLUMN budget_limit NUMERIC(15,2);
ALTER TABLE project_tasks ADD COLUMN blocker_id INTEGER;
ALTER TABLE employee_profiles ADD COLUMN certifications TEXT;
ALTER TABLE departments ADD COLUMN parent_dept_id INTEGER;
ALTER TABLE project_members ADD COLUMN supervisor_id INTEGER;

UPDATE projects SET budget_limit = 100000.00;
UPDATE employee_profiles SET certifications = 'None';

ALTER TABLE projects ADD COLUMN category VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN category VARCHAR(50);
ALTER TABLE employee_profiles ADD COLUMN secondary_email VARCHAR(150);
ALTER TABLE audit_logs ADD COLUMN request_id VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN completion_date TIMESTAMP;

UPDATE projects SET category = 'IT';
UPDATE project_tasks SET category = 'Dev';
UPDATE audit_logs SET request_id = 'REQ-001';

ALTER TABLE projects ADD COLUMN tags TEXT;
ALTER TABLE project_tasks ADD COLUMN tags TEXT;
ALTER TABLE employee_profiles ADD COLUMN skill_set TEXT;
ALTER TABLE departments ADD COLUMN external_id VARCHAR(50);
ALTER TABLE project_members ADD COLUMN access_level VARCHAR(20);

UPDATE projects SET tags = 'Core';
UPDATE project_tasks SET tags = 'Backend';
UPDATE employee_profiles SET skill_set = 'SQL';
UPDATE project_members SET access_level = 'ReadWrite';