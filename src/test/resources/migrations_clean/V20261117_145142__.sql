DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS app_user_read;
DROP USER IF EXISTS app_user_write;

CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username TEXT NOT NULL UNIQUE,
    email TEXT NOT NULL UNIQUE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    role_level INTEGER DEFAULT 1,
    last_login TIMESTAMP WITH TIME ZONE,
    department TEXT
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    owner_id INTEGER REFERENCES users(user_id),
    title TEXT NOT NULL,
    description TEXT,
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    priority INTEGER,
    status TEXT
);

CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users(user_id),
    joined_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    role_name TEXT,
    permission_mask INTEGER
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    assigned_to INTEGER REFERENCES users(user_id),
    task_name TEXT NOT NULL,
    task_details TEXT,
    deadline TIMESTAMP WITH TIME ZONE,
    completed BOOLEAN DEFAULT FALSE,
    estimated_hours INTEGER,
    actual_hours INTEGER,
    difficulty_rating INTEGER
);

CREATE USER app_user_read WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_user_write WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT ON users TO app_user_read;
GRANT SELECT ON projects TO app_user_read;
GRANT SELECT ON project_members TO app_user_read;
GRANT SELECT ON project_tasks TO app_user_read;

GRANT SELECT, INSERT, UPDATE, DELETE ON users TO app_user_write;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO app_user_write;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_members TO app_user_write;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO app_user_write;

INSERT INTO users (username, email, role_level, department) VALUES ('admin', 'admin@sys.com', 10, 'IT');
INSERT INTO projects (title, description, budget, status) VALUES ('Migration Alpha', 'Initial database setup', 50000.00, 'IN_PROGRESS');
INSERT INTO projects (title, description, budget, status) VALUES ('Migration Beta', 'Schema enhancement', 75000.00, 'PLANNING');
INSERT INTO project_tasks (task_name, task_details, difficulty_rating) VALUES ('Setup Tables', 'Define schema structures', 5);
INSERT INTO project_tasks (task_name, task_details, difficulty_rating) VALUES ('Create Users', 'Define access control', 3);
INSERT INTO project_tasks (task_name, task_details, difficulty_rating) VALUES ('Grant Privileges', 'Set up ACLs', 2);

ALTER TABLE users ADD COLUMN bio TEXT;
ALTER TABLE users ADD COLUMN phone_number TEXT;
ALTER TABLE users ADD COLUMN preferences TEXT;
ALTER TABLE users ADD COLUMN timezone TEXT;
ALTER TABLE users ADD COLUMN avatar_url TEXT;
ALTER TABLE projects ADD COLUMN is_archived BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN category TEXT;
ALTER TABLE projects ADD COLUMN tags TEXT;
ALTER TABLE projects ADD COLUMN client_name TEXT;
ALTER TABLE projects ADD COLUMN version_number INTEGER DEFAULT 1;
ALTER TABLE project_tasks ADD COLUMN priority_label TEXT;
ALTER TABLE project_tasks ADD COLUMN is_blocking BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN progress_percentage INTEGER;
ALTER TABLE project_tasks ADD COLUMN review_status TEXT;
ALTER TABLE project_tasks ADD COLUMN sprint_id INTEGER;

INSERT INTO users (username, email, role_level, department) VALUES ('user_a', 'a@sys.com', 1, 'ENG');
INSERT INTO users (username, email, role_level, department) VALUES ('user_b', 'b@sys.com', 1, 'ENG');
INSERT INTO users (username, email, role_level, department) VALUES ('user_c', 'c@sys.com', 1, 'MKT');
INSERT INTO users (username, email, role_level, department) VALUES ('user_d', 'd@sys.com', 1, 'SALES');
INSERT INTO users (username, email, role_level, department) VALUES ('user_e', 'e@sys.com', 1, 'OPS');

UPDATE users SET department = 'DEV' WHERE department = 'ENG';
UPDATE projects SET status = 'COMPLETED' WHERE budget < 60000;
UPDATE project_tasks SET completed = TRUE WHERE difficulty_rating < 3;

ALTER TABLE users RENAME COLUMN preferences TO user_settings;
ALTER TABLE projects RENAME COLUMN category TO project_type;
ALTER TABLE project_tasks RENAME COLUMN review_status TO quality_audit;

INSERT INTO project_members (project_id, user_id, role_name) SELECT 1, user_id, 'CONTRIBUTOR' FROM users WHERE username IN ('user_a', 'user_b');
INSERT INTO project_members (project_id, user_id, role_name) SELECT 2, user_id, 'LEAD' FROM users WHERE username = 'user_c';

CREATE INDEX idx_users_username ON users(username);
CREATE INDEX idx_projects_status ON projects(status);
CREATE INDEX idx_tasks_project ON project_tasks(project_id);
CREATE INDEX idx_tasks_assigned ON project_tasks(assigned_to);

ALTER TABLE users ADD COLUMN last_updated TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE projects ADD COLUMN created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE project_tasks ADD COLUMN created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP;

UPDATE users SET last_updated = CURRENT_TIMESTAMP;
UPDATE projects SET created_at = CURRENT_TIMESTAMP;
UPDATE project_tasks SET created_at = CURRENT_TIMESTAMP;