DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS task_developer;

CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(100) NOT NULL UNIQUE,
    email VARCHAR(255) NOT NULL UNIQUE,
    department VARCHAR(50),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    role_level INTEGER DEFAULT 1,
    phone_number VARCHAR(20),
    office_location VARCHAR(100),
    emergency_contact_name VARCHAR(100),
    emergency_contact_phone VARCHAR(20)
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(150) NOT NULL,
    start_date DATE NOT NULL,
    end_date DATE,
    budget NUMERIC(15, 2),
    status VARCHAR(50) DEFAULT 'planned',
    priority_level INTEGER DEFAULT 3,
    client_name VARCHAR(150),
    manager_id INTEGER REFERENCES users(user_id),
    internal_code VARCHAR(20),
    is_confidential BOOLEAN DEFAULT FALSE
);

CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_title VARCHAR(200) NOT NULL,
    description TEXT,
    assigned_user_id INTEGER REFERENCES users(user_id),
    due_date TIMESTAMP,
    estimated_hours NUMERIC(8, 2),
    actual_hours NUMERIC(8, 2),
    completion_percentage INTEGER DEFAULT 0,
    tags VARCHAR(255),
    is_archived BOOLEAN DEFAULT FALSE
);

CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    user_id INTEGER REFERENCES users(user_id),
    comment_body TEXT NOT NULL,
    commented_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_read BOOLEAN DEFAULT FALSE,
    visibility_mode VARCHAR(20) DEFAULT 'public'
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users(user_id),
    assignment_date DATE DEFAULT CURRENT_DATE,
    role_description VARCHAR(100),
    access_level VARCHAR(50)
);

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER task_developer WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON users TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON tasks TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON task_comments TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_assignments TO project_manager;

GRANT SELECT ON users TO task_developer;
GRANT SELECT ON projects TO task_developer;
GRANT SELECT, INSERT, UPDATE ON tasks TO task_developer;
GRANT SELECT, INSERT ON task_comments TO task_developer;
GRANT SELECT ON project_assignments TO task_developer;

ALTER TABLE projects ADD COLUMN region VARCHAR(50);
ALTER TABLE projects ADD COLUMN category VARCHAR(50);
ALTER TABLE projects ADD COLUMN created_by VARCHAR(50);
ALTER TABLE projects ADD COLUMN version_number INTEGER;
ALTER TABLE projects ADD COLUMN risk_level VARCHAR(20);
ALTER TABLE projects ADD COLUMN is_billable BOOLEAN;
ALTER TABLE projects ADD COLUMN currency_code VARCHAR(3);
ALTER TABLE projects ADD COLUMN owner_department VARCHAR(100);
ALTER TABLE projects ADD COLUMN audit_trail_id VARCHAR(50);
ALTER TABLE projects ADD COLUMN deployment_env VARCHAR(50);

ALTER TABLE users ADD COLUMN last_login_ip VARCHAR(45);
ALTER TABLE users ADD COLUMN session_timeout INTEGER;
ALTER TABLE users ADD COLUMN avatar_url VARCHAR(500);
ALTER TABLE users ADD COLUMN theme_preference VARCHAR(20);
ALTER TABLE users ADD COLUMN notification_preference BOOLEAN;
ALTER TABLE users ADD COLUMN language_code VARCHAR(5);
ALTER TABLE users ADD COLUMN mfa_enabled BOOLEAN;
ALTER TABLE users ADD COLUMN password_reset_required BOOLEAN;
ALTER TABLE users ADD COLUMN account_expiry_date DATE;
ALTER TABLE users ADD COLUMN subscription_type VARCHAR(50);

ALTER TABLE tasks ADD COLUMN blocker_id INTEGER;
ALTER TABLE tasks ADD COLUMN dependency_type VARCHAR(50);
ALTER TABLE tasks ADD COLUMN resolution_code VARCHAR(50);
ALTER TABLE tasks ADD COLUMN severity_level VARCHAR(20);
ALTER TABLE tasks ADD COLUMN sprint_id INTEGER;
ALTER TABLE tasks ADD COLUMN environment_target VARCHAR(50);
ALTER TABLE tasks ADD COLUMN qa_owner_id INTEGER;
ALTER TABLE tasks ADD COLUMN documentation_url VARCHAR(500);
ALTER TABLE tasks ADD COLUMN is_recurring BOOLEAN;
ALTER TABLE tasks ADD COLUMN recurrence_rule VARCHAR(255);

ALTER TABLE task_comments ADD COLUMN reaction_code VARCHAR(10);
ALTER TABLE task_comments ADD COLUMN edit_count INTEGER;
ALTER TABLE task_comments ADD COLUMN pinned_status BOOLEAN;
ALTER TABLE task_comments ADD COLUMN attachment_url VARCHAR(500);
ALTER TABLE task_comments ADD COLUMN source_client VARCHAR(100);
ALTER TABLE task_comments ADD COLUMN ip_address VARCHAR(45);
ALTER TABLE task_comments ADD COLUMN device_info VARCHAR(255);
ALTER TABLE task_comments ADD COLUMN latitude NUMERIC(10, 8);
ALTER TABLE task_comments ADD COLUMN longitude NUMERIC(11, 8);
ALTER TABLE task_comments ADD COLUMN thread_root_id INTEGER;

ALTER TABLE project_assignments ADD COLUMN skill_set_used VARCHAR(500);
ALTER TABLE project_assignments ADD COLUMN allocation_percentage NUMERIC(5, 2);
ALTER TABLE project_assignments ADD COLUMN direct_manager_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN office_site_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN cost_center_code VARCHAR(20);
ALTER TABLE project_assignments ADD COLUMN payroll_id VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN overtime_eligible BOOLEAN;
ALTER TABLE project_assignments ADD COLUMN vacation_entitlement NUMERIC(5, 2);
ALTER TABLE project_assignments ADD COLUMN clearance_level VARCHAR(20);
ALTER TABLE project_assignments ADD COLUMN workspace_id INTEGER;