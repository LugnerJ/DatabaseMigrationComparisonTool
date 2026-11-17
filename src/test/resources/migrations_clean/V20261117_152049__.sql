DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS department_members;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS service_user_app;
DROP USER IF EXISTS analyst_read_only;
CREATE USER service_user_app WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER analyst_read_only WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(100) NOT NULL UNIQUE,
    email VARCHAR(255) NOT NULL UNIQUE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    last_login TIMESTAMP WITH TIME ZONE,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    phone_number VARCHAR(20),
    bio TEXT,
    profile_picture_url VARCHAR(500),
    preferences_theme VARCHAR(50) DEFAULT 'light',
    preferences_language VARCHAR(10) DEFAULT 'en'
);
CREATE TABLE departments (
    dept_id SERIAL PRIMARY KEY,
    name VARCHAR(150) NOT NULL,
    manager_id INT REFERENCES users(user_id),
    budget NUMERIC(15, 2),
    location VARCHAR(200),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE department_members (
    member_id SERIAL PRIMARY KEY,
    dept_id INT REFERENCES departments(dept_id),
    user_id INT REFERENCES users(user_id),
    role VARCHAR(50),
    joined_at DATE DEFAULT CURRENT_DATE
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    dept_id INT REFERENCES departments(dept_id),
    title VARCHAR(250) NOT NULL,
    start_date DATE,
    end_date DATE,
    status VARCHAR(50),
    priority INT,
    description TEXT,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    assigned_to INT REFERENCES users(user_id),
    title VARCHAR(250),
    due_date DATE,
    completed BOOLEAN DEFAULT FALSE,
    details TEXT,
    estimated_hours INT,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INT REFERENCES project_tasks(task_id),
    user_id INT REFERENCES users(user_id),
    content TEXT,
    posted_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    user_id INT REFERENCES users(user_id),
    assignment_date DATE DEFAULT CURRENT_DATE,
    role_description TEXT
);
GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO service_user_app;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO analyst_read_only;
INSERT INTO users (username, email, first_name, last_name) VALUES ('admin_user', 'admin@corp.com', 'Admin', 'System');
INSERT INTO departments (name, manager_id) VALUES ('Engineering', 1);
INSERT INTO projects (dept_id, title, status) VALUES (1, 'Legacy Migration', 'In Progress');
INSERT INTO project_tasks (project_id, assigned_to, title) VALUES (1, 1, 'Refactor SQL Layers');
INSERT INTO task_comments (task_id, user_id, content) VALUES (1, 1, 'Initial migration setup complete.');
INSERT INTO department_members (dept_id, user_id, role) VALUES (1, 1, 'Lead');
INSERT INTO project_assignments (project_id, user_id, role_description) VALUES (1, 1, 'Technical Lead');
INSERT INTO users (username, email) VALUES ('dev_one', 'dev1@corp.com');
INSERT INTO users (username, email) VALUES ('dev_two', 'dev2@corp.com');
INSERT INTO users (username, email) VALUES ('qa_one', 'qa1@corp.com');
INSERT INTO users (username, email) VALUES ('project_manager', 'pm1@corp.com');
INSERT INTO users (username, email) VALUES ('hr_user', 'hr1@corp.com');
INSERT INTO users (username, email) VALUES ('finance_user', 'fin1@corp.com');
INSERT INTO users (username, email) VALUES ('ops_user', 'ops1@corp.com');
INSERT INTO users (username, email) VALUES ('data_scientist', 'ds1@corp.com');
INSERT INTO users (username, email) VALUES ('security_audit', 'sec1@corp.com');
INSERT INTO users (username, email) VALUES ('support_rep', 'sup1@corp.com');
INSERT INTO departments (name) VALUES ('Product');
INSERT INTO departments (name) VALUES ('Security');
INSERT INTO departments (name) VALUES ('Finance');
INSERT INTO projects (dept_id, title) VALUES (2, 'API Optimization');
INSERT INTO projects (dept_id, title) VALUES (3, 'Compliance Sweep');
INSERT INTO project_tasks (project_id, title) VALUES (2, 'Update Endpoints');
INSERT INTO project_tasks (project_id, title) VALUES (3, 'Review Logs');
INSERT INTO task_comments (task_id, user_id, content) VALUES (2, 2, 'Working on optimization.');
INSERT INTO task_comments (task_id, user_id, content) VALUES (3, 3, 'Audit logs look clear.');
ALTER TABLE users ADD COLUMN IF NOT EXISTS secondary_email VARCHAR(255);
ALTER TABLE projects ADD COLUMN IF NOT EXISTS budget_allocated NUMERIC(15, 2);
ALTER TABLE projects ADD COLUMN IF NOT EXISTS internal_code VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS difficulty_level VARCHAR(20);
ALTER TABLE departments ADD COLUMN IF NOT EXISTS cost_center VARCHAR(50);
ALTER TABLE departments ADD COLUMN IF NOT EXISTS active_flag BOOLEAN DEFAULT TRUE;
ALTER TABLE users ADD COLUMN IF NOT EXISTS hire_date DATE;
ALTER TABLE users ADD COLUMN IF NOT EXISTS department_id INT;
ALTER TABLE task_comments ADD COLUMN IF NOT EXISTS urgency_level INT DEFAULT 1;
ALTER TABLE project_assignments ADD COLUMN IF NOT EXISTS hours_allocated INT DEFAULT 0;