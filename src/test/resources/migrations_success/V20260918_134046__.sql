DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users_system;
DROP USER IF EXISTS migration_app_user;

CREATE TABLE users_system (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(100) NOT NULL UNIQUE,
    email VARCHAR(255) NOT NULL UNIQUE,
    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    account_status VARCHAR(50) DEFAULT 'verified',
    last_login TIMESTAMP,
    profile_data_blob BYTEA,
    internal_rating INTEGER DEFAULT 0,
    managed_by INTEGER,
    security_clearance_level SMALLINT DEFAULT 1
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(200) NOT NULL,
    description TEXT,
    budget_code VARCHAR(50),
    start_date DATE NOT NULL,
    estimated_end_date DATE,
    department_id INTEGER,
    priority_rank INTEGER DEFAULT 5,
    is_public BOOLEAN DEFAULT FALSE,
    external_ref_id UUID,
    metadata_info TEXT,
    audit_trail_last_updated TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    user_id INTEGER REFERENCES users_system(user_id),
    project_id INTEGER REFERENCES projects(project_id),
    assigned_role VARCHAR(100),
    is_lead BOOLEAN DEFAULT FALSE,
    joined_date DATE DEFAULT CURRENT_DATE,
    permission_level INTEGER DEFAULT 1,
    custom_tag_label VARCHAR(50)
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    assigned_to INTEGER REFERENCES users_system(user_id),
    task_title VARCHAR(255) NOT NULL,
    task_description TEXT,
    due_date TIMESTAMP,
    status_code VARCHAR(20) DEFAULT 'OPEN',
    complexity_score INTEGER,
    hours_allocated NUMERIC(10,2),
    actual_hours_logged NUMERIC(10,2),
    is_blocked BOOLEAN DEFAULT FALSE,
    dependency_task_id INTEGER,
    last_modified_by INTEGER REFERENCES users_system(user_id)
);

CREATE USER migration_app_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON ALL TABLES IN SCHEMA public TO migration_app_user;

INSERT INTO users_system (username, email, internal_rating) VALUES ('admin_root', 'admin@internal.com', 100);
INSERT INTO users_system (username, email, internal_rating) VALUES ('dev_user', 'dev@internal.com', 50);

INSERT INTO projects (project_name, start_date, priority_rank) VALUES ('Alpha Core', '2023-01-01', 1);
INSERT INTO projects (project_name, start_date, priority_rank) VALUES ('Beta Integration', '2023-06-01', 2);

INSERT INTO project_members (user_id, project_id, assigned_role, is_lead) 
SELECT u.user_id, p.project_id, 'Lead Engineer', TRUE 
FROM users_system u, projects p 
WHERE u.username = 'admin_root' AND p.project_name = 'Alpha Core';

INSERT INTO project_tasks (project_id, assigned_to, task_title, complexity_score) 
SELECT p.project_id, u.user_id, 'System Initialization', 10 
FROM projects p, users_system u 
WHERE p.project_name = 'Alpha Core' AND u.username = 'admin_root';

ALTER TABLE users_system ADD COLUMN IF NOT EXISTS phone_number VARCHAR(20);
ALTER TABLE users_system ADD COLUMN IF NOT EXISTS address_line1 VARCHAR(255);
ALTER TABLE users_system ADD COLUMN IF NOT EXISTS postal_code VARCHAR(20);
ALTER TABLE users_system ADD COLUMN IF NOT EXISTS preferred_language VARCHAR(10);
ALTER TABLE users_system ADD COLUMN IF NOT EXISTS two_factor_enabled BOOLEAN DEFAULT FALSE;
ALTER TABLE users_system ADD COLUMN IF NOT EXISTS recovery_email VARCHAR(255);
ALTER TABLE users_system ADD COLUMN IF NOT EXISTS biometric_id_hash TEXT;
ALTER TABLE users_system ADD COLUMN IF NOT EXISTS job_title VARCHAR(150);
ALTER TABLE users_system ADD COLUMN IF NOT EXISTS office_location VARCHAR(100);
ALTER TABLE users_system ADD COLUMN IF NOT EXISTS emergency_contact_name VARCHAR(150);
ALTER TABLE users_system ADD COLUMN IF NOT EXISTS emergency_contact_phone VARCHAR(20);
ALTER TABLE users_system ADD COLUMN IF NOT EXISTS bio_text TEXT;
ALTER TABLE users_system ADD COLUMN IF NOT EXISTS timezone_offset VARCHAR(10);

ALTER TABLE projects ADD COLUMN IF NOT EXISTS client_name VARCHAR(255);
ALTER TABLE projects ADD COLUMN IF NOT EXISTS project_status_label VARCHAR(50);
ALTER TABLE projects ADD COLUMN IF NOT EXISTS contract_value NUMERIC(15,2);
ALTER TABLE projects ADD COLUMN IF NOT EXISTS storage_quota_gb INTEGER;
ALTER TABLE projects ADD COLUMN IF NOT EXISTS is_archived BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN IF NOT EXISTS region_code VARCHAR(10);
ALTER TABLE projects ADD COLUMN IF NOT EXISTS lead_developer_email VARCHAR(255);
ALTER TABLE projects ADD COLUMN IF NOT EXISTS technical_stack_description TEXT;
ALTER TABLE projects ADD COLUMN IF NOT EXISTS git_repository_url VARCHAR(500);
ALTER TABLE projects ADD COLUMN IF NOT EXISTS jira_board_url VARCHAR(500);
ALTER TABLE projects ADD COLUMN IF NOT EXISTS confluence_page_url VARCHAR(500);
ALTER TABLE projects ADD COLUMN IF NOT EXISTS deployment_target_env VARCHAR(50);
ALTER TABLE projects ADD COLUMN IF NOT EXISTS downtime_window_start TIME;
ALTER TABLE projects ADD COLUMN IF NOT EXISTS downtime_window_end TIME;

ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS qa_assigned_to INTEGER;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS time_logged_total NUMERIC(10,2);
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS flag_color VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS review_cycle_count INTEGER DEFAULT 0;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS feedback_summary TEXT;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS milestone_name VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS is_billable BOOLEAN DEFAULT TRUE;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS attachment_file_path VARCHAR(500);
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS sub_task_count INTEGER DEFAULT 0;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS sprint_number INTEGER;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS verification_code VARCHAR(64);
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS is_locked BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS auto_escalate_date TIMESTAMP;

CREATE INDEX idx_user_username ON users_system(username);
CREATE INDEX idx_project_name ON projects(project_name);
CREATE INDEX idx_task_status ON project_tasks(status_code);
CREATE INDEX idx_member_project ON project_members(project_id);
CREATE INDEX idx_task_assigned ON project_tasks(assigned_to);

UPDATE users_system SET internal_rating = 101 WHERE username = 'admin_root';
UPDATE projects SET project_status_label = 'IN_PROGRESS' WHERE project_name = 'Alpha Core';
UPDATE project_tasks SET status_code = 'COMPLETED' WHERE task_title = 'System Initialization';