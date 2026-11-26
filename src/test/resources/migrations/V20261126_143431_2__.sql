DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS project_manager_user;
DROP USER IF EXISTS developer_user;
CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(50) NOT NULL UNIQUE,
    email VARCHAR(255) NOT NULL UNIQUE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    last_login TIMESTAMP WITH TIME ZONE,
    is_active BOOLEAN DEFAULT TRUE,
    profile_data VARCHAR(1000)
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(100) NOT NULL,
    description VARCHAR(500),
    start_date DATE DEFAULT CURRENT_DATE,
    budget NUMERIC(15, 2),
    manager_id INTEGER REFERENCES users(user_id)
);
CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users(user_id),
    role VARCHAR(50),
    joined_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    assigned_to INTEGER REFERENCES users(user_id),
    task_title VARCHAR(200) NOT NULL,
    status VARCHAR(20) DEFAULT 'TODO',
    priority INTEGER DEFAULT 1,
    deadline TIMESTAMP WITH TIME ZONE
);
CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    user_id INTEGER REFERENCES users(user_id),
    comment_text VARCHAR(2000),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users(user_id),
    allocation_percentage INTEGER DEFAULT 100,
    assignment_type VARCHAR(50)
);
CREATE USER project_manager_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER developer_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE, DELETE ON users TO project_manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO project_manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_members TO project_manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON tasks TO project_manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON task_comments TO project_manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_assignments TO project_manager_user;
GRANT SELECT ON users TO developer_user;
GRANT SELECT, INSERT, UPDATE ON tasks TO developer_user;
GRANT SELECT, INSERT, UPDATE ON task_comments TO developer_user;
GRANT SELECT ON projects TO developer_user;
ALTER TABLE users ADD COLUMN bio VARCHAR(500);
ALTER TABLE users ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE users ADD COLUMN department VARCHAR(100);
ALTER TABLE users ADD COLUMN office_location VARCHAR(100);
ALTER TABLE users ADD COLUMN preferred_language VARCHAR(10);
ALTER TABLE users ADD COLUMN notification_preference VARCHAR(20);
ALTER TABLE users ADD COLUMN time_zone VARCHAR(50);
ALTER TABLE users ADD COLUMN theme VARCHAR(20);
ALTER TABLE users ADD COLUMN security_level INTEGER;
ALTER TABLE users ADD COLUMN manager_id INTEGER;
ALTER TABLE projects ADD COLUMN client_name VARCHAR(200);
ALTER TABLE projects ADD COLUMN contract_id VARCHAR(50);
ALTER TABLE projects ADD COLUMN priority_level INTEGER;
ALTER TABLE projects ADD COLUMN is_confidential BOOLEAN;
ALTER TABLE projects ADD COLUMN department_id INTEGER;
ALTER TABLE projects ADD COLUMN completion_date DATE;
ALTER TABLE projects ADD COLUMN archived BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN funding_source VARCHAR(100);
ALTER TABLE projects ADD COLUMN technical_stack VARCHAR(500);
ALTER TABLE projects ADD COLUMN git_repository_url VARCHAR(500);
ALTER TABLE tasks ADD COLUMN estimated_hours NUMERIC(10, 2);
ALTER TABLE tasks ADD COLUMN actual_hours NUMERIC(10, 2);
ALTER TABLE tasks ADD COLUMN task_type VARCHAR(50);
ALTER TABLE tasks ADD COLUMN blocker_task_id INTEGER;
ALTER TABLE tasks ADD COLUMN version_tag VARCHAR(50);
ALTER TABLE tasks ADD COLUMN is_recurring BOOLEAN;
ALTER TABLE tasks ADD COLUMN complexity_score INTEGER;
ALTER TABLE tasks ADD COLUMN qa_status VARCHAR(50);
ALTER TABLE tasks ADD COLUMN verification_needed BOOLEAN;
ALTER TABLE tasks ADD COLUMN attachment_path VARCHAR(500);
INSERT INTO users (username, email) VALUES ('admin_user', 'admin@company.com');
INSERT INTO projects (project_name, budget) VALUES ('System Migration', 50000.00);
INSERT INTO tasks (task_title, status, priority) VALUES ('Database Schema Setup', 'IN_PROGRESS', 5);
INSERT INTO task_comments (comment_text) VALUES ('Initial setup completed.');
INSERT INTO project_assignments (allocation_percentage) VALUES (100);
INSERT INTO users (username, email) VALUES ('user_one', 'user1@company.com');
INSERT INTO users (username, email) VALUES ('user_two', 'user2@company.com');
INSERT INTO users (username, email) VALUES ('user_three', 'user3@company.com');
INSERT INTO users (username, email) VALUES ('user_four', 'user4@company.com');
INSERT INTO users (username, email) VALUES ('user_five', 'user5@company.com');
INSERT INTO projects (project_name, budget) VALUES ('Cloud Infra', 75000.00);
INSERT INTO projects (project_name, budget) VALUES ('Data Pipeline', 30000.00);
INSERT INTO projects (project_name, budget) VALUES ('Frontend Revamp', 45000.00);
INSERT INTO projects (project_name, budget) VALUES ('Security Audit', 25000.00);
INSERT INTO projects (project_name, budget) VALUES ('Mobile App', 90000.00);