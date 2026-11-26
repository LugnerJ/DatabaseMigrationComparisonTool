DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS team_members;
DROP TABLE IF EXISTS users_system;
DROP USER IF EXISTS app_user_manager;
DROP USER IF EXISTS app_user_reporter;

CREATE TABLE users_system (
    user_id INTEGER PRIMARY KEY,
    username VARCHAR(255) NOT NULL,
    email VARCHAR(255) NOT NULL,
    created_at TIMESTAMP NOT NULL,
    is_active BOOLEAN DEFAULT TRUE,
    role_level INTEGER DEFAULT 1,
    department_code VARCHAR(50),
    last_login TIMESTAMP,
    internal_ref_id UUID
);

CREATE TABLE team_members (
    member_id INTEGER PRIMARY KEY,
    user_id INTEGER REFERENCES users_system(user_id),
    team_name VARCHAR(100),
    join_date DATE,
    access_token_hash VARCHAR(512),
    performance_rating NUMERIC(3,2),
    remote_access_enabled BOOLEAN DEFAULT FALSE
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    manager_id INTEGER REFERENCES users_system(user_id),
    budget_limit NUMERIC(15,2),
    start_date DATE,
    end_date DATE,
    status_flag VARCHAR(20),
    description TEXT,
    priority_rank INTEGER,
    classification_tag VARCHAR(100)
);

CREATE TABLE tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    assigned_to INTEGER REFERENCES users_system(user_id),
    task_title VARCHAR(255),
    estimated_hours INTEGER,
    actual_hours INTEGER,
    deadline TIMESTAMP,
    completion_percentage INTEGER,
    is_milestone BOOLEAN DEFAULT FALSE,
    complexity_index INTEGER
);

CREATE TABLE task_comments (
    comment_id INTEGER PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    author_id INTEGER REFERENCES users_system(user_id),
    content TEXT,
    timestamp_created TIMESTAMP,
    is_private BOOLEAN DEFAULT FALSE,
    attachment_ref VARCHAR(255),
    sentiment_score NUMERIC(4,3)
);

CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users_system(user_id),
    role_description TEXT,
    hours_allocated INTEGER,
    weekly_capacity INTEGER,
    is_lead BOOLEAN DEFAULT FALSE,
    effective_from DATE,
    effective_to DATE,
    security_clearance_level INTEGER
);

CREATE USER app_user_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_user_reporter WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON users_system TO app_user_manager;
GRANT SELECT, INSERT, UPDATE ON team_members TO app_user_manager;
GRANT SELECT, INSERT, UPDATE ON projects TO app_user_manager;
GRANT SELECT, INSERT, UPDATE ON tasks TO app_user_manager;
GRANT SELECT, INSERT, UPDATE ON task_comments TO app_user_manager;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO app_user_manager;

GRANT SELECT ON users_system TO app_user_reporter;
GRANT SELECT ON projects TO app_user_reporter;
GRANT SELECT ON tasks TO app_user_reporter;
GRANT SELECT ON project_assignments TO app_user_reporter;

ALTER TABLE users_system ADD COLUMN IF NOT EXISTS bio_text TEXT;
ALTER TABLE users_system ADD COLUMN IF NOT EXISTS phone_number VARCHAR(30);
ALTER TABLE users_system ADD COLUMN IF NOT EXISTS secondary_email VARCHAR(255);
ALTER TABLE users_system ADD COLUMN IF NOT EXISTS office_location VARCHAR(100);
ALTER TABLE users_system ADD COLUMN IF NOT EXISTS job_title VARCHAR(100);
ALTER TABLE users_system ADD COLUMN IF NOT EXISTS preferred_language VARCHAR(10);
ALTER TABLE users_system ADD COLUMN IF NOT EXISTS timezone_offset INTERVAL;
ALTER TABLE users_system ADD COLUMN IF NOT EXISTS login_attempts INTEGER DEFAULT 0;
ALTER TABLE users_system ADD COLUMN IF NOT EXISTS password_expiry DATE;
ALTER TABLE users_system ADD COLUMN IF NOT EXISTS reset_token VARCHAR(255);

ALTER TABLE projects ADD COLUMN IF NOT EXISTS risk_assessment_score INTEGER;
ALTER TABLE projects ADD COLUMN IF NOT EXISTS sustainability_goals TEXT;
ALTER TABLE projects ADD COLUMN IF NOT EXISTS infrastructure_needs TEXT;
ALTER TABLE projects ADD COLUMN IF NOT EXISTS client_contact_name VARCHAR(255);
ALTER TABLE projects ADD COLUMN IF NOT EXISTS client_contact_phone VARCHAR(50);
ALTER TABLE projects ADD COLUMN IF NOT EXISTS contractual_penalty_amount NUMERIC(15,2);
ALTER TABLE projects ADD COLUMN IF NOT EXISTS approval_required BOOLEAN DEFAULT TRUE;
ALTER TABLE projects ADD COLUMN IF NOT EXISTS audit_trail_log TEXT;
ALTER TABLE projects ADD COLUMN IF NOT EXISTS parent_project_id INTEGER;
ALTER TABLE projects ADD COLUMN IF NOT EXISTS is_template BOOLEAN DEFAULT FALSE;

ALTER TABLE tasks ADD COLUMN IF NOT EXISTS dependency_task_id INTEGER;
ALTER TABLE tasks ADD COLUMN IF NOT EXISTS task_category VARCHAR(100);
ALTER TABLE tasks ADD COLUMN IF NOT EXISTS sprint_number INTEGER;
ALTER TABLE tasks ADD COLUMN IF NOT EXISTS blocker_status VARCHAR(50);
ALTER TABLE tasks ADD COLUMN IF NOT EXISTS quality_assurance_passed BOOLEAN;
ALTER TABLE tasks ADD COLUMN IF NOT EXISTS verification_signature TEXT;
ALTER TABLE tasks ADD COLUMN IF NOT EXISTS resource_requirement_id INTEGER;
ALTER TABLE tasks ADD COLUMN IF NOT EXISTS feedback_received TEXT;
ALTER TABLE tasks ADD COLUMN IF NOT EXISTS reference_url VARCHAR(500);
ALTER TABLE tasks ADD COLUMN IF NOT EXISTS last_modified_by INTEGER;

ALTER TABLE task_comments ADD COLUMN IF NOT EXISTS parent_comment_id INTEGER;
ALTER TABLE task_comments ADD COLUMN IF NOT EXISTS reaction_code INTEGER;
ALTER TABLE task_comments ADD COLUMN IF NOT EXISTS is_flagged BOOLEAN DEFAULT FALSE;
ALTER TABLE task_comments ADD COLUMN IF NOT EXISTS edit_history TEXT;
ALTER TABLE task_comments ADD COLUMN IF NOT EXISTS visibility_scope VARCHAR(50);
ALTER TABLE task_comments ADD COLUMN IF NOT EXISTS notification_sent BOOLEAN;
ALTER TABLE task_comments ADD COLUMN IF NOT EXISTS message_format VARCHAR(20);
ALTER TABLE task_comments ADD COLUMN IF NOT EXISTS encrypted_payload TEXT;
ALTER TABLE task_comments ADD COLUMN IF NOT EXISTS hash_signature VARCHAR(256);
ALTER TABLE task_comments ADD COLUMN IF NOT EXISTS metadata_json TEXT;