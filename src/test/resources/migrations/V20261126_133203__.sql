DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS staff_member;

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER staff_member WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username TEXT NOT NULL UNIQUE,
    email TEXT NOT NULL UNIQUE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    role_name TEXT DEFAULT 'staff'
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    name TEXT NOT NULL,
    description TEXT,
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    status TEXT DEFAULT 'planned'
);

CREATE TABLE project_members (
    membership_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users(user_id),
    assigned_role TEXT,
    joined_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title TEXT NOT NULL,
    priority INTEGER DEFAULT 1,
    due_date DATE,
    estimated_hours INTEGER
);

CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(task_id),
    author_id INTEGER REFERENCES users(user_id),
    comment_text TEXT,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(task_id),
    user_id INTEGER REFERENCES users(user_id),
    assigned_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

INSERT INTO users (username, email, role_name) VALUES ('admin_user', 'admin@example.com', 'admin');
INSERT INTO users (username, email, role_name) VALUES ('dev_user', 'dev@example.com', 'developer');
INSERT INTO projects (name, description, budget) VALUES ('Migration Alpha', 'Database Refactoring', 50000.00);
INSERT INTO project_tasks (project_id, title, priority, estimated_hours) VALUES (1, 'Schema Design', 3, 40);
INSERT INTO task_comments (task_id, author_id, comment_text) VALUES (1, 1, 'Initial phase started.');

GRANT SELECT ON users TO staff_member;
GRANT SELECT, INSERT ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO project_manager;
GRANT SELECT, INSERT ON task_comments TO staff_member;
GRANT ALL PRIVILEGES ON project_assignments TO project_manager;

ALTER TABLE users ADD COLUMN last_login_ip TEXT;
ALTER TABLE users ADD COLUMN internal_code INTEGER;
ALTER TABLE projects ADD COLUMN priority_level INTEGER;
ALTER TABLE projects ADD COLUMN manager_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN is_completed BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN category TEXT;
ALTER TABLE task_comments ADD COLUMN visibility_level TEXT;
ALTER TABLE task_comments ADD COLUMN reaction_code INTEGER;
ALTER TABLE project_assignments ADD COLUMN hours_logged INTEGER;
ALTER TABLE project_assignments ADD COLUMN note TEXT;

INSERT INTO users (username, email, role_name) VALUES ('test1', 'test1@test.com', 'guest');
INSERT INTO users (username, email, role_name) VALUES ('test2', 'test2@test.com', 'guest');
INSERT INTO users (username, email, role_name) VALUES ('test3', 'test3@test.com', 'guest');
INSERT INTO users (username, email, role_name) VALUES ('test4', 'test4@test.com', 'guest');
INSERT INTO users (username, email, role_name) VALUES ('test5', 'test5@test.com', 'guest');
INSERT INTO users (username, email, role_name) VALUES ('test6', 'test6@test.com', 'guest');
INSERT INTO users (username, email, role_name) VALUES ('test7', 'test7@test.com', 'guest');
INSERT INTO users (username, email, role_name) VALUES ('test8', 'test8@test.com', 'guest');
INSERT INTO users (username, email, role_name) VALUES ('test9', 'test9@test.com', 'guest');
INSERT INTO users (username, email, role_name) VALUES ('test10', 'test10@test.com', 'guest');

INSERT INTO projects (name, description, budget) VALUES ('Alpha', 'Desc', 100);
INSERT INTO projects (name, description, budget) VALUES ('Beta', 'Desc', 200);
INSERT INTO projects (name, description, budget) VALUES ('Gamma', 'Desc', 300);
INSERT INTO projects (name, description, budget) VALUES ('Delta', 'Desc', 400);
INSERT INTO projects (name, description, budget) VALUES ('Epsilon', 'Desc', 500);

UPDATE users SET internal_code = 100 WHERE user_id = 1;
UPDATE users SET internal_code = 101 WHERE user_id = 2;
UPDATE users SET internal_code = 102 WHERE user_id = 3;
UPDATE projects SET manager_id = 1 WHERE project_id = 1;
UPDATE projects SET manager_id = 2 WHERE project_id = 2;
UPDATE project_tasks SET is_completed = FALSE WHERE task_id = 1;
UPDATE task_comments SET visibility_level = 'public' WHERE comment_id = 1;
UPDATE project_assignments SET hours_logged = 5 WHERE assignment_id = 1;

CREATE TABLE audit_log (log_id SERIAL PRIMARY KEY, entry TEXT);
CREATE TABLE system_meta (key TEXT PRIMARY KEY, value TEXT);
CREATE TABLE app_config (id SERIAL PRIMARY KEY, name TEXT, val TEXT);
CREATE TABLE temp_data (id SERIAL PRIMARY KEY, data TEXT);
CREATE TABLE reference_codes (id SERIAL PRIMARY KEY, code TEXT);
CREATE TABLE security_tokens (id SERIAL PRIMARY KEY, token TEXT);
CREATE TABLE file_references (id SERIAL PRIMARY KEY, path TEXT);
CREATE TABLE user_preferences (id SERIAL PRIMARY KEY, pref TEXT);
CREATE TABLE task_history (id SERIAL PRIMARY KEY, old_val TEXT);
CREATE TABLE project_milestones (id SERIAL PRIMARY KEY, title TEXT);

INSERT INTO system_meta VALUES ('version', '1.0');
INSERT INTO app_config (name, val) VALUES ('theme', 'dark');
INSERT INTO reference_codes (code) VALUES ('RC001');
INSERT INTO project_milestones (title) VALUES ('Phase 1');
INSERT INTO audit_log (entry) VALUES ('Migration initialized');

ALTER TABLE projects ADD COLUMN dept_id INTEGER;
ALTER TABLE projects ADD COLUMN region TEXT;
ALTER TABLE projects ADD COLUMN encryption_key TEXT;
ALTER TABLE project_tasks ADD COLUMN sub_task_count INTEGER;
ALTER TABLE task_comments ADD COLUMN edited_at TIMESTAMP WITH TIME ZONE;
ALTER TABLE users ADD COLUMN profile_blob TEXT;
ALTER TABLE project_assignments ADD COLUMN verification_status TEXT;
ALTER TABLE project_members ADD COLUMN security_clearance TEXT;
ALTER TABLE users ADD COLUMN phone_number TEXT;
ALTER TABLE users ADD COLUMN address TEXT;

GRANT SELECT, INSERT, UPDATE, DELETE ON audit_log TO project_manager;
GRANT SELECT ON system_meta TO staff_member;
GRANT SELECT ON reference_codes TO staff_member;
GRANT SELECT, INSERT ON project_milestones TO project_manager;
GRANT SELECT ON app_config TO staff_member;