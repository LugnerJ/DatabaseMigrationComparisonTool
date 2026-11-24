DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS company_departments;
DROP TABLE IF EXISTS user_profiles;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS app_admin;
DROP USER IF EXISTS app_editor;
CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(100) UNIQUE NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    last_login TIMESTAMP,
    bio TEXT,
    preferences TEXT
);
CREATE TABLE user_profiles (
    profile_id SERIAL PRIMARY KEY,
    user_id INTEGER UNIQUE NOT NULL REFERENCES users(user_id),
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    date_of_birth DATE,
    address_line1 VARCHAR(255),
    city VARCHAR(100),
    postal_code VARCHAR(20)
);
CREATE TABLE company_departments (
    dept_id SERIAL PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    manager_id INTEGER REFERENCES users(user_id),
    budget NUMERIC(15, 2),
    location_code VARCHAR(10)
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(200) NOT NULL,
    dept_id INTEGER REFERENCES company_departments(dept_id),
    start_date DATE,
    end_date DATE,
    is_active BOOLEAN DEFAULT TRUE,
    priority_level INTEGER
);
CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users(user_id),
    role_name VARCHAR(50),
    joined_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    assigned_user_id INTEGER REFERENCES users(user_id),
    task_name VARCHAR(255) NOT NULL,
    description TEXT,
    due_date TIMESTAMP,
    status VARCHAR(20)
);
CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(task_id),
    user_id INTEGER REFERENCES users(user_id),
    comment_text TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(task_id),
    project_id INTEGER REFERENCES projects(project_id),
    assignment_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    notes TEXT
);
CREATE USER app_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_editor WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO app_admin;
GRANT SELECT, INSERT, UPDATE ON ALL TABLES IN SCHEMA public TO app_editor;
INSERT INTO users (username, email, bio) VALUES ('admin_user', 'admin@corp.com', 'System Administrator');
INSERT INTO company_departments (dept_name, budget) VALUES ('Engineering', 500000.00);
INSERT INTO company_departments (dept_name, budget) VALUES ('Human Resources', 100000.00);
INSERT INTO company_departments (dept_name, budget) VALUES ('Marketing', 250000.00);
INSERT INTO company_departments (dept_name, budget) VALUES ('Sales', 300000.00);
INSERT INTO company_departments (dept_name, budget) VALUES ('Finance', 200000.00);
INSERT INTO projects (project_name, dept_id, priority_level) VALUES ('Alpha Migration', 1, 1);
INSERT INTO projects (project_name, dept_id, priority_level) VALUES ('Beta Release', 1, 2);
INSERT INTO projects (project_name, dept_id, priority_level) VALUES ('Q3 Campaign', 3, 1);
INSERT INTO projects (project_name, dept_id, priority_level) VALUES ('Staff Training', 2, 3);
INSERT INTO projects (project_name, dept_id, priority_level) VALUES ('Audit 2024', 5, 2);
ALTER TABLE users ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN description TEXT;
ALTER TABLE company_departments ADD COLUMN description TEXT;
INSERT INTO project_tasks (project_id, task_name, status) VALUES (1, 'Database Schema Setup', 'OPEN');
INSERT INTO project_tasks (project_id, task_name, status) VALUES (1, 'User Migration Script', 'IN_PROGRESS');
INSERT INTO project_tasks (project_id, task_name, status) VALUES (2, 'Feature Branching', 'OPEN');
INSERT INTO project_tasks (project_id, task_name, status) VALUES (3, 'Ad Creative Design', 'COMPLETED');
INSERT INTO project_tasks (project_id, task_name, status) VALUES (5, 'Financial Documentation', 'OPEN');
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (1, 1, 'Initial setup started');
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (1, 1, 'Reviewing constraints');
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (2, 1, 'Data integrity tests passed');
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (4, 1, 'Looks good for review');
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (5, 1, 'Waiting for invoices');
INSERT INTO project_assignments (task_id, project_id, notes) VALUES (1, 1, 'Urgent');
INSERT INTO project_assignments (task_id, project_id, notes) VALUES (2, 1, 'High priority');
INSERT INTO project_assignments (task_id, project_id, notes) VALUES (3, 2, 'Medium priority');
INSERT INTO project_assignments (task_id, project_id, notes) VALUES (4, 3, 'Regular');
INSERT INTO project_assignments (task_id, project_id, notes) VALUES (5, 5, 'Requires manager approval');
UPDATE users SET bio = 'Updated biography entry' WHERE user_id = 1;
UPDATE projects SET is_active = FALSE WHERE priority_level > 3;
UPDATE project_tasks SET status = 'COMPLETED' WHERE task_id = 1;
UPDATE project_tasks SET status = 'IN_PROGRESS' WHERE task_id = 5;
UPDATE project_assignments SET notes = 'Updated note' WHERE assignment_id = 1;
UPDATE company_departments SET budget = budget * 1.1 WHERE dept_name = 'Engineering';
DELETE FROM task_comments WHERE comment_text = 'Waiting for invoices';
DELETE FROM project_assignments WHERE assignment_id = 5;
INSERT INTO users (username, email) VALUES ('temp_dev', 'dev@corp.com');
INSERT INTO user_profiles (user_id, first_name, last_name) VALUES (2, 'John', 'Doe');
INSERT INTO project_members (project_id, user_id, role_name) VALUES (1, 2, 'Developer');
INSERT INTO project_members (project_id, user_id, role_name) VALUES (2, 2, 'Lead');
UPDATE users SET active = FALSE WHERE username = 'temp_dev';
ALTER TABLE users ADD COLUMN internal_id VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE projects ADD COLUMN manager_email VARCHAR(255);
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (1, 1, 'Cleanup completed');
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (2, 1, 'Finalizing sync');
INSERT INTO project_assignments (task_id, project_id, notes) VALUES (1, 1, 'Finalized');