DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users_profiles;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS developer_role;
DROP ROLE IF EXISTS app_user;

CREATE ROLE manager_role;
CREATE ROLE developer_role;
CREATE ROLE app_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE users_profiles (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(100) UNIQUE NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    preferences_data TEXT,
    last_login_attempt TIMESTAMP WITH TIME ZONE,
    failed_login_count INTEGER DEFAULT 0,
    account_status VARCHAR(50) DEFAULT 'verified'
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(200) NOT NULL,
    budget_limit NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    is_public BOOLEAN DEFAULT FALSE,
    project_manager_id INTEGER REFERENCES users_profiles(user_id),
    department_code VARCHAR(10),
    archive_status BOOLEAN DEFAULT FALSE,
    CONSTRAINT valid_dates CHECK (end_date >= start_date)
);

CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users_profiles(user_id),
    role_assigned VARCHAR(50),
    joined_date TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    permission_level INTEGER DEFAULT 1
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    assigned_to INTEGER REFERENCES users_profiles(user_id),
    task_title VARCHAR(500),
    task_description TEXT,
    priority_level INTEGER DEFAULT 3,
    due_date TIMESTAMP WITH TIME ZONE,
    status_state VARCHAR(50) DEFAULT 'pending',
    estimated_hours INTEGER,
    actual_hours INTEGER DEFAULT 0,
    created_by INTEGER REFERENCES users_profiles(user_id),
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_completed BOOLEAN DEFAULT FALSE
);

GRANT SELECT, INSERT, UPDATE ON users_profiles TO manager_role;
GRANT SELECT, INSERT, UPDATE ON projects TO manager_role;
GRANT SELECT, INSERT, UPDATE ON project_members TO manager_role;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO manager_role;

GRANT SELECT ON users_profiles TO developer_role;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO developer_role;

GRANT manager_role TO app_user;

INSERT INTO users_profiles (username, email) VALUES ('admin_user', 'admin@example.com');
INSERT INTO projects (project_name, budget_limit, start_date) VALUES ('Initial Migration Project', 50000.00, '2023-01-01');

ALTER TABLE users_profiles ADD COLUMN IF NOT EXISTS phone_number VARCHAR(20);
ALTER TABLE users_profiles ADD COLUMN IF NOT EXISTS timezone_offset INTEGER DEFAULT 0;
ALTER TABLE users_profiles ADD COLUMN IF NOT EXISTS theme_preference VARCHAR(20) DEFAULT 'light';
ALTER TABLE users_profiles ADD COLUMN IF NOT EXISTS notification_enabled BOOLEAN DEFAULT TRUE;
ALTER TABLE users_profiles ADD COLUMN IF NOT EXISTS bio_text TEXT;
ALTER TABLE projects ADD COLUMN IF NOT EXISTS priority_score INTEGER DEFAULT 0;
ALTER TABLE projects ADD COLUMN IF NOT EXISTS external_id UUID;
ALTER TABLE projects ADD COLUMN IF NOT EXISTS client_name VARCHAR(255);
ALTER TABLE projects ADD COLUMN IF NOT EXISTS internal_notes TEXT;
ALTER TABLE projects ADD COLUMN IF NOT EXISTS security_clearance_level INTEGER DEFAULT 1;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS blocker_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS effort_estimate_days INTEGER;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS phase_name VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS dependency_list TEXT;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS quality_rating INTEGER;

CREATE INDEX idx_user_username ON users_profiles(username);
CREATE INDEX idx_project_manager ON projects(project_manager_id);
CREATE INDEX idx_task_project ON project_tasks(project_id);
CREATE INDEX idx_task_assigned ON project_tasks(assigned_to);
CREATE INDEX idx_project_members_user ON project_members(user_id);

GRANT USAGE ON SCHEMA public TO app_user;
GRANT SELECT, INSERT, UPDATE ON ALL TABLES IN SCHEMA public TO app_user;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO app_user;

COMMENT ON TABLE users_profiles IS 'Storage for system user identity information';
COMMENT ON TABLE projects IS 'Definition of project entities and metadata';
COMMENT ON TABLE project_tasks IS 'Task management within projects';
COMMENT ON COLUMN project_tasks.status_state IS 'Workflow status of the task';

CREATE TABLE audit_log (
    log_id SERIAL PRIMARY KEY,
    event_type VARCHAR(100),
    target_table VARCHAR(100),
    target_id INTEGER,
    changed_by VARCHAR(100),
    change_time TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    details TEXT
);

CREATE INDEX idx_audit_log_time ON audit_log(change_time);
CREATE INDEX idx_audit_log_target ON audit_log(target_table, target_id);

GRANT SELECT ON audit_log TO manager_role;

INSERT INTO audit_log (event_type, target_table, changed_by, details) VALUES ('SYSTEM_INIT', 'GLOBAL', 'SYSTEM', 'Initial deployment completed');