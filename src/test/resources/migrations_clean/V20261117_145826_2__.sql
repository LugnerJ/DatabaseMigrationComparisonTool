DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS project_assets;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users;
CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username TEXT NOT NULL UNIQUE,
    email TEXT NOT NULL UNIQUE,
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    owner_id INTEGER REFERENCES users(user_id),
    title TEXT NOT NULL,
    description TEXT,
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    is_public BOOLEAN DEFAULT FALSE,
    project_code CHAR(10) UNIQUE
);
CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title TEXT NOT NULL,
    priority INTEGER DEFAULT 1,
    status TEXT DEFAULT 'pending',
    due_date DATE,
    assigned_to INTEGER REFERENCES users(user_id)
);
CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users(user_id),
    role_name TEXT DEFAULT 'contributor'
);
CREATE TABLE project_assets (
    asset_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    asset_name TEXT NOT NULL,
    file_path TEXT,
    uploaded_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
DROP USER IF EXISTS project_manager_app;
CREATE USER project_manager_app WITH PASSWORD 'iAmAHighlySecure!Password!1';
DROP USER IF EXISTS report_viewer_app;
CREATE USER report_viewer_app WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE, DELETE ON users TO project_manager_app;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO project_manager_app;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO project_manager_app;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_members TO project_manager_app;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_assets TO project_manager_app;
GRANT SELECT ON users TO report_viewer_app;
GRANT SELECT ON projects TO report_viewer_app;
GRANT SELECT ON project_tasks TO report_viewer_app;
GRANT SELECT ON project_members TO report_viewer_app;
GRANT SELECT ON project_assets TO report_viewer_app;
INSERT INTO users (username, email) VALUES ('admin', 'admin@corp.com');
INSERT INTO projects (owner_id, title, project_code) VALUES (1, 'Alpha', 'PROJ001');
INSERT INTO projects (owner_id, title, project_code) VALUES (1, 'Beta', 'PROJ002');
INSERT INTO projects (owner_id, title, project_code) VALUES (1, 'Gamma', 'PROJ003');
INSERT INTO project_tasks (project_id, title, priority) VALUES (1, 'Design', 5);
INSERT INTO project_tasks (project_id, title, priority) VALUES (1, 'Code', 10);
INSERT INTO project_tasks (project_id, title, priority) VALUES (2, 'Setup', 3);
INSERT INTO project_tasks (project_id, title, priority) VALUES (3, 'Review', 8);
ALTER TABLE users ADD COLUMN last_login_ip TEXT;
ALTER TABLE users ADD COLUMN phone_number TEXT;
ALTER TABLE projects ADD COLUMN progress_percentage INTEGER DEFAULT 0;
ALTER TABLE project_tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE project_tasks ADD COLUMN actual_hours INTEGER;
ALTER TABLE project_members ADD COLUMN joined_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE project_assets ADD COLUMN file_size_bytes INTEGER;
ALTER TABLE project_assets ADD COLUMN mime_type TEXT;
ALTER TABLE projects ADD COLUMN category TEXT;
ALTER TABLE projects ADD COLUMN client_name TEXT;
ALTER TABLE users ADD COLUMN preferred_language TEXT;
ALTER TABLE project_tasks ADD COLUMN dependency_task_id INTEGER;
ALTER TABLE users ADD COLUMN bio TEXT;
ALTER TABLE projects ADD COLUMN is_archived BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assets ADD COLUMN is_encrypted BOOLEAN DEFAULT TRUE;
ALTER TABLE project_tasks ADD COLUMN is_milestone BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN office_location TEXT;
ALTER TABLE users ADD COLUMN department TEXT;
ALTER TABLE project_members ADD COLUMN permissions_level TEXT;
ALTER TABLE projects ADD COLUMN fiscal_year INTEGER;
ALTER TABLE project_tasks ADD COLUMN complexity_score INTEGER;
ALTER TABLE project_assets ADD COLUMN version_number INTEGER DEFAULT 1;
ALTER TABLE projects ADD COLUMN stakeholder_email TEXT;
ALTER TABLE users ADD COLUMN job_title TEXT;
ALTER TABLE project_tasks ADD COLUMN recurrence_rule TEXT;
ALTER TABLE project_assets ADD COLUMN owner_id INTEGER;
ALTER TABLE projects ADD COLUMN quality_rating NUMERIC(3, 2);
ALTER TABLE project_tasks ADD COLUMN last_updated_by INTEGER;
ALTER TABLE users ADD COLUMN profile_picture_url TEXT;
ALTER TABLE projects ADD COLUMN documentation_url TEXT;
ALTER TABLE project_tasks ADD COLUMN tags TEXT;
ALTER TABLE project_assets ADD COLUMN storage_bucket TEXT;
ALTER TABLE projects ADD COLUMN risk_level TEXT;
ALTER TABLE users ADD COLUMN region TEXT;
ALTER TABLE project_tasks ADD COLUMN sprint_id INTEGER;
ALTER TABLE project_assets ADD COLUMN checksum_hash TEXT;
ALTER TABLE projects ADD COLUMN parent_project_id INTEGER;
ALTER TABLE users ADD COLUMN secondary_email TEXT;
ALTER TABLE project_tasks ADD COLUMN archived_at TIMESTAMP;
ALTER TABLE project_assets ADD COLUMN retention_days INTEGER;
ALTER TABLE projects ADD COLUMN internal_code TEXT;
ALTER TABLE users ADD COLUMN timezone TEXT;
ALTER TABLE project_tasks ADD COLUMN validation_status TEXT;
ALTER TABLE project_assets ADD COLUMN access_count INTEGER DEFAULT 0;
ALTER TABLE projects ADD COLUMN maintenance_window TEXT;
ALTER TABLE users ADD COLUMN emergency_contact TEXT;
ALTER TABLE project_tasks ADD COLUMN auto_complete BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assets ADD COLUMN cloud_provider TEXT;
ALTER TABLE projects ADD COLUMN billing_code TEXT;
ALTER TABLE users ADD COLUMN access_token TEXT;
ALTER TABLE project_tasks ADD COLUMN block_reason TEXT;
ALTER TABLE project_assets ADD COLUMN compression_algorithm TEXT;
ALTER TABLE projects ADD COLUMN phase_name TEXT;
ALTER TABLE users ADD COLUMN last_password_change TIMESTAMP;
ALTER TABLE project_tasks ADD COLUMN task_type TEXT;
ALTER TABLE project_assets ADD COLUMN s3_path TEXT;
ALTER TABLE projects ADD COLUMN client_segment TEXT;
ALTER TABLE users ADD COLUMN notification_preference TEXT;
ALTER TABLE project_tasks ADD COLUMN sequence_number INTEGER;
ALTER TABLE project_assets ADD COLUMN expiry_date TIMESTAMP;
ALTER TABLE projects ADD COLUMN deployment_env TEXT;
ALTER TABLE users ADD COLUMN user_group TEXT;
ALTER TABLE project_tasks ADD COLUMN quality_gate_passed BOOLEAN DEFAULT TRUE;
ALTER TABLE project_assets ADD COLUMN public_share_link TEXT;
ALTER TABLE projects ADD COLUMN sla_level TEXT;
ALTER TABLE users ADD COLUMN security_level INTEGER;
ALTER TABLE project_tasks ADD COLUMN work_type TEXT;
ALTER TABLE project_assets ADD COLUMN audit_log_id INTEGER;
ALTER TABLE projects ADD COLUMN operational_status TEXT;
ALTER TABLE users ADD COLUMN alias_name TEXT;
ALTER TABLE project_tasks ADD COLUMN retry_count INTEGER;
ALTER TABLE project_assets ADD COLUMN file_extension TEXT;
ALTER TABLE projects ADD COLUMN support_channel TEXT;
ALTER TABLE users ADD COLUMN avatar_path TEXT;
ALTER TABLE project_tasks ADD COLUMN color_code TEXT;
ALTER TABLE project_assets ADD COLUMN is_temp BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN sustainability_score INTEGER;
ALTER TABLE users ADD COLUMN external_id TEXT;
ALTER TABLE project_tasks ADD COLUMN feedback_required BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assets ADD COLUMN uploader_ip TEXT;
ALTER TABLE projects ADD COLUMN cloud_region TEXT;
ALTER TABLE users ADD COLUMN workspace_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN effort_estimate INTEGER;
ALTER TABLE project_assets ADD COLUMN original_filename TEXT;
ALTER TABLE projects ADD COLUMN compliance_standard TEXT;
ALTER TABLE users ADD COLUMN federation_id TEXT;
ALTER TABLE project_tasks ADD COLUMN escalation_path TEXT;
ALTER TABLE project_assets ADD COLUMN storage_class TEXT;
ALTER TABLE projects ADD COLUMN project_logo_url TEXT;
ALTER TABLE users ADD COLUMN identity_provider TEXT;
ALTER TABLE project_tasks ADD COLUMN source_branch TEXT;
ALTER TABLE project_assets ADD COLUMN temp_token TEXT;
ALTER TABLE projects ADD COLUMN auto_scaling_enabled BOOLEAN DEFAULT FALSE;
ALTER TABLE users ADD COLUMN invitation_code TEXT;
ALTER TABLE project_tasks ADD COLUMN target_branch TEXT;
ALTER TABLE project_assets ADD COLUMN archival_status TEXT;
ALTER TABLE projects ADD COLUMN uptime_target NUMERIC(5, 2);
ALTER TABLE users ADD COLUMN challenge_question TEXT;
ALTER TABLE project_tasks ADD COLUMN impact_score INTEGER;
ALTER TABLE project_assets ADD COLUMN shard_id INTEGER;