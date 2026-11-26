DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users_profiles;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS app_manager;
DROP USER IF EXISTS app_viewer;
CREATE TABLE departments (
    dept_id SERIAL PRIMARY KEY,
    dept_name VARCHAR(255) NOT NULL,
    dept_code VARCHAR(10) UNIQUE,
    office_location TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE users_profiles (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(100) UNIQUE NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    is_active BOOLEAN DEFAULT TRUE,
    dept_id INTEGER REFERENCES departments(dept_id),
    last_login TIMESTAMP,
    bio TEXT
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    description TEXT,
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    manager_id INTEGER REFERENCES users_profiles(user_id)
);
CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_title VARCHAR(255) NOT NULL,
    priority INTEGER DEFAULT 1,
    status VARCHAR(50) DEFAULT 'TODO',
    due_date TIMESTAMP,
    assigned_to INTEGER REFERENCES users_profiles(user_id)
);
CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(task_id),
    author_id INTEGER REFERENCES users_profiles(user_id),
    comment_text TEXT,
    comment_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users_profiles(user_id),
    role_name VARCHAR(100),
    joined_date DATE DEFAULT CURRENT_DATE
);
CREATE USER app_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_viewer WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE ON departments TO app_manager;
GRANT SELECT, INSERT, UPDATE ON users_profiles TO app_manager;
GRANT SELECT, INSERT, UPDATE ON projects TO app_manager;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO app_manager;
GRANT SELECT, INSERT, UPDATE ON task_comments TO app_manager;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO app_manager;
GRANT SELECT ON departments TO app_viewer;
GRANT SELECT ON users_profiles TO app_viewer;
GRANT SELECT ON projects TO app_viewer;
GRANT SELECT ON project_tasks TO app_viewer;
GRANT SELECT ON task_comments TO app_viewer;
GRANT SELECT ON project_assignments TO app_viewer;
INSERT INTO departments (dept_name, dept_code) VALUES ('Engineering', 'ENG');
INSERT INTO departments (dept_name, dept_code) VALUES ('Human Resources', 'HR');
INSERT INTO departments (dept_name, dept_code) VALUES ('Marketing', 'MKT');
INSERT INTO users_profiles (username, email, first_name) VALUES ('admin_user', 'admin@corp.com', 'System');
INSERT INTO projects (project_name, budget) VALUES ('Migration Alpha', 50000.00);
INSERT INTO project_tasks (task_title, status) VALUES ('Database Cleanup', 'IN_PROGRESS');
INSERT INTO project_tasks (task_title, status) VALUES ('Security Audit', 'TODO');
INSERT INTO project_tasks (task_title, status) VALUES ('Deployment Script', 'TODO');
INSERT INTO task_comments (task_id, comment_text) VALUES (1, 'Initial cleanup started');
INSERT INTO project_assignments (project_id, role_name) VALUES (1, 'Lead Architect');
INSERT INTO departments (dept_name, dept_code) VALUES ('Finance', 'FIN');
INSERT INTO departments (dept_name, dept_code) VALUES ('Sales', 'SLS');
INSERT INTO departments (dept_name, dept_code) VALUES ('Logistics', 'LOG');
INSERT INTO departments (dept_name, dept_code) VALUES ('Research', 'RND');
INSERT INTO departments (dept_name, dept_code) VALUES ('Legal', 'LEG');
INSERT INTO departments (dept_name, dept_code) VALUES ('IT Support', 'ITS');
INSERT INTO departments (dept_name, dept_code) VALUES ('Product', 'PRD');
INSERT INTO users_profiles (username, email, first_name) VALUES ('dev1', 'dev1@corp.com', 'Alice');
INSERT INTO users_profiles (username, email, first_name) VALUES ('dev2', 'dev2@corp.com', 'Bob');
INSERT INTO users_profiles (username, email, first_name) VALUES ('dev3', 'dev3@corp.com', 'Charlie');
INSERT INTO users_profiles (username, email, first_name) VALUES ('manager1', 'm1@corp.com', 'Dave');
INSERT INTO users_profiles (username, email, first_name) VALUES ('hr1', 'hr1@corp.com', 'Eve');
INSERT INTO users_profiles (username, email, first_name) VALUES ('mkt1', 'mkt1@corp.com', 'Frank');
INSERT INTO users_profiles (username, email, first_name) VALUES ('fin1', 'fin1@corp.com', 'Grace');
INSERT INTO users_profiles (username, email, first_name) VALUES ('sales1', 'sales1@corp.com', 'Heidi');
INSERT INTO users_profiles (username, email, first_name) VALUES ('log1', 'log1@corp.com', 'Ivan');
INSERT INTO users_profiles (username, email, first_name) VALUES ('rnd1', 'rnd1@corp.com', 'Judy');
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(20);
ALTER TABLE users_profiles ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN priority_level INTEGER DEFAULT 0;
ALTER TABLE project_tasks ADD COLUMN estimated_hours NUMERIC(6, 2);
ALTER TABLE task_comments ADD COLUMN is_flagged BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN is_lead BOOLEAN DEFAULT FALSE;