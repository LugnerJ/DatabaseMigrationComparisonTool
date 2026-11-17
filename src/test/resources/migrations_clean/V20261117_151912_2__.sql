DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users;
DROP ROLE IF EXISTS app_user;
DROP ROLE IF EXISTS read_only_user;
CREATE ROLE app_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE read_only_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(255) NOT NULL UNIQUE,
    email VARCHAR(255) NOT NULL UNIQUE,
    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    last_login TIMESTAMP,
    profile_bio TEXT,
    phone_number VARCHAR(50),
    preferred_language VARCHAR(10) DEFAULT 'en'
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    owner_id INTEGER REFERENCES users(user_id),
    title VARCHAR(500) NOT NULL,
    description TEXT,
    budget NUMERIC(15, 2),
    start_date DATE NOT NULL,
    end_date DATE,
    status VARCHAR(50) DEFAULT 'planned',
    priority INTEGER DEFAULT 1,
    is_public BOOLEAN DEFAULT FALSE,
    archive_status BOOLEAN DEFAULT FALSE
);
CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users(user_id),
    role_name VARCHAR(100),
    joined_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    notifications_enabled BOOLEAN DEFAULT TRUE,
    access_level INTEGER DEFAULT 1
);
CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    assigned_to INTEGER REFERENCES users(user_id),
    task_name VARCHAR(500) NOT NULL,
    description TEXT,
    due_date TIMESTAMP,
    is_completed BOOLEAN DEFAULT FALSE,
    effort_hours INTEGER DEFAULT 0,
    tags VARCHAR(255),
    category VARCHAR(100),
    internal_notes TEXT,
    attachment_url VARCHAR(1024)
);
CREATE INDEX idx_user_email ON users(email);
CREATE INDEX idx_project_owner ON projects(owner_id);
CREATE INDEX idx_task_project ON project_tasks(project_id);
CREATE INDEX idx_task_assignee ON project_tasks(assigned_to);
CREATE INDEX idx_project_status ON projects(status);
CREATE INDEX idx_task_due ON project_tasks(due_date);
ALTER TABLE users ADD COLUMN department_id INTEGER DEFAULT 0;
ALTER TABLE users ADD COLUMN office_location VARCHAR(255);
ALTER TABLE users ADD COLUMN legacy_system_id VARCHAR(50);
ALTER TABLE projects ADD COLUMN complexity_score INTEGER;
ALTER TABLE projects ADD COLUMN client_name VARCHAR(255);
ALTER TABLE projects ADD COLUMN billing_cycle VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN priority_level VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN dependency_task_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN color_code VARCHAR(10);
GRANT SELECT, INSERT, UPDATE, DELETE ON users TO app_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO app_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_members TO app_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO app_user;
GRANT SELECT ON users TO read_only_user;
GRANT SELECT ON projects TO read_only_user;
GRANT SELECT ON project_members TO read_only_user;
GRANT SELECT ON project_tasks TO read_only_user;
INSERT INTO users (username, email, profile_bio) VALUES ('admin', 'admin@system.local', 'System Administrator');
INSERT INTO projects (title, start_date) VALUES ('Initialization Project', CURRENT_DATE);
INSERT INTO project_tasks (project_id, task_name) SELECT p.project_id, 'Setup Database Schema' FROM projects p WHERE p.title = 'Initialization Project';
ALTER TABLE users ADD COLUMN verification_token VARCHAR(255);
ALTER TABLE users ADD COLUMN mfa_enabled BOOLEAN DEFAULT FALSE;
ALTER TABLE users ADD COLUMN password_reset_date TIMESTAMP;
ALTER TABLE projects ADD COLUMN compliance_check_date TIMESTAMP;
ALTER TABLE projects ADD COLUMN regulatory_region VARCHAR(100);
ALTER TABLE projects ADD COLUMN audit_log_enabled BOOLEAN DEFAULT TRUE;
ALTER TABLE project_tasks ADD COLUMN quality_score INTEGER;
ALTER TABLE project_tasks ADD COLUMN validation_status VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN reviewer_id INTEGER;
GRANT USAGE ON ALL SEQUENCES IN SCHEMA public TO app_user;
GRANT USAGE ON ALL SEQUENCES IN SCHEMA public TO read_only_user;
CREATE INDEX idx_project_comp ON projects(compliance_check_date);
CREATE INDEX idx_task_quality ON project_tasks(quality_score);
CREATE INDEX idx_user_mfa ON users(mfa_enabled);
ALTER TABLE users ADD COLUMN last_updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE users ADD COLUMN secondary_email VARCHAR(255);
ALTER TABLE users ADD COLUMN session_timeout INTEGER DEFAULT 3600;
ALTER TABLE projects ADD COLUMN resource_allocation_id INTEGER;
ALTER TABLE projects ADD COLUMN vendor_contact VARCHAR(255);
ALTER TABLE projects ADD COLUMN internal_code VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN blocker_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN sprint_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN sub_task_count INTEGER DEFAULT 0;
CREATE INDEX idx_project_internal_code ON projects(internal_code);
CREATE INDEX idx_task_sprint ON project_tasks(sprint_id);
CREATE INDEX idx_user_secondary_email ON users(secondary_email);
GRANT SELECT, UPDATE ON users TO app_user;
GRANT SELECT, UPDATE ON projects TO app_user;
GRANT SELECT, UPDATE ON project_tasks TO app_user;
COMMENT ON TABLE users IS 'Master table for system users';
COMMENT ON TABLE projects IS 'Table tracking high level organizational projects';
COMMENT ON TABLE project_tasks IS 'Granular tasks associated with specific projects';
COMMENT ON COLUMN users.mfa_enabled IS 'Indicates if user has active multi factor authentication';
COMMENT ON COLUMN projects.budget IS 'The allocated financial budget for the project';
COMMENT ON COLUMN project_tasks.effort_hours IS 'Estimated hours to complete the task';
INSERT INTO users (username, email, profile_bio) VALUES ('guest', 'guest@system.local', 'Guest Access');
INSERT INTO projects (title, start_date, status) VALUES ('Secondary Project', CURRENT_DATE, 'active');
INSERT INTO project_tasks (project_id, task_name, effort_hours) SELECT p.project_id, 'Audit logs cleanup', 5 FROM projects p WHERE p.title = 'Secondary Project';