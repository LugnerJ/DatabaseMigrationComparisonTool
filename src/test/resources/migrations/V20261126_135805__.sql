DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS analyst_role;
DROP ROLE IF EXISTS dev_user;
CREATE TABLE departments (
    dept_id SERIAL PRIMARY KEY,
    dept_name VARCHAR(255) NOT NULL,
    dept_code VARCHAR(10) UNIQUE,
    location_city VARCHAR(100),
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    manager_name VARCHAR(255),
    budget_limit NUMERIC(15, 2)
);
CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(50) UNIQUE NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    dept_id INTEGER REFERENCES departments(dept_id),
    role_level INTEGER DEFAULT 1,
    hire_date DATE,
    last_login TIMESTAMP,
    is_admin BOOLEAN DEFAULT FALSE,
    office_phone VARCHAR(20),
    emergency_contact VARCHAR(255),
    skill_rating INTEGER,
    bio TEXT
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_code VARCHAR(20) UNIQUE NOT NULL,
    project_name VARCHAR(255) NOT NULL,
    lead_user_id INTEGER REFERENCES users(user_id),
    start_date DATE,
    end_date DATE,
    status VARCHAR(50),
    priority_score INTEGER,
    project_notes TEXT,
    is_public BOOLEAN DEFAULT FALSE,
    estimated_hours INTEGER,
    actual_hours INTEGER
);
CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    assigned_user_id INTEGER REFERENCES users(user_id),
    task_description TEXT,
    deadline TIMESTAMP,
    completion_percentage INTEGER,
    is_blocked BOOLEAN DEFAULT FALSE,
    tags VARCHAR(100)[],
    reference_id INTEGER,
    complexity_level INTEGER,
    review_status VARCHAR(50),
    archived_at TIMESTAMP
);
CREATE ROLE analyst_role;
CREATE USER dev_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE ON departments TO analyst_role;
GRANT SELECT, INSERT, UPDATE ON users TO analyst_role;
GRANT SELECT, INSERT, UPDATE ON projects TO analyst_role;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO analyst_role;
GRANT analyst_role TO dev_user;
INSERT INTO departments (dept_name, dept_code, location_city, budget_limit) VALUES ('Engineering', 'ENG01', 'Berlin', 500000.00);
INSERT INTO departments (dept_name, dept_code, location_city, budget_limit) VALUES ('Human Resources', 'HR01', 'Munich', 150000.00);
INSERT INTO users (username, email, dept_id, role_level, bio) VALUES ('jdoe', 'jdoe@corp.com', 1, 5, 'Senior Engineer with 10 years experience');
INSERT INTO users (username, email, dept_id, role_level, bio) VALUES ('asmith', 'asmith@corp.com', 1, 3, 'Junior Developer');
INSERT INTO projects (project_code, project_name, lead_user_id, status, priority_score) VALUES ('P-101', 'Cloud Migration', 1, 'In Progress', 10);
INSERT INTO projects (project_code, project_name, lead_user_id, status, priority_score) VALUES ('P-102', 'Internal Tooling', 2, 'Pending', 7);
INSERT INTO project_tasks (project_id, assigned_user_id, task_description, complexity_level) VALUES (1, 1, 'Infrastructure Setup', 5);
INSERT INTO project_tasks (project_id, assigned_user_id, task_description, complexity_level) VALUES (1, 2, 'API Integration', 8);
INSERT INTO project_tasks (project_id, assigned_user_id, task_description, complexity_level) VALUES (2, 2, 'UI Refactor', 3);
ALTER TABLE users ADD COLUMN social_security_hash VARCHAR(64);
ALTER TABLE users ADD COLUMN remote_work_eligibility BOOLEAN DEFAULT TRUE;
ALTER TABLE projects ADD COLUMN client_name VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN priority_label VARCHAR(20);
INSERT INTO departments (dept_name, dept_code, location_city, budget_limit) VALUES ('Marketing', 'MKT01', 'Hamburg', 250000.00);
INSERT INTO users (username, email, dept_id, role_level, bio) VALUES ('bwayne', 'bwayne@corp.com', 3, 2, 'Marketing Lead');
INSERT INTO projects (project_code, project_name, lead_user_id, status, priority_score) VALUES ('P-201', 'Summer Campaign', 3, 'Draft', 9);
INSERT INTO project_tasks (project_id, assigned_user_id, task_description, complexity_level) VALUES (3, 3, 'Social Media Strategy', 4);
INSERT INTO project_tasks (project_id, assigned_user_id, task_description, complexity_level) VALUES (3, 3, 'Ad Placement', 6);
UPDATE users SET last_login = CURRENT_TIMESTAMP WHERE username = 'jdoe';
UPDATE projects SET status = 'Completed' WHERE project_code = 'P-101';
UPDATE project_tasks SET completion_percentage = 100 WHERE project_id = 1;
UPDATE project_tasks SET review_status = 'Pending Review' WHERE project_id = 1;
UPDATE departments SET manager_name = 'Alice Finance' WHERE dept_code = 'ENG01';
UPDATE departments SET manager_name = 'Bob People' WHERE dept_code = 'HR01';
UPDATE departments SET manager_name = 'Charlie Marketing' WHERE dept_code = 'MKT01';
UPDATE users SET office_phone = '555-0101' WHERE username = 'jdoe';
UPDATE users SET office_phone = '555-0102' WHERE username = 'asmith';
UPDATE users SET office_phone = '555-0103' WHERE username = 'bwayne';
ALTER TABLE departments ADD COLUMN internal_email_alias VARCHAR(100);
ALTER TABLE departments ADD COLUMN floor_number INTEGER;
ALTER TABLE projects ADD COLUMN internal_jira_link VARCHAR(500);
ALTER TABLE projects ADD COLUMN security_classification VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN is_billable BOOLEAN DEFAULT TRUE;
ALTER TABLE project_tasks ADD COLUMN time_estimate_minutes INTEGER;
INSERT INTO users (username, email, dept_id, role_level, bio) VALUES ('dking', 'dking@corp.com', 2, 4, 'HR Manager');
INSERT INTO projects (project_code, project_name, lead_user_id, status, priority_score) VALUES ('P-999', 'Internal Audit', 4, 'Planning', 10);
UPDATE users SET bio = 'Updated bio for seniority' WHERE username = 'jdoe';
UPDATE projects SET project_notes = 'High priority initiative for the year' WHERE project_code = 'P-101';
UPDATE project_tasks SET task_description = 'Finalize infrastructure' WHERE task_id = 1;
UPDATE project_tasks SET completion_percentage = 50 WHERE task_id = 3;
UPDATE project_tasks SET review_status = 'Approved' WHERE task_id = 4;
UPDATE departments SET location_city = 'Berlin Mitte' WHERE dept_code = 'ENG01';
UPDATE departments SET location_city = 'Munich North' WHERE dept_code = 'HR01';
UPDATE departments SET location_city = 'Hamburg Hafen' WHERE dept_code = 'MKT01';
UPDATE users SET skill_rating = 9 WHERE username = 'jdoe';
UPDATE users SET skill_rating = 6 WHERE username = 'asmith';
UPDATE users SET skill_rating = 8 WHERE username = 'bwayne';
ALTER TABLE users ADD COLUMN last_password_change DATE;
ALTER TABLE users ADD COLUMN department_access_level INTEGER;
ALTER TABLE projects ADD COLUMN department_id INTEGER REFERENCES departments(dept_id);
ALTER TABLE project_tasks ADD COLUMN sub_task_count INTEGER DEFAULT 0;
ALTER TABLE project_tasks ADD COLUMN parent_task_id INTEGER;
UPDATE projects SET department_id = 1 WHERE project_code = 'P-101';
UPDATE projects SET department_id = 1 WHERE project_code = 'P-102';
UPDATE projects SET department_id = 3 WHERE project_code = 'P-201';
UPDATE projects SET department_id = 2 WHERE project_code = 'P-999';
UPDATE users SET last_password_change = '2023-01-01' WHERE username = 'jdoe';
UPDATE users SET last_password_change = '2023-02-15' WHERE username = 'asmith';
UPDATE users SET last_password_change = '2023-03-10' WHERE username = 'bwayne';
UPDATE users SET last_password_change = '2023-04-05' WHERE username = 'dking';