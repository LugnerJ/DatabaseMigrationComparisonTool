DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users_profiles;
DROP USER IF EXISTS project_manager_admin;
DROP USER IF EXISTS analyst_reporter;
CREATE TABLE users_profiles (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(100) UNIQUE NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    account_status VARCHAR(20) DEFAULT 'active',
    created_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    last_login TIMESTAMP WITHOUT TIME ZONE,
    bio TEXT,
    is_verified BOOLEAN DEFAULT FALSE,
    external_id VARCHAR(50),
    preferred_language VARCHAR(10) DEFAULT 'en'
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(200) NOT NULL,
    owner_id INTEGER REFERENCES users_profiles(user_id),
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    department_code VARCHAR(10),
    project_metadata TEXT,
    priority_level INTEGER DEFAULT 1,
    is_active BOOLEAN DEFAULT TRUE
);
CREATE TABLE project_members (
    membership_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users_profiles(user_id),
    role_name VARCHAR(50),
    joined_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    access_level INTEGER DEFAULT 1
);
CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    assigned_to INTEGER REFERENCES users_profiles(user_id),
    task_title VARCHAR(255),
    task_description TEXT,
    status VARCHAR(50) DEFAULT 'todo',
    due_date TIMESTAMP WITHOUT TIME ZONE,
    estimated_hours INTEGER,
    actual_hours INTEGER,
    dependency_task_id INTEGER
);
CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(task_id),
    user_id INTEGER REFERENCES users_profiles(user_id),
    comment_text TEXT,
    posted_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_private BOOLEAN DEFAULT FALSE,
    attachment_path VARCHAR(500)
);
CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(task_id),
    worker_id INTEGER REFERENCES users_profiles(user_id),
    start_time TIMESTAMP WITHOUT TIME ZONE,
    end_time TIMESTAMP WITHOUT TIME ZONE,
    hours_logged NUMERIC(5, 2),
    is_billable BOOLEAN DEFAULT TRUE,
    work_notes TEXT
);
CREATE USER project_manager_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER analyst_reporter WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE, DELETE ON users_profiles TO project_manager_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO project_manager_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_members TO project_manager_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO project_manager_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON task_comments TO project_manager_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_assignments TO project_manager_admin;
GRANT SELECT ON users_profiles TO analyst_reporter;
GRANT SELECT ON projects TO analyst_reporter;
GRANT SELECT ON project_members TO analyst_reporter;
GRANT SELECT ON project_tasks TO analyst_reporter;
GRANT SELECT ON task_comments TO analyst_reporter;
GRANT SELECT ON project_assignments TO analyst_reporter;
ALTER TABLE users_profiles ADD COLUMN internal_notes TEXT;
ALTER TABLE users_profiles ADD COLUMN security_clearance_level INTEGER DEFAULT 0;
ALTER TABLE projects ADD COLUMN region_code VARCHAR(5);
ALTER TABLE projects ADD COLUMN target_market VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN priority_weight INTEGER DEFAULT 0;
ALTER TABLE project_tasks ADD COLUMN audit_timestamp TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE task_comments ADD COLUMN sentiment_score NUMERIC(3, 2);
ALTER TABLE task_comments ADD COLUMN is_deleted BOOLEAN DEFAULT FALSE;
INSERT INTO users_profiles (username, email, bio) VALUES ('admin_user', 'admin@org.com', 'System Administrator');
INSERT INTO projects (project_name, budget, start_date) VALUES ('Alpha Migration', 50000.00, '2023-01-01');
INSERT INTO project_tasks (task_title, status, estimated_hours) VALUES ('Init Migration', 'in-progress', 20);
INSERT INTO project_members (project_id, role_name) VALUES (1, 'Lead');
INSERT INTO task_comments (comment_text, posted_at) VALUES ('Started migration process.', CURRENT_TIMESTAMP);
INSERT INTO project_assignments (hours_logged, is_billable) VALUES (5.5, TRUE);
INSERT INTO users_profiles (username, email, bio) VALUES ('analyst_user', 'analyst@org.com', 'Reporting Specialist');
INSERT INTO projects (project_name, budget, start_date) VALUES ('Beta Analysis', 25000.00, '2023-02-01');
INSERT INTO project_tasks (task_title, status, estimated_hours) VALUES ('Data Extract', 'pending', 10);
INSERT INTO project_members (project_id, role_name) VALUES (2, 'Analyst');
INSERT INTO task_comments (comment_text, posted_at) VALUES ('Awaiting data sources.', CURRENT_TIMESTAMP);
INSERT INTO project_assignments (hours_logged, is_billable) VALUES (2.0, TRUE);
INSERT INTO users_profiles (username, email, bio) VALUES ('support_user', 'support@org.com', 'Support Staff');
INSERT INTO projects (project_name, budget, start_date) VALUES ('Support Portal', 10000.00, '2023-03-01');
INSERT INTO project_tasks (task_title, status, estimated_hours) VALUES ('Bug Fix', 'todo', 5);
INSERT INTO project_members (project_id, role_name) VALUES (3, 'Support');
INSERT INTO task_comments (comment_text, posted_at) VALUES ('Ticket logged.', CURRENT_TIMESTAMP);
INSERT INTO project_assignments (hours_logged, is_billable) VALUES (1.5, TRUE);
INSERT INTO users_profiles (username, email, bio) VALUES ('dev_user', 'dev@org.com', 'Developer');
INSERT INTO projects (project_name, budget, start_date) VALUES ('Internal Tools', 75000.00, '2023-04-01');
INSERT INTO project_tasks (task_title, status, estimated_hours) VALUES ('API Integration', 'todo', 40);
INSERT INTO project_members (project_id, role_name) VALUES (4, 'Dev');
INSERT INTO task_comments (comment_text, posted_at) VALUES ('API keys received.', CURRENT_TIMESTAMP);
INSERT INTO project_assignments (hours_logged, is_billable) VALUES (8.0, TRUE);
INSERT INTO users_profiles (username, email, bio) VALUES ('tester_user', 'tester@org.com', 'QA Tester');
INSERT INTO projects (project_name, budget, start_date) VALUES ('QA Automation', 30000.00, '2023-05-01');
INSERT INTO project_tasks (task_title, status, estimated_hours) VALUES ('Test Suite', 'todo', 30);
INSERT INTO project_members (project_id, role_name) VALUES (5, 'Tester');
INSERT INTO task_comments (comment_text, posted_at) VALUES ('Test cases defined.', CURRENT_TIMESTAMP);
INSERT INTO project_assignments (hours_logged, is_billable) VALUES (4.0, TRUE);