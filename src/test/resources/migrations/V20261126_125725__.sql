DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS user_projects;
DROP TABLE IF EXISTS system_projects;
DROP TABLE IF EXISTS user_profiles;
DROP TABLE IF EXISTS system_users;
DROP TABLE IF EXISTS audit_logs;
DROP TABLE IF EXISTS organization_metadata;
DROP ROLE IF EXISTS analyst_role;
DROP ROLE IF EXISTS developer_role;
DROP ROLE IF EXISTS reporting_user;
CREATE TABLE system_users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(255) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    last_login TIMESTAMP WITH TIME ZONE,
    failed_login_attempts INT DEFAULT 0,
    user_level INT DEFAULT 1
);
CREATE TABLE user_profiles (
    profile_id SERIAL PRIMARY KEY,
    user_id INT UNIQUE REFERENCES system_users(user_id),
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    bio TEXT,
    location VARCHAR(200),
    profile_picture_url VARCHAR(500)
);
CREATE TABLE system_projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    budget NUMERIC(15, 2),
    status VARCHAR(50),
    department_code VARCHAR(50),
    priority_level INT,
    manager_id INT REFERENCES system_users(user_id)
);
CREATE TABLE user_projects (
    assignment_id SERIAL PRIMARY KEY,
    user_id INT REFERENCES system_users(user_id),
    project_id INT REFERENCES system_projects(project_id),
    role_description VARCHAR(100),
    assigned_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INT REFERENCES system_projects(project_id),
    task_name VARCHAR(255) NOT NULL,
    description TEXT,
    due_date TIMESTAMP WITH TIME ZONE,
    assigned_to INT REFERENCES system_users(user_id),
    completion_percentage INT DEFAULT 0,
    complexity_score INT
);
CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INT REFERENCES project_tasks(task_id),
    author_id INT REFERENCES system_users(user_id),
    comment_text TEXT,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_assignments (
    record_id SERIAL PRIMARY KEY,
    task_id INT REFERENCES project_tasks(task_id),
    contributor_id INT REFERENCES system_users(user_id),
    hours_logged NUMERIC(10, 2),
    work_date DATE
);
CREATE TABLE audit_logs (
    log_id SERIAL PRIMARY KEY,
    event_type VARCHAR(100),
    table_affected VARCHAR(100),
    record_id INT,
    changed_by VARCHAR(255),
    event_timestamp TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    ip_address VARCHAR(45)
);
CREATE TABLE organization_metadata (
    meta_key VARCHAR(100) PRIMARY KEY,
    meta_value TEXT,
    last_updated TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE ROLE analyst_role;
CREATE ROLE developer_role;
CREATE USER reporting_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT ON system_users TO analyst_role;
GRANT SELECT ON system_projects TO analyst_role;
GRANT SELECT ON project_tasks TO analyst_role;
GRANT SELECT, INSERT ON audit_logs TO analyst_role;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO developer_role;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO developer_role;
GRANT SELECT ON system_projects TO developer_role;
GRANT developer_role TO reporting_user;
GRANT analyst_role TO reporting_user;
INSERT INTO organization_metadata (meta_key, meta_value) VALUES ('version', '1.0.0'), ('deployment_env', 'production'), ('region', 'eu-west-1'), ('max_users', '5000'), ('maintenance_window', 'sunday-0300'), ('log_retention_days', '90'), ('encryption_enabled', 'true'), ('api_enabled', 'true'), ('billing_currency', 'USD'), ('timeout_seconds', '30');
ALTER TABLE system_users ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE system_users ADD COLUMN secondary_email VARCHAR(255);
ALTER TABLE system_projects ADD COLUMN project_tags TEXT[];
ALTER TABLE system_projects ADD COLUMN project_visibility VARCHAR(20);
ALTER TABLE task_comments ADD COLUMN is_flagged BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN estimated_hours INT;
ALTER TABLE system_users ADD COLUMN preferences_json TEXT;
ALTER TABLE user_profiles ADD COLUMN social_links TEXT;
ALTER TABLE project_assignments ADD COLUMN status_update TEXT;
ALTER TABLE audit_logs ADD COLUMN transaction_id UUID;
ALTER TABLE project_tasks ALTER COLUMN task_name SET NOT NULL;
ALTER TABLE system_projects ALTER COLUMN project_name SET NOT NULL;
INSERT INTO system_users (username, email) VALUES ('admin_user', 'admin@org.com'), ('dev_lead', 'lead@org.com'), ('data_analyst', 'analyst@org.com');
INSERT INTO system_projects (project_name, status, priority_level) VALUES ('Alpha', 'IN_PROGRESS', 1), ('Beta', 'PLANNING', 2), ('Gamma', 'COMPLETED', 3);
UPDATE system_users SET is_active = TRUE WHERE username = 'admin_user';
UPDATE system_projects SET budget = 100000.00 WHERE project_name = 'Alpha';
UPDATE system_projects SET budget = 50000.00 WHERE project_name = 'Beta';
UPDATE system_projects SET budget = 75000.00 WHERE project_name = 'Gamma';
INSERT INTO audit_logs (event_type, table_affected) VALUES ('INITIALIZATION', 'all_tables');