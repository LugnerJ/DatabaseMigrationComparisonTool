DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS project_teams;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS app_admin;
DROP USER IF EXISTS app_read_only;

CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(100) UNIQUE NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    account_locked BOOLEAN DEFAULT FALSE,
    failed_login_attempts INT DEFAULT 0,
    last_login TIMESTAMP WITH TIME ZONE,
    bio TEXT,
    preferences_theme VARCHAR(50) DEFAULT 'light',
    locale VARCHAR(10) DEFAULT 'en-US'
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    description TEXT,
    owner_id INT REFERENCES users(user_id),
    start_date DATE,
    end_date DATE,
    budget NUMERIC(15, 2),
    status VARCHAR(50) DEFAULT 'planned',
    priority INT DEFAULT 1,
    is_public BOOLEAN DEFAULT FALSE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_teams (
    team_id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    team_name VARCHAR(255) NOT NULL,
    department VARCHAR(100),
    established_at DATE
);

CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    team_id INT REFERENCES project_teams(team_id),
    user_id INT REFERENCES users(user_id),
    role_title VARCHAR(100),
    joined_date DATE DEFAULT CURRENT_DATE
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    task_title VARCHAR(255) NOT NULL,
    assigned_to INT REFERENCES users(user_id),
    due_date TIMESTAMP WITH TIME ZONE,
    completed BOOLEAN DEFAULT FALSE,
    effort_estimate INT,
    tags TEXT[],
    category VARCHAR(50)
);

CREATE USER app_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_read_only WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO app_admin;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO app_admin;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO app_read_only;

ALTER TABLE users ADD COLUMN last_updated TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE users ADD COLUMN external_id UUID;
ALTER TABLE projects ADD COLUMN version_number INT DEFAULT 1;
ALTER TABLE projects ADD COLUMN organization_unit VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN priority_level INT DEFAULT 5;
ALTER TABLE project_tasks ADD COLUMN dependency_task_id INT;

INSERT INTO users (username, email, bio) VALUES ('admin_user', 'admin@internal.local', 'Primary system administrator');
INSERT INTO projects (project_name, owner_id, budget) VALUES ('Migration Project', 1, 50000.00);

INSERT INTO project_teams (project_id, team_name) VALUES (1, 'Engineering Core');
INSERT INTO project_members (team_id, user_id, role_title) VALUES (1, 1, 'Lead Architect');
INSERT INTO project_tasks (project_id, task_title, assigned_to) VALUES (1, 'Schema Design', 1);

UPDATE users SET bio = 'Senior Admin with 10 years experience' WHERE username = 'admin_user';
UPDATE projects SET status = 'active' WHERE project_name = 'Migration Project';
UPDATE project_tasks SET effort_estimate = 40 WHERE task_title = 'Schema Design';

DELETE FROM project_tasks WHERE effort_estimate < 0;

INSERT INTO users (username, email) VALUES ('dev_user_1', 'dev1@internal.local');
INSERT INTO users (username, email) VALUES ('dev_user_2', 'dev2@internal.local');
INSERT INTO users (username, email) VALUES ('dev_user_3', 'dev3@internal.local');
INSERT INTO users (username, email) VALUES ('dev_user_4', 'dev4@internal.local');
INSERT INTO users (username, email) VALUES ('dev_user_5', 'dev5@internal.local');

INSERT INTO project_tasks (project_id, task_title) VALUES (1, 'Task A');
INSERT INTO project_tasks (project_id, task_title) VALUES (1, 'Task B');
INSERT INTO project_tasks (project_id, task_title) VALUES (1, 'Task C');
INSERT INTO project_tasks (project_id, task_title) VALUES (1, 'Task D');
INSERT INTO project_tasks (project_id, task_title) VALUES (1, 'Task E');

ALTER TABLE projects ADD COLUMN secret_key TEXT;
ALTER TABLE project_teams ADD COLUMN contact_email VARCHAR(255);
ALTER TABLE users ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN is_flagged BOOLEAN DEFAULT FALSE;

UPDATE users SET phone_number = '555-0101' WHERE username = 'admin_user';
UPDATE projects SET secret_key = 'x-secret-123' WHERE project_name = 'Migration Project';
UPDATE project_teams SET contact_email = 'eng@internal.local' WHERE team_name = 'Engineering Core';

INSERT INTO users (username, email) VALUES ('temp_user', 'temp@temp.local');
DELETE FROM users WHERE username = 'temp_user';

ALTER TABLE users ADD COLUMN temp_col INT;
ALTER TABLE users DROP COLUMN temp_col;

UPDATE project_tasks SET is_flagged = TRUE WHERE task_title = 'Task A';
UPDATE project_tasks SET is_flagged = TRUE WHERE task_title = 'Task B';

SELECT * FROM users;
SELECT * FROM projects;
SELECT * FROM project_teams;
SELECT * FROM project_members;
SELECT * FROM project_tasks;