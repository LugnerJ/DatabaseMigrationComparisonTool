DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS project_milestones;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS user_profiles;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS app_users;
DROP USER IF EXISTS service_manager;
DROP USER IF EXISTS data_analyst;

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name TEXT NOT NULL,
    code TEXT UNIQUE NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE app_users (
    id SERIAL PRIMARY KEY,
    username TEXT UNIQUE NOT NULL,
    email TEXT UNIQUE NOT NULL,
    department_id INTEGER REFERENCES departments(id),
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    name TEXT NOT NULL,
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    manager_id INTEGER REFERENCES app_users(id),
    status TEXT DEFAULT 'planned'
);

CREATE TABLE project_milestones (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    title TEXT NOT NULL,
    due_date DATE,
    completed BOOLEAN DEFAULT FALSE
);

CREATE TABLE tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    assigned_user_id INTEGER REFERENCES app_users(id),
    title TEXT NOT NULL,
    description TEXT,
    priority INTEGER,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE task_comments (
    id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(id),
    author_id INTEGER REFERENCES app_users(id),
    content TEXT,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    user_id INTEGER REFERENCES app_users(id),
    role_name TEXT,
    assigned_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE user_profiles (
    user_id INTEGER PRIMARY KEY REFERENCES app_users(id),
    bio TEXT,
    phone_number TEXT,
    last_login TIMESTAMP WITH TIME ZONE
);

CREATE USER service_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER data_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO service_manager;
GRANT SELECT, INSERT, UPDATE ON app_users TO service_manager;
GRANT SELECT, INSERT, UPDATE ON projects TO service_manager;
GRANT SELECT, INSERT, UPDATE ON project_milestones TO service_manager;
GRANT SELECT, INSERT, UPDATE ON tasks TO service_manager;
GRANT SELECT, INSERT, UPDATE ON task_comments TO service_manager;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO service_manager;
GRANT SELECT, INSERT, UPDATE ON user_profiles TO service_manager;

GRANT SELECT ON departments TO data_analyst;
GRANT SELECT ON app_users TO data_analyst;
GRANT SELECT ON projects TO data_analyst;
GRANT SELECT ON project_milestones TO data_analyst;
GRANT SELECT ON tasks TO data_analyst;
GRANT SELECT ON task_comments TO data_analyst;
GRANT SELECT ON project_assignments TO data_analyst;
GRANT SELECT ON user_profiles TO data_analyst;

INSERT INTO departments (name, code) VALUES ('Engineering', 'ENG'), ('Marketing', 'MKT'), ('Human Resources', 'HR');
INSERT INTO app_users (username, email, department_id) VALUES ('admin', 'admin@corp.com', 1), ('bob', 'bob@corp.com', 1), ('alice', 'alice@corp.com', 2);
INSERT INTO projects (name, budget, start_date, manager_id) VALUES ('Database Migration', 50000.00, '2023-01-01', 1);
INSERT INTO tasks (project_id, assigned_user_id, title, priority) VALUES (1, 2, 'Setup Tables', 1), (1, 2, 'Grant Permissions', 2);
INSERT INTO user_profiles (user_id, bio) VALUES (1, 'System Administrator'), (2, 'Lead Developer');

ALTER TABLE app_users ADD COLUMN last_updated TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE projects ADD COLUMN progress INTEGER DEFAULT 0;
ALTER TABLE tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE project_milestones ADD COLUMN description TEXT;
ALTER TABLE departments ADD COLUMN budget_center TEXT;
ALTER TABLE project_assignments ADD COLUMN is_primary BOOLEAN DEFAULT FALSE;
ALTER TABLE user_profiles ADD COLUMN address TEXT;
ALTER TABLE task_comments ADD COLUMN is_visible BOOLEAN DEFAULT TRUE;
ALTER TABLE tasks ADD COLUMN status TEXT;
ALTER TABLE projects ADD COLUMN priority_level INTEGER;
ALTER TABLE app_users ADD COLUMN employee_id TEXT;
ALTER TABLE departments ADD COLUMN head_user_id INTEGER;
ALTER TABLE project_milestones ADD COLUMN weight INTEGER;
ALTER TABLE task_comments ADD COLUMN reaction_count INTEGER DEFAULT 0;
ALTER TABLE projects ADD COLUMN region TEXT;
ALTER TABLE tasks ADD COLUMN sprint_id INTEGER;
ALTER TABLE user_profiles ADD COLUMN social_link TEXT;
ALTER TABLE project_assignments ADD COLUMN access_level TEXT;
ALTER TABLE app_users ADD COLUMN middle_name TEXT;
ALTER TABLE departments ADD COLUMN active_status BOOLEAN DEFAULT TRUE;
ALTER TABLE project_milestones ADD COLUMN target_date DATE;
ALTER TABLE task_comments ADD COLUMN edit_count INTEGER DEFAULT 0;
ALTER TABLE projects ADD COLUMN category TEXT;
ALTER TABLE tasks ADD COLUMN tag_list TEXT[];
ALTER TABLE user_profiles ADD COLUMN emergency_contact TEXT;
ALTER TABLE project_assignments ADD COLUMN start_date DATE;
ALTER TABLE app_users ADD COLUMN preferred_language TEXT;
ALTER TABLE departments ADD COLUMN location_code TEXT;
ALTER TABLE project_milestones ADD COLUMN validation_code TEXT;
ALTER TABLE task_comments ADD COLUMN attachment_path TEXT;