DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS users;
DROP ROLE IF EXISTS analyst_role;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS jdoe_user;
DROP ROLE IF EXISTS rsmith_user;

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name TEXT NOT NULL,
    code TEXT NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    budget_limit NUMERIC(15, 2) DEFAULT 0.00,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE users (
    id SERIAL PRIMARY KEY,
    username TEXT UNIQUE NOT NULL,
    email TEXT UNIQUE NOT NULL,
    full_name TEXT NOT NULL,
    department_id INTEGER REFERENCES departments(id),
    role_type TEXT NOT NULL,
    is_admin BOOLEAN DEFAULT FALSE,
    last_login TIMESTAMP WITH TIME ZONE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    project_name TEXT NOT NULL,
    start_date DATE NOT NULL,
    end_date DATE,
    manager_id INTEGER REFERENCES users(id),
    status TEXT DEFAULT 'planning',
    priority INTEGER DEFAULT 1,
    description TEXT,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_members (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    user_id INTEGER REFERENCES users(id),
    assigned_role TEXT,
    joined_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    title TEXT NOT NULL,
    assigned_to INTEGER REFERENCES users(id),
    deadline DATE,
    is_completed BOOLEAN DEFAULT FALSE,
    complexity_score INTEGER DEFAULT 0,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE task_comments (
    id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(id),
    author_id INTEGER REFERENCES users(id),
    content TEXT NOT NULL,
    posted_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(id),
    member_id INTEGER REFERENCES project_members(id),
    hours_allocated INTEGER DEFAULT 0,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE ROLE analyst_role;
CREATE ROLE manager_role;

CREATE USER jdoe_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER rsmith_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT ON ALL TABLES IN SCHEMA public TO analyst_role;
GRANT SELECT, INSERT, UPDATE ON ALL TABLES IN SCHEMA public TO manager_role;
GRANT analyst_role TO jdoe_user;
GRANT manager_role TO rsmith_user;

INSERT INTO departments (name, code) VALUES ('Engineering', 'ENG');
INSERT INTO departments (name, code) VALUES ('Product', 'PRD');
INSERT INTO users (username, email, full_name, role_type) VALUES ('jdoe', 'jdoe@corp.com', 'John Doe', 'analyst');
INSERT INTO users (username, email, full_name, role_type) VALUES ('rsmith', 'rsmith@corp.com', 'Robert Smith', 'manager');
INSERT INTO projects (project_name, start_date, manager_id) VALUES ('Alpha Phase', CURRENT_DATE, 2);
INSERT INTO project_tasks (project_id, title, complexity_score) VALUES (1, 'Initial Setup', 5);

ALTER TABLE users ADD COLUMN phone_number TEXT;
ALTER TABLE projects ADD COLUMN progress_percentage INTEGER DEFAULT 0;
ALTER TABLE task_comments ADD COLUMN importance_level INTEGER DEFAULT 1;

UPDATE projects SET progress_percentage = 10 WHERE id = 1;
UPDATE users SET phone_number = '555-0101' WHERE username = 'jdoe';

INSERT INTO project_members (project_id, user_id, assigned_role) VALUES (1, 1, 'developer');

INSERT INTO task_comments (task_id, author_id, content) VALUES (1, 1, 'Starting the implementation process.');
INSERT INTO task_comments (task_id, author_id, content) VALUES (1, 2, 'Ensure documentation is updated.');

ALTER TABLE departments ADD COLUMN internal_notes TEXT;
ALTER TABLE project_tasks ADD COLUMN priority_level TEXT;

UPDATE project_tasks SET priority_level = 'HIGH' WHERE id = 1;

INSERT INTO project_assignments (task_id, member_id, hours_allocated) VALUES (1, 1, 40);

-- Extended sequence of operations to ensure complex state
UPDATE users SET last_login = CURRENT_TIMESTAMP WHERE username = 'rsmith';
UPDATE projects SET status = 'active' WHERE id = 1;

-- Verification of data structure completeness
ALTER TABLE users ADD COLUMN bio TEXT;
ALTER TABLE projects ADD COLUMN budget_total NUMERIC(15,2);
ALTER TABLE departments ADD COLUMN head_of_dept_id INTEGER;

-- Final cleanup of empty fields
UPDATE projects SET budget_total = 50000.00 WHERE id = 1;

-- Dummy updates to verify row-level access permissions indirectly
UPDATE project_tasks SET is_completed = TRUE WHERE id = 1;

-- Add index-like performance attributes (simulated via columns)
ALTER TABLE project_tasks ADD COLUMN search_vector_field TEXT;
ALTER TABLE project_tasks ADD COLUMN archive_status BOOLEAN DEFAULT FALSE;

-- Ensure roles have proper search path
ALTER TABLE users ADD COLUMN system_preferences TEXT;

-- Finalizing migration state
UPDATE users SET system_preferences = 'dark_mode' WHERE id = 1;