DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS user_profiles;
DROP TABLE IF EXISTS system_logs;
DROP USER IF EXISTS app_admin;
DROP USER IF EXISTS app_user;

CREATE USER app_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE user_profiles (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(255) NOT NULL,
    email VARCHAR(255) NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    last_login TIMESTAMP,
    bio TEXT,
    preferences TEXT
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    status VARCHAR(50),
    budget NUMERIC(15, 2),
    department_code VARCHAR(10),
    created_by INT REFERENCES user_profiles(user_id)
);

CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    user_id INT REFERENCES user_profiles(user_id),
    role_title VARCHAR(100),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    title VARCHAR(255) NOT NULL,
    priority INT,
    due_date DATE,
    completed BOOLEAN DEFAULT FALSE,
    estimated_hours FLOAT,
    assigned_to INT REFERENCES user_profiles(user_id)
);

CREATE TABLE system_logs (
    log_id SERIAL PRIMARY KEY,
    event_type VARCHAR(100),
    event_message TEXT,
    log_timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    affected_table VARCHAR(100),
    affected_id INT,
    severity_level INT
);

INSERT INTO user_profiles (username, email, bio) VALUES ('admin_user', 'admin@company.com', 'System Administrator');
INSERT INTO projects (project_name, status, budget) VALUES ('Migration Project', 'IN_PROGRESS', 50000.00);

GRANT SELECT, INSERT, UPDATE ON ALL TABLES IN SCHEMA public TO app_user;
GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA public TO app_admin;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO app_user;

ALTER TABLE project_tasks ADD COLUMN updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE project_tasks ADD COLUMN audit_trail TEXT;
ALTER TABLE project_tasks ADD COLUMN tags VARCHAR(50)[];
ALTER TABLE project_tasks ADD COLUMN contact_email VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN internal_reference_code VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN security_classification VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN is_archived BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN version_number INT DEFAULT 1;
ALTER TABLE project_tasks ADD COLUMN category_id INT;
ALTER TABLE project_tasks ADD COLUMN dependency_task_id INT;
ALTER TABLE project_tasks ADD COLUMN sprint_name VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN effort_estimate FLOAT;
ALTER TABLE project_tasks ADD COLUMN actual_hours FLOAT;
ALTER TABLE project_tasks ADD COLUMN risk_score INT;
ALTER TABLE project_tasks ADD COLUMN blockers_list TEXT;
ALTER TABLE project_tasks ADD COLUMN acceptance_criteria TEXT;
ALTER TABLE project_tasks ADD COLUMN technical_notes TEXT;
ALTER TABLE project_tasks ADD COLUMN delivery_phase VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN client_visibility BOOLEAN DEFAULT TRUE;
ALTER TABLE project_tasks ADD COLUMN cloud_resource_id VARCHAR(100);
ALTER TABLE projects ADD COLUMN region VARCHAR(50);
ALTER TABLE projects ADD COLUMN priority_level VARCHAR(20);
ALTER TABLE projects ADD COLUMN owner_id INT;
ALTER TABLE projects ADD COLUMN slack_channel VARCHAR(100);
ALTER TABLE projects ADD COLUMN jira_link VARCHAR(255);
ALTER TABLE projects ADD COLUMN confluence_link VARCHAR(255);
ALTER TABLE projects ADD COLUMN repo_url VARCHAR(255);
ALTER TABLE projects ADD COLUMN deployment_env VARCHAR(50);
ALTER TABLE projects ADD COLUMN is_billable BOOLEAN;
ALTER TABLE projects ADD COLUMN client_id INT;
ALTER TABLE user_profiles ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE user_profiles ADD COLUMN department VARCHAR(100);
ALTER TABLE user_profiles ADD COLUMN office_location VARCHAR(100);
ALTER TABLE user_profiles ADD COLUMN language_code VARCHAR(5);
ALTER TABLE user_profiles ADD COLUMN timezone VARCHAR(50);
ALTER TABLE user_profiles ADD COLUMN theme_setting VARCHAR(20);
ALTER TABLE user_profiles ADD COLUMN notification_enabled BOOLEAN;
ALTER TABLE user_profiles ADD COLUMN profile_picture_url VARCHAR(500);
ALTER TABLE user_profiles ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE user_profiles ADD COLUMN linkedin_url VARCHAR(255);
ALTER TABLE system_logs ADD COLUMN request_id VARCHAR(100);
ALTER TABLE system_logs ADD COLUMN client_ip VARCHAR(50);
ALTER TABLE system_logs ADD COLUMN user_agent TEXT;
ALTER TABLE system_logs ADD COLUMN session_id VARCHAR(100);
ALTER TABLE system_logs ADD COLUMN raw_data TEXT;
ALTER TABLE system_logs ADD COLUMN transaction_ref VARCHAR(100);
ALTER TABLE system_logs ADD COLUMN server_node VARCHAR(50);
ALTER TABLE system_logs ADD COLUMN execution_time_ms INT;
ALTER TABLE system_logs ADD COLUMN http_method VARCHAR(10);
ALTER TABLE system_logs ADD COLUMN status_code INT;