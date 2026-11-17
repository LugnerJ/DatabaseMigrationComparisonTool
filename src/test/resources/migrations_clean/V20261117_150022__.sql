DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS department_staff;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS app_admin;
DROP USER IF EXISTS app_reporter;
CREATE USER app_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_reporter WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(255) NOT NULL UNIQUE,
    email VARCHAR(255) NOT NULL UNIQUE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    access_level INTEGER DEFAULT 1
);
CREATE TABLE departments (
    dept_id SERIAL PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    budget_code VARCHAR(50),
    established_date DATE
);
CREATE TABLE department_staff (
    staff_id SERIAL PRIMARY KEY,
    dept_id INTEGER REFERENCES departments(dept_id),
    user_id INTEGER REFERENCES users(user_id),
    role_description TEXT
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    lead_user_id INTEGER REFERENCES users(user_id),
    status VARCHAR(50)
);
CREATE TABLE project_members (
    membership_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users(user_id),
    assigned_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_name VARCHAR(255),
    priority INTEGER,
    due_date TIMESTAMP WITH TIME ZONE,
    completed BOOLEAN DEFAULT FALSE,
    estimated_hours NUMERIC(10, 2)
);
GRANT SELECT, INSERT, UPDATE ON users TO app_admin;
GRANT SELECT, INSERT, UPDATE ON departments TO app_admin;
GRANT SELECT, INSERT, UPDATE ON department_staff TO app_admin;
GRANT SELECT, INSERT, UPDATE ON projects TO app_admin;
GRANT SELECT, INSERT, UPDATE ON project_members TO app_admin;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO app_admin;
GRANT SELECT ON users TO app_reporter;
GRANT SELECT ON departments TO app_reporter;
GRANT SELECT ON projects TO app_reporter;
GRANT SELECT ON project_tasks TO app_reporter;
INSERT INTO users (username, email, access_level) VALUES ('admin_user', 'admin@corp.com', 10);
INSERT INTO departments (dept_name, budget_code) VALUES ('Engineering', 'ENG-001');
INSERT INTO departments (dept_name, budget_code) VALUES ('Human Resources', 'HR-001');
INSERT INTO projects (project_name, status) VALUES ('Cloud Migration', 'IN_PROGRESS');
INSERT INTO projects (project_name, status) VALUES ('Database Upgrade', 'PLANNED');
INSERT INTO project_tasks (project_id, task_name, priority, estimated_hours) VALUES (1, 'Setup VPC', 1, 40.00);
INSERT INTO project_tasks (project_id, task_name, priority, estimated_hours) VALUES (1, 'Configure RDS', 1, 20.50);
INSERT INTO project_tasks (project_id, task_name, priority, estimated_hours) VALUES (2, 'Backup Data', 2, 5.00);
INSERT INTO project_tasks (project_id, task_name, priority, estimated_hours) VALUES (2, 'Run Schema Migration', 1, 12.00);
INSERT INTO project_tasks (project_id, task_name, priority, estimated_hours) VALUES (2, 'Validate Constraints', 3, 3.50);
INSERT INTO project_tasks (project_id, task_name, priority, estimated_hours) VALUES (1, 'Implement Auth', 2, 15.00);
INSERT INTO project_tasks (project_id, task_name, priority, estimated_hours) VALUES (1, 'Load Balancing', 1, 8.00);
INSERT INTO project_tasks (project_id, task_name, priority, estimated_hours) VALUES (2, 'Performance Tuning', 2, 25.00);
ALTER TABLE users ADD COLUMN last_login TIMESTAMP WITH TIME ZONE;
ALTER TABLE users ADD COLUMN department_id INTEGER;
ALTER TABLE projects ADD COLUMN priority_level VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN assigned_user_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN audit_log TEXT;
ALTER TABLE departments ADD COLUMN office_location VARCHAR(100);
ALTER TABLE departments ADD COLUMN manager_id INTEGER;
UPDATE users SET last_login = CURRENT_TIMESTAMP WHERE username = 'admin_user';
UPDATE projects SET priority_level = 'HIGH' WHERE status = 'IN_PROGRESS';
UPDATE projects SET priority_level = 'MEDIUM' WHERE status = 'PLANNED';
UPDATE project_tasks SET audit_log = 'Created via migration' WHERE task_id > 0;
UPDATE departments SET office_location = 'Building A' WHERE dept_name = 'Engineering';
UPDATE departments SET office_location = 'Building B' WHERE dept_name = 'Human Resources';