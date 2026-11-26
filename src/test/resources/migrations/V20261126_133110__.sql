DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users_profiles;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS service_app;
DROP USER IF EXISTS reporting_user;

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name TEXT NOT NULL,
    code TEXT UNIQUE NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE users_profiles (
    id SERIAL PRIMARY KEY,
    username TEXT UNIQUE NOT NULL,
    email TEXT UNIQUE NOT NULL,
    department_id INTEGER REFERENCES departments(id),
    salary_grade INTEGER,
    joined_date DATE DEFAULT CURRENT_DATE,
    bio TEXT
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    project_name TEXT NOT NULL,
    budget NUMERIC(15, 2),
    start_date DATE NOT NULL,
    end_date DATE,
    status TEXT
);

CREATE TABLE project_members (
    project_id INTEGER REFERENCES projects(id),
    user_id INTEGER REFERENCES users_profiles(id),
    role TEXT,
    assigned_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (project_id, user_id)
);

CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    title TEXT NOT NULL,
    description TEXT,
    priority INTEGER,
    due_date TIMESTAMP WITH TIME ZONE,
    created_by INTEGER REFERENCES users_profiles(id)
);

CREATE TABLE task_comments (
    id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(id),
    content TEXT,
    author_id INTEGER REFERENCES users_profiles(id),
    posted_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(id),
    user_id INTEGER REFERENCES users_profiles(id),
    hours_allocated INTEGER,
    completed_percentage INTEGER
);

CREATE USER service_app WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER reporting_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO service_app;
GRANT SELECT, INSERT, UPDATE ON users_profiles TO service_app;
GRANT SELECT, INSERT, UPDATE ON projects TO service_app;
GRANT SELECT, INSERT, UPDATE ON project_members TO service_app;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO service_app;
GRANT SELECT, INSERT, UPDATE ON task_comments TO service_app;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO service_app;

GRANT SELECT ON departments TO reporting_user;
GRANT SELECT ON users_profiles TO reporting_user;
GRANT SELECT ON projects TO reporting_user;
GRANT SELECT ON project_members TO reporting_user;
GRANT SELECT ON project_tasks TO reporting_user;
GRANT SELECT ON task_comments TO reporting_user;
GRANT SELECT ON project_assignments TO reporting_user;

INSERT INTO departments (name, code) VALUES ('Engineering', 'ENG'), ('Sales', 'SLS'), ('HR', 'HRM'), ('Marketing', 'MKT'), ('Support', 'SUP');

INSERT INTO users_profiles (username, email, department_id, bio) VALUES ('admin_user', 'admin@corp.com', 1, 'Main system administrator'), ('dev_lead', 'lead@corp.com', 1, 'Development team lead'), ('hr_mgr', 'hr@corp.com', 3, 'HR department head');

INSERT INTO projects (project_name, budget, start_date, status) VALUES ('Migration Alpha', 50000.00, '2023-01-01', 'ACTIVE'), ('Project Beta', 75000.00, '2023-06-01', 'PLANNING'), ('Infrastructure Upgrade', 120000.00, '2023-09-01', 'ACTIVE');

INSERT INTO project_tasks (project_id, title, priority, created_by) VALUES (1, 'Setup DB Schema', 1, 1), (1, 'Refactor Queries', 2, 2), (2, 'Design Architecture', 1, 2);

INSERT INTO task_comments (task_id, content, author_id) VALUES (1, 'Migration script initialized', 1), (1, 'Reviewing constraints', 2);

INSERT INTO project_assignments (task_id, user_id, hours_allocated, completed_percentage) VALUES (1, 2, 40, 100), (2, 2, 20, 50), (3, 1, 80, 10);

ALTER TABLE users_profiles ADD COLUMN active_status BOOLEAN DEFAULT TRUE;
ALTER TABLE projects ADD COLUMN version_number INTEGER DEFAULT 1;
ALTER TABLE task_comments ADD COLUMN importance_level TEXT;
ALTER TABLE project_tasks ADD COLUMN is_completed BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN budget_limit NUMERIC(15, 2);
ALTER TABLE project_assignments ADD COLUMN priority_label TEXT;
ALTER TABLE users_profiles ADD COLUMN phone_number TEXT;
ALTER TABLE projects ADD COLUMN region TEXT;
ALTER TABLE project_tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE task_comments ADD COLUMN is_deleted BOOLEAN DEFAULT FALSE;