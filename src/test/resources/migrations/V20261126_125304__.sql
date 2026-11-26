DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_milestones;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS user_profiles;
DROP TABLE IF EXISTS system_users;
DROP USER IF EXISTS app_admin;
DROP USER IF EXISTS app_readonly;

CREATE USER app_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_readonly WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE system_users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(255) NOT NULL UNIQUE,
    email VARCHAR(255) NOT NULL UNIQUE,
    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    last_login TIMESTAMP
);

CREATE TABLE user_profiles (
    profile_id SERIAL PRIMARY KEY,
    user_id INTEGER NOT NULL UNIQUE,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    bio TEXT,
    timezone VARCHAR(50) DEFAULT 'UTC',
    FOREIGN KEY (user_id) REFERENCES system_users(user_id)
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    status VARCHAR(50) DEFAULT 'planned',
    budget NUMERIC(15, 2),
    created_by INTEGER REFERENCES system_users(user_id)
);

CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER NOT NULL,
    user_id INTEGER NOT NULL,
    role VARCHAR(50),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (project_id) REFERENCES projects(project_id),
    FOREIGN KEY (user_id) REFERENCES system_users(user_id)
);

CREATE TABLE project_milestones (
    milestone_id SERIAL PRIMARY KEY,
    project_id INTEGER NOT NULL,
    title VARCHAR(255) NOT NULL,
    due_date DATE,
    is_completed BOOLEAN DEFAULT FALSE,
    FOREIGN KEY (project_id) REFERENCES projects(project_id)
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    milestone_id INTEGER NOT NULL,
    title VARCHAR(255) NOT NULL,
    description TEXT,
    priority INTEGER DEFAULT 1,
    assigned_to INTEGER,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (milestone_id) REFERENCES project_milestones(milestone_id),
    FOREIGN KEY (assigned_to) REFERENCES system_users(user_id)
);

CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER NOT NULL,
    user_id INTEGER NOT NULL,
    comment_text TEXT NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (task_id) REFERENCES project_tasks(task_id),
    FOREIGN KEY (user_id) REFERENCES system_users(user_id)
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER NOT NULL,
    task_id INTEGER NOT NULL,
    allocated_hours INTEGER,
    FOREIGN KEY (project_id) REFERENCES projects(project_id),
    FOREIGN KEY (task_id) REFERENCES project_tasks(task_id)
);

ALTER TABLE projects ADD COLUMN version INTEGER DEFAULT 1;
ALTER TABLE projects ADD COLUMN priority_level VARCHAR(20) DEFAULT 'normal';
ALTER TABLE projects ADD COLUMN department_code VARCHAR(10) DEFAULT 'GEN';
ALTER TABLE projects ADD COLUMN archived BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN category_id INTEGER DEFAULT 0;
ALTER TABLE projects ADD COLUMN modified_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE projects ADD COLUMN security_level INTEGER DEFAULT 1;
ALTER TABLE projects ADD COLUMN contact_email VARCHAR(255);
ALTER TABLE projects ADD COLUMN region_code VARCHAR(5);
ALTER TABLE projects ADD COLUMN client_reference VARCHAR(100);

GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO app_admin;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO app_readonly;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO app_admin;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO app_readonly;

INSERT INTO system_users (username, email) VALUES ('admin_user', 'admin@example.com');
INSERT INTO projects (project_name, description, created_by) VALUES ('Database Migration', 'Migrating data to Postgres 16', 1);
INSERT INTO user_profiles (user_id, first_name, last_name) VALUES (1, 'Super', 'User');
INSERT INTO project_milestones (project_id, title) VALUES (1, 'Phase 1 Init');
INSERT INTO project_tasks (milestone_id, title) VALUES (1, 'Setup Schema');
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (1, 1, 'Initial migration complete');
INSERT INTO project_assignments (project_id, task_id, allocated_hours) VALUES (1, 1, 40);

INSERT INTO system_users (username, email) VALUES ('readonly_user', 'ro@example.com');
INSERT INTO projects (project_name, description, created_by) VALUES ('Maintenance', 'Routine updates', 2);
INSERT INTO project_milestones (project_id, title) VALUES (2, 'Maintenance Plan');
INSERT INTO project_tasks (milestone_id, title) VALUES (2, 'Backup Cleanup');
INSERT INTO project_members (project_id, user_id, role) VALUES (1, 1, 'Owner');
INSERT INTO project_members (project_id, user_id, role) VALUES (2, 2, 'Viewer');

ALTER TABLE system_users ADD COLUMN internal_notes TEXT;
ALTER TABLE system_users ADD COLUMN ip_address VARCHAR(45);
ALTER TABLE system_users ADD COLUMN login_attempts INTEGER DEFAULT 0;
ALTER TABLE system_users ADD COLUMN last_ip VARCHAR(45);
ALTER TABLE system_users ADD COLUMN password_reset_token VARCHAR(255);
ALTER TABLE system_users ADD COLUMN email_verified BOOLEAN DEFAULT FALSE;
ALTER TABLE system_users ADD COLUMN profile_picture_url TEXT;
ALTER TABLE system_users ADD COLUMN preferred_language VARCHAR(5) DEFAULT 'en';
ALTER TABLE system_users ADD COLUMN display_mode VARCHAR(10) DEFAULT 'light';
ALTER TABLE system_users ADD COLUMN notification_enabled BOOLEAN DEFAULT TRUE;

ALTER TABLE task_comments ADD COLUMN is_flagged BOOLEAN DEFAULT FALSE;
ALTER TABLE task_comments ADD COLUMN edited_at TIMESTAMP;
ALTER TABLE task_comments ADD COLUMN attachment_path TEXT;
ALTER TABLE task_comments ADD COLUMN reaction_code INTEGER DEFAULT 0;
ALTER TABLE task_comments ADD COLUMN ip_origin VARCHAR(45);
ALTER TABLE task_comments ADD COLUMN thread_id INTEGER DEFAULT 0;
ALTER TABLE task_comments ADD COLUMN is_deleted BOOLEAN DEFAULT FALSE;
ALTER TABLE task_comments ADD COLUMN visibility_level INTEGER DEFAULT 1;
ALTER TABLE task_comments ADD COLUMN sentiment_score FLOAT DEFAULT 0.0;
ALTER TABLE task_comments ADD COLUMN original_content TEXT;