DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users_app;
DROP USER IF EXISTS app_user_admin;
DROP USER IF EXISTS app_user_read;

CREATE USER app_user_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_user_read WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE users_app (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(255) NOT NULL UNIQUE,
    email VARCHAR(255) NOT NULL UNIQUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    last_login TIMESTAMP,
    failed_attempts INTEGER DEFAULT 0,
    user_role VARCHAR(50) DEFAULT 'member'
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    description TEXT,
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    owner_id INTEGER REFERENCES users_app(user_id),
    status VARCHAR(50),
    department VARCHAR(100),
    priority_level INTEGER
);

CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title VARCHAR(255) NOT NULL,
    details TEXT,
    assigned_to INTEGER REFERENCES users_app(user_id),
    due_date TIMESTAMP,
    estimated_hours INTEGER,
    actual_hours INTEGER,
    completion_percentage INTEGER DEFAULT 0,
    created_by INTEGER REFERENCES users_app(user_id)
);

CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    user_id INTEGER REFERENCES users_app(user_id),
    comment_text TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_public BOOLEAN DEFAULT TRUE
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users_app(user_id),
    role_description TEXT,
    joined_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO app_user_admin;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO app_user_read;

ALTER TABLE users_app ADD COLUMN bio TEXT;
ALTER TABLE users_app ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE users_app ADD COLUMN preferred_language VARCHAR(10);
ALTER TABLE users_app ADD COLUMN notification_enabled BOOLEAN DEFAULT TRUE;
ALTER TABLE users_app ADD COLUMN theme_preference VARCHAR(20) DEFAULT 'light';

ALTER TABLE projects ADD COLUMN version_number INTEGER DEFAULT 1;
ALTER TABLE projects ADD COLUMN is_archived BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN client_name VARCHAR(255);
ALTER TABLE projects ADD COLUMN contract_id VARCHAR(100);
ALTER TABLE projects ADD COLUMN region VARCHAR(100);

ALTER TABLE tasks ADD COLUMN severity_rating INTEGER DEFAULT 1;
ALTER TABLE tasks ADD COLUMN tags TEXT;
ALTER TABLE tasks ADD COLUMN milestone_name VARCHAR(255);
ALTER TABLE tasks ADD COLUMN dependencies TEXT;
ALTER TABLE tasks ADD COLUMN blocked_by_id INTEGER;

ALTER TABLE task_comments ADD COLUMN edit_count INTEGER DEFAULT 0;
ALTER TABLE task_comments ADD COLUMN last_edited_at TIMESTAMP;
ALTER TABLE task_comments ADD COLUMN parent_comment_id INTEGER;
ALTER TABLE task_comments ADD COLUMN reaction_code VARCHAR(10);
ALTER TABLE task_comments ADD COLUMN attachment_url TEXT;

ALTER TABLE project_assignments ADD COLUMN hourly_rate NUMERIC(10, 2);
ALTER TABLE project_assignments ADD COLUMN is_lead BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN contract_type VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN start_date DATE;
ALTER TABLE project_assignments ADD COLUMN end_date DATE;

INSERT INTO users_app (username, email, user_role) VALUES ('admin_sys', 'admin@sys.local', 'admin');
INSERT INTO projects (name, status, priority_level) VALUES ('Alpha Phase', 'planning', 1);
INSERT INTO tasks (title, estimated_hours) VALUES ('Initial Setup', 40);
INSERT INTO task_comments (comment_text) VALUES ('Starting the migration process.');
INSERT INTO project_assignments (role_description) VALUES ('Lead Developer');

UPDATE users_app SET is_active = TRUE WHERE username = 'admin_sys';
UPDATE projects SET budget = 50000.00 WHERE name = 'Alpha Phase';
UPDATE tasks SET completion_percentage = 10 WHERE title = 'Initial Setup';
UPDATE task_comments SET is_public = FALSE WHERE comment_text = 'Starting the migration process.';
UPDATE project_assignments SET hourly_rate = 150.00 WHERE role_description = 'Lead Developer';

ALTER TABLE users_app ADD COLUMN security_question TEXT;
ALTER TABLE users_app ADD COLUMN security_answer TEXT;
ALTER TABLE users_app ADD COLUMN mfa_enabled BOOLEAN DEFAULT FALSE;
ALTER TABLE users_app ADD COLUMN recovery_email VARCHAR(255);
ALTER TABLE users_app ADD COLUMN timezone VARCHAR(50) DEFAULT 'UTC';

ALTER TABLE projects ADD COLUMN security_clearance_level INTEGER DEFAULT 0;
ALTER TABLE projects ADD COLUMN compliance_standard VARCHAR(50);
ALTER TABLE projects ADD COLUMN data_classification VARCHAR(50);
ALTER TABLE projects ADD COLUMN audit_required BOOLEAN DEFAULT TRUE;
ALTER TABLE projects ADD COLUMN retention_days INTEGER DEFAULT 365;

ALTER TABLE tasks ADD COLUMN effort_estimate_type VARCHAR(20);
ALTER TABLE tasks ADD COLUMN sprint_id INTEGER;
ALTER TABLE tasks ADD COLUMN epic_id INTEGER;
ALTER TABLE tasks ADD COLUMN story_points INTEGER;
ALTER TABLE tasks ADD COLUMN bug_report_id VARCHAR(50);

ALTER TABLE task_comments ADD COLUMN sentiment_score NUMERIC(3, 2);
ALTER TABLE task_comments ADD COLUMN moderation_status VARCHAR(20) DEFAULT 'approved';
ALTER TABLE task_comments ADD COLUMN flagged_count INTEGER DEFAULT 0;
ALTER TABLE task_comments ADD COLUMN is_pinned BOOLEAN DEFAULT FALSE;
ALTER TABLE task_comments ADD COLUMN visible_to_clients BOOLEAN DEFAULT TRUE;

ALTER TABLE project_assignments ADD COLUMN access_level VARCHAR(20);
ALTER TABLE project_assignments ADD COLUMN vacation_days_allocated INTEGER DEFAULT 0;
ALTER TABLE project_assignments ADD COLUMN skill_set_primary VARCHAR(100);
ALTER TABLE project_assignments ADD COLUMN manager_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN office_location VARCHAR(100);