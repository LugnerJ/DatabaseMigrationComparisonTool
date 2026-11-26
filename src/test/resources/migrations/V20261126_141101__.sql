DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users_profiles;
DROP TABLE IF EXISTS system_logs;
DROP USER IF EXISTS app_manager;
DROP USER IF EXISTS app_reader;

CREATE USER app_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_reader WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE users_profiles (
    user_id INTEGER PRIMARY KEY,
    username VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    last_login TIMESTAMP,
    bio TEXT,
    preferences TEXT
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(200) NOT NULL,
    owner_id INTEGER REFERENCES users_profiles(user_id),
    start_date DATE,
    end_date DATE,
    budget NUMERIC(15, 2),
    status VARCHAR(50),
    description TEXT,
    internal_code VARCHAR(20),
    category_id INTEGER,
    priority INTEGER,
    manager_name VARCHAR(100)
);

CREATE TABLE project_members (
    member_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users_profiles(user_id),
    role VARCHAR(50),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    hours_allocated INTEGER,
    access_level VARCHAR(20)
);

CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_title VARCHAR(255),
    description TEXT,
    assigned_to INTEGER REFERENCES users_profiles(user_id),
    deadline TIMESTAMP,
    estimated_hours INTEGER,
    actual_hours INTEGER,
    is_completed BOOLEAN DEFAULT FALSE,
    complexity_score INTEGER,
    tag_list TEXT,
    notes TEXT
);

CREATE TABLE system_logs (
    log_id INTEGER PRIMARY KEY,
    event_type VARCHAR(100),
    severity VARCHAR(20),
    user_id INTEGER,
    affected_table VARCHAR(100),
    log_message TEXT,
    timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    ip_address VARCHAR(45),
    session_id VARCHAR(100),
    request_id VARCHAR(100),
    error_code INTEGER,
    trace_info TEXT
);

GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO app_manager;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO app_reader;

ALTER TABLE projects ADD COLUMN version_tag VARCHAR(50);
ALTER TABLE projects ADD COLUMN documentation_url TEXT;
ALTER TABLE projects ADD COLUMN contact_email VARCHAR(255);
ALTER TABLE projects ADD COLUMN is_archived BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN department_code VARCHAR(10);
ALTER TABLE projects ADD COLUMN client_reference VARCHAR(100);
ALTER TABLE projects ADD COLUMN cost_center VARCHAR(50);
ALTER TABLE projects ADD COLUMN review_cycle INTEGER;
ALTER TABLE projects ADD COLUMN security_classification VARCHAR(20);
ALTER TABLE projects ADD COLUMN data_retention_period INTEGER;

ALTER TABLE project_tasks ADD COLUMN priority_label VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN dependency_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN recurrence_rule TEXT;
ALTER TABLE project_tasks ADD COLUMN attachment_path TEXT;
ALTER TABLE project_tasks ADD COLUMN verification_status VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN quality_rating INTEGER;
ALTER TABLE project_tasks ADD COLUMN approval_date TIMESTAMP;
ALTER TABLE project_tasks ADD COLUMN visibility_mode VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN subtask_count INTEGER;
ALTER TABLE project_tasks ADD COLUMN milestone_marker BOOLEAN DEFAULT FALSE;

ALTER TABLE users_profiles ADD COLUMN secondary_email VARCHAR(255);
ALTER TABLE users_profiles ADD COLUMN office_location VARCHAR(100);
ALTER TABLE users_profiles ADD COLUMN manager_id INTEGER;
ALTER TABLE users_profiles ADD COLUMN employee_type VARCHAR(50);
ALTER TABLE users_profiles ADD COLUMN join_date DATE;
ALTER TABLE users_profiles ADD COLUMN language_preference VARCHAR(10);
ALTER TABLE users_profiles ADD COLUMN timezone VARCHAR(50);
ALTER TABLE users_profiles ADD COLUMN profile_picture_url TEXT;
ALTER TABLE users_profiles ADD COLUMN public_key_fingerprint TEXT;
ALTER TABLE users_profiles ADD COLUMN account_status VARCHAR(20);

ALTER TABLE project_members ADD COLUMN notification_preference BOOLEAN DEFAULT TRUE;
ALTER TABLE project_members ADD COLUMN reporting_line VARCHAR(100);
ALTER TABLE project_members ADD COLUMN override_permissions TEXT;
ALTER TABLE project_members ADD COLUMN leave_date DATE;
ALTER TABLE project_members ADD COLUMN emergency_contact VARCHAR(100);
ALTER TABLE project_members ADD COLUMN skill_tags TEXT;
ALTER TABLE project_members ADD COLUMN project_role_description TEXT;
ALTER TABLE project_members ADD COLUMN supervisor_id INTEGER;
ALTER TABLE project_members ADD COLUMN remote_status BOOLEAN;
ALTER TABLE project_members ADD COLUMN hardware_assigned VARCHAR(255);

ALTER TABLE system_logs ADD COLUMN request_method VARCHAR(10);
ALTER TABLE system_logs ADD COLUMN request_path TEXT;
ALTER TABLE system_logs ADD COLUMN user_agent TEXT;
ALTER TABLE system_logs ADD COLUMN latency_ms INTEGER;
ALTER TABLE system_logs ADD COLUMN memory_usage_kb INTEGER;
ALTER TABLE system_logs ADD COLUMN cpu_usage_percent NUMERIC(5,2);
ALTER TABLE system_logs ADD COLUMN database_node VARCHAR(50);
ALTER TABLE system_logs ADD COLUMN query_plan TEXT;
ALTER TABLE system_logs ADD COLUMN rows_affected INTEGER;
ALTER TABLE system_logs ADD COLUMN application_version VARCHAR(20)