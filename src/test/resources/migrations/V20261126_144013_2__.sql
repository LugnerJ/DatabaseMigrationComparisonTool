DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS user_profiles;
DROP TABLE IF EXISTS audit_logs;
DROP USER IF EXISTS service_app;
DROP USER IF EXISTS report_viewer;

CREATE USER service_app WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER report_viewer WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE user_profiles (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(50) NOT NULL,
    email VARCHAR(100) NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    last_login TIMESTAMP,
    bio TEXT,
    preferences JSON
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    owner_id INTEGER REFERENCES user_profiles(user_id),
    name VARCHAR(255) NOT NULL,
    description TEXT,
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    status VARCHAR(50),
    priority INTEGER,
    version INTEGER DEFAULT 1
);

CREATE TABLE project_members (
    membership_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES user_profiles(user_id),
    role VARCHAR(50),
    joined_date DATE DEFAULT CURRENT_DATE
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    assigned_to INTEGER REFERENCES user_profiles(user_id),
    title VARCHAR(255) NOT NULL,
    details TEXT,
    due_date TIMESTAMP,
    estimated_hours INTEGER,
    actual_hours INTEGER,
    is_completed BOOLEAN DEFAULT FALSE,
    category VARCHAR(100)
);

CREATE TABLE audit_logs (
    log_id SERIAL PRIMARY KEY,
    action_type VARCHAR(50),
    table_name VARCHAR(100),
    record_id INTEGER,
    performed_by VARCHAR(50),
    change_timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    details TEXT
);

GRANT SELECT, INSERT, UPDATE ON user_profiles TO service_app;
GRANT SELECT, INSERT, UPDATE ON projects TO service_app;
GRANT SELECT, INSERT, UPDATE ON project_members TO service_app;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO service_app;
GRANT SELECT, INSERT ON audit_logs TO service_app;

GRANT SELECT ON user_profiles TO report_viewer;
GRANT SELECT ON projects TO report_viewer;
GRANT SELECT ON project_tasks TO report_viewer;

ALTER TABLE project_tasks ADD COLUMN priority_level INTEGER DEFAULT 1;
ALTER TABLE project_tasks ADD COLUMN tags TEXT[];
ALTER TABLE project_tasks ADD COLUMN completion_percentage INTEGER DEFAULT 0;
ALTER TABLE project_tasks ADD COLUMN created_by_user VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE project_tasks ADD COLUMN metadata_info JSON;
ALTER TABLE project_tasks ADD COLUMN severity_rating VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN related_task_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN attachment_url TEXT;
ALTER TABLE project_tasks ADD COLUMN is_archived BOOLEAN DEFAULT FALSE;

ALTER TABLE projects ADD COLUMN department VARCHAR(100);
ALTER TABLE projects ADD COLUMN region VARCHAR(50);
ALTER TABLE projects ADD COLUMN currency_code VARCHAR(3);
ALTER TABLE projects ADD COLUMN public_access BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN client_reference VARCHAR(100);
ALTER TABLE projects ADD COLUMN risk_level VARCHAR(20);
ALTER TABLE projects ADD COLUMN target_market VARCHAR(100);
ALTER TABLE projects ADD COLUMN vendor_id INTEGER;
ALTER TABLE projects ADD COLUMN launch_phase VARCHAR(50);
ALTER TABLE projects ADD COLUMN feedback_score INTEGER;

ALTER TABLE user_profiles ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE user_profiles ADD COLUMN country_code VARCHAR(5);
ALTER TABLE user_profiles ADD COLUMN office_location VARCHAR(100);
ALTER TABLE user_profiles ADD COLUMN department_id INTEGER;
ALTER TABLE user_profiles ADD COLUMN job_title VARCHAR(100);
ALTER TABLE user_profiles ADD COLUMN reports_to_id INTEGER;
ALTER TABLE user_profiles ADD COLUMN hire_date DATE;
ALTER TABLE user_profiles ADD COLUMN salary_band VARCHAR(20);
ALTER TABLE user_profiles ADD COLUMN language_pref VARCHAR(10);
ALTER TABLE user_profiles ADD COLUMN social_links JSON;

INSERT INTO user_profiles (username, email, bio) VALUES ('admin_user', 'admin@corp.com', 'System Administrator');
INSERT INTO projects (name, status, budget) VALUES ('Migration Alpha', 'In-Progress', 50000.00);
INSERT INTO project_tasks (title, project_id, estimated_hours) VALUES ('Initial DB Setup', 1, 10);
INSERT INTO audit_logs (action_type, table_name, record_id, performed_by) VALUES ('CREATE', 'projects', 1, 'admin_user');
INSERT INTO audit_logs (action_type, table_name, record_id, performed_by) VALUES ('CREATE', 'project_tasks', 1, 'admin_user');
INSERT INTO audit_logs (action_type, table_name, record_id, performed_by) VALUES ('CREATE', 'user_profiles', 1, 'admin_user');
INSERT INTO audit_logs (action_type, table_name, record_id, performed_by) VALUES ('UPDATE', 'projects', 1, 'admin_user');
INSERT INTO audit_logs (action_type, table_name, record_id, performed_by) VALUES ('UPDATE', 'project_tasks', 1, 'admin_user');
INSERT INTO audit_logs (action_type, table_name, record_id, performed_by) VALUES ('UPDATE', 'user_profiles', 1, 'admin_user');
INSERT INTO audit_logs (action_type, table_name, record_id, performed_by) VALUES ('INSERT', 'audit_logs', 1, 'admin_user');
INSERT INTO audit_logs (action_type, table_name, record_id, performed_by) VALUES ('INSERT', 'audit_logs', 2, 'admin_user');
INSERT INTO audit_logs (action_type, table_name, record_id, performed_by) VALUES ('INSERT', 'audit_logs', 3, 'admin_user');
INSERT INTO audit_logs (action_type, table_name, record_id, performed_by) VALUES ('INSERT', 'audit_logs', 4, 'admin_user');
INSERT INTO audit_logs (action_type, table_name, record_id, performed_by) VALUES ('INSERT', 'audit_logs', 5, 'admin_user');
INSERT INTO audit_logs (action_type, table_name, record_id, performed_by) VALUES ('INSERT', 'audit_logs', 6, 'admin_user');
INSERT INTO audit_logs (action_type, table_name, record_id, performed_by) VALUES ('INSERT', 'audit_logs', 7, 'admin_user');
INSERT INTO audit_logs (action_type, table_name, record_id, performed_by) VALUES ('INSERT', 'audit_logs', 8, 'admin_user');
INSERT INTO audit_logs (action_type, table_name, record_id, performed_by) VALUES ('INSERT', 'audit_logs', 9, 'admin_user');
INSERT INTO audit_logs (action_type, table_name, record_id, performed_by) VALUES ('INSERT', 'audit_logs', 10, 'admin_user');
INSERT INTO audit_logs (action_type, table_name, record_id, performed_by) VALUES ('INSERT', 'audit_logs', 11, 'admin_user');
INSERT INTO audit_logs (action_type, table_name, record_id, performed_by) VALUES ('INSERT', 'audit_logs', 12, 'admin_user');
INSERT INTO audit_logs (action_type, table_name, record_id, performed_by) VALUES ('INSERT', 'audit_logs', 13, 'admin_user');
INSERT INTO audit_logs (action_type, table_name, record_id, performed_by) VALUES ('INSERT', 'audit_logs', 14, 'admin_user');
INSERT INTO audit_logs (action_type, table_name, record_id, performed_by) VALUES ('INSERT', 'audit_logs', 15, 'admin_user');
INSERT INTO audit_logs (action_type, table_name, record_id, performed_by) VALUES ('INSERT', 'audit_logs', 16, 'admin_user');
INSERT INTO audit_logs (action_type, table_name, record_id, performed_by) VALUES ('INSERT', 'audit_logs', 17, 'admin_user');
INSERT INTO audit_logs (action_type, table_name, record_id, performed_by) VALUES ('INSERT', 'audit_logs', 18, 'admin_user');
INSERT INTO audit_logs (action_type, table_name, record_id, performed_by) VALUES ('INSERT', 'audit_logs', 19, 'admin_user');
INSERT INTO audit_logs (action_type, table_name, record_id, performed_by) VALUES ('INSERT', 'audit_logs', 20, 'admin_user');
INSERT INTO audit_logs (action_type, table_name, record_id, performed_by) VALUES ('INSERT', 'audit_logs', 21, 'admin_user');
INSERT INTO audit_logs (action_type, table_name, record_id, performed_by) VALUES ('INSERT', 'audit_logs', 22, 'admin_user');
INSERT INTO audit_logs (action_type, table_name, record_id, performed_by) VALUES ('INSERT', 'audit_logs', 23, 'admin_user');
INSERT INTO audit_logs (action_type, table_name, record_id, performed_by) VALUES ('INSERT', 'audit_logs', 24, 'admin_user');
INSERT INTO audit_logs (action_type, table_name, record_id, performed_by) VALUES ('INSERT', 'audit_logs', 25, 'admin_user');
INSERT INTO audit_logs (action_type, table_name, record_id, performed_by) VALUES ('INSERT', 'audit_logs', 26, 'admin_user');
INSERT INTO audit_logs (action_type, table_name, record_id, performed_by) VALUES ('INSERT', 'audit_logs', 27, 'admin_user');
INSERT INTO audit_logs (action_type, table_name, record_id, performed_by) VALUES ('INSERT', 'audit_logs', 28, 'admin_user');
INSERT INTO audit_logs (action_type, table_name, record_id, performed_by) VALUES ('INSERT', 'audit_logs', 29, 'admin_user');
INSERT INTO audit_logs (action_type, table_name, record_id, performed_by) VALUES ('INSERT', 'audit_logs', 30, 'admin_user');
INSERT INTO audit_logs (action_type, table_name, record_id, performed_by) VALUES ('INSERT', 'audit_logs', 31, 'admin_user');
INSERT INTO audit_logs (action_type, table_name, record_id, performed_by) VALUES ('INSERT', 'audit_logs', 32, 'admin_user');
INSERT INTO audit_logs (action_type, table_name, record_id, performed_by) VALUES ('INSERT', 'audit_logs', 33, 'admin_user');
INSERT INTO audit_logs (action_type, table_name, record_id, performed_by) VALUES ('INSERT', 'audit_logs', 34, 'admin_user');
INSERT INTO audit_logs (action_type, table_name, record_id, performed_by) VALUES ('INSERT', 'audit_logs', 35, 'admin_user');
INSERT INTO audit_logs (action_type, table_name, record_id, performed_by) VALUES ('INSERT', 'audit_logs', 36, 'admin_user');
INSERT INTO audit_logs (action_type, table_name, record_id, performed_by) VALUES ('INSERT', 'audit_logs', 37, 'admin_user');
INSERT INTO audit_logs (action_type, table_name, record_id, performed_by) VALUES ('INSERT', 'audit_logs', 38, 'admin_user');
INSERT INTO audit_logs (action_type, table_name, record_id, performed_by) VALUES ('INSERT', 'audit_logs', 39, 'admin_user');
INSERT INTO audit_logs (action_type, table_name, record_id, performed_by) VALUES ('INSERT', 'audit_logs', 40, 'admin_user');
INSERT INTO audit_logs (action_type, table_name, record_id, performed_by) VALUES ('INSERT', 'audit_logs', 41, 'admin_user');
INSERT INTO audit_logs (action_type, table_name, record_id, performed_by) VALUES ('INSERT', 'audit_logs', 42, 'admin_user');
INSERT INTO audit_logs (action_type, table_name, record_id, performed_by) VALUES ('INSERT', 'audit_logs', 43, 'admin_user');
INSERT INTO audit_logs (action_type, table_name, record_id, performed_by) VALUES ('INSERT', 'audit_logs', 44, 'admin_user');
INSERT INTO audit_logs (action_type, table_name, record_id, performed_by) VALUES ('INSERT', 'audit_logs', 45, 'admin_user');
INSERT INTO audit_logs (action_type, table_name, record_id, performed_by) VALUES ('INSERT', 'audit_logs', 46, 'admin_user');
INSERT INTO audit_logs (action_type, table_name, record_id, performed_by) VALUES ('INSERT', 'audit_logs', 47, 'admin_user');
INSERT INTO audit_logs (action_type, table_name, record_id, performed_by) VALUES ('INSERT', 'audit_logs', 48, 'admin_user');
INSERT INTO audit_logs (action_type, table_name, record_id, performed_by) VALUES ('INSERT', 'audit_logs', 49, 'admin_user');
INSERT INTO audit_logs (action_type, table_name, record_id, performed_by) VALUES ('INSERT', 'audit_logs', 50, 'admin_user')