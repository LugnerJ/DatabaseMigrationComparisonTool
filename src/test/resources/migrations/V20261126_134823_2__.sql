DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS task_records;
DROP TABLE IF EXISTS project_meta;
DROP TABLE IF EXISTS user_profiles;
DROP TABLE IF EXISTS project_folders;
DROP USER IF EXISTS app_read_only_user;
DROP USER IF EXISTS app_write_user;

CREATE TABLE user_profiles (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(100) NOT NULL UNIQUE,
    email_address VARCHAR(255) NOT NULL,
    account_status VARCHAR(50) DEFAULT 'active',
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    last_login TIMESTAMP WITH TIME ZONE,
    bio_text TEXT,
    is_admin BOOLEAN DEFAULT FALSE,
    preference_settings TEXT
);

CREATE TABLE project_folders (
    folder_id SERIAL PRIMARY KEY,
    folder_name VARCHAR(200) NOT NULL,
    parent_id INTEGER,
    created_by INTEGER REFERENCES user_profiles(user_id)
);

CREATE TABLE project_meta (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    folder_id INTEGER REFERENCES project_folders(folder_id),
    start_date DATE,
    end_date DATE,
    budget_limit NUMERIC(15, 2),
    status_code VARCHAR(20)
);

CREATE TABLE task_records (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES project_meta(project_id),
    assigned_user_id INTEGER REFERENCES user_profiles(user_id),
    task_summary TEXT,
    priority_level INTEGER DEFAULT 1,
    estimated_hours INTEGER,
    deadline_timestamp TIMESTAMP WITH TIME ZONE
);

CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES task_records(task_id),
    author_user_id INTEGER REFERENCES user_profiles(user_id),
    comment_body TEXT,
    posted_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    user_id INTEGER REFERENCES user_profiles(user_id),
    project_id INTEGER REFERENCES project_meta(project_id),
    role_name VARCHAR(100),
    assigned_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE USER app_read_only_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_write_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT ON user_profiles TO app_read_only_user;
GRANT SELECT ON project_folders TO app_read_only_user;
GRANT SELECT ON project_meta TO app_read_only_user;
GRANT SELECT ON task_records TO app_read_only_user;
GRANT SELECT ON task_comments TO app_read_only_user;
GRANT SELECT ON project_assignments TO app_read_only_user;

GRANT SELECT, INSERT, UPDATE ON user_profiles TO app_write_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_folders TO app_write_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_meta TO app_write_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON task_records TO app_write_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON task_comments TO app_write_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_assignments TO app_write_user;

INSERT INTO user_profiles (username, email_address, bio_text) VALUES ('admin_user', 'admin@example.com', 'System Administrator');
INSERT INTO project_folders (folder_name, created_by) VALUES ('Root Project Folder', 1);
INSERT INTO project_meta (project_name, folder_id, budget_limit, status_code) VALUES ('Global Migration', 1, 50000.00, 'OPEN');
INSERT INTO task_records (project_id, task_summary, priority_level) VALUES (1, 'Initial Database Setup', 5);
INSERT INTO task_comments (task_id, author_user_id, comment_body) VALUES (1, 1, 'Starting the database migration process.');
INSERT INTO project_assignments (user_id, project_id, role_name) VALUES (1, 1, 'Lead Architect');

INSERT INTO user_profiles (username, email_address, bio_text) VALUES ('dev_user_01', 'dev01@example.com', 'Junior Developer');
INSERT INTO user_profiles (username, email_address, bio_text) VALUES ('dev_user_02', 'dev02@example.com', 'Senior Developer');
INSERT INTO user_profiles (username, email_address, bio_text) VALUES ('qa_tester_01', 'qa01@example.com', 'QA Specialist');

INSERT INTO project_folders (folder_name, parent_id, created_by) VALUES ('Sub-Project A', 1, 2);
INSERT INTO project_folders (folder_name, parent_id, created_by) VALUES ('Sub-Project B', 1, 3);

INSERT INTO project_meta (project_name, folder_id, budget_limit, status_code) VALUES ('Phase One Alpha', 2, 10000.00, 'IN_PROGRESS');
INSERT INTO project_meta (project_name, folder_id, budget_limit, status_code) VALUES ('Phase One Beta', 3, 15000.00, 'PLANNED');

INSERT INTO task_records (project_id, assigned_user_id, task_summary, priority_level) VALUES (2, 2, 'Build API endpoints', 3);
INSERT INTO task_records (project_id, assigned_user_id, task_summary, priority_level) VALUES (2, 3, 'Documentation drafting', 2);

INSERT INTO task_comments (task_id, author_user_id, comment_body) VALUES (2, 2, 'API implementation in progress.');
INSERT INTO task_comments (task_id, author_user_id, comment_body) VALUES (2, 3, 'Reviewing initial documentation.');

INSERT INTO project_assignments (user_id, project_id, role_name) VALUES (2, 2, 'Backend Developer');
INSERT INTO project_assignments (user_id, project_id, role_name) VALUES (3, 3, 'Technical Writer');
INSERT INTO project_assignments (user_id, project_id, role_name) VALUES (4, 2, 'Quality Assurance');

ALTER TABLE project_meta ADD COLUMN last_updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE user_profiles ADD COLUMN internal_rank INTEGER DEFAULT 0;
ALTER TABLE task_records ADD COLUMN is_archived BOOLEAN DEFAULT FALSE;
ALTER TABLE project_folders ADD COLUMN folder_color VARCHAR(10) DEFAULT '#FFFFFF';
ALTER TABLE task_comments ADD COLUMN is_pinned BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN is_primary_assignment BOOLEAN DEFAULT TRUE;

UPDATE project_meta SET last_updated_at = CURRENT_TIMESTAMP WHERE project_id = 1;
UPDATE user_profiles SET internal_rank = 10 WHERE username = 'admin_user';
UPDATE task_records SET is_archived = FALSE WHERE task_id = 1;
UPDATE project_folders SET folder_color = '#0000FF' WHERE folder_id = 1;
UPDATE task_comments SET is_pinned = TRUE WHERE comment_id = 1;
UPDATE project_assignments SET is_primary_assignment = TRUE WHERE assignment_id = 1;

INSERT INTO task_records (project_id, assigned_user_id, task_summary, priority_level) VALUES (3, 4, 'Regression testing', 4);
INSERT INTO task_comments (task_id, author_user_id, comment_body) VALUES (3, 4, 'Running first round of tests.');
INSERT INTO project_assignments (user_id, project_id, role_name) VALUES (4, 3, 'QA Lead');

ALTER TABLE project_folders ALTER COLUMN folder_name TYPE VARCHAR(500);
ALTER TABLE task_records ALTER COLUMN task_summary TYPE TEXT;
ALTER TABLE user_profiles ALTER COLUMN bio_text TYPE VARCHAR(2000);
ALTER TABLE project_assignments ALTER COLUMN role_name TYPE VARCHAR(200);
ALTER TABLE project_meta ALTER COLUMN project_name TYPE VARCHAR(500);
ALTER TABLE task_comments ALTER COLUMN comment_body TYPE TEXT;

DELETE FROM task_comments WHERE comment_id = 0;
DELETE FROM task_records WHERE task_id = 0;
DELETE FROM project_meta WHERE project_id = 0;
DELETE FROM project_folders WHERE folder_id = 0;
DELETE FROM user_profiles WHERE user_id = 0;
DELETE FROM project_assignments WHERE assignment_id = 0