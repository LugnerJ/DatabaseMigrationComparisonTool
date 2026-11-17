DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS task_audit_logs;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS data_analyst;

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name TEXT NOT NULL,
    code TEXT NOT NULL,
    office_location TEXT,
    head_count INTEGER DEFAULT 0,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE users (
    id SERIAL PRIMARY KEY,
    username TEXT UNIQUE NOT NULL,
    email TEXT UNIQUE NOT NULL,
    department_id INTEGER REFERENCES departments(id),
    status TEXT DEFAULT 'active',
    last_login TIMESTAMP WITH TIME ZONE,
    is_admin BOOLEAN DEFAULT FALSE,
    profile_data TEXT
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    name TEXT NOT NULL,
    start_date DATE NOT NULL,
    end_date DATE,
    budget NUMERIC(15, 2),
    department_id INTEGER REFERENCES departments(id)
);

CREATE TABLE tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    assigned_to INTEGER REFERENCES users(id),
    title TEXT NOT NULL,
    description TEXT,
    priority INTEGER DEFAULT 1,
    due_date DATE,
    status TEXT DEFAULT 'pending'
);

CREATE TABLE task_comments (
    id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(id),
    user_id INTEGER REFERENCES users(id),
    content TEXT NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE task_audit_logs (
    id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(id),
    change_detail TEXT,
    changed_by INTEGER REFERENCES users(id),
    timestamp TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    project_id INTEGER REFERENCES projects(id),
    user_id INTEGER REFERENCES users(id),
    role TEXT,
    assigned_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (project_id, user_id)
);

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER data_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';

ALTER TABLE users ADD COLUMN phone_number TEXT;
ALTER TABLE users ADD COLUMN internal_id UUID DEFAULT gen_random_uuid();
ALTER TABLE users ADD COLUMN preferences TEXT;
ALTER TABLE users ADD COLUMN employment_type TEXT;
ALTER TABLE users ADD COLUMN supervisor_id INTEGER;
ALTER TABLE projects ADD COLUMN client_name TEXT;
ALTER TABLE projects ADD COLUMN project_lead INTEGER REFERENCES users(id);
ALTER TABLE projects ADD COLUMN tags TEXT[];
ALTER TABLE projects ADD COLUMN documentation_url TEXT;
ALTER TABLE projects ADD COLUMN is_confidential BOOLEAN DEFAULT FALSE;
ALTER TABLE tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE tasks ADD COLUMN actual_hours INTEGER;
ALTER TABLE tasks ADD COLUMN dependency_task_id INTEGER REFERENCES tasks(id);
ALTER TABLE tasks ADD COLUMN blocker_reason TEXT;
ALTER TABLE tasks ADD COLUMN complexity_score INTEGER;

GRANT SELECT, INSERT, UPDATE ON departments TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON tasks TO project_manager;
GRANT SELECT, INSERT ON task_comments TO project_manager;
GRANT SELECT ON users TO project_manager;
GRANT SELECT ON task_audit_logs TO project_manager;
GRANT SELECT ON project_assignments TO project_manager;

GRANT SELECT ON departments TO data_analyst;
GRANT SELECT ON projects TO data_analyst;
GRANT SELECT ON tasks TO data_analyst;
GRANT SELECT ON task_comments TO data_analyst;
GRANT SELECT ON users TO data_analyst;
GRANT SELECT ON task_audit_logs TO data_analyst;
GRANT SELECT ON project_assignments TO data_analyst;

INSERT INTO departments (name, code) VALUES ('Engineering', 'ENG'), ('Product', 'PRD'), ('Design', 'DSN'), ('Sales', 'SLS'), ('Marketing', 'MKT');
INSERT INTO users (username, email) VALUES ('alice_eng', 'alice@company.com'), ('bob_prd', 'bob@company.com');
INSERT INTO projects (name, start_date, department_id) VALUES ('Alpha', '2023-01-01', 1), ('Beta', '2023-02-01', 2);
INSERT INTO tasks (project_id, title, priority) VALUES (1, 'Refactor Auth', 3), (1, 'Database Migration', 2), (2, 'Market Research', 1);
INSERT INTO task_comments (task_id, user_id, content) VALUES (1, 1, 'Started working on this'), (2, 1, 'Found some issues');
INSERT INTO project_assignments (project_id, user_id, role) VALUES (1, 1, 'Lead'), (2, 2, 'Contributor');
INSERT INTO task_audit_logs (task_id, change_detail, changed_by) VALUES (1, 'Status changed to In Progress', 1), (2, 'Priority increased', 1);

INSERT INTO users (username, email) SELECT 'user_' || i, 'user_' || i || '@test.com' FROM generate_series(1, 20) AS i;
INSERT INTO projects (name, start_date, department_id) SELECT 'Project_' || i, CURRENT_DATE, 1 FROM generate_series(1, 10) AS i;
INSERT INTO tasks (project_id, title) SELECT (SELECT id FROM projects LIMIT 1), 'Task_' || i FROM generate_series(1, 50) AS i;