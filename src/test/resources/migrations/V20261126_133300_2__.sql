DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS user_profiles;
DROP TABLE IF EXISTS users;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS developer_role;
DROP ROLE IF EXISTS app_user_admin;
DROP ROLE IF EXISTS app_user_guest;

CREATE TABLE departments (
    dept_id SERIAL PRIMARY KEY,
    dept_name VARCHAR(255) NOT NULL,
    dept_code VARCHAR(10) UNIQUE NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(50) UNIQUE NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    dept_id INTEGER REFERENCES departments(dept_id),
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE user_profiles (
    profile_id SERIAL PRIMARY KEY,
    user_id INTEGER UNIQUE NOT NULL REFERENCES users(user_id),
    bio TEXT,
    phone_number VARCHAR(20),
    address VARCHAR(500),
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(100) NOT NULL,
    budget NUMERIC(15, 2),
    start_date DATE NOT NULL,
    end_date DATE,
    status VARCHAR(20) DEFAULT 'planned'
);

CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    assigned_to INTEGER REFERENCES users(user_id),
    task_title VARCHAR(255) NOT NULL,
    priority INTEGER DEFAULT 1,
    due_date DATE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    commenter_id INTEGER REFERENCES users(user_id),
    comment_text TEXT NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users(user_id),
    role_description VARCHAR(100),
    assigned_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE ROLE manager_role;
CREATE ROLE developer_role;
CREATE ROLE app_user_admin WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE app_user_guest WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON departments TO manager_role;
GRANT SELECT, INSERT, UPDATE, DELETE ON users TO manager_role;
GRANT SELECT, INSERT, UPDATE, DELETE ON user_profiles TO manager_role;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO manager_role;
GRANT SELECT, INSERT, UPDATE, DELETE ON tasks TO manager_role;
GRANT SELECT, INSERT, UPDATE, DELETE ON task_comments TO manager_role;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_assignments TO manager_role;

GRANT SELECT ON departments TO developer_role;
GRANT SELECT, UPDATE ON tasks TO developer_role;
GRANT SELECT, INSERT ON task_comments TO developer_role;
GRANT SELECT ON projects TO developer_role;

GRANT manager_role TO app_user_admin;
GRANT developer_role TO app_user_guest;

INSERT INTO departments (dept_name, dept_code) VALUES ('Engineering', 'ENG');
INSERT INTO departments (dept_name, dept_code) VALUES ('Design', 'DSG');
INSERT INTO departments (dept_name, dept_code) VALUES ('Marketing', 'MKT');
INSERT INTO departments (dept_name, dept_code) VALUES ('Sales', 'SLS');
INSERT INTO departments (dept_name, dept_code) VALUES ('Human Resources', 'HR');

INSERT INTO users (username, email, dept_id) VALUES ('alice', 'alice@example.com', 1);
INSERT INTO users (username, email, dept_id) VALUES ('bob', 'bob@example.com', 1);
INSERT INTO users (username, email, dept_id) VALUES ('charlie', 'charlie@example.com', 2);
INSERT INTO users (username, email, dept_id) VALUES ('dave', 'dave@example.com', 3);
INSERT INTO users (username, email, dept_id) VALUES ('eve', 'eve@example.com', 4);

INSERT INTO projects (project_name, budget, start_date, status) VALUES ('Alpha Project', 50000.00, '2023-01-01', 'active');
INSERT INTO projects (project_name, budget, start_date, status) VALUES ('Beta Project', 75000.00, '2023-06-01', 'planned');
INSERT INTO projects (project_name, budget, start_date, status) VALUES ('Gamma Project', 120000.00, '2024-01-01', 'active');

INSERT INTO tasks (project_id, assigned_to, task_title, priority) VALUES (1, 1, 'Database Migration', 3);
INSERT INTO tasks (project_id, assigned_to, task_title, priority) VALUES (1, 2, 'API Implementation', 2);
INSERT INTO tasks (project_id, assigned_to, task_title, priority) VALUES (2, 3, 'UI Mockups', 1);

INSERT INTO task_comments (task_id, commenter_id, comment_text) VALUES (1, 1, 'Starting the schema work.');
INSERT INTO task_comments (task_id, commenter_id, comment_text) VALUES (1, 2, 'Looks good, ping me when ready.');
INSERT INTO task_comments (task_id, commenter_id, comment_text) VALUES (2, 3, 'Drafts are finished.');

ALTER TABLE projects ADD COLUMN progress_pct INTEGER DEFAULT 0;
ALTER TABLE tasks ADD COLUMN estimated_hours INTEGER DEFAULT 0;
ALTER TABLE users ADD COLUMN last_login TIMESTAMP WITH TIME ZONE;
ALTER TABLE departments ADD COLUMN budget_limit NUMERIC(15, 2);
ALTER TABLE project_assignments ADD COLUMN is_lead BOOLEAN DEFAULT FALSE;
ALTER TABLE task_comments ADD COLUMN is_hidden BOOLEAN DEFAULT FALSE;
ALTER TABLE users ALTER COLUMN email SET NOT NULL;
ALTER TABLE projects ALTER COLUMN budget SET DEFAULT 0.00;
ALTER TABLE tasks ALTER COLUMN priority SET DEFAULT 1;
ALTER TABLE departments ALTER COLUMN dept_name SET STORAGE EXTENDED;
ALTER TABLE user_profiles ALTER COLUMN bio SET STORAGE EXTENDED;
ALTER TABLE task_comments ALTER COLUMN comment_text SET STORAGE EXTENDED;
ALTER TABLE projects ALTER COLUMN project_name SET STORAGE MAIN;
ALTER TABLE users ALTER COLUMN username SET STORAGE PLAIN;
ALTER TABLE project_assignments ALTER COLUMN role_description SET STORAGE MAIN;