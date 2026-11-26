DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS service_app;
DROP USER IF EXISTS read_only_user;

CREATE USER service_app WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER read_only_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(50) NOT NULL UNIQUE,
    email VARCHAR(255) NOT NULL UNIQUE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    preferences_theme VARCHAR(20) DEFAULT 'light',
    login_attempts INT DEFAULT 0
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    owner_id INT REFERENCES users(user_id),
    title VARCHAR(100) NOT NULL,
    description TEXT,
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    status VARCHAR(50) DEFAULT 'draft',
    is_public BOOLEAN DEFAULT FALSE,
    priority INT DEFAULT 1,
    version INT DEFAULT 1,
    tags TEXT[],
    last_modified TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    user_id INT REFERENCES users(user_id),
    role VARCHAR(50) DEFAULT 'viewer',
    joined_date TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_manager BOOLEAN DEFAULT FALSE
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    assigned_user_id INT REFERENCES users(user_id),
    title VARCHAR(200) NOT NULL,
    details TEXT,
    due_date TIMESTAMP WITH TIME ZONE,
    estimated_hours FLOAT,
    actual_hours FLOAT,
    completion_percentage INT DEFAULT 0,
    severity VARCHAR(20),
    is_archived BOOLEAN DEFAULT FALSE
);

GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO service_app;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO service_app;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO read_only_user;

INSERT INTO users (username, email, preferences_theme) VALUES ('admin', 'admin@sys.local', 'dark');
INSERT INTO users (username, email, preferences_theme) VALUES ('dev_user', 'dev@sys.local', 'light');

INSERT INTO projects (owner_id, title, description, budget, tags) VALUES (1, 'Cloud Migration', 'Migrate on-prem servers to AWS', 50000.00, ARRAY['cloud', 'aws', 'migration']);
INSERT INTO projects (owner_id, title, description, budget, tags) VALUES (1, 'Data Analytics', 'Build dashboard for quarterly reports', 25000.00, ARRAY['analytics', 'bi', 'sql']);

INSERT INTO project_members (project_id, user_id, role, is_manager) VALUES (1, 2, 'developer', TRUE);
INSERT INTO project_members (project_id, user_id, role, is_manager) VALUES (2, 2, 'analyst', FALSE);

INSERT INTO project_tasks (project_id, assigned_user_id, title, details, estimated_hours, severity) VALUES (1, 2, 'Audit AWS resources', 'Perform initial scan of existing infrastructure', 12.5, 'high');
INSERT INTO project_tasks (project_id, assigned_user_id, title, details, estimated_hours, severity) VALUES (1, 2, 'Set up IAM roles', 'Define roles for migration service accounts', 8.0, 'medium');
INSERT INTO project_tasks (project_id, assigned_user_id, title, details, estimated_hours, severity) VALUES (2, 1, 'Refactor ETL pipelines', 'Optimize data loading scripts', 40.0, 'high');

UPDATE projects SET status = 'active' WHERE title = 'Cloud Migration';
UPDATE users SET login_attempts = 1 WHERE username = 'dev_user';
UPDATE project_tasks SET completion_percentage = 25 WHERE severity = 'high';

ALTER TABLE projects ADD COLUMN IF NOT EXISTS archived BOOLEAN DEFAULT FALSE;
ALTER TABLE users ADD COLUMN IF NOT EXISTS last_login TIMESTAMP WITH TIME ZONE;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS created_by_admin BOOLEAN DEFAULT FALSE;

CREATE INDEX idx_project_owner ON projects(owner_id);
CREATE INDEX idx_task_project ON project_tasks(project_id);
CREATE INDEX idx_member_user ON project_members(user_id);

INSERT INTO users (username, email) VALUES ('temp_user_1', 't1@test.com');
INSERT INTO users (username, email) VALUES ('temp_user_2', 't2@test.com');
INSERT INTO users (username, email) VALUES ('temp_user_3', 't3@test.com');
INSERT INTO users (username, email) VALUES ('temp_user_4', 't4@test.com');
INSERT INTO users (username, email) VALUES ('temp_user_5', 't5@test.com');
INSERT INTO users (username, email) VALUES ('temp_user_6', 't6@test.com');
INSERT INTO users (username, email) VALUES ('temp_user_7', 't7@test.com');
INSERT INTO users (username, email) VALUES ('temp_user_8', 't8@test.com');
INSERT INTO users (username, email) VALUES ('temp_user_9', 't9@test.com');
INSERT INTO users (username, email) VALUES ('temp_user_10', 't10@test.com');

UPDATE projects SET priority = 2 WHERE budget > 30000;
UPDATE projects SET priority = 3 WHERE budget > 40000;

DELETE FROM project_tasks WHERE estimated_hours < 1.0;

INSERT INTO project_members (project_id, user_id, role) SELECT 1, user_id, 'intern' FROM users WHERE username LIKE 'temp_user%';

ANALYZE users;
ANALYZE projects;
ANALYZE project_tasks;
ANALYZE project_members