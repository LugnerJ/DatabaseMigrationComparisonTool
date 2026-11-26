DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS user_profiles;
DROP TABLE IF EXISTS app_users;
DROP ROLE IF EXISTS app_admin;
DROP ROLE IF EXISTS app_viewer;
CREATE TABLE app_users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(255) NOT NULL UNIQUE,
    email VARCHAR(255) NOT NULL UNIQUE,
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    last_login TIMESTAMP WITHOUT TIME ZONE,
    failed_attempts INTEGER DEFAULT 0,
    account_status VARCHAR(50) DEFAULT 'active'
);
CREATE TABLE user_profiles (
    profile_id SERIAL PRIMARY KEY,
    user_id INTEGER NOT NULL UNIQUE,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    bio TEXT,
    birth_date DATE,
    department VARCHAR(100),
    office_location VARCHAR(100),
    phone_number VARCHAR(20),
    preferences TEXT
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    owner_id INTEGER REFERENCES app_users(user_id),
    title VARCHAR(255) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    budget NUMERIC(15, 2),
    priority INTEGER,
    status VARCHAR(50),
    metadata TEXT,
    internal_notes TEXT
);
CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_name VARCHAR(255) NOT NULL,
    assigned_to INTEGER REFERENCES app_users(user_id),
    due_date TIMESTAMP WITHOUT TIME ZONE,
    completion_percentage INTEGER DEFAULT 0,
    tags TEXT,
    is_urgent BOOLEAN DEFAULT FALSE,
    complexity_score INTEGER,
    remarks TEXT,
    updated_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE ROLE app_admin WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE app_viewer WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE, DELETE ON app_users TO app_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON user_profiles TO app_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO app_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO app_admin;
GRANT SELECT ON app_users TO app_viewer;
GRANT SELECT ON user_profiles TO app_viewer;
GRANT SELECT ON projects TO app_viewer;
GRANT SELECT ON project_tasks TO app_viewer;
INSERT INTO app_users (username, email) VALUES ('admin_user', 'admin@example.com');
INSERT INTO app_users (username, email) VALUES ('viewer_user', 'viewer@example.com');
INSERT INTO user_profiles (user_id, first_name, last_name) VALUES (1, 'Super', 'Admin');
INSERT INTO projects (title, status, budget) VALUES ('Migration Project', 'in_progress', 50000.00);
INSERT INTO project_tasks (project_id, task_name, complexity_score) VALUES (1, 'Database Design', 5);
INSERT INTO project_tasks (project_id, task_name, complexity_score) VALUES (1, 'User Management', 3);
INSERT INTO project_tasks (project_id, task_name, complexity_score) VALUES (1, 'Security Setup', 8);
INSERT INTO project_tasks (project_id, task_name, complexity_score) VALUES (1, 'Data Validation', 4);
INSERT INTO project_tasks (project_id, task_name, complexity_score) VALUES (1, 'Documentation', 2);
INSERT INTO project_tasks (project_id, task_name, complexity_score) VALUES (1, 'API Integration', 7);
INSERT INTO project_tasks (project_id, task_name, complexity_score) VALUES (1, 'Frontend UI', 6);
INSERT INTO project_tasks (project_id, task_name, complexity_score) VALUES (1, 'Testing Phase', 9);
INSERT INTO project_tasks (project_id, task_name, complexity_score) VALUES (1, 'Deployment Prep', 3);
INSERT INTO project_tasks (project_id, task_name, complexity_score) VALUES (1, 'Maintenance Plan', 2);
ALTER TABLE app_users ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE app_users ADD COLUMN display_name VARCHAR(255);
ALTER TABLE app_users ADD COLUMN ip_address VARCHAR(45);
ALTER TABLE app_users ADD COLUMN time_zone VARCHAR(100);
ALTER TABLE app_users ADD COLUMN authentication_provider VARCHAR(50);
ALTER TABLE app_users ADD COLUMN registration_source VARCHAR(100);
ALTER TABLE app_users ADD COLUMN referer_url TEXT;
ALTER TABLE app_users ADD COLUMN session_token VARCHAR(255);
ALTER TABLE app_users ADD COLUMN newsletter_opt_in BOOLEAN DEFAULT FALSE;
ALTER TABLE app_users ADD COLUMN email_verified BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN priority_level VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN error_log TEXT;
ALTER TABLE project_tasks ADD COLUMN reviewer_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN task_category VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN original_estimate_hours INTEGER;
ALTER TABLE project_tasks ADD COLUMN actual_hours INTEGER;
ALTER TABLE project_tasks ADD COLUMN is_billable BOOLEAN DEFAULT TRUE;
ALTER TABLE project_tasks ADD COLUMN client_reference_id VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN dependency_task_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN notification_preference VARCHAR(50);
ALTER TABLE projects ADD COLUMN client_name VARCHAR(255);
ALTER TABLE projects ADD COLUMN region VARCHAR(100);
ALTER TABLE projects ADD COLUMN currency_code VARCHAR(10);
ALTER TABLE projects ADD COLUMN contract_type VARCHAR(100);
ALTER TABLE projects ADD COLUMN risk_level VARCHAR(50);
ALTER TABLE projects ADD COLUMN project_lead_name VARCHAR(255);
ALTER TABLE projects ADD COLUMN objective_statement TEXT;
ALTER TABLE projects ADD COLUMN key_performance_indicators TEXT;
ALTER TABLE projects ADD COLUMN legal_compliance_data TEXT;
ALTER TABLE projects ADD COLUMN final_approval_date DATE;