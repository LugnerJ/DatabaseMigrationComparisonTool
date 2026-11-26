DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS user_profiles;
DROP TABLE IF EXISTS app_users;
DROP USER IF EXISTS service_app_user;
DROP USER IF EXISTS reporting_analyst;

CREATE USER service_app_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER reporting_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE app_users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(50) NOT NULL UNIQUE,
    email VARCHAR(100) NOT NULL UNIQUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    account_status VARCHAR(20) DEFAULT 'active'
);

CREATE TABLE user_profiles (
    profile_id SERIAL PRIMARY KEY,
    user_id INTEGER NOT NULL UNIQUE,
    bio TEXT,
    phone_number VARCHAR(20),
    department VARCHAR(50),
    office_location VARCHAR(100),
    last_login TIMESTAMP
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    description TEXT,
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    status VARCHAR(50) DEFAULT 'planned'
);

CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER NOT NULL,
    user_id INTEGER NOT NULL,
    role_name VARCHAR(50),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER NOT NULL,
    task_title VARCHAR(255) NOT NULL,
    priority INTEGER DEFAULT 1,
    estimated_hours INTEGER,
    status VARCHAR(50) DEFAULT 'todo'
);

CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER NOT NULL,
    author_id INTEGER NOT NULL,
    content TEXT NOT NULL,
    commented_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    task_id INTEGER NOT NULL,
    user_id INTEGER NOT NULL,
    assigned_date DATE DEFAULT CURRENT_DATE
);

GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO service_app_user;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO reporting_analyst;

ALTER TABLE app_users ADD COLUMN last_updated TIMESTAMP DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE projects ADD COLUMN priority_level INTEGER DEFAULT 5;
ALTER TABLE projects ADD COLUMN manager_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN due_date TIMESTAMP;
ALTER TABLE project_tasks ADD COLUMN completion_percentage INTEGER DEFAULT 0;
ALTER TABLE user_profiles ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE project_members ADD COLUMN security_clearance VARCHAR(20);
ALTER TABLE project_members ADD COLUMN project_access_token TEXT;
ALTER TABLE task_comments ADD COLUMN is_flagged BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN workload_factor FLOAT DEFAULT 1.0;

INSERT INTO app_users (username, email) VALUES ('admin_root', 'admin@internal.com');
INSERT INTO app_users (username, email) VALUES ('dev_user', 'dev@internal.com');
INSERT INTO projects (project_name, budget, status) VALUES ('Migration Alpha', 50000.00, 'in_progress');
INSERT INTO projects (project_name, budget, status) VALUES ('Security Audit', 25000.00, 'planned');
INSERT INTO projects (project_name, budget, status) VALUES ('Database Cleanup', 10000.00, 'active');
INSERT INTO project_tasks (task_title, project_id) VALUES ('Init Schema', 1);
INSERT INTO project_tasks (task_title, project_id) VALUES ('Setup Users', 1);
INSERT INTO project_tasks (task_title, project_id) VALUES ('Test Permissions', 2);
INSERT INTO project_tasks (task_title, project_id) VALUES ('Clean Indexes', 3);
INSERT INTO user_profiles (user_id, bio, department) VALUES (1, 'System Administrator', 'IT');
INSERT INTO user_profiles (user_id, bio, department) VALUES (2, 'Developer', 'Engineering');

UPDATE projects SET budget = 60000.00 WHERE project_id = 1;
UPDATE app_users SET account_status = 'verified' WHERE username = 'admin_root';
UPDATE project_tasks SET status = 'completed' WHERE task_id = 1;

INSERT INTO task_comments (task_id, author_id, content) VALUES (1, 1, 'Initial setup complete');
INSERT INTO task_comments (task_id, author_id, content) VALUES (2, 2, 'Working on permissions');

ALTER TABLE projects ADD COLUMN version_number INTEGER DEFAULT 1;
ALTER TABLE projects ADD COLUMN owner_group VARCHAR(50) DEFAULT 'admin';
ALTER TABLE projects ADD COLUMN audit_trail_id VARCHAR(50);
ALTER TABLE projects ADD COLUMN archive_flag BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN severity_score INTEGER DEFAULT 0;
ALTER TABLE project_tasks ADD COLUMN original_estimate_hours INTEGER;
ALTER TABLE project_tasks ADD COLUMN actual_hours_spent INTEGER DEFAULT 0;
ALTER TABLE project_tasks ADD COLUMN tags VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN created_by_user_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN last_modified_by_user_id INTEGER;
ALTER TABLE user_profiles ADD COLUMN emergency_contact_name VARCHAR(100);
ALTER TABLE user_profiles ADD COLUMN emergency_contact_phone VARCHAR(20);
ALTER TABLE user_profiles ADD COLUMN preferred_language VARCHAR(10) DEFAULT 'en';
ALTER TABLE user_profiles ADD COLUMN timezone VARCHAR(50) DEFAULT 'UTC';
ALTER TABLE project_members ADD COLUMN is_lead BOOLEAN DEFAULT FALSE;
ALTER TABLE project_members ADD COLUMN vacation_mode BOOLEAN DEFAULT FALSE;
ALTER TABLE project_members ADD COLUMN last_review_date DATE;
ALTER TABLE project_assignments ADD COLUMN task_dependency_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN notes TEXT;
ALTER TABLE task_comments ADD COLUMN reaction_code INTEGER DEFAULT 0;
ALTER TABLE task_comments ADD COLUMN is_hidden BOOLEAN DEFAULT FALSE;
ALTER TABLE app_users ADD COLUMN login_attempts INTEGER DEFAULT 0;
ALTER TABLE app_users ADD COLUMN mfa_enabled BOOLEAN DEFAULT FALSE;
ALTER TABLE app_users ADD COLUMN password_expiry_date TIMESTAMP DEFAULT (CURRENT_TIMESTAMP + INTERVAL '90 days');
ALTER TABLE projects ADD COLUMN compliance_standard VARCHAR(50);
ALTER TABLE projects ADD COLUMN data_classification VARCHAR(50);
ALTER TABLE projects ADD COLUMN is_multi_tenant BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN hosting_provider VARCHAR(50);
ALTER TABLE projects ADD COLUMN deployment_region VARCHAR(50)