DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users_profiles;
DROP TABLE IF EXISTS users_auth;
DROP USER IF EXISTS service_app_user;
DROP USER IF EXISTS reporting_analyst;

CREATE TABLE users_auth (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(128) NOT NULL UNIQUE,
    password_hash VARCHAR(256) NOT NULL,
    account_status VARCHAR(32) DEFAULT 'active',
    last_login TIMESTAMP WITHOUT TIME ZONE,
    created_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE users_profiles (
    profile_id SERIAL PRIMARY KEY,
    user_id INTEGER NOT NULL REFERENCES users_auth(user_id),
    first_name VARCHAR(128),
    last_name VARCHAR(128),
    email_address VARCHAR(256),
    phone_number VARCHAR(64),
    bio_text TEXT,
    department_code VARCHAR(16),
    updated_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(256) NOT NULL,
    project_code VARCHAR(32) NOT NULL UNIQUE,
    start_date DATE,
    end_date DATE,
    budget_amount NUMERIC(15, 2),
    is_active BOOLEAN DEFAULT TRUE,
    created_by INTEGER REFERENCES users_auth(user_id)
);

CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER NOT NULL REFERENCES projects(project_id),
    user_id INTEGER NOT NULL REFERENCES users_auth(user_id),
    role_level VARCHAR(64),
    joined_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER NOT NULL REFERENCES projects(project_id),
    assigned_to INTEGER REFERENCES users_auth(user_id),
    task_title VARCHAR(256) NOT NULL,
    priority_level INTEGER DEFAULT 1,
    due_date TIMESTAMP WITHOUT TIME ZONE,
    status_code VARCHAR(32) DEFAULT 'pending',
    estimated_hours INTEGER
);

CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER NOT NULL REFERENCES project_tasks(task_id),
    author_id INTEGER REFERENCES users_auth(user_id),
    comment_body TEXT,
    created_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER NOT NULL REFERENCES projects(project_id),
    worker_id INTEGER NOT NULL REFERENCES users_auth(user_id),
    assignment_start TIMESTAMP WITHOUT TIME ZONE,
    assignment_end TIMESTAMP WITHOUT TIME ZONE,
    allocation_percentage INTEGER
);

CREATE USER service_app_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER reporting_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE users_auth TO service_app_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE users_profiles TO service_app_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE projects TO service_app_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE project_members TO service_app_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE project_tasks TO service_app_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE task_comments TO service_app_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE project_assignments TO service_app_user;

GRANT SELECT ON TABLE users_auth TO reporting_analyst;
GRANT SELECT ON TABLE users_profiles TO reporting_analyst;
GRANT SELECT ON TABLE projects TO reporting_analyst;
GRANT SELECT ON TABLE project_members TO reporting_analyst;
GRANT SELECT ON TABLE project_tasks TO reporting_analyst;
GRANT SELECT ON TABLE task_comments TO reporting_analyst;
GRANT SELECT ON TABLE project_assignments TO reporting_analyst;

ALTER TABLE users_profiles ADD COLUMN internal_note TEXT;
ALTER TABLE projects ADD COLUMN priority_score INTEGER DEFAULT 0;
ALTER TABLE project_tasks ADD COLUMN difficulty_index INTEGER DEFAULT 1;
ALTER TABLE task_comments ADD COLUMN is_flagged BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN approved_by INTEGER;

INSERT INTO users_auth (username, password_hash) VALUES ('admin_sys', 'hash123');
INSERT INTO projects (project_name, project_code) VALUES ('Global Migration', 'GM_001');

INSERT INTO users_profiles (user_id, first_name) SELECT user_id, 'System' FROM users_auth WHERE username = 'admin_sys';

INSERT INTO project_tasks (project_id, task_title) VALUES (1, 'Database Refactor');
INSERT INTO task_comments (task_id, comment_body) VALUES (1, 'Initial migration setup completed.');
INSERT INTO project_assignments (project_id, worker_id) VALUES (1, 1);
INSERT INTO project_members (project_id, user_id) VALUES (1, 1);

UPDATE projects SET budget_amount = 50000.00 WHERE project_code = 'GM_001';
UPDATE project_tasks SET status_code = 'in_progress' WHERE task_title = 'Database Refactor';
UPDATE users_profiles SET email_address = 'admin@example.com' WHERE first_name = 'System';
UPDATE project_assignments SET allocation_percentage = 100 WHERE project_id = 1;
UPDATE project_tasks SET estimated_hours = 40 WHERE status_code = 'in_progress';
UPDATE projects SET priority_score = 10 WHERE project_name = 'Global Migration';

INSERT INTO users_auth (username, password_hash) VALUES ('guest_user', 'hash456');
INSERT INTO users_profiles (user_id, first_name) VALUES (2, 'Guest');
INSERT INTO project_members (project_id, user_id) VALUES (1, 2);
INSERT INTO project_tasks (project_id, task_title, assigned_to) VALUES (1, 'Review Code', 2);
INSERT INTO task_comments (task_id, author_id, comment_body) VALUES (1, 2, 'Starting review process now.');
UPDATE project_tasks SET priority_level = 2 WHERE task_title = 'Review Code';
UPDATE task_comments SET is_flagged = FALSE WHERE author_id = 2;
UPDATE project_assignments SET approved_by = 1 WHERE worker_id = 2;
INSERT INTO projects (project_name, project_code) VALUES ('Support Portal', 'SP_001');
INSERT INTO project_tasks (project_id, task_title) VALUES (2, 'Basic Auth Implementation');
INSERT INTO project_assignments (project_id, worker_id) VALUES (2, 2);
UPDATE projects SET budget_amount = 15000.00 WHERE project_code = 'SP_001';
UPDATE project_tasks SET estimated_hours = 20 WHERE project_id = 2;
UPDATE project_members SET role_level = 'lead' WHERE user_id = 1;
UPDATE project_members SET role_level = 'contributor' WHERE user_id = 2;
INSERT INTO task_comments (task_id, author_id, comment_body) VALUES (2, 1, 'Review pending.');
UPDATE task_comments SET is_flagged = TRUE WHERE comment_id = 2;
UPDATE users_profiles SET department_code = 'IT' WHERE first_name = 'System';
UPDATE users_profiles SET department_code = 'HR' WHERE first_name = 'Guest';
UPDATE project_tasks SET difficulty_index = 5 WHERE task_title = 'Database Refactor';
UPDATE project_tasks SET difficulty_index = 3 WHERE task_title = 'Basic Auth Implementation'