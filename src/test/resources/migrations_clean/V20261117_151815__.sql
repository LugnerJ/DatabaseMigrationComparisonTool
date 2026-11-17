DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS department_staff;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS system_logs;
DROP TABLE IF EXISTS user_profiles;
DROP TABLE IF EXISTS users;
DROP ROLE IF EXISTS app_manager;
DROP ROLE IF EXISTS data_analyst;
CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(255) NOT NULL UNIQUE,
    email VARCHAR(255) NOT NULL UNIQUE,
    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    last_login TIMESTAMP
);
CREATE TABLE user_profiles (
    profile_id SERIAL PRIMARY KEY,
    user_id INT NOT NULL REFERENCES users(user_id),
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    bio TEXT,
    date_of_birth DATE
);
CREATE TABLE departments (
    dept_id SERIAL PRIMARY KEY,
    dept_name VARCHAR(150) NOT NULL,
    location VARCHAR(150)
);
CREATE TABLE department_staff (
    staff_id SERIAL PRIMARY KEY,
    dept_id INT NOT NULL REFERENCES departments(dept_id),
    user_id INT NOT NULL REFERENCES users(user_id),
    role_title VARCHAR(100),
    joined_date DATE
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    description TEXT,
    start_date DATE,
    budget NUMERIC(15, 2),
    manager_id INT REFERENCES users(user_id)
);
CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INT NOT NULL REFERENCES projects(project_id),
    user_id INT NOT NULL REFERENCES users(user_id),
    contribution_level INT
);
CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INT NOT NULL REFERENCES projects(project_id),
    task_name VARCHAR(255),
    due_date DATE,
    priority INT
);
CREATE TABLE system_logs (
    log_id SERIAL PRIMARY KEY,
    event_type VARCHAR(50),
    message TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE ROLE app_manager WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE data_analyst WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE, DELETE ON users, user_profiles, departments, department_staff, projects, project_members, project_tasks, system_logs TO app_manager;
GRANT SELECT ON users, user_profiles, departments, department_staff, projects, project_members, project_tasks TO data_analyst;
INSERT INTO users (username, email) VALUES ('admin_root', 'admin@system.local');
INSERT INTO departments (dept_name, location) VALUES ('Engineering', 'Building A');
INSERT INTO departments (dept_name, location) VALUES ('Human Resources', 'Building B');
INSERT INTO departments (dept_name, location) VALUES ('Marketing', 'Building C');
INSERT INTO projects (title, description, budget) VALUES ('Cloud Migration', 'Moving data to cloud', 50000.00);
INSERT INTO projects (title, description, budget) VALUES ('AI Research', 'Developing neural models', 120000.00);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'Setup VPC', 1);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'Database Schema', 2);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (2, 'Data Collection', 1);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (2, 'Model Training', 3);
INSERT INTO system_logs (event_type, message) VALUES ('INIT', 'Schema structure deployed successfully');
INSERT INTO system_logs (event_type, message) VALUES ('AUTH', 'Roles created for management and analysis');
ALTER TABLE users ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE users ADD COLUMN address TEXT;
ALTER TABLE projects ADD COLUMN status VARCHAR(50);
ALTER TABLE projects ADD COLUMN priority_level INT;
ALTER TABLE departments ADD COLUMN budget_code VARCHAR(20);
ALTER TABLE departments ADD COLUMN head_of_dept INT;
ALTER TABLE project_tasks ADD COLUMN assigned_to INT;
ALTER TABLE project_tasks ADD COLUMN estimated_hours INT;
ALTER TABLE system_logs ADD COLUMN severity_level INT;
ALTER TABLE system_logs ADD COLUMN component_name VARCHAR(100);
INSERT INTO user_profiles (user_id, first_name, last_name) VALUES (1, 'System', 'Admin');
INSERT INTO department_staff (dept_id, user_id, role_title) VALUES (1, 1, 'Lead Engineer');
UPDATE users SET last_login = CURRENT_TIMESTAMP WHERE username = 'admin_root';
UPDATE projects SET status = 'IN_PROGRESS' WHERE title = 'Cloud Migration';
UPDATE projects SET status = 'PLANNING' WHERE title = 'AI Research';
UPDATE project_tasks SET estimated_hours = 40 WHERE task_name = 'Setup VPC';
UPDATE project_tasks SET estimated_hours = 80 WHERE task_name = 'Database Schema';
UPDATE project_tasks SET estimated_hours = 120 WHERE task_name = 'Data Collection';
UPDATE project_tasks SET estimated_hours = 500 WHERE task_name = 'Model Training';
UPDATE system_logs SET severity_level = 1, component_name = 'DATABASE' WHERE event_type = 'INIT';
UPDATE system_logs SET severity_level = 2, component_name = 'IAM' WHERE event_type = 'AUTH';
INSERT INTO system_logs (event_type, message, severity_level, component_name) VALUES ('CONFIG', 'Columns altered successfully', 1, 'DATABASE');
INSERT INTO system_logs (event_type, message, severity_level, component_name) VALUES ('CONFIG', 'Data populated successfully', 1, 'DATABASE');
INSERT INTO system_logs (event_type, message, severity_level, component_name) VALUES ('MAINTENANCE', 'Migration sequence complete', 1, 'CORE');
-- Final validation check placeholder
SELECT count(*) FROM users;
SELECT count(*) FROM projects;
SELECT count(*) FROM project_tasks;
SELECT count(*) FROM departments;
SELECT count(*) FROM department_staff;
SELECT count(*) FROM system_logs;