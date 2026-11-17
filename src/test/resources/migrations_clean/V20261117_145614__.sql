DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users_profiles;
DROP USER IF EXISTS service_app;
DROP USER IF EXISTS data_analyst;

CREATE USER service_app WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER data_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE users_profiles (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(100) UNIQUE NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    name VARCHAR(200) NOT NULL,
    description TEXT,
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    status VARCHAR(50) DEFAULT 'planned',
    manager_id INTEGER REFERENCES users_profiles(user_id)
);

CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users_profiles(user_id),
    role VARCHAR(50),
    joined_date TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    assignee_id INTEGER REFERENCES users_profiles(user_id),
    title VARCHAR(255) NOT NULL,
    details TEXT,
    priority INTEGER DEFAULT 1,
    estimated_hours INTEGER,
    actual_hours INTEGER,
    status VARCHAR(50),
    due_date TIMESTAMP WITHOUT TIME ZONE
);

INSERT INTO users_profiles (username, email, first_name, last_name) VALUES ('admin', 'admin@corp.com', 'System', 'Admin');
INSERT INTO users_profiles (username, email, first_name, last_name) VALUES ('jdoe', 'jdoe@corp.com', 'John', 'Doe');
INSERT INTO projects (name, description, budget, manager_id) VALUES ('Project Alpha', 'Infrastructure Migration', 50000.00, 1);
INSERT INTO projects (name, description, budget, manager_id) VALUES ('Project Beta', 'Data Warehouse', 75000.00, 1);
INSERT INTO project_members (project_id, user_id, role) VALUES (1, 2, 'Developer');
INSERT INTO project_tasks (project_id, assignee_id, title, status) VALUES (1, 2, 'Setup DB', 'In Progress');

GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO service_app;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO data_analyst;

ALTER TABLE projects ADD COLUMN priority_level INTEGER DEFAULT 0;
ALTER TABLE projects ADD COLUMN internal_code VARCHAR(20);
ALTER TABLE projects ADD COLUMN last_audit_date TIMESTAMP WITHOUT TIME ZONE;
ALTER TABLE projects ADD COLUMN version_number INTEGER DEFAULT 1;
ALTER TABLE project_tasks ADD COLUMN difficulty_score INTEGER DEFAULT 0;
ALTER TABLE project_tasks ADD COLUMN is_flagged BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN approval_date TIMESTAMP WITHOUT TIME ZONE;
ALTER TABLE project_tasks ADD COLUMN feedback_notes TEXT;
ALTER TABLE users_profiles ADD COLUMN login_attempts INTEGER DEFAULT 0;
ALTER TABLE users_profiles ADD COLUMN last_login TIMESTAMP WITHOUT TIME ZONE;
ALTER TABLE users_profiles ADD COLUMN department_id INTEGER;
ALTER TABLE users_profiles ADD COLUMN region VARCHAR(50);
ALTER TABLE project_members ADD COLUMN hours_allocated INTEGER DEFAULT 0;
ALTER TABLE project_members ADD COLUMN vacation_status BOOLEAN DEFAULT FALSE;
ALTER TABLE project_members ADD COLUMN performance_rating INTEGER;
ALTER TABLE project_members ADD COLUMN contact_method VARCHAR(50);

INSERT INTO project_tasks (project_id, assignee_id, title, status, priority) 
SELECT p.project_id, u.user_id, 'Bulk Task ' || p.project_id, 'Pending', 2 
FROM projects p, users_profiles u WHERE p.project_id = 2 AND u.username = 'jdoe';

UPDATE projects SET budget = budget * 1.1 WHERE status = 'planned';
UPDATE project_tasks SET status = 'Completed' WHERE estimated_hours < 5;

CREATE TABLE audit_logs (
    log_id SERIAL PRIMARY KEY,
    table_name VARCHAR(100),
    action_type VARCHAR(20),
    target_id INTEGER,
    performed_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE system_settings (
    setting_key VARCHAR(100) PRIMARY KEY,
    setting_value TEXT
);

INSERT INTO system_settings VALUES ('maintenance_mode', 'false'), ('max_connections', '100'), ('retention_days', '30');

CREATE TABLE category_refs (
    category_id SERIAL PRIMARY KEY,
    category_name VARCHAR(100),
    is_active BOOLEAN
);

ALTER TABLE projects ADD COLUMN category_id INTEGER REFERENCES category_refs(category_id);
ALTER TABLE project_tasks ADD COLUMN created_by INTEGER REFERENCES users_profiles(user_id);
ALTER TABLE project_tasks ADD COLUMN category_id INTEGER REFERENCES category_refs(category_id);

CREATE TABLE notification_queue (
    queue_id SERIAL PRIMARY KEY,
    recipient_id INTEGER REFERENCES users_profiles(user_id),
    message TEXT,
    is_sent BOOLEAN DEFAULT FALSE
);

ALTER TABLE notification_queue ADD COLUMN retry_count INTEGER DEFAULT 0;
ALTER TABLE notification_queue ADD COLUMN priority_level INTEGER DEFAULT 0;
ALTER TABLE notification_queue ADD COLUMN category VARCHAR(50);
ALTER TABLE notification_queue ADD COLUMN expires_at TIMESTAMP WITHOUT TIME ZONE;

INSERT INTO category_refs (category_name, is_active) VALUES ('Development', TRUE), ('Design', TRUE), ('HR', FALSE);

UPDATE projects SET category_id = 1 WHERE name LIKE '%Alpha%';
UPDATE projects SET category_id = 2 WHERE name LIKE '%Beta%';

CREATE TABLE login_history (
    history_id SERIAL PRIMARY KEY,
    user_id INTEGER REFERENCES users_profiles(user_id),
    ip_address VARCHAR(45),
    login_time TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

ALTER TABLE login_history ADD COLUMN device_info VARCHAR(255);
ALTER TABLE login_history ADD COLUMN success_status BOOLEAN DEFAULT TRUE;
ALTER TABLE login_history ADD COLUMN session_token VARCHAR(255);
ALTER TABLE login_history ADD COLUMN browser_version VARCHAR(100);

CREATE TABLE file_attachments (
    attachment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(task_id),
    file_path VARCHAR(500),
    file_type VARCHAR(50),
    upload_date TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

ALTER TABLE file_attachments ADD COLUMN uploaded_by INTEGER REFERENCES users_profiles(user_id);
ALTER TABLE file_attachments ADD COLUMN file_size INTEGER;
ALTER TABLE file_attachments ADD COLUMN is_deleted BOOLEAN DEFAULT FALSE;
ALTER TABLE file_attachments ADD COLUMN checksum VARCHAR(128);

COMMIT;