DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS user_profiles;
DROP TABLE IF EXISTS system_logs;
DROP USER IF EXISTS app_manager;
DROP USER IF EXISTS report_viewer;

CREATE USER app_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER report_viewer WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE user_profiles (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    preferences_data TEXT,
    last_login TIMESTAMP,
    bio TEXT,
    phone_number VARCHAR(20)
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    description TEXT,
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    owner_id INTEGER REFERENCES user_profiles(user_id),
    status VARCHAR(20),
    department_code VARCHAR(10)
);

CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES user_profiles(user_id),
    role VARCHAR(50),
    joined_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title VARCHAR(200) NOT NULL,
    assigned_to INTEGER REFERENCES user_profiles(user_id),
    priority INTEGER,
    deadline TIMESTAMP,
    notes TEXT,
    estimated_hours INTEGER,
    actual_hours INTEGER,
    completion_percentage INTEGER
);

CREATE TABLE system_logs (
    log_id SERIAL PRIMARY KEY,
    log_level VARCHAR(10),
    message TEXT,
    event_time TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    affected_table VARCHAR(50),
    operator_user VARCHAR(50)
);

GRANT SELECT, INSERT, UPDATE ON user_profiles TO app_manager;
GRANT SELECT, INSERT, UPDATE ON projects TO app_manager;
GRANT SELECT, INSERT, UPDATE ON project_members TO app_manager;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO app_manager;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO report_viewer;

INSERT INTO user_profiles (username, email, bio) VALUES ('admin', 'admin@sys.local', 'System Administrator');
INSERT INTO projects (name, description, budget, status) VALUES ('Project Alpha', 'Main Infrastructure migration', 50000.00, 'OPEN');
INSERT INTO project_tasks (title, priority, estimated_hours) VALUES ('Initial Setup', 1, 40);
INSERT INTO system_logs (log_level, message) VALUES ('INFO', 'Migration sequence initialized');

ALTER TABLE user_profiles ADD COLUMN IF NOT EXISTS last_ip_address VARCHAR(45);
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS severity_score INTEGER;
ALTER TABLE projects ADD COLUMN IF NOT EXISTS internal_code VARCHAR(20);
ALTER TABLE project_members ADD COLUMN IF NOT EXISTS access_level INTEGER;
ALTER TABLE system_logs ADD COLUMN IF NOT EXISTS request_id VARCHAR(50);
ALTER TABLE user_profiles ADD COLUMN IF NOT EXISTS language_pref VARCHAR(5);
ALTER TABLE projects ADD COLUMN IF NOT EXISTS category VARCHAR(30);
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS is_archived BOOLEAN DEFAULT FALSE;
ALTER TABLE project_members ADD COLUMN IF NOT EXISTS is_remote BOOLEAN DEFAULT FALSE;
ALTER TABLE system_logs ADD COLUMN IF NOT EXISTS client_platform VARCHAR(50);
ALTER TABLE user_profiles ADD COLUMN IF NOT EXISTS timezone VARCHAR(50);
ALTER TABLE projects ADD COLUMN IF NOT EXISTS visibility VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS task_category VARCHAR(50);
ALTER TABLE project_members ADD COLUMN IF NOT EXISTS shift_hours VARCHAR(20);
ALTER TABLE system_logs ADD COLUMN IF NOT EXISTS source_node VARCHAR(50);
ALTER TABLE user_profiles ADD COLUMN IF NOT EXISTS security_question TEXT;
ALTER TABLE projects ADD COLUMN IF NOT EXISTS priority_rank INTEGER;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS dependency_id INTEGER;
ALTER TABLE project_members ADD COLUMN IF NOT EXISTS certification_level VARCHAR(20);
ALTER TABLE system_logs ADD COLUMN IF NOT EXISTS server_id VARCHAR(20);
ALTER TABLE user_profiles ADD COLUMN IF NOT EXISTS avatar_url TEXT;
ALTER TABLE projects ADD COLUMN IF NOT EXISTS region VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS version_id INTEGER;
ALTER TABLE project_members ADD COLUMN IF NOT EXISTS department_id INTEGER;
ALTER TABLE system_logs ADD COLUMN IF NOT EXISTS session_token TEXT;
ALTER TABLE user_profiles ADD COLUMN IF NOT EXISTS email_verified BOOLEAN;
ALTER TABLE projects ADD COLUMN IF NOT EXISTS fiscal_year INTEGER;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS review_needed BOOLEAN;
ALTER TABLE project_members ADD COLUMN IF NOT EXISTS manager_id INTEGER;
ALTER TABLE system_logs ADD COLUMN IF NOT EXISTS stack_trace TEXT;
ALTER TABLE user_profiles ADD COLUMN IF NOT EXISTS mfa_enabled BOOLEAN;
ALTER TABLE projects ADD COLUMN IF NOT EXISTS client_name VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS created_by VARCHAR(50);
ALTER TABLE project_members ADD COLUMN IF NOT EXISTS contract_type VARCHAR(20);
ALTER TABLE system_logs ADD COLUMN IF NOT EXISTS error_code INTEGER;
ALTER TABLE user_profiles ADD COLUMN IF NOT EXISTS login_attempts INTEGER;
ALTER TABLE projects ADD COLUMN IF NOT EXISTS project_lead VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS tags VARCHAR(255);
ALTER TABLE project_members ADD COLUMN IF NOT EXISTS hourly_rate NUMERIC(10,2);
ALTER TABLE system_logs ADD COLUMN IF NOT EXISTS browser_info TEXT;
ALTER TABLE user_profiles ADD COLUMN IF NOT EXISTS password_hash TEXT;
ALTER TABLE projects ADD COLUMN IF NOT EXISTS phase_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS task_type VARCHAR(30);
ALTER TABLE project_members ADD COLUMN IF NOT EXISTS team_lead_id INTEGER;
ALTER TABLE system_logs ADD COLUMN IF NOT EXISTS performance_ms INTEGER;
ALTER TABLE user_profiles ADD COLUMN IF NOT EXISTS registration_ip VARCHAR(45);
ALTER TABLE projects ADD COLUMN IF NOT EXISTS arch_status VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS milestone_id INTEGER;
ALTER TABLE project_members ADD COLUMN IF NOT EXISTS group_name VARCHAR(50);
ALTER TABLE system_logs ADD COLUMN IF NOT EXISTS process_name VARCHAR(50);
ALTER TABLE user_profiles ADD COLUMN IF NOT EXISTS account_status VARCHAR(20);
ALTER TABLE projects ADD COLUMN IF NOT EXISTS team_size INTEGER;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS effort_estimate INTEGER;
ALTER TABLE project_members ADD COLUMN IF NOT EXISTS status_tag VARCHAR(20);
ALTER TABLE system_logs ADD COLUMN IF NOT EXISTS app_version VARCHAR(20);
ALTER TABLE user_profiles ADD COLUMN IF NOT EXISTS secret_phrase TEXT;
ALTER TABLE projects ADD COLUMN IF NOT EXISTS data_classification VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS complexity_level INTEGER;
ALTER TABLE project_members ADD COLUMN IF NOT EXISTS skill_set TEXT;
ALTER TABLE system_logs ADD COLUMN IF NOT EXISTS thread_id INTEGER;