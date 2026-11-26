DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_categories;
DROP TABLE IF EXISTS user_profiles;
DROP TABLE IF EXISTS system_users;
DROP USER IF EXISTS application_admin;
DROP USER IF EXISTS application_editor;

CREATE TABLE system_users (
    user_id INTEGER PRIMARY KEY,
    username VARCHAR(100) UNIQUE NOT NULL,
    email_address VARCHAR(255) UNIQUE NOT NULL,
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE user_profiles (
    profile_id INTEGER PRIMARY KEY,
    user_id INTEGER NOT NULL REFERENCES system_users(user_id),
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    bio_text TEXT,
    birth_date DATE,
    preferences_settings TEXT
);

CREATE TABLE project_categories (
    category_id INTEGER PRIMARY KEY,
    category_name VARCHAR(150) NOT NULL,
    parent_category_id INTEGER REFERENCES project_categories(category_id),
    sort_order INTEGER DEFAULT 0
);

CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    category_id INTEGER REFERENCES project_categories(category_id),
    title_text VARCHAR(300) NOT NULL,
    description_text TEXT,
    priority_level INTEGER,
    start_date TIMESTAMP WITHOUT TIME ZONE,
    due_date TIMESTAMP WITHOUT TIME ZONE,
    status_code VARCHAR(50)
);

CREATE TABLE task_comments (
    comment_id INTEGER PRIMARY KEY,
    task_id INTEGER NOT NULL REFERENCES project_tasks(task_id),
    author_user_id INTEGER NOT NULL REFERENCES system_users(user_id),
    comment_body TEXT NOT NULL,
    posted_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    task_id INTEGER NOT NULL REFERENCES project_tasks(task_id),
    user_id INTEGER NOT NULL REFERENCES system_users(user_id),
    assignment_role VARCHAR(100),
    assigned_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE USER application_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER application_editor WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON system_users TO application_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON user_profiles TO application_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_categories TO application_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO application_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON task_comments TO application_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_assignments TO application_admin;

GRANT SELECT, INSERT, UPDATE ON project_tasks TO application_editor;
GRANT SELECT, INSERT, UPDATE ON task_comments TO application_editor;
GRANT SELECT, INSERT ON project_assignments TO application_editor;
GRANT SELECT ON system_users TO application_editor;
GRANT SELECT ON user_profiles TO application_editor;
GRANT SELECT ON project_categories TO application_editor;

ALTER TABLE system_users ADD COLUMN last_login_time TIMESTAMP WITHOUT TIME ZONE;
ALTER TABLE system_users ADD COLUMN internal_note TEXT;
ALTER TABLE user_profiles ADD COLUMN secondary_email VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN estimated_hours NUMERIC(10, 2);
ALTER TABLE project_tasks ADD COLUMN actual_hours NUMERIC(10, 2);
ALTER TABLE project_tasks ADD COLUMN complexity_score INTEGER;
ALTER TABLE project_tasks ADD COLUMN version_number INTEGER DEFAULT 1;
ALTER TABLE task_comments ADD COLUMN is_flagged BOOLEAN DEFAULT FALSE;
ALTER TABLE task_comments ADD COLUMN moderation_status VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN is_primary_lead BOOLEAN DEFAULT FALSE;

INSERT INTO system_users (user_id, username, email_address) VALUES (1, 'admin_user', 'admin@internal.corp');
INSERT INTO project_categories (category_id, category_name) VALUES (1, 'General Infrastructure');
INSERT INTO project_categories (category_id, category_name, parent_category_id) VALUES (2, 'Database Migrations', 1);
INSERT INTO project_tasks (task_id, title_text, priority_level) VALUES (101, 'Initialize Migration Framework', 1);
INSERT INTO user_profiles (profile_id, user_id, first_name) VALUES (1, 1, 'System');

INSERT INTO task_comments (comment_id, task_id, author_user_id, comment_body) VALUES (1, 101, 1, 'Initial migration setup complete.');
INSERT INTO project_assignments (assignment_id, task_id, user_id, assignment_role) VALUES (1, 101, 1, 'Lead Architect');

ALTER TABLE system_users RENAME COLUMN internal_note TO system_remarks;
ALTER TABLE project_tasks RENAME COLUMN complexity_score TO difficulty_rating;
ALTER TABLE user_profiles RENAME COLUMN bio_text TO biography_content;
ALTER TABLE task_comments RENAME COLUMN comment_body TO content_text;
ALTER TABLE project_assignments RENAME COLUMN assignment_role TO member_role;

INSERT INTO system_users (user_id, username, email_address) VALUES (2, 'editor_user', 'editor@internal.corp');
INSERT INTO user_profiles (profile_id, user_id, first_name) VALUES (2, 2, 'Content');
INSERT INTO project_tasks (task_id, title_text, priority_level) VALUES (102, 'Review Documentation', 2);
INSERT INTO task_comments (comment_id, task_id, author_user_id, content_text) VALUES (2, 102, 2, 'Documentation review in progress.');
INSERT INTO project_assignments (assignment_id, task_id, user_id, member_role) VALUES (2, 102, 2, 'Technical Writer');