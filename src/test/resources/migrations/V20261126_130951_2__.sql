DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS app_user_admin;
DROP USER IF EXISTS app_user_readonly;

CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(255) NOT NULL UNIQUE,
    email VARCHAR(255) NOT NULL UNIQUE,
    full_name VARCHAR(255),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    last_login TIMESTAMP,
    login_count INTEGER DEFAULT 0,
    failed_attempts INTEGER DEFAULT 0,
    account_locked BOOLEAN DEFAULT FALSE,
    preferred_language VARCHAR(10) DEFAULT 'en'
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    description TEXT,
    owner_id INTEGER REFERENCES users(user_id),
    start_date DATE,
    end_date DATE,
    budget NUMERIC(15, 2),
    status VARCHAR(50) DEFAULT 'draft',
    is_public BOOLEAN DEFAULT FALSE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users(user_id),
    role VARCHAR(50),
    joined_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_manager BOOLEAN DEFAULT FALSE
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_name VARCHAR(255) NOT NULL,
    priority INTEGER DEFAULT 1,
    assigned_to INTEGER REFERENCES users(user_id),
    due_date TIMESTAMP,
    is_completed BOOLEAN DEFAULT FALSE,
    completion_date TIMESTAMP,
    notes TEXT,
    tag_list TEXT,
    estimated_hours INTEGER DEFAULT 0,
    actual_hours INTEGER DEFAULT 0,
    is_billable BOOLEAN DEFAULT TRUE
);

CREATE USER app_user_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_user_readonly WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO app_user_admin;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO app_user_readonly;

INSERT INTO users (username, email, full_name) VALUES ('admin_user', 'admin@example.com', 'System Administrator');
INSERT INTO users (username, email, full_name) VALUES ('reader_user', 'reader@example.com', 'Data Reader');

INSERT INTO projects (project_name, description, owner_id, budget, status) VALUES ('Alpha Project', 'Initial development project', 1, 50000.00, 'active');
INSERT INTO projects (project_name, description, owner_id, budget, status) VALUES ('Beta Project', 'Research and design', 1, 25000.00, 'planning');

INSERT INTO project_members (project_id, user_id, role, is_manager) VALUES (1, 1, 'Lead', TRUE);
INSERT INTO project_members (project_id, user_id, role, is_manager) VALUES (2, 2, 'Contributor', FALSE);

INSERT INTO project_tasks (project_id, task_name, priority, assigned_to, estimated_hours) VALUES (1, 'Database Schema Setup', 1, 1, 10);
INSERT INTO project_tasks (project_id, task_name, priority, assigned_to, estimated_hours) VALUES (1, 'User Auth Implementation', 2, 1, 20);
INSERT INTO project_tasks (project_id, task_name, priority, assigned_to, estimated_hours) VALUES (2, 'Requirements Gathering', 3, 2, 15);
INSERT INTO project_tasks (project_id, task_name, priority, assigned_to, estimated_hours) VALUES (2, 'Feasibility Report', 1, 2, 40);

ALTER TABLE users ADD COLUMN bio TEXT;
ALTER TABLE users ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE users ADD COLUMN department VARCHAR(100);
ALTER TABLE users ADD COLUMN theme_setting VARCHAR(20);
ALTER TABLE users ADD COLUMN notifications_enabled BOOLEAN DEFAULT TRUE;

ALTER TABLE projects ADD COLUMN version_number INTEGER DEFAULT 1;
ALTER TABLE projects ADD COLUMN repo_url VARCHAR(500);
ALTER TABLE projects ADD COLUMN category VARCHAR(100);
ALTER TABLE projects ADD COLUMN contact_email VARCHAR(255);
ALTER TABLE projects ADD COLUMN priority_level INTEGER DEFAULT 5;

ALTER TABLE project_tasks ADD COLUMN difficulty_rating INTEGER DEFAULT 1;
ALTER TABLE project_tasks ADD COLUMN sub_task_count INTEGER DEFAULT 0;
ALTER TABLE project_tasks ADD COLUMN dependency_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN quality_score INTEGER;
ALTER TABLE project_tasks ADD COLUMN review_status VARCHAR(50);

INSERT INTO users (username, email, full_name, bio, department) VALUES ('tester_user', 'test@test.com', 'Test Tester', 'QA specialist', 'Engineering');
INSERT INTO users (username, email, full_name, bio, department) VALUES ('dev_user', 'dev@dev.com', 'Dev Developer', 'Core developer', 'Engineering');

UPDATE users SET department = 'Operations' WHERE username = 'admin_user';
UPDATE projects SET status = 'completed' WHERE project_name = 'Alpha Project';
UPDATE project_tasks SET is_completed = TRUE, completion_date = CURRENT_TIMESTAMP WHERE task_name = 'Database Schema Setup';

ALTER TABLE users ADD COLUMN security_question VARCHAR(255);
ALTER TABLE users ADD COLUMN security_answer VARCHAR(255);
ALTER TABLE users ADD COLUMN temporary_password_token VARCHAR(100);
ALTER TABLE users ADD COLUMN token_expiry TIMESTAMP;
ALTER TABLE users ADD COLUMN ip_address VARCHAR(45);

ALTER TABLE projects ADD COLUMN client_name VARCHAR(255);
ALTER TABLE projects ADD COLUMN client_contact VARCHAR(255);
ALTER TABLE projects ADD COLUMN project_location VARCHAR(255);
ALTER TABLE projects ADD COLUMN currency VARCHAR(5);
ALTER TABLE projects ADD COLUMN region VARCHAR(50);

ALTER TABLE project_tasks ADD COLUMN resolution_code VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN error_count INTEGER DEFAULT 0;
ALTER TABLE project_tasks ADD COLUMN flag_status BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN internal_reference_id VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN archived BOOLEAN DEFAULT FALSE;