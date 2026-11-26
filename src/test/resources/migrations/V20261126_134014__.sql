DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS department_members;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS user_profiles;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS application_user;
DROP USER IF EXISTS report_user;
CREATE TABLE users (
    user_id INTEGER PRIMARY KEY,
    username VARCHAR(50) UNIQUE NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    status VARCHAR(20) DEFAULT 'active',
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE user_profiles (
    profile_id INTEGER PRIMARY KEY,
    user_id INTEGER UNIQUE REFERENCES users(user_id),
    first_name VARCHAR(50),
    last_name VARCHAR(50),
    phone_number VARCHAR(20),
    address_line1 VARCHAR(100),
    city VARCHAR(50),
    postal_code VARCHAR(10)
);
CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    manager_id INTEGER REFERENCES users(user_id)
);
CREATE TABLE department_members (
    member_id INTEGER PRIMARY KEY,
    dept_id INTEGER REFERENCES departments(dept_id),
    user_id INTEGER REFERENCES users(user_id),
    role VARCHAR(50)
);
CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(100) NOT NULL,
    start_date DATE,
    end_date DATE,
    budget NUMERIC(15, 2),
    dept_id INTEGER REFERENCES departments(dept_id)
);
CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_name VARCHAR(100),
    priority INTEGER,
    assigned_to INTEGER REFERENCES users(user_id),
    estimated_hours INTEGER
);
CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(task_id),
    user_id INTEGER REFERENCES users(user_id),
    hours_worked INTEGER
);
CREATE USER application_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER report_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE ON users TO application_user;
GRANT SELECT, INSERT, UPDATE ON user_profiles TO application_user;
GRANT SELECT, INSERT, UPDATE ON departments TO application_user;
GRANT SELECT, INSERT, UPDATE ON department_members TO application_user;
GRANT SELECT, INSERT, UPDATE ON projects TO application_user;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO application_user;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO application_user;
GRANT SELECT ON users TO report_user;
GRANT SELECT ON user_profiles TO report_user;
GRANT SELECT ON departments TO report_user;
GRANT SELECT ON department_members TO report_user;
GRANT SELECT ON projects TO report_user;
GRANT SELECT ON project_tasks TO report_user;
GRANT SELECT ON project_assignments TO report_user;
INSERT INTO users (user_id, username, email) VALUES (1, 'admin_user', 'admin@company.com');
INSERT INTO user_profiles (profile_id, user_id, first_name, last_name) VALUES (1, 1, 'System', 'Admin');
INSERT INTO departments (dept_id, dept_name, manager_id) VALUES (1, 'Engineering', 1);
INSERT INTO projects (project_id, project_name, budget, dept_id) VALUES (1, 'Migration Project', 50000.00, 1);
INSERT INTO project_tasks (task_id, project_id, task_name, priority) VALUES (1, 1, 'Setup Database', 1);
INSERT INTO project_tasks (task_id, project_id, task_name, priority) VALUES (2, 1, 'Create Tables', 1);
INSERT INTO project_tasks (task_id, project_id, task_name, priority) VALUES (3, 1, 'Define Roles', 2);
INSERT INTO project_tasks (task_id, project_id, task_name, priority) VALUES (4, 1, 'Set Permissions', 2);
INSERT INTO project_tasks (task_id, project_id, task_name, priority) VALUES (5, 1, 'Insert Records', 3);
INSERT INTO project_tasks (task_id, project_id, task_name, priority) VALUES (6, 1, 'Verification', 3);
INSERT INTO project_tasks (task_id, project_id, task_name, priority) VALUES (7, 1, 'Documentation', 4);
INSERT INTO project_tasks (task_id, project_id, task_name, priority) VALUES (8, 1, 'Clean up', 5);
INSERT INTO project_tasks (task_id, project_id, task_name, priority) VALUES (9, 1, 'Backup', 1);
INSERT INTO project_tasks (task_id, project_id, task_name, priority) VALUES (10, 1, 'Optimization', 2);
ALTER TABLE users ADD COLUMN last_login TIMESTAMP;
ALTER TABLE users ADD COLUMN failed_attempts INTEGER DEFAULT 0;
ALTER TABLE departments ADD COLUMN budget_limit NUMERIC(15, 2) DEFAULT 100000.00;
ALTER TABLE projects ADD COLUMN status VARCHAR(20) DEFAULT 'planning';
ALTER TABLE project_tasks ADD COLUMN due_date DATE;
ALTER TABLE user_profiles ADD COLUMN bio TEXT;
ALTER TABLE users ADD COLUMN nickname VARCHAR(50);
ALTER TABLE departments ADD COLUMN location VARCHAR(100);
ALTER TABLE project_assignments ADD COLUMN created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE project_tasks ADD COLUMN complexity_level INTEGER DEFAULT 1;