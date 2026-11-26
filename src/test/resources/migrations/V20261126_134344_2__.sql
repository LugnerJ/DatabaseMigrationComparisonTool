DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS project_settings;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS user_profiles;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS service_app;
DROP USER IF EXISTS analyst_app;

CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(100) UNIQUE NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    last_login TIMESTAMP
);

CREATE TABLE user_profiles (
    profile_id SERIAL PRIMARY KEY,
    user_id INTEGER NOT NULL UNIQUE REFERENCES users(user_id),
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    bio TEXT,
    date_of_birth DATE,
    address_line1 VARCHAR(255),
    city VARCHAR(100),
    zip_code VARCHAR(20)
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(200) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    budget NUMERIC(15, 2),
    status VARCHAR(50) DEFAULT 'planned'
);

CREATE TABLE project_settings (
    setting_id SERIAL PRIMARY KEY,
    project_id INTEGER NOT NULL UNIQUE REFERENCES projects(project_id),
    enable_notifications BOOLEAN DEFAULT TRUE,
    max_collaborators INTEGER DEFAULT 10,
    theme_color VARCHAR(20) DEFAULT 'blue',
    archive_on_completion BOOLEAN DEFAULT FALSE
);

CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER NOT NULL REFERENCES projects(project_id),
    user_id INTEGER NOT NULL REFERENCES users(user_id),
    role VARCHAR(50) NOT NULL,
    joined_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER NOT NULL REFERENCES projects(project_id),
    title VARCHAR(255) NOT NULL,
    description TEXT,
    priority INTEGER DEFAULT 1,
    due_date TIMESTAMP,
    assigned_to INTEGER REFERENCES users(user_id),
    status VARCHAR(50) DEFAULT 'todo'
);

CREATE INDEX idx_user_email ON users(email);
CREATE INDEX idx_project_status ON projects(status);
CREATE INDEX idx_task_due ON project_tasks(due_date);
CREATE INDEX idx_member_project ON project_members(project_id);
CREATE INDEX idx_profile_user ON user_profiles(user_id);

CREATE USER service_app WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER analyst_app WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE users TO service_app;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE user_profiles TO service_app;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE projects TO service_app;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE project_settings TO service_app;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE project_members TO service_app;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE project_tasks TO service_app;

GRANT SELECT ON TABLE users TO analyst_app;
GRANT SELECT ON TABLE projects TO analyst_app;
GRANT SELECT ON TABLE project_tasks TO analyst_app;

ALTER TABLE users ADD COLUMN login_count INTEGER DEFAULT 0;
ALTER TABLE users ADD COLUMN preferred_language VARCHAR(10) DEFAULT 'en';
ALTER TABLE users ADD COLUMN phone_number VARCHAR(30);
ALTER TABLE users ADD COLUMN security_question VARCHAR(255);
ALTER TABLE users ADD COLUMN security_answer VARCHAR(255);
ALTER TABLE projects ADD COLUMN priority_level INTEGER DEFAULT 5;
ALTER TABLE projects ADD COLUMN client_name VARCHAR(255);
ALTER TABLE projects ADD COLUMN region VARCHAR(100);
ALTER TABLE projects ADD COLUMN is_confidential BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN department_code VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN estimated_hours NUMERIC(10, 2);
ALTER TABLE project_tasks ADD COLUMN actual_hours NUMERIC(10, 2);
ALTER TABLE project_tasks ADD COLUMN cost_code VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN verification_required BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN notes TEXT;
ALTER TABLE user_profiles ADD COLUMN secondary_email VARCHAR(255);
ALTER TABLE user_profiles ADD COLUMN emergency_contact_name VARCHAR(100);
ALTER TABLE user_profiles ADD COLUMN emergency_contact_phone VARCHAR(30);
ALTER TABLE user_profiles ADD COLUMN profile_picture_url TEXT;
ALTER TABLE user_profiles ADD COLUMN linked_in_profile TEXT;
ALTER TABLE project_settings ADD COLUMN default_view VARCHAR(50);
ALTER TABLE project_settings ADD COLUMN allow_guest_access BOOLEAN DEFAULT FALSE;
ALTER TABLE project_settings ADD COLUMN timezone VARCHAR(100);
ALTER TABLE project_settings ADD COLUMN auto_save_interval INTEGER DEFAULT 300;
ALTER TABLE project_settings ADD COLUMN audit_log_retention_days INTEGER DEFAULT 365;

INSERT INTO users (username, email) VALUES ('admin_user', 'admin@internal.com');
INSERT INTO projects (project_name, budget) VALUES ('Migration_Project', 500000.00);
INSERT INTO project_tasks (project_id, title) VALUES (1, 'Initialize Database Schemas');
INSERT INTO project_tasks (project_id, title) VALUES (1, 'Grant User Permissions');
INSERT INTO project_tasks (project_id, title) VALUES (1, 'Verify Data Integrity');
INSERT INTO project_tasks (project_id, title) VALUES (1, 'Cleanup Temporary Files');
INSERT INTO project_tasks (project_id, title) VALUES (1, 'Finalize Documentation');
INSERT INTO user_profiles (user_id, first_name) VALUES (1, 'Admin');

UPDATE users SET last_login = CURRENT_TIMESTAMP WHERE username = 'admin_user';
UPDATE projects SET status = 'active' WHERE project_name = 'Migration_Project';
UPDATE project_tasks SET status = 'in_progress' WHERE title = 'Initialize Database Schemas';