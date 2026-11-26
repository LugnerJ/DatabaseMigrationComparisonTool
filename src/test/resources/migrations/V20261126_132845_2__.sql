DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS user_profiles;
DROP TABLE IF EXISTS system_users;
DROP USER IF EXISTS application_admin;
DROP USER IF EXISTS application_viewer;
CREATE USER application_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER application_viewer WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE system_users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(255) NOT NULL,
    email VARCHAR(255) NOT NULL,
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE user_profiles (
    profile_id SERIAL PRIMARY KEY,
    user_id INTEGER NOT NULL REFERENCES system_users(user_id),
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    bio TEXT,
    date_of_birth DATE
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    start_date DATE NOT NULL,
    end_date DATE,
    budget NUMERIC(15, 2),
    status VARCHAR(50) DEFAULT 'planned'
);
CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER NOT NULL REFERENCES projects(project_id),
    task_name VARCHAR(255) NOT NULL,
    priority INTEGER DEFAULT 1,
    estimated_hours INTEGER
);
CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    user_id INTEGER NOT NULL REFERENCES system_users(user_id),
    task_id INTEGER NOT NULL REFERENCES project_tasks(task_id),
    role VARCHAR(100),
    assigned_date DATE DEFAULT CURRENT_DATE
);
INSERT INTO system_users (username, email) VALUES ('admin_user', 'admin@example.com');
INSERT INTO system_users (username, email) VALUES ('viewer_user', 'viewer@example.com');
INSERT INTO projects (project_name, start_date, budget) VALUES ('Alpha Project', '2023-01-01', 50000.00);
INSERT INTO projects (project_name, start_date, budget) VALUES ('Beta Project', '2023-06-01', 75000.00);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'Initial Analysis', 3);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'Development Phase', 2);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (2, 'Design Review', 1);
INSERT INTO project_assignments (user_id, task_id, role) VALUES (1, 1, 'Manager');
INSERT INTO project_assignments (user_id, task_id, role) VALUES (2, 2, 'Developer');
GRANT SELECT ON system_users TO application_viewer;
GRANT SELECT ON user_profiles TO application_viewer;
GRANT SELECT ON projects TO application_viewer;
GRANT SELECT ON project_tasks TO application_viewer;
GRANT SELECT ON project_assignments TO application_viewer;
GRANT ALL PRIVILEGES ON system_users TO application_admin;
GRANT ALL PRIVILEGES ON user_profiles TO application_admin;
GRANT ALL PRIVILEGES ON projects TO application_admin;
GRANT ALL PRIVILEGES ON project_tasks TO application_admin;
GRANT ALL PRIVILEGES ON project_assignments TO application_admin;
ALTER TABLE system_users ADD COLUMN last_login TIMESTAMP WITH TIME ZONE;
ALTER TABLE system_users ADD COLUMN department VARCHAR(100);
ALTER TABLE system_users ADD COLUMN employee_id INTEGER;
ALTER TABLE projects ADD COLUMN manager_id INTEGER;
ALTER TABLE projects ADD COLUMN region VARCHAR(50);
ALTER TABLE projects ADD COLUMN priority_level INTEGER;
ALTER TABLE user_profiles ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE user_profiles ADD COLUMN address_line1 VARCHAR(255);
ALTER TABLE user_profiles ADD COLUMN city VARCHAR(100);
ALTER TABLE user_profiles ADD COLUMN zip_code VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN due_date DATE;
ALTER TABLE project_tasks ADD COLUMN completion_percentage INTEGER;
ALTER TABLE project_tasks ADD COLUMN assigned_manager VARCHAR(100);
ALTER TABLE project_assignments ADD COLUMN hours_worked INTEGER;
ALTER TABLE project_assignments ADD COLUMN note TEXT;
ALTER TABLE project_assignments ADD COLUMN status VARCHAR(50);
UPDATE system_users SET department = 'IT' WHERE username = 'admin_user';
UPDATE system_users SET department = 'HR' WHERE username = 'viewer_user';
UPDATE projects SET region = 'North' WHERE project_name = 'Alpha Project';
UPDATE projects SET region = 'South' WHERE project_name = 'Beta Project';
UPDATE project_tasks SET completion_percentage = 0 WHERE priority = 1;
UPDATE project_tasks SET completion_percentage = 50 WHERE priority = 2;
UPDATE project_tasks SET completion_percentage = 100 WHERE priority = 3;
INSERT INTO system_users (username, email) VALUES ('dev_one', 'dev1@example.com');
INSERT INTO system_users (username, email) VALUES ('dev_two', 'dev2@example.com');
INSERT INTO system_users (username, email) VALUES ('qa_one', 'qa1@example.com');
INSERT INTO system_users (username, email) VALUES ('qa_two', 'qa2@example.com');
INSERT INTO system_users (username, email) VALUES ('hr_one', 'hr1@example.com');
INSERT INTO system_users (username, email) VALUES ('hr_two', 'hr2@example.com');
INSERT INTO projects (project_name, start_date, budget) VALUES ('Gamma Project', '2024-01-01', 100000.00);
INSERT INTO project_tasks (project_id, task_name) VALUES (3, 'Infrastructure Setup');
INSERT INTO project_tasks (project_id, task_name) VALUES (3, 'Database Migration');
INSERT INTO project_tasks (project_id, task_name) VALUES (3, 'Security Audit');
INSERT INTO user_profiles (user_id, first_name, last_name) VALUES (3, 'Alice', 'Smith');
INSERT INTO user_profiles (user_id, first_name, last_name) VALUES (4, 'Bob', 'Jones');
INSERT INTO user_profiles (user_id, first_name, last_name) VALUES (5, 'Charlie', 'Brown');
INSERT INTO user_profiles (user_id, first_name, last_name) VALUES (6, 'David', 'Wilson');
INSERT INTO user_profiles (user_id, first_name, last_name) VALUES (7, 'Eve', 'Davis');
INSERT INTO user_profiles (user_id, first_name, last_name) VALUES (8, 'Frank', 'Miller');
INSERT INTO project_assignments (user_id, task_id, role) VALUES (3, 4, 'Lead');
INSERT INTO project_assignments (user_id, task_id, role) VALUES (4, 5, 'Support');
INSERT INTO project_assignments (user_id, task_id, role) VALUES (5, 6, 'Auditor');
INSERT INTO project_assignments (user_id, task_id, role) VALUES (6, 4, 'Tester');
INSERT INTO project_assignments (user_id, task_id, role) VALUES (7, 5, 'Tester');
INSERT INTO project_assignments (user_id, task_id, role) VALUES (8, 6, 'Auditor');
ALTER TABLE system_users ADD COLUMN site_code VARCHAR(10);
ALTER TABLE system_users ADD COLUMN clearance_level INTEGER;
ALTER TABLE projects ADD COLUMN sponsor_name VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN difficulty_score INTEGER;
ALTER TABLE project_assignments ADD COLUMN is_remote BOOLEAN;
UPDATE system_users SET site_code = 'NYC', clearance_level = 5 WHERE username = 'admin_user';
UPDATE system_users SET site_code = 'LON', clearance_level = 1 WHERE username = 'viewer_user';
UPDATE projects SET sponsor_name = 'Corporate' WHERE status = 'planned';
UPDATE project_tasks SET difficulty_score = 10;
UPDATE project_assignments SET is_remote = TRUE;
INSERT INTO system_users (username, email) VALUES ('temp_user', 'temp@example.com');
INSERT INTO project_tasks (project_id, task_name) VALUES (1, 'Cleanup');
INSERT INTO project_assignments (user_id, task_id, role) VALUES (9, 7, 'Observer')