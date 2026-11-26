DROP TABLE IF EXISTS project_memberships;
DROP TABLE IF EXISTS task_assignments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users_profiles;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS app_user_role;
DROP USER IF EXISTS application_svc;

CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    manager_id INTEGER,
    budget_allocation DECIMAL(15, 2),
    is_active BOOLEAN DEFAULT TRUE,
    office_location VARCHAR(200)
);

CREATE TABLE users_profiles (
    user_id INTEGER PRIMARY KEY,
    username VARCHAR(50) NOT NULL UNIQUE,
    email VARCHAR(255) NOT NULL UNIQUE,
    dept_id INTEGER REFERENCES departments(dept_id),
    full_name VARCHAR(150),
    hired_date DATE,
    salary_grade SMALLINT,
    is_admin BOOLEAN DEFAULT FALSE,
    last_login TIMESTAMP WITH TIME ZONE
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(150) NOT NULL,
    start_date DATE,
    end_date DATE,
    budget_total DECIMAL(15, 2),
    status_code SMALLINT,
    owner_id INTEGER REFERENCES users_profiles(user_id)
);

CREATE TABLE tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_title VARCHAR(200),
    priority_level SMALLINT,
    due_date TIMESTAMP WITH TIME ZONE,
    is_completed BOOLEAN DEFAULT FALSE,
    estimated_hours INTEGER
);

CREATE TABLE task_assignments (
    assignment_id INTEGER PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    user_id INTEGER REFERENCES users_profiles(user_id),
    assigned_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    role_description VARCHAR(100)
);

CREATE TABLE project_memberships (
    membership_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users_profiles(user_id),
    access_level VARCHAR(20),
    joined_date DATE
);

CREATE ROLE app_user_role;
CREATE USER application_svc WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT app_user_role TO application_svc;
GRANT SELECT, INSERT, UPDATE ON departments TO app_user_role;
GRANT SELECT, INSERT, UPDATE ON users_profiles TO app_user_role;
GRANT SELECT, INSERT, UPDATE ON projects TO app_user_role;
GRANT SELECT, INSERT, UPDATE ON tasks TO app_user_role;
GRANT SELECT, INSERT, UPDATE ON task_assignments TO app_user_role;
GRANT SELECT, INSERT, UPDATE ON project_memberships TO app_user_role;

INSERT INTO departments (dept_id, dept_name, budget_allocation, office_location) VALUES (1, 'Engineering', 500000.00, 'Floor 1');
INSERT INTO departments (dept_id, dept_name, budget_allocation, office_location) VALUES (2, 'Marketing', 250000.00, 'Floor 2');
INSERT INTO departments (dept_id, dept_name, budget_allocation, office_location) VALUES (3, 'HR', 100000.00, 'Floor 3');

INSERT INTO users_profiles (user_id, username, email, dept_id, full_name, salary_grade) VALUES (1, 'admin_user', 'admin@corp.com', 1, 'System Admin', 10);
INSERT INTO users_profiles (user_id, username, email, dept_id, full_name, salary_grade) VALUES (2, 'dev_user', 'dev@corp.com', 1, 'Developer One', 8);

INSERT INTO projects (project_id, project_name, budget_total, status_code, owner_id) VALUES (101, 'Migration Alpha', 50000.00, 1, 1);
INSERT INTO projects (project_id, project_name, budget_total, status_code, owner_id) VALUES (102, 'Marketing Blitz', 30000.00, 1, 1);

INSERT INTO tasks (task_id, project_id, task_title, priority_level, estimated_hours) VALUES (1001, 101, 'Setup Database', 1, 40);
INSERT INTO tasks (task_id, project_id, task_title, priority_level, estimated_hours) VALUES (1002, 101, 'Write Procedures', 2, 20);

INSERT INTO task_assignments (assignment_id, task_id, user_id, role_description) VALUES (5001, 1001, 2, 'Lead Backend');
INSERT INTO task_assignments (assignment_id, task_id, user_id, role_description) VALUES (5002, 1002, 2, 'Scripting');

INSERT INTO project_memberships (membership_id, project_id, user_id, access_level, joined_date) VALUES (9001, 101, 2, 'Editor', '2023-01-01');

ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE users_profiles ADD COLUMN active_status BOOLEAN DEFAULT TRUE;
ALTER TABLE projects ADD COLUMN completion_percentage INTEGER DEFAULT 0;
ALTER TABLE tasks ADD COLUMN notes TEXT;
ALTER TABLE project_memberships ADD COLUMN notification_enabled BOOLEAN DEFAULT TRUE;

UPDATE departments SET internal_code = 'ENG-01' WHERE dept_id = 1;
UPDATE departments SET internal_code = 'MKT-01' WHERE dept_id = 2;
UPDATE departments SET internal_code = 'HR-01' WHERE dept_id = 3;

UPDATE projects SET completion_percentage = 10 WHERE project_id = 101;
UPDATE tasks SET notes = 'Prioritize schema definition' WHERE task_id = 1001;

INSERT INTO departments (dept_id, dept_name, budget_allocation, office_location, internal_code) VALUES (4, 'Sales', 150000.00, 'Floor 4', 'SAL-01');
INSERT INTO users_profiles (user_id, username, email, dept_id, full_name, salary_grade, active_status) VALUES (3, 'sales_user', 'sales@corp.com', 4, 'Sales Rep', 5, TRUE);
INSERT INTO project_memberships (membership_id, project_id, user_id, access_level, joined_date) VALUES (9002, 102, 3, 'Viewer', '2023-05-01');

ALTER TABLE task_assignments ADD COLUMN complexity_score INTEGER;
UPDATE task_assignments SET complexity_score = 5 WHERE assignment_id = 5001;
UPDATE task_assignments SET complexity_score = 3 WHERE assignment_id = 5002;

ALTER TABLE users_profiles ADD COLUMN personal_bio TEXT;
ALTER TABLE projects ADD COLUMN project_lead_email VARCHAR(255);
ALTER TABLE tasks ADD COLUMN severity_level VARCHAR(20);
UPDATE tasks SET severity_level = 'High' WHERE task_id = 1001;
UPDATE tasks SET severity_level = 'Medium' WHERE task_id = 1002;

ALTER TABLE departments ADD COLUMN region_id INTEGER;
UPDATE departments SET region_id = 10;
ALTER TABLE departments ADD COLUMN security_clearance_level INTEGER;
UPDATE departments SET security_clearance_level = 1;

ALTER TABLE project_memberships ADD COLUMN hourly_rate DECIMAL(10, 2);
UPDATE project_memberships SET hourly_rate = 75.00 WHERE membership_id = 9001;

CREATE TABLE IF NOT EXISTS audit_log (log_id SERIAL PRIMARY KEY, action VARCHAR(100), log_time TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP);
INSERT INTO audit_log (action) VALUES ('Migration Completed');
GRANT SELECT ON audit_log TO app_user_role;