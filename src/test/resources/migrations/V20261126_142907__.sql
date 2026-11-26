DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS task_history;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS migration_admin;
DROP USER IF EXISTS report_viewer;
CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(50) UNIQUE NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    role VARCHAR(20) DEFAULT 'member',
    last_login TIMESTAMP WITH TIME ZONE,
    failed_attempts INTEGER DEFAULT 0,
    locked_until TIMESTAMP WITH TIME ZONE,
    bio TEXT
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    owner_id INTEGER REFERENCES users(user_id),
    title VARCHAR(200) NOT NULL,
    description TEXT,
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    status VARCHAR(50),
    priority SMALLINT,
    metadata_info TEXT,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title VARCHAR(255) NOT NULL,
    description TEXT,
    status VARCHAR(50),
    assigned_to INTEGER REFERENCES users(user_id),
    due_date TIMESTAMP WITH TIME ZONE,
    estimated_hours INTEGER,
    actual_hours INTEGER,
    priority SMALLINT,
    complexity_level SMALLINT,
    category VARCHAR(50)
);
CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    user_id INTEGER REFERENCES users(user_id),
    content TEXT NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_private BOOLEAN DEFAULT FALSE,
    attachment_ref VARCHAR(255)
);
CREATE TABLE task_history (
    history_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    changed_by INTEGER REFERENCES users(user_id),
    old_value TEXT,
    new_value TEXT,
    change_type VARCHAR(50),
    changed_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users(user_id),
    role_name VARCHAR(50),
    joined_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_lead BOOLEAN DEFAULT FALSE
);
CREATE USER migration_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER report_viewer WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO migration_admin;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO report_viewer;
ALTER TABLE users ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE users ADD COLUMN department VARCHAR(50);
ALTER TABLE users ADD COLUMN office_location VARCHAR(100);
ALTER TABLE users ADD COLUMN internal_id VARCHAR(50);
ALTER TABLE users ADD COLUMN preferences TEXT;
ALTER TABLE projects ADD COLUMN client_name VARCHAR(100);
ALTER TABLE projects ADD COLUMN contract_number VARCHAR(50);
ALTER TABLE projects ADD COLUMN compliance_level VARCHAR(20);
ALTER TABLE projects ADD COLUMN archive_flag BOOLEAN DEFAULT FALSE;
ALTER TABLE tasks ADD COLUMN tags TEXT;
ALTER TABLE tasks ADD COLUMN blocker_task_id INTEGER;
ALTER TABLE tasks ADD COLUMN resolution_notes TEXT;
ALTER TABLE task_comments ADD COLUMN edited_at TIMESTAMP WITH TIME ZONE;
ALTER TABLE task_comments ADD COLUMN likes_count INTEGER DEFAULT 0;
ALTER TABLE task_history ADD COLUMN comment_ref TEXT;
ALTER TABLE project_assignments ADD COLUMN efficiency_rating SMALLINT;
INSERT INTO users (username, email, role) VALUES ('admin_user', 'admin@example.com', 'admin');
INSERT INTO users (username, email, role) VALUES ('viewer_user', 'viewer@example.com', 'member');
INSERT INTO projects (title, status, priority) VALUES ('Migration Initiative', 'active', 1);
INSERT INTO tasks (title, status, priority) VALUES ('Cleanup Tables', 'pending', 2);
INSERT INTO task_comments (content) VALUES ('Initial migration completed successfully.');
INSERT INTO task_history (old_value, new_value) VALUES ('status: open', 'status: in_progress');
INSERT INTO project_assignments (role_name) VALUES ('lead_architect');
INSERT INTO users (username, email, bio) VALUES ('temp_user_1', 'temp1@test.com', 'Placeholder bio information');
INSERT INTO users (username, email, bio) VALUES ('temp_user_2', 'temp2@test.com', 'Second placeholder bio');
INSERT INTO projects (title, budget) VALUES ('Cloud Migration', 50000);
INSERT INTO tasks (title, category) VALUES ('Security Patch', 'Infrastructure');
INSERT INTO tasks (title, category) VALUES ('Audit Logs', 'Compliance');
INSERT INTO tasks (title, category) VALUES ('Data Sync', 'Backend');
INSERT INTO task_comments (content) VALUES ('System ready for deployment.');
INSERT INTO project_assignments (role_name) VALUES ('consultant');
INSERT INTO task_history (change_type) VALUES ('field_update');
INSERT INTO users (username, email) VALUES ('system_bot', 'bot@internal.local');
INSERT INTO users (username, email) VALUES ('reporter_bot', 'reporter@internal.local');
INSERT INTO projects (title) VALUES ('Maintenance Window');
INSERT INTO tasks (title) VALUES ('Server Reboot');
INSERT INTO task_comments (content) VALUES ('Schedule confirmed.');
INSERT INTO task_history (change_type) VALUES ('status_change');
INSERT INTO project_assignments (role_name) VALUES ('observer');
INSERT INTO users (username, email) VALUES ('audit_user', 'audit@corp.com');
INSERT INTO projects (title) VALUES ('Compliance Check');
INSERT INTO tasks (title) VALUES ('Verification');
INSERT INTO task_comments (content) VALUES ('Verification complete.');
INSERT INTO task_history (change_type) VALUES ('validation_passed');
INSERT INTO project_assignments (role_name) VALUES ('auditor');