DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS profiles;
DROP TABLE IF EXISTS users;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS app_user;
DROP USER IF EXISTS report_user;
CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    code VARCHAR(10) UNIQUE NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE users (
    id SERIAL PRIMARY KEY,
    username VARCHAR(50) UNIQUE NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    department_id INTEGER REFERENCES departments(id),
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE profiles (
    user_id INTEGER PRIMARY KEY REFERENCES users(id),
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    bio TEXT,
    birth_date DATE,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    status VARCHAR(50),
    created_by INTEGER REFERENCES users(id)
);
CREATE TABLE project_members (
    project_id INTEGER REFERENCES projects(id),
    user_id INTEGER REFERENCES users(id),
    role VARCHAR(50),
    joined_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (project_id, user_id)
);
CREATE TABLE tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    assigned_to INTEGER REFERENCES users(id),
    title VARCHAR(255) NOT NULL,
    description TEXT,
    priority INTEGER DEFAULT 1,
    due_date TIMESTAMP WITH TIME ZONE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE task_comments (
    id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(id),
    user_id INTEGER REFERENCES users(id),
    comment_text TEXT NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_assignments (
    id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(id),
    user_id INTEGER REFERENCES users(id),
    hours_allocated INTEGER,
    assignment_date DATE DEFAULT CURRENT_DATE
);
CREATE USER app_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER report_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO app_user;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO report_user;
INSERT INTO departments (name, code) VALUES ('Engineering', 'ENG');
INSERT INTO departments (name, code) VALUES ('Marketing', 'MKT');
INSERT INTO departments (name, code) VALUES ('Human Resources', 'HR');
INSERT INTO users (username, email, department_id) VALUES ('jdoe', 'jdoe@example.com', 1);
INSERT INTO users (username, email, department_id) VALUES ('asmith', 'asmith@example.com', 2);
INSERT INTO projects (name, budget, status, created_by) VALUES ('Database Migration', 50000.00, 'ACTIVE', 1);
INSERT INTO tasks (project_id, title, description) VALUES (1, 'Initial Schema Design', 'Design the tables for the project management system');
INSERT INTO tasks (project_id, title, description) VALUES (1, 'User Migration', 'Move legacy users to new structure');
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (1, 1, 'Starting the schema design phase');
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (2, 2, 'Wait for approval from lead developer');
INSERT INTO project_assignments (task_id, user_id, hours_allocated) VALUES (1, 1, 40);
INSERT INTO project_assignments (task_id, user_id, hours_allocated) VALUES (2, 2, 20);
UPDATE tasks SET priority = 5 WHERE id = 1;
UPDATE projects SET status = 'COMPLETED' WHERE id = 1 AND budget < 60000;
ALTER TABLE users ADD COLUMN last_login TIMESTAMP WITH TIME ZONE;
ALTER TABLE tasks ADD COLUMN status VARCHAR(20) DEFAULT 'TODO';
ALTER TABLE projects ADD COLUMN version INTEGER DEFAULT 1;
ALTER TABLE departments ADD COLUMN manager_id INTEGER REFERENCES users(id);
ALTER TABLE profiles ADD COLUMN preferences TEXT;
INSERT INTO departments (name, code) VALUES ('Operations', 'OPS');
INSERT INTO users (username, email, department_id) VALUES ('ops_manager', 'ops@example.com', 4);
UPDATE departments SET manager_id = 3 WHERE code = 'OPS';
INSERT INTO tasks (project_id, title, description, priority) VALUES (1, 'Performance Tuning', 'Optimize indices and query execution plans', 3);
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (3, 1, 'Reviewing the query execution plans');
INSERT INTO project_assignments (task_id, user_id, hours_allocated) VALUES (3, 1, 15);
INSERT INTO tasks (project_id, title, description, priority) VALUES (1, 'Documentation', 'Write technical documentation', 2);
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (4, 2, 'Documentation is ready for review');
INSERT INTO project_assignments (task_id, user_id, hours_allocated) VALUES (4, 2, 10);
UPDATE tasks SET status = 'IN_PROGRESS' WHERE priority > 3;
DELETE FROM task_comments WHERE id = 2;
INSERT INTO tasks (project_id, title, description, priority) VALUES (1, 'Testing', 'Perform integration testing', 4);
INSERT INTO project_assignments (task_id, user_id, hours_allocated) VALUES (5, 1, 30);
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (5, 1, 'Running unit tests now');
INSERT INTO projects (name, budget, status, created_by) VALUES ('Cloud Infrastructure', 120000.00, 'PLANNED', 1);
INSERT INTO tasks (project_id, title, description, priority) VALUES (2, 'Provision Servers', 'Set up staging environment', 5);
INSERT INTO project_assignments (task_id, user_id, hours_allocated) VALUES (6, 1, 60);
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (6, 1, 'AWS resources provisioned');
UPDATE projects SET status = 'ONGOING' WHERE name = 'Cloud Infrastructure';
DELETE FROM projects WHERE status = 'ARCHIVED';
INSERT INTO departments (name, code) VALUES ('Sales', 'SLS');
INSERT INTO users (username, email, department_id) VALUES ('sales_lead', 'sales@example.com', 5);
UPDATE departments SET manager_id = 4 WHERE code = 'SLS';
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (5, 2, 'Integration tests passed!');
INSERT INTO project_assignments (task_id, user_id, hours_allocated) VALUES (5, 2, 5);
ALTER TABLE users ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN priority_level INTEGER DEFAULT 1;
ALTER TABLE tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE task_comments ADD COLUMN is_private BOOLEAN DEFAULT FALSE;
ALTER TABLE profiles ADD COLUMN profile_picture_url VARCHAR(500);