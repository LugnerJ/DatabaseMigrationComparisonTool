DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS app_user;
DROP USER IF EXISTS report_user;

CREATE USER app_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER report_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username TEXT NOT NULL UNIQUE,
    email TEXT NOT NULL UNIQUE,
    full_name TEXT,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    owner_id INTEGER REFERENCES users(user_id),
    title TEXT NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    budget NUMERIC(15, 2),
    status TEXT DEFAULT 'planned'
);

CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users(user_id),
    role TEXT,
    joined_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    assigned_to INTEGER REFERENCES users(user_id),
    title TEXT NOT NULL,
    priority INTEGER DEFAULT 1,
    deadline TIMESTAMP WITH TIME ZONE,
    is_completed BOOLEAN DEFAULT FALSE
);

CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(task_id),
    user_id INTEGER REFERENCES users(user_id),
    comment_text TEXT,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(task_id),
    project_id INTEGER REFERENCES projects(project_id),
    assigned_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

INSERT INTO users (username, email, full_name) VALUES ('admin_dev', 'admin@db.org', 'Admin User');
INSERT INTO projects (owner_id, title, description, budget) VALUES (1, 'Alpha', 'Primary Project', 5000.00);

GRANT SELECT, INSERT, UPDATE ON ALL TABLES IN SCHEMA public TO app_user;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO report_user;

ALTER TABLE users ADD COLUMN last_login TIMESTAMP WITH TIME ZONE;
ALTER TABLE projects ADD COLUMN priority_level TEXT;
ALTER TABLE project_tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE task_comments ADD COLUMN is_flagged BOOLEAN DEFAULT FALSE;
ALTER TABLE project_members ADD COLUMN department TEXT;
ALTER TABLE project_assignments ADD COLUMN note TEXT;

INSERT INTO users (username, email, full_name) VALUES ('tester_one', 'test1@db.org', 'Tester One');
INSERT INTO users (username, email, full_name) VALUES ('manager_dev', 'mgr@db.org', 'Manager');
INSERT INTO projects (owner_id, title, description, budget) VALUES (2, 'Beta', 'Secondary Project', 12000.00);
INSERT INTO project_tasks (project_id, title, priority, estimated_hours) VALUES (1, 'Setup DB', 3, 10);
INSERT INTO project_tasks (project_id, title, priority, estimated_hours) VALUES (1, 'Configure Server', 2, 5);
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (1, 1, 'Initial setup started');
INSERT INTO project_members (project_id, user_id, role) VALUES (1, 1, 'Owner');
INSERT INTO project_members (project_id, user_id, role) VALUES (1, 3, 'Developer');
INSERT INTO project_assignments (task_id, project_id, note) VALUES (1, 1, 'High priority task');
INSERT INTO project_assignments (task_id, project_id, note) VALUES (2, 1, 'Standard task');

SELECT count(*) FROM users;
SELECT count(*) FROM projects;
SELECT count(*) FROM project_tasks;
SELECT count(*) FROM project_members;

ALTER TABLE users ALTER COLUMN username SET NOT NULL;
ALTER TABLE projects ALTER COLUMN title SET NOT NULL;
ALTER TABLE project_tasks ALTER COLUMN title SET NOT NULL;

INSERT INTO users (username, email, full_name) VALUES ('dev_x', 'dx@db.org', 'Dev X');
INSERT INTO users (username, email, full_name) VALUES ('dev_y', 'dy@db.org', 'Dev Y');
INSERT INTO users (username, email, full_name) VALUES ('dev_z', 'dz@db.org', 'Dev Z');

UPDATE users SET is_active = FALSE WHERE username = 'tester_one';
UPDATE projects SET status = 'active' WHERE project_id = 1;
UPDATE project_tasks SET is_completed = TRUE WHERE priority > 2;

CREATE TABLE audit_log (
    log_id SERIAL PRIMARY KEY,
    event_name TEXT,
    event_time TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

INSERT INTO audit_log (event_name) VALUES ('Initialization Complete');
INSERT INTO audit_log (event_name) VALUES ('Permissions Applied');
INSERT INTO audit_log (event_name) VALUES ('Default Users Created');
INSERT INTO audit_log (event_name) VALUES ('Schema Structure Validated');

GRANT USAGE ON ALL SEQUENCES IN SCHEMA public TO app_user;
GRANT USAGE ON ALL SEQUENCES IN SCHEMA public TO report_user;