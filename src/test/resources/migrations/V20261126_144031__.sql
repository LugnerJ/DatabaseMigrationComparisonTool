DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS developer_role;
DROP ROLE IF EXISTS app_user;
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
CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    manager_id INTEGER REFERENCES users(id),
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    description TEXT
);
CREATE TABLE project_members (
    project_id INTEGER REFERENCES projects(id),
    user_id INTEGER REFERENCES users(id),
    role_name VARCHAR(50),
    joined_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (project_id, user_id)
);
CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    title VARCHAR(255) NOT NULL,
    priority INTEGER DEFAULT 1,
    assigned_to INTEGER REFERENCES users(id),
    status VARCHAR(50) DEFAULT 'open',
    deadline TIMESTAMP WITH TIME ZONE
);
CREATE TABLE task_comments (
    id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(id),
    author_id INTEGER REFERENCES users(id),
    content TEXT,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_assignments (
    id SERIAL PRIMARY KEY,
    assignment_name VARCHAR(255),
    task_id INTEGER REFERENCES project_tasks(id),
    assigned_by INTEGER REFERENCES users(id),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE ROLE manager_role;
CREATE ROLE developer_role;
CREATE USER app_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE ON ALL TABLES IN SCHEMA public TO manager_role;
GRANT SELECT, UPDATE ON project_tasks TO developer_role;
GRANT developer_role TO app_user;
INSERT INTO departments (name, code) VALUES ('Engineering', 'ENG');
INSERT INTO departments (name, code) VALUES ('Product', 'PROD');
INSERT INTO departments (name, code) VALUES ('Marketing', 'MKT');
INSERT INTO users (username, email, department_id) VALUES ('alice', 'alice@company.com', 1);
INSERT INTO users (username, email, department_id) VALUES ('bob', 'bob@company.com', 1);
INSERT INTO users (username, email, department_id) VALUES ('charlie', 'charlie@company.com', 2);
INSERT INTO projects (name, manager_id, budget, start_date, end_date, description) VALUES ('Cloud Migration', 1, 50000.00, '2024-01-01', '2024-12-31', 'Move infra to AWS');
INSERT INTO projects (name, manager_id, budget, start_date, end_date, description) VALUES ('Web Redesign', 2, 25000.00, '2024-03-01', '2024-09-30', 'Revamp corporate site');
INSERT INTO project_members (project_id, user_id, role_name) VALUES (1, 1, 'Lead');
INSERT INTO project_members (project_id, user_id, role_name) VALUES (1, 2, 'Engineer');
INSERT INTO project_tasks (project_id, title, priority, assigned_to, status, deadline) VALUES (1, 'Setup VPC', 1, 2, 'open', '2024-02-01 12:00:00');
INSERT INTO project_tasks (project_id, title, priority, assigned_to, status, deadline) VALUES (1, 'DB Setup', 2, 1, 'in-progress', '2024-03-01 12:00:00');
INSERT INTO project_tasks (project_id, title, priority, assigned_to, status, deadline) VALUES (2, 'UX Design', 1, 3, 'open', '2024-04-01 12:00:00');
INSERT INTO task_comments (task_id, author_id, content) VALUES (1, 1, 'Initial task creation');
INSERT INTO task_comments (task_id, author_id, content) VALUES (2, 2, 'Waiting for security clearance');
INSERT INTO project_assignments (assignment_name, task_id, assigned_by) VALUES ('Database Architect', 2, 1);
INSERT INTO project_assignments (assignment_name, task_id, assigned_by) VALUES ('UI Expert', 3, 2);
ALTER TABLE users ADD COLUMN last_login TIMESTAMP WITH TIME ZONE;
ALTER TABLE projects ADD COLUMN priority_level INTEGER DEFAULT 0;
ALTER TABLE task_comments ADD COLUMN edited BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN budget_limit NUMERIC(15, 2);
ALTER TABLE project_tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE users ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN client_name VARCHAR(100);
ALTER TABLE project_members ADD COLUMN hours_allocated INTEGER;
ALTER TABLE departments ADD COLUMN location VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN difficulty_score INTEGER;
ALTER TABLE task_comments ADD COLUMN reaction_code VARCHAR(10);
ALTER TABLE project_assignments ADD COLUMN priority_tag VARCHAR(20);
ALTER TABLE users ADD COLUMN bio TEXT;
ALTER TABLE projects ADD COLUMN external_id VARCHAR(50);
ALTER TABLE project_members ADD COLUMN contract_type VARCHAR(50);
ALTER TABLE departments ADD COLUMN head_of_department INTEGER;
ALTER TABLE project_tasks ADD COLUMN category VARCHAR(50);
ALTER TABLE task_comments ADD COLUMN importance_level INTEGER;
ALTER TABLE project_assignments ADD COLUMN completion_status BOOLEAN DEFAULT FALSE;
ALTER TABLE users ADD COLUMN profile_image_url VARCHAR(500);
ALTER TABLE projects ADD COLUMN owner_id INTEGER;
ALTER TABLE project_members ADD COLUMN clearance_level INTEGER;
ALTER TABLE departments ADD COLUMN region VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN tags TEXT;
ALTER TABLE task_comments ADD COLUMN attachment_path VARCHAR(500);
ALTER TABLE project_assignments ADD COLUMN review_date TIMESTAMP WITH TIME ZONE;
ALTER TABLE users ADD COLUMN language_preference VARCHAR(10);
ALTER TABLE projects ADD COLUMN is_confidential BOOLEAN DEFAULT FALSE;
ALTER TABLE project_members ADD COLUMN is_remote BOOLEAN DEFAULT TRUE;
ALTER TABLE departments ADD COLUMN active_flag BOOLEAN DEFAULT TRUE;
ALTER TABLE project_tasks ADD COLUMN archived BOOLEAN DEFAULT FALSE;
ALTER TABLE task_comments ADD COLUMN is_pinned BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN internal_notes TEXT;