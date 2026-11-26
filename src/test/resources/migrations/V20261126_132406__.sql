DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS project_categories;
DROP TABLE IF EXISTS project_data;
DROP TABLE IF EXISTS user_profiles;
DROP TABLE IF EXISTS system_logs;
DROP USER IF EXISTS service_admin;
DROP USER IF EXISTS report_viewer;

CREATE TABLE user_profiles (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(255) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    last_login TIMESTAMP,
    bio TEXT,
    phone_number VARCHAR(50),
    preferred_language VARCHAR(10),
    timezone VARCHAR(100)
);

CREATE TABLE project_categories (
    category_id SERIAL PRIMARY KEY,
    category_name VARCHAR(100) NOT NULL,
    description TEXT,
    priority_level INTEGER,
    parent_category_id INTEGER
);

CREATE TABLE project_data (
    project_id SERIAL PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    owner_id INTEGER REFERENCES user_profiles(user_id),
    category_id INTEGER REFERENCES project_categories(category_id),
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    status VARCHAR(50),
    documentation TEXT,
    risk_assessment TEXT,
    compliance_code VARCHAR(20),
    last_modified_at TIMESTAMP
);

CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES project_data(project_id),
    user_id INTEGER REFERENCES user_profiles(user_id),
    role VARCHAR(50),
    joined_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    access_level INTEGER
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES project_data(project_id),
    title VARCHAR(255),
    description TEXT,
    assigned_to INTEGER REFERENCES user_profiles(user_id),
    due_date TIMESTAMP,
    is_completed BOOLEAN DEFAULT FALSE,
    estimated_hours INTEGER,
    actual_hours INTEGER,
    complexity_score INTEGER,
    dependency_task_id INTEGER
);

CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(task_id),
    user_id INTEGER REFERENCES user_profiles(user_id),
    content TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_internal BOOLEAN DEFAULT FALSE
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES project_data(project_id),
    department_id INTEGER,
    assignment_date TIMESTAMP,
    notes TEXT,
    authorized_by VARCHAR(100)
);

CREATE TABLE system_logs (
    log_id SERIAL PRIMARY KEY,
    event_type VARCHAR(50),
    severity VARCHAR(20),
    message TEXT,
    actor_user_id INTEGER,
    ip_address VARCHAR(45),
    occurred_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE USER service_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER report_viewer WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT ALL PRIVILEGES ON TABLE user_profiles TO service_admin;
GRANT ALL PRIVILEGES ON TABLE project_data TO service_admin;
GRANT ALL PRIVILEGES ON TABLE project_tasks TO service_admin;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO report_viewer;

ALTER TABLE project_data ADD COLUMN IF NOT EXISTS archived BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS milestone_name VARCHAR(100);
ALTER TABLE user_profiles ADD COLUMN IF NOT EXISTS encrypted_key VARCHAR(512);

INSERT INTO project_categories (category_name, description, priority_level) VALUES ('Development', 'Software engineering tasks', 1);
INSERT INTO project_categories (category_name, description, priority_level) VALUES ('Infrastructure', 'Server and network maintenance', 2);
INSERT INTO project_categories (category_name, description, priority_level) VALUES ('Design', 'UI/UX mockups', 3);

INSERT INTO user_profiles (username, email, bio) VALUES ('admin_user', 'admin@corp.com', 'System administrator');
INSERT INTO user_profiles (username, email, bio) VALUES ('viewer_user', 'viewer@corp.com', 'Report viewer');

INSERT INTO project_data (title, owner_id, category_id, status) VALUES ('Migration Project', 1, 1, 'In Progress');

INSERT INTO project_tasks (project_id, title, estimated_hours) VALUES (1, 'Initialize Database', 10);

INSERT INTO system_logs (event_type, severity, message) VALUES ('INIT', 'INFO', 'System schemas initialized successfully');

ALTER TABLE project_members ADD COLUMN IF NOT EXISTS internal_notes TEXT;
ALTER TABLE project_assignments ADD COLUMN IF NOT EXISTS version_tag VARCHAR(50);
ALTER TABLE task_comments ADD COLUMN IF NOT EXISTS signature_hash VARCHAR(256);
ALTER TABLE system_logs ADD COLUMN IF NOT EXISTS session_id VARCHAR(100);
ALTER TABLE user_profiles ADD COLUMN IF NOT EXISTS mfa_enabled BOOLEAN DEFAULT FALSE;
ALTER TABLE project_data ADD COLUMN IF NOT EXISTS public_access_url VARCHAR(500);
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS recurrence_pattern VARCHAR(100);
ALTER TABLE project_categories ADD COLUMN IF NOT EXISTS display_order INTEGER DEFAULT 0;
ALTER TABLE project_members ADD COLUMN IF NOT EXISTS email_notifications BOOLEAN DEFAULT TRUE;
ALTER TABLE project_assignments ADD COLUMN IF NOT EXISTS cost_center_code VARCHAR(50);