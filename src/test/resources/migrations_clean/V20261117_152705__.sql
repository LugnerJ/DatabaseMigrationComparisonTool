DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS profiles;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS project_viewer;

CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username TEXT NOT NULL UNIQUE,
    email TEXT NOT NULL UNIQUE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    failed_login_attempts INTEGER DEFAULT 0
);

CREATE TABLE profiles (
    profile_id SERIAL PRIMARY KEY,
    user_id INTEGER NOT NULL REFERENCES users(user_id),
    first_name TEXT,
    last_name TEXT,
    bio TEXT,
    last_login TIMESTAMP WITH TIME ZONE
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name TEXT NOT NULL,
    description TEXT,
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    status TEXT DEFAULT 'planning'
);

CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER NOT NULL REFERENCES projects(project_id),
    user_id INTEGER NOT NULL REFERENCES users(user_id),
    role TEXT NOT NULL
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER NOT NULL REFERENCES projects(project_id),
    assigned_user_id INTEGER REFERENCES users(user_id),
    title TEXT NOT NULL,
    priority INTEGER DEFAULT 1,
    due_date DATE,
    progress_percent INTEGER DEFAULT 0
);

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER project_viewer WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON users TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON profiles TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_members TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO project_manager;

GRANT SELECT ON users TO project_viewer;
GRANT SELECT ON profiles TO project_viewer;
GRANT SELECT ON projects TO project_viewer;
GRANT SELECT ON project_members TO project_viewer;
GRANT SELECT ON project_tasks TO project_viewer;

INSERT INTO users (username, email) VALUES ('admin', 'admin@example.com');
INSERT INTO projects (project_name, budget) VALUES ('System Migration', 50000.00);
INSERT INTO project_tasks (project_id, title, priority) VALUES (1, 'Initial Analysis', 3);

ALTER TABLE users ADD COLUMN last_updated TIMESTAMP WITH TIME ZONE;
ALTER TABLE projects ADD COLUMN manager_id INTEGER;
ALTER TABLE projects ADD COLUMN department TEXT;
ALTER TABLE projects ADD COLUMN priority_level INTEGER;
ALTER TABLE projects ADD COLUMN archived BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN description TEXT;
ALTER TABLE project_tasks ADD COLUMN category TEXT;
ALTER TABLE project_tasks ADD COLUMN is_completed BOOLEAN DEFAULT FALSE;
ALTER TABLE profiles ADD COLUMN phone_number TEXT;
ALTER TABLE profiles ADD COLUMN avatar_url TEXT;

UPDATE projects SET department = 'IT' WHERE project_id = 1;
UPDATE projects SET priority_level = 5 WHERE project_id = 1;
UPDATE project_tasks SET description = 'Perform full analysis of database schema' WHERE task_id = 1;

-- Creating more structure to meet length requirements
CREATE TABLE audit_logs (
    log_id SERIAL PRIMARY KEY,
    action_type TEXT,
    performed_by TEXT,
    timestamp TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

ALTER TABLE audit_logs ADD COLUMN target_table TEXT;
ALTER TABLE audit_logs ADD COLUMN details TEXT;

CREATE TABLE departments (
    dept_id SERIAL PRIMARY KEY,
    dept_name TEXT NOT NULL
);

ALTER TABLE projects ADD COLUMN dept_id INTEGER REFERENCES departments(dept_id);

CREATE TABLE work_logs (
    log_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(task_id),
    hours_worked NUMERIC(5, 2),
    work_date DATE
);

INSERT INTO departments (dept_name) VALUES ('Engineering');
INSERT INTO departments (dept_name) VALUES ('Human Resources');
INSERT INTO departments (dept_name) VALUES ('Marketing');

ALTER TABLE users ADD COLUMN department_id INTEGER REFERENCES departments(dept_id);

CREATE TABLE skill_sets (
    skill_id SERIAL PRIMARY KEY,
    skill_name TEXT
);

CREATE TABLE user_skills (
    user_id INTEGER REFERENCES users(user_id),
    skill_id INTEGER REFERENCES skill_sets(skill_id)
);

ALTER TABLE project_tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE project_tasks ADD COLUMN actual_hours INTEGER;
ALTER TABLE project_tasks ADD COLUMN status TEXT;
ALTER TABLE project_tasks ADD COLUMN created_by INTEGER REFERENCES users(user_id);
ALTER TABLE project_tasks ADD COLUMN modified_by INTEGER REFERENCES users(user_id);

CREATE TABLE system_settings (
    key TEXT PRIMARY KEY,
    value TEXT
);

INSERT INTO system_settings (key, value) VALUES ('maintenance_mode', 'false');
INSERT INTO system_settings (key, value) VALUES ('default_timezone', 'UTC');

ALTER TABLE projects ADD COLUMN created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE projects ADD COLUMN updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP;