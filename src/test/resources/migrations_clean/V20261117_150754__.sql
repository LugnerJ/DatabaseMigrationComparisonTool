DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users_auth;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS developer_user;
DROP USER IF EXISTS analyst_user;

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name TEXT NOT NULL,
    description TEXT,
    budget NUMERIC(15, 2),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE users_auth (
    id SERIAL PRIMARY KEY,
    username TEXT UNIQUE NOT NULL,
    email TEXT UNIQUE NOT NULL,
    password_hash TEXT NOT NULL,
    department_id INTEGER REFERENCES departments(id),
    is_active BOOLEAN DEFAULT TRUE,
    role_level INTEGER DEFAULT 1,
    last_login TIMESTAMP WITH TIME ZONE,
    registration_date DATE DEFAULT CURRENT_DATE,
    bio TEXT
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    title TEXT NOT NULL,
    owner_id INTEGER REFERENCES users_auth(id),
    status TEXT DEFAULT 'pending',
    start_date DATE,
    end_date DATE,
    estimated_hours INTEGER,
    priority INTEGER,
    tags TEXT[],
    meta_data TEXT
);

CREATE TABLE project_members (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    user_id INTEGER REFERENCES users_auth(id),
    access_level TEXT,
    joined_date TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_lead BOOLEAN DEFAULT FALSE
);

CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    title TEXT NOT NULL,
    description TEXT,
    assigned_to INTEGER REFERENCES users_auth(id),
    due_date TIMESTAMP WITH TIME ZONE,
    status TEXT,
    complexity_score INTEGER,
    is_blocked BOOLEAN DEFAULT FALSE,
    completion_percentage INTEGER
);

CREATE TABLE task_comments (
    id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(id),
    user_id INTEGER REFERENCES users_auth(id),
    comment_text TEXT,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_edited BOOLEAN DEFAULT FALSE
);

CREATE TABLE project_assignments (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    task_id INTEGER REFERENCES project_tasks(id),
    assigned_date DATE DEFAULT CURRENT_DATE,
    notes TEXT,
    priority_level TEXT
);

CREATE USER developer_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER analyst_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO developer_user;
GRANT SELECT, INSERT, UPDATE ON users_auth TO developer_user;
GRANT SELECT, INSERT, UPDATE ON projects TO developer_user;
GRANT SELECT, INSERT, UPDATE ON project_members TO developer_user;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO developer_user;
GRANT SELECT, INSERT, UPDATE ON task_comments TO developer_user;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO developer_user;

GRANT SELECT ON departments TO analyst_user;
GRANT SELECT ON users_auth TO analyst_user;
GRANT SELECT ON projects TO analyst_user;
GRANT SELECT ON project_tasks TO analyst_user;

ALTER TABLE departments ADD COLUMN active_flag BOOLEAN DEFAULT TRUE;
ALTER TABLE projects ADD COLUMN version_number INTEGER DEFAULT 1;
ALTER TABLE users_auth ADD COLUMN authentication_token TEXT;
ALTER TABLE project_tasks ADD COLUMN priority_flag BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN validation_status TEXT;

INSERT INTO departments (name, description, budget) VALUES ('Engineering', 'Core software development', 500000.00);
INSERT INTO departments (name, description, budget) VALUES ('Analytics', 'Data science and business intelligence', 300000.00);
INSERT INTO users_auth (username, email, password_hash, department_id) VALUES ('dev_admin', 'dev@company.com', 'hashed_pass_1', 1);
INSERT INTO users_auth (username, email, password_hash, department_id) VALUES ('data_analyst', 'analyst@company.com', 'hashed_pass_2', 2);
INSERT INTO projects (title, owner_id, status, tags) VALUES ('Migration Project', 1, 'active', ARRAY['urgent', 'core']);
INSERT INTO project_tasks (project_id, title, status, complexity_score) VALUES (1, 'Schema Setup', 'in_progress', 5);
INSERT INTO project_tasks (project_id, title, status, complexity_score) VALUES (1, 'Data Loading', 'pending', 3);
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (1, 1, 'Initial migration phase started.');
INSERT INTO project_assignments (project_id, task_id, notes) VALUES (1, 1, 'Priority 1 task');
INSERT INTO project_assignments (project_id, task_id, notes) VALUES (1, 2, 'Priority 2 task');

ALTER TABLE projects ADD COLUMN region TEXT;
ALTER TABLE users_auth ADD COLUMN phone_number TEXT;
ALTER TABLE task_comments ADD COLUMN visibility_mode TEXT DEFAULT 'public';
ALTER TABLE departments ADD COLUMN manager_id INTEGER;
ALTER TABLE project_members ADD COLUMN hours_allocated INTEGER DEFAULT 0;
ALTER TABLE projects ADD COLUMN budget_limit NUMERIC(12,2);
ALTER TABLE project_tasks ADD COLUMN audit_log TEXT;
ALTER TABLE project_assignments ADD COLUMN completion_date TIMESTAMP WITH TIME ZONE;
ALTER TABLE users_auth ADD COLUMN last_password_change TIMESTAMP WITH TIME ZONE;
ALTER TABLE projects ADD COLUMN client_reference_id TEXT;