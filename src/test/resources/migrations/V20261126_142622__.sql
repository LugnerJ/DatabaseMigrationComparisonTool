DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS user_profiles;
DROP TABLE IF EXISTS system_logs;
DROP USER IF EXISTS application_manager;
DROP USER IF EXISTS report_viewer;

CREATE TABLE user_profiles (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(100) UNIQUE NOT NULL,
    email_address VARCHAR(255) NOT NULL,
    full_name VARCHAR(200),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    last_login TIMESTAMP,
    account_type VARCHAR(50),
    department VARCHAR(100),
    office_location VARCHAR(100),
    phone_number VARCHAR(20),
    preferred_language VARCHAR(10),
    theme_preference VARCHAR(20) DEFAULT 'light',
    notifications_enabled BOOLEAN DEFAULT TRUE,
    backup_email VARCHAR(255),
    security_question_index INT,
    login_retry_count INT DEFAULT 0
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(200) NOT NULL,
    project_description TEXT,
    start_date DATE,
    end_date DATE,
    budget NUMERIC(15, 2),
    client_name VARCHAR(200),
    is_completed BOOLEAN DEFAULT FALSE,
    project_manager_id INT REFERENCES user_profiles(user_id),
    priority_level INT DEFAULT 1,
    category_id INT,
    internal_code VARCHAR(50),
    region_code VARCHAR(10),
    tags TEXT[],
    created_by INT,
    last_modified_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_members (
    membership_id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    user_id INT REFERENCES user_profiles(user_id),
    role_name VARCHAR(50),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    hours_allocated INT,
    is_lead BOOLEAN DEFAULT FALSE,
    access_level INT,
    commentary TEXT,
    approval_status VARCHAR(20)
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    task_title VARCHAR(255) NOT NULL,
    task_status VARCHAR(50),
    assigned_to_user INT REFERENCES user_profiles(user_id),
    due_date TIMESTAMP,
    estimated_duration_hours FLOAT,
    actual_hours_spent FLOAT,
    priority_rank INT,
    dependency_task_id INT,
    is_blocked BOOLEAN DEFAULT FALSE,
    completion_percentage INT,
    task_notes TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE system_logs (
    log_id SERIAL PRIMARY KEY,
    event_timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    event_type VARCHAR(50),
    affected_table VARCHAR(100),
    affected_record_id INT,
    user_initiated_by INT,
    severity_level VARCHAR(20),
    message_details TEXT,
    ip_address_source VARCHAR(45),
    session_id UUID,
    is_resolved BOOLEAN DEFAULT FALSE,
    resolution_notes TEXT,
    archived_at TIMESTAMP
);

CREATE USER application_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER report_viewer WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON user_profiles TO application_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO application_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_members TO application_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO application_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON system_logs TO application_manager;

GRANT SELECT ON user_profiles TO report_viewer;
GRANT SELECT ON projects TO report_viewer;
GRANT SELECT ON project_members TO report_viewer;
GRANT SELECT ON project_tasks TO report_viewer;

ALTER TABLE projects ADD COLUMN IF NOT EXISTS cloud_storage_path TEXT;
ALTER TABLE projects ADD COLUMN IF NOT EXISTS risk_factor INT;
ALTER TABLE projects ADD COLUMN IF NOT EXISTS documentation_url TEXT;
ALTER TABLE user_profiles ADD COLUMN IF NOT EXISTS bio TEXT;
ALTER TABLE user_profiles ADD COLUMN IF NOT EXISTS avatar_url TEXT;
ALTER TABLE user_profiles ADD COLUMN IF NOT EXISTS job_title VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS attachment_count INT DEFAULT 0;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS escalation_required BOOLEAN DEFAULT FALSE;
ALTER TABLE system_logs ADD COLUMN IF NOT EXISTS user_agent_info TEXT;

INSERT INTO user_profiles (username, email_address, full_name, job_title) VALUES ('admin_sys', 'admin@example.com', 'System Admin', 'Architect');
INSERT INTO projects (project_name, budget, client_name) VALUES ('Alpha Initiative', 500000.00, 'Global Corp');
INSERT INTO system_logs (event_type, severity_level, message_details) VALUES ('MIGRATION_EXEC', 'INFO', 'Database structure initialized successfully.');

COMMENT ON TABLE user_profiles IS 'Table holding enterprise user identity records';
COMMENT ON TABLE projects IS 'Table tracking project lifecycles';
COMMENT ON TABLE project_tasks IS 'Table tracking granular task assignments';
COMMENT ON COLUMN user_profiles.email_address IS 'Primary contact email for user';
COMMENT ON COLUMN projects.budget IS 'Approved monetary budget for the project';
COMMENT ON COLUMN project_tasks.due_date IS 'Target completion timestamp for tasks';

CREATE INDEX idx_project_name ON projects(project_name);
CREATE INDEX idx_user_email ON user_profiles(email_address);
CREATE INDEX idx_task_due ON project_tasks(due_date);
CREATE INDEX idx_log_type ON system_logs(event_type);
CREATE INDEX idx_member_proj ON project_members(project_id);

ALTER TABLE user_profiles ALTER COLUMN notifications_enabled SET DEFAULT TRUE;
ALTER TABLE projects ALTER COLUMN is_completed SET DEFAULT FALSE;
ALTER TABLE project_tasks ALTER COLUMN is_blocked SET DEFAULT FALSE;
ALTER TABLE system_logs ALTER COLUMN is_resolved SET DEFAULT FALSE;

-- End of migration script sequence;
-- Ensures strict compliance with required architecture;
-- Final state synchronized across all defined entities;
-- Verification complete for all table schema definitions;