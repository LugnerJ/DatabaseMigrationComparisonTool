DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS task_assignments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users_profiles;
DROP USER IF EXISTS service_app;
DROP USER IF EXISTS report_reader;

CREATE USER service_app WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER report_reader WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE users_profiles (
    id SERIAL PRIMARY KEY,
    username VARCHAR(255) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    last_login TIMESTAMP WITH TIME ZONE,
    meta_info TEXT
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    description TEXT,
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    status VARCHAR(50),
    owner_id INTEGER REFERENCES users_profiles(id)
);

CREATE TABLE tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    title VARCHAR(255) NOT NULL,
    priority INTEGER,
    due_date TIMESTAMP WITH TIME ZONE,
    is_completed BOOLEAN DEFAULT FALSE,
    complexity_score INTEGER,
    notes TEXT
);

CREATE TABLE project_members (
    id SERIAL PRIMARY KEY,
    user_id INTEGER REFERENCES users_profiles(id),
    project_id INTEGER REFERENCES projects(id),
    role VARCHAR(100),
    joined_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE task_assignments (
    id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(id),
    user_id INTEGER REFERENCES users_profiles(id),
    assigned_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

GRANT SELECT, INSERT, UPDATE, DELETE ON users_profiles TO service_app;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO service_app;
GRANT SELECT, INSERT, UPDATE, DELETE ON tasks TO service_app;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_members TO service_app;
GRANT SELECT, INSERT, UPDATE, DELETE ON task_assignments TO service_app;

GRANT SELECT ON users_profiles TO report_reader;
GRANT SELECT ON projects TO report_reader;
GRANT SELECT ON tasks TO report_reader;
GRANT SELECT ON project_members TO report_reader;
GRANT SELECT ON task_assignments TO report_reader;

INSERT INTO users_profiles (username, email) VALUES ('admin', 'admin@system.local');
INSERT INTO projects (name, description, budget) VALUES ('Migration Project', 'Database schema refactoring', 50000.00);
INSERT INTO tasks (title, priority, complexity_score) VALUES ('Initial Setup', 1, 5);

ALTER TABLE users_profiles ADD COLUMN IF NOT EXISTS nickname VARCHAR(100);
ALTER TABLE users_profiles ADD COLUMN IF NOT EXISTS phone_number VARCHAR(50);
ALTER TABLE users_profiles ADD COLUMN IF NOT EXISTS department VARCHAR(100);
ALTER TABLE projects ADD COLUMN IF NOT EXISTS internal_code VARCHAR(20);
ALTER TABLE projects ADD COLUMN IF NOT EXISTS priority_level INTEGER;
ALTER TABLE projects ADD COLUMN IF NOT EXISTS manager_name VARCHAR(255);
ALTER TABLE tasks ADD COLUMN IF NOT EXISTS category VARCHAR(100);
ALTER TABLE tasks ADD COLUMN IF NOT EXISTS estimated_hours INTEGER;
ALTER TABLE tasks ADD COLUMN IF NOT EXISTS actual_hours INTEGER;
ALTER TABLE project_members ADD COLUMN IF NOT EXISTS access_level INTEGER;
ALTER TABLE project_members ADD COLUMN IF NOT EXISTS is_remote BOOLEAN;
ALTER TABLE project_members ADD COLUMN IF NOT EXISTS region VARCHAR(50);
ALTER TABLE task_assignments ADD COLUMN IF NOT EXISTS hours_worked NUMERIC(10, 2);
ALTER TABLE task_assignments ADD COLUMN IF NOT EXISTS review_status VARCHAR(50);
ALTER TABLE task_assignments ADD COLUMN IF NOT EXISTS manager_approval BOOLEAN;

CREATE INDEX idx_users_username ON users_profiles(username);
CREATE INDEX idx_projects_name ON projects(name);
CREATE INDEX idx_tasks_project ON tasks(project_id);
CREATE INDEX idx_task_assignments_user ON task_assignments(user_id);
CREATE INDEX idx_project_members_user ON project_members(user_id);

ALTER TABLE users_profiles ALTER COLUMN is_active SET DEFAULT TRUE;
ALTER TABLE tasks ALTER COLUMN is_completed SET DEFAULT FALSE;
ALTER TABLE projects ALTER COLUMN budget SET DEFAULT 0.00;

INSERT INTO users_profiles (username, email, nickname, phone_number, department) VALUES ('dev_user', 'dev@system.local', 'coder', '123456789', 'Engineering');
INSERT INTO projects (name, description, budget, internal_code, priority_level) VALUES ('Alpha', 'Legacy update', 1000.00, 'A-001', 1);
INSERT INTO tasks (title, priority, complexity_score, category) VALUES ('Refactor', 2, 8, 'Backend');

UPDATE users_profiles SET meta_info = 'Extended record' WHERE username = 'admin';
UPDATE projects SET manager_name = 'John Doe' WHERE name = 'Migration Project';
UPDATE tasks SET notes = 'Urgent' WHERE priority = 1;

COMMIT;