DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS project_milestones;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS project_manager_user;
DROP USER IF EXISTS data_analyst_user;

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name TEXT NOT NULL,
    code TEXT NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    office_location TEXT
);

CREATE TABLE users (
    id SERIAL PRIMARY KEY,
    username TEXT UNIQUE NOT NULL,
    email TEXT UNIQUE NOT NULL,
    full_name TEXT NOT NULL,
    department_id INTEGER REFERENCES departments(id),
    role TEXT NOT NULL,
    last_login TIMESTAMP WITH TIME ZONE,
    is_enabled BOOLEAN DEFAULT TRUE
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    name TEXT NOT NULL,
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    manager_id INTEGER REFERENCES users(id),
    status TEXT NOT NULL
);

CREATE TABLE project_milestones (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    name TEXT NOT NULL,
    due_date DATE,
    is_completed BOOLEAN DEFAULT FALSE
);

CREATE TABLE tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    title TEXT NOT NULL,
    description TEXT,
    priority INTEGER,
    assigned_user_id INTEGER REFERENCES users(id),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE task_comments (
    id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(id),
    user_id INTEGER REFERENCES users(id),
    comment_text TEXT,
    comment_date TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    project_id INTEGER REFERENCES projects(id),
    user_id INTEGER REFERENCES users(id),
    assigned_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (project_id, user_id)
);

CREATE USER project_manager_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER data_analyst_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE departments TO project_manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE users TO project_manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE projects TO project_manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE project_milestones TO project_manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE tasks TO project_manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE task_comments TO project_manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE project_assignments TO project_manager_user;

GRANT SELECT ON TABLE departments TO data_analyst_user;
GRANT SELECT ON TABLE users TO data_analyst_user;
GRANT SELECT ON TABLE projects TO data_analyst_user;
GRANT SELECT ON TABLE project_milestones TO data_analyst_user;
GRANT SELECT ON TABLE tasks TO data_analyst_user;
GRANT SELECT ON TABLE task_comments TO data_analyst_user;
GRANT SELECT ON TABLE project_assignments TO data_analyst_user;

ALTER TABLE users ADD COLUMN bio TEXT;
ALTER TABLE users ADD COLUMN phone_number TEXT;
ALTER TABLE projects ADD COLUMN priority_level TEXT;
ALTER TABLE projects ADD COLUMN cost_center TEXT;
ALTER TABLE tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE tasks ADD COLUMN actual_hours INTEGER;
ALTER TABLE departments ADD COLUMN manager_email TEXT;
ALTER TABLE departments ADD COLUMN internal_budget NUMERIC(15, 2);
ALTER TABLE project_milestones ADD COLUMN description TEXT;
ALTER TABLE task_comments ADD COLUMN is_flagged BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN client_name TEXT;
ALTER TABLE projects ADD COLUMN project_lead_email TEXT;
ALTER TABLE users ADD COLUMN hire_date DATE;
ALTER TABLE departments ADD COLUMN region TEXT;
ALTER TABLE tasks ADD COLUMN dependency_task_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN role_description TEXT;
ALTER TABLE projects ADD COLUMN is_confidential BOOLEAN DEFAULT FALSE;
ALTER TABLE tasks ADD COLUMN category TEXT;
ALTER TABLE users ADD COLUMN access_level INTEGER;
ALTER TABLE departments ADD COLUMN head_of_department TEXT;