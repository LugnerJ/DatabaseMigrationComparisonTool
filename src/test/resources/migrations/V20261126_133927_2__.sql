DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS task_metadata;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employee_profiles;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS application_manager;
DROP USER IF EXISTS report_viewer;
CREATE TABLE departments (
    dept_id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    office_location VARCHAR(255),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(100) UNIQUE NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    is_active BOOLEAN DEFAULT TRUE,
    last_login TIMESTAMP,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE employee_profiles (
    profile_id SERIAL PRIMARY KEY,
    user_id INTEGER UNIQUE REFERENCES users(user_id),
    dept_id INTEGER REFERENCES departments(dept_id),
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    hire_date DATE,
    salary INTEGER,
    job_title VARCHAR(100)
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    manager_id INTEGER REFERENCES users(user_id),
    status VARCHAR(50),
    priority INTEGER
);
CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    assigned_to INTEGER REFERENCES users(user_id),
    title VARCHAR(255) NOT NULL,
    description TEXT,
    due_date TIMESTAMP,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE task_metadata (
    meta_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    estimated_hours INTEGER,
    actual_hours INTEGER,
    complexity_score INTEGER,
    last_modified TIMESTAMP
);
CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    user_id INTEGER REFERENCES users(user_id),
    comment_text TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users(user_id),
    role_name VARCHAR(100),
    joined_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE USER application_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER report_viewer WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE, DELETE ON departments TO application_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON users TO application_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON employee_profiles TO application_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO application_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON tasks TO application_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON task_metadata TO application_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON task_comments TO application_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_assignments TO application_manager;
GRANT SELECT ON departments TO report_viewer;
GRANT SELECT ON users TO report_viewer;
GRANT SELECT ON employee_profiles TO report_viewer;
GRANT SELECT ON projects TO report_viewer;
GRANT SELECT ON tasks TO report_viewer;
GRANT SELECT ON task_metadata TO report_viewer;
GRANT SELECT ON task_comments TO report_viewer;
GRANT SELECT ON project_assignments TO report_viewer;
INSERT INTO departments (name, office_location, budget) VALUES ('Engineering', 'Building A', 500000.00);
INSERT INTO departments (name, office_location, budget) VALUES ('Marketing', 'Building B', 250000.00);
INSERT INTO users (username, email) VALUES ('admin_user', 'admin@corp.com');
INSERT INTO users (username, email) VALUES ('dev_user_01', 'dev01@corp.com');
INSERT INTO employee_profiles (user_id, dept_id, first_name, last_name, salary) VALUES (1, 1, 'John', 'Doe', 90000);
INSERT INTO employee_profiles (user_id, dept_id, first_name, last_name, salary) VALUES (2, 1, 'Jane', 'Smith', 85000);
INSERT INTO projects (project_name, manager_id, status) VALUES ('Database Migration', 1, 'In Progress');
INSERT INTO tasks (project_id, assigned_to, title) VALUES (1, 2, 'Setup Tables');
INSERT INTO task_metadata (task_id, estimated_hours, actual_hours) VALUES (1, 10, 2);
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (1, 1, 'Start the migration');
INSERT INTO project_assignments (project_id, user_id, role_name) VALUES (1, 2, 'Lead Developer');
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(20);
ALTER TABLE users ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE tasks ADD COLUMN severity_level INTEGER;
ALTER TABLE projects ADD COLUMN description TEXT;
ALTER TABLE employee_profiles ADD COLUMN active_status BOOLEAN DEFAULT TRUE;
ALTER TABLE task_comments ADD COLUMN visibility_flag BOOLEAN DEFAULT TRUE;
ALTER TABLE project_assignments ADD COLUMN is_primary_assignment BOOLEAN DEFAULT TRUE;
ALTER TABLE task_metadata ADD COLUMN archived_status BOOLEAN DEFAULT FALSE;
INSERT INTO departments (name, office_location, budget, internal_code) VALUES ('HR', 'Building C', 100000.00, 'HR-001');
INSERT INTO users (username, email, phone_number) VALUES ('hr_manager', 'hr@corp.com', '555-0101');
INSERT INTO projects (project_name, manager_id, status, description) VALUES ('Annual Review', 1, 'Planning', 'Yearly review cycle');
INSERT INTO tasks (project_id, assigned_to, title, severity_level) VALUES (2, 1, 'Collect Feedback', 3);
INSERT INTO task_metadata (task_id, estimated_hours, actual_hours, complexity_score) VALUES (2, 40, 5, 8);
INSERT INTO task_comments (task_id, user_id, comment_text, visibility_flag) VALUES (2, 1, 'Initiate feedback collection', TRUE);
INSERT INTO project_assignments (project_id, user_id, role_name, is_primary_assignment) VALUES (2, 1, 'Project Owner', TRUE);
ALTER TABLE departments ADD COLUMN manager_email VARCHAR(255);
ALTER TABLE users ADD COLUMN registration_ip VARCHAR(50);
ALTER TABLE tasks ADD COLUMN category_type VARCHAR(50);
ALTER TABLE projects ADD COLUMN target_market VARCHAR(100);
ALTER TABLE employee_profiles ADD COLUMN office_extension INTEGER;
ALTER TABLE task_comments ADD COLUMN edit_count INTEGER DEFAULT 0;
ALTER TABLE project_assignments ADD COLUMN end_date_expected DATE;
ALTER TABLE task_metadata ADD COLUMN verification_timestamp TIMESTAMP;
UPDATE departments SET manager_email = 'dept.lead@corp.com' WHERE name = 'Engineering';
UPDATE users SET registration_ip = '192.168.1.1' WHERE username = 'admin_user';
UPDATE tasks SET category_type = 'Technical' WHERE title = 'Setup Tables';
UPDATE projects SET target_market = 'Internal' WHERE project_name = 'Database Migration';
UPDATE employee_profiles SET office_extension = 101 WHERE first_name = 'John';
UPDATE task_comments SET edit_count = 1 WHERE comment_text = 'Start the migration';
UPDATE project_assignments SET end_date_expected = '2024-12-31' WHERE role_name = 'Lead Developer';
UPDATE task_metadata SET verification_timestamp = CURRENT_TIMESTAMP WHERE estimated_hours = 10;
CREATE TABLE system_logs (log_id SERIAL PRIMARY KEY, event_type VARCHAR(100), log_entry TEXT, occurred_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP);
GRANT SELECT, INSERT ON system_logs TO application_manager;
GRANT SELECT ON system_logs TO report_viewer;
INSERT INTO system_logs (event_type, log_entry) VALUES ('MIGRATION_EXEC', 'Completed database schema initialization')