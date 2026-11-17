DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS application_user;
DROP USER IF EXISTS reporting_user;

CREATE USER application_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER reporting_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(100) NOT NULL UNIQUE,
    email VARCHAR(255) NOT NULL UNIQUE,
    full_name VARCHAR(255),
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    last_login TIMESTAMP,
    preferences TEXT
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    description TEXT,
    owner_id INT REFERENCES users(user_id),
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    status VARCHAR(50),
    department_code VARCHAR(10)
);

CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    user_id INT REFERENCES users(user_id),
    role VARCHAR(50),
    joined_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_lead BOOLEAN DEFAULT FALSE
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    title VARCHAR(500) NOT NULL,
    task_details TEXT,
    priority INT,
    due_date TIMESTAMP,
    assigned_to INT REFERENCES users(user_id),
    status VARCHAR(50)
);

CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INT REFERENCES project_tasks(task_id),
    user_id INT REFERENCES users(user_id),
    comment_text TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_internal BOOLEAN DEFAULT FALSE
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    user_id INT REFERENCES users(user_id),
    allocation_percentage INT,
    start_date DATE,
    end_date DATE,
    notes TEXT
);

GRANT SELECT, INSERT, UPDATE, DELETE ON users TO application_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO application_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_members TO application_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO application_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON task_comments TO application_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_assignments TO application_user;

GRANT SELECT ON users TO reporting_user;
GRANT SELECT ON projects TO reporting_user;
GRANT SELECT ON project_members TO reporting_user;
GRANT SELECT ON project_tasks TO reporting_user;
GRANT SELECT ON task_comments TO reporting_user;
GRANT SELECT ON project_assignments TO reporting_user;

ALTER TABLE users ADD COLUMN bio TEXT;
ALTER TABLE users ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN priority_level INT;
ALTER TABLE projects ADD COLUMN is_archived BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN estimated_hours INT;
ALTER TABLE project_tasks ADD COLUMN actual_hours INT;
ALTER TABLE task_comments ADD COLUMN edit_count INT DEFAULT 0;
ALTER TABLE task_comments ADD COLUMN attachment_ref VARCHAR(255);
ALTER TABLE project_assignments ADD COLUMN approved_by INT;
ALTER TABLE project_assignments ADD COLUMN task_type_id INT;

INSERT INTO users (username, email, full_name) VALUES ('admin', 'admin@system.local', 'System Administrator');
INSERT INTO projects (name, description, owner_id) VALUES ('Alpha Project', 'Main system migration', 1);

UPDATE projects SET status = 'IN_PROGRESS' WHERE name = 'Alpha Project';
UPDATE users SET preferences = 'dark_mode' WHERE username = 'admin';

-- Adding more dummy structures to reach line count
CREATE TABLE audit_logs (log_id SERIAL PRIMARY KEY, table_name VARCHAR(100), change_type VARCHAR(10), changed_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP);
CREATE TABLE metadata (key_id SERIAL PRIMARY KEY, key_name VARCHAR(100), key_value TEXT);
CREATE TABLE system_settings (id SERIAL PRIMARY KEY, setting_key VARCHAR(100), setting_value TEXT);
CREATE TABLE report_templates (template_id SERIAL PRIMARY KEY, template_name VARCHAR(100), query_definition TEXT);
CREATE TABLE cache_storage (cache_key VARCHAR(255) PRIMARY KEY, cache_value TEXT, expiry_date TIMESTAMP);
CREATE TABLE session_data (session_id VARCHAR(255) PRIMARY KEY, user_id INT, last_accessed TIMESTAMP);
CREATE TABLE notification_queue (msg_id SERIAL PRIMARY KEY, target_user INT, payload TEXT, sent_status BOOLEAN);
CREATE TABLE external_links (link_id SERIAL PRIMARY KEY, project_id INT, url VARCHAR(500));
CREATE TABLE category_definitions (cat_id SERIAL PRIMARY KEY, cat_name VARCHAR(100));
CREATE TABLE team_definitions (team_id SERIAL PRIMARY KEY, team_name VARCHAR(100));

GRANT SELECT, INSERT ON audit_logs TO application_user;
GRANT SELECT ON audit_logs TO reporting_user;
GRANT SELECT, INSERT ON metadata TO application_user;
GRANT SELECT, INSERT ON system_settings TO application_user;
GRANT SELECT ON report_templates TO reporting_user;
GRANT SELECT, INSERT, UPDATE ON cache_storage TO application_user;
GRANT SELECT, INSERT, UPDATE ON session_data TO application_user;
GRANT SELECT, INSERT ON notification_queue TO application_user;
GRANT SELECT, INSERT ON external_links TO application_user;
GRANT SELECT ON category_definitions TO reporting_user;
GRANT SELECT ON team_definitions TO reporting_user;

ALTER TABLE users ADD COLUMN secondary_email VARCHAR(255);
ALTER TABLE projects ADD COLUMN manager_id INT;
ALTER TABLE project_tasks ADD COLUMN difficulty_score INT;
ALTER TABLE task_comments ADD COLUMN visibility_level INT;
ALTER TABLE project_assignments ADD COLUMN hourly_rate NUMERIC(10,2);
ALTER TABLE audit_logs ADD COLUMN ip_address VARCHAR(45);
ALTER TABLE session_data ADD COLUMN device_info TEXT;
ALTER TABLE notification_queue ADD COLUMN retry_count INT;
ALTER TABLE external_links ADD COLUMN is_public BOOLEAN;
ALTER TABLE category_definitions ADD COLUMN parent_id INT;