DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS user_profiles;
DROP TABLE IF EXISTS users;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS analyst_role;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS app_user;

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    code VARCHAR(10) UNIQUE NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    budget NUMERIC(15, 2),
    is_active BOOLEAN DEFAULT TRUE,
    location_code INT
);

CREATE TABLE users (
    id SERIAL PRIMARY KEY,
    username VARCHAR(50) UNIQUE NOT NULL,
    password_hash VARCHAR(255) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    department_id INT REFERENCES departments(id),
    status VARCHAR(20) DEFAULT 'active',
    last_login TIMESTAMP WITH TIME ZONE,
    failed_attempts INT DEFAULT 0,
    is_admin BOOLEAN DEFAULT FALSE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE user_profiles (
    user_id INT PRIMARY KEY REFERENCES users(id),
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    bio TEXT,
    date_of_birth DATE,
    phone_number VARCHAR(20),
    address_line_1 VARCHAR(255),
    address_line_2 VARCHAR(255),
    city VARCHAR(100),
    state VARCHAR(100),
    postal_code VARCHAR(20),
    country VARCHAR(100)
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    description TEXT,
    start_date DATE NOT NULL,
    end_date DATE,
    owner_id INT REFERENCES users(id),
    status VARCHAR(50) DEFAULT 'planned',
    priority INT DEFAULT 1,
    budget_allocated NUMERIC(15, 2),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_members (
    project_id INT REFERENCES projects(id),
    user_id INT REFERENCES users(id),
    role VARCHAR(50),
    assigned_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (project_id, user_id)
);

CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(id),
    title VARCHAR(255) NOT NULL,
    description TEXT,
    due_date DATE,
    status VARCHAR(50) DEFAULT 'todo',
    assigned_to INT REFERENCES users(id),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    estimated_hours INT,
    actual_hours INT,
    is_milestone BOOLEAN DEFAULT FALSE
);

CREATE TABLE task_comments (
    id SERIAL PRIMARY KEY,
    task_id INT REFERENCES project_tasks(id),
    user_id INT REFERENCES users(id),
    comment_text TEXT NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    task_id INT REFERENCES project_tasks(id),
    user_id INT REFERENCES users(id),
    assignment_date TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    hours_allocated INT,
    notes TEXT
);

CREATE ROLE analyst_role;
CREATE ROLE manager_role;
CREATE ROLE app_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT ON ALL TABLES IN SCHEMA public TO analyst_role;
GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO manager_role;
GRANT USAGE ON SCHEMA public TO app_user;
GRANT SELECT, INSERT, UPDATE ON users TO app_user;
GRANT SELECT, INSERT, UPDATE ON projects TO app_user;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO app_user;

ALTER TABLE users ADD COLUMN preferred_language VARCHAR(5) DEFAULT 'en';
ALTER TABLE users ADD COLUMN theme_preference VARCHAR(20) DEFAULT 'light';
ALTER TABLE users ADD COLUMN notification_enabled BOOLEAN DEFAULT TRUE;
ALTER TABLE users ADD COLUMN recovery_email VARCHAR(255);
ALTER TABLE users ADD COLUMN timezone VARCHAR(50) DEFAULT 'UTC';
ALTER TABLE projects ADD COLUMN category VARCHAR(100);
ALTER TABLE projects ADD COLUMN tags TEXT[];
ALTER TABLE projects ADD COLUMN progress_percentage INT DEFAULT 0;
ALTER TABLE projects ADD COLUMN is_archived BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN risk_level VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN complexity_score INT DEFAULT 1;
ALTER TABLE project_tasks ADD COLUMN blocker_task_id INT;
ALTER TABLE project_tasks ADD COLUMN is_billable BOOLEAN DEFAULT TRUE;
ALTER TABLE project_tasks ADD COLUMN resolution_notes TEXT;
ALTER TABLE project_tasks ADD COLUMN attachment_reference VARCHAR(500);

CREATE INDEX idx_users_email ON users(email);
CREATE INDEX idx_projects_owner ON projects(owner_id);
CREATE INDEX idx_tasks_project ON project_tasks(project_id);
CREATE INDEX idx_tasks_status ON project_tasks(status);
CREATE INDEX idx_task_comments_task ON task_comments(task_id);
CREATE INDEX idx_project_members_user ON project_members(user_id);
CREATE INDEX idx_assignments_user ON project_assignments(user_id);
CREATE INDEX idx_departments_code ON departments(code);
CREATE INDEX idx_user_profiles_city ON user_profiles(city);
CREATE INDEX idx_projects_status ON projects(status);
CREATE INDEX idx_tasks_assigned_to ON project_tasks(assigned_to);

INSERT INTO departments (name, code, budget) VALUES ('Engineering', 'ENG', 500000.00);
INSERT INTO departments (name, code, budget) VALUES ('Marketing', 'MKT', 250000.00);
INSERT INTO departments (name, code, budget) VALUES ('Sales', 'SLS', 300000.00);
INSERT INTO departments (name, code, budget) VALUES ('Human Resources', 'HR', 100000.00);
INSERT INTO departments (name, code, budget) VALUES ('Finance', 'FIN', 400000.00);

INSERT INTO users (username, password_hash, email, department_id) VALUES ('admin_user', 'hash1', 'admin@corp.com', 1);
INSERT INTO users (username, password_hash, email, department_id) VALUES ('john_doe', 'hash2', 'john@corp.com', 1);
INSERT INTO users (username, password_hash, email, department_id) VALUES ('jane_smith', 'hash3', 'jane@corp.com', 2);
INSERT INTO users (username, password_hash, email, department_id) VALUES ('bob_jones', 'hash4', 'bob@corp.com', 3);
INSERT INTO users (username, password_hash, email, department_id) VALUES ('alice_williams', 'hash5', 'alice@corp.com', 4);

INSERT INTO projects (name, description, start_date, owner_id, status) VALUES ('Cloud Migration', 'Migrate to AWS', '2023-01-01', 1, 'active');
INSERT INTO projects (name, description, start_date, owner_id, status) VALUES ('Website Redesign', 'Update UI', '2023-02-01', 3, 'active');
INSERT INTO projects (name, description, start_date, owner_id, status) VALUES ('Q3 Sales Report', 'Quarterly data analysis', '2023-07-01', 4, 'planning');

INSERT INTO project_tasks (project_id, title, status, assigned_to, estimated_hours) VALUES (1, 'Define Architecture', 'completed', 2, 40);
INSERT INTO project_tasks (project_id, title, status, assigned_to, estimated_hours) VALUES (1, 'Database Schema', 'in-progress', 2, 80);
INSERT INTO project_tasks (project_id, title, status, assigned_to, estimated_hours) VALUES (2, 'UX Mockups', 'todo', 3, 120);

INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (1, 2, 'Architecture defined successfully.');
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (2, 2, 'Working on migrations.');
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (3, 3, 'Waiting for assets.');

UPDATE users SET last_login = CURRENT_TIMESTAMP WHERE username = 'admin_user';
UPDATE projects SET progress_percentage = 25 WHERE id = 1;
UPDATE project_tasks SET actual_hours = 35 WHERE id = 1;
UPDATE departments SET budget = 550000.00 WHERE code = 'ENG';
UPDATE user_profiles SET phone_number = '555-0101' WHERE user_id = 2;