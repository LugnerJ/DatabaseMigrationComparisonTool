DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS user_profiles;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS service_app;
DROP USER IF EXISTS data_analyst;

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name TEXT NOT NULL,
    code TEXT NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    office_location TEXT,
    budget_limit NUMERIC(15, 2),
    manager_name TEXT
);

CREATE TABLE user_profiles (
    user_id SERIAL PRIMARY KEY,
    username TEXT UNIQUE NOT NULL,
    email TEXT UNIQUE NOT NULL,
    dept_id INTEGER REFERENCES departments(id),
    role_level INTEGER DEFAULT 1,
    last_login TIMESTAMP,
    account_status TEXT DEFAULT 'active',
    phone_number TEXT,
    date_of_joining DATE,
    is_admin BOOLEAN DEFAULT FALSE,
    biography TEXT,
    preferences TEXT
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name TEXT NOT NULL,
    lead_user_id INTEGER REFERENCES user_profiles(user_id),
    start_date DATE,
    end_date DATE,
    status TEXT DEFAULT 'planned',
    priority INTEGER DEFAULT 0,
    tags TEXT,
    description TEXT,
    estimated_hours INTEGER,
    client_name TEXT,
    contract_number TEXT
);

CREATE TABLE project_members (
    membership_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES user_profiles(user_id),
    assigned_role TEXT,
    hourly_rate NUMERIC(10, 2),
    joined_date DATE,
    is_lead BOOLEAN DEFAULT FALSE
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    assignee_id INTEGER REFERENCES user_profiles(user_id),
    task_name TEXT NOT NULL,
    due_date DATE,
    completion_percentage INTEGER DEFAULT 0,
    task_notes TEXT,
    priority_label TEXT,
    category TEXT,
    dependency_task_id INTEGER
);

CREATE USER service_app WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER data_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO service_app;
GRANT SELECT, INSERT, UPDATE ON user_profiles TO service_app;
GRANT SELECT, INSERT, UPDATE ON projects TO service_app;
GRANT SELECT, INSERT, UPDATE ON project_members TO service_app;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO service_app;

GRANT SELECT ON departments TO data_analyst;
GRANT SELECT ON user_profiles TO data_analyst;
GRANT SELECT ON projects TO data_analyst;
GRANT SELECT ON project_members TO data_analyst;
GRANT SELECT ON project_tasks TO data_analyst;

ALTER TABLE user_profiles ADD COLUMN IF NOT EXISTS secondary_email TEXT;
ALTER TABLE user_profiles ADD COLUMN IF NOT EXISTS timezone TEXT;
ALTER TABLE user_profiles ADD COLUMN IF NOT EXISTS session_token TEXT;
ALTER TABLE user_profiles ADD COLUMN IF NOT EXISTS login_count INTEGER DEFAULT 0;
ALTER TABLE user_profiles ADD COLUMN IF NOT EXISTS failed_attempts INTEGER DEFAULT 0;
ALTER TABLE user_profiles ADD COLUMN IF NOT EXISTS last_ip_address TEXT;
ALTER TABLE projects ADD COLUMN IF NOT EXISTS archive_date TIMESTAMP;
ALTER TABLE projects ADD COLUMN IF NOT EXISTS is_public BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN IF NOT EXISTS cost_center TEXT;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS verification_status TEXT;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS quality_score INTEGER;

INSERT INTO departments (name, code, office_location) VALUES ('Engineering', 'ENG', 'Building A');
INSERT INTO departments (name, code, office_location) VALUES ('Sales', 'SLS', 'Building B');
INSERT INTO departments (name, code, office_location) VALUES ('Marketing', 'MKT', 'Building C');
INSERT INTO departments (name, code, office_location) VALUES ('Human Resources', 'HR', 'Building D');
INSERT INTO departments (name, code, office_location) VALUES ('Finance', 'FIN', 'Building E');

INSERT INTO user_profiles (username, email, dept_id, role_level) VALUES ('admin_user', 'admin@corp.com', 1, 10);
INSERT INTO user_profiles (username, email, dept_id, role_level) VALUES ('dev_one', 'dev1@corp.com', 1, 5);
INSERT INTO user_profiles (username, email, dept_id, role_level) VALUES ('sales_lead', 'sales@corp.com', 2, 8);

INSERT INTO projects (project_name, lead_user_id, status) VALUES ('Migration Alpha', 1, 'active');
INSERT INTO projects (project_name, lead_user_id, status) VALUES ('Beta Launch', 2, 'planning');

INSERT INTO project_tasks (project_id, task_name, priority_label) VALUES (1, 'Initialize Database', 'High');
INSERT INTO project_tasks (project_id, task_name, priority_label) VALUES (1, 'Configure Networking', 'Medium');
INSERT INTO project_tasks (project_id, task_name, priority_label) VALUES (2, 'Design Marketing UI', 'Low');

ALTER TABLE projects ADD COLUMN IF NOT EXISTS created_by_user_id INTEGER;
ALTER TABLE projects ADD COLUMN IF NOT EXISTS updated_at TIMESTAMP;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS updated_at TIMESTAMP;
ALTER TABLE departments ADD COLUMN IF NOT EXISTS description TEXT;
ALTER TABLE departments ADD COLUMN IF NOT EXISTS contact_email TEXT;
ALTER TABLE departments ADD COLUMN IF NOT EXISTS capacity INTEGER;
ALTER TABLE user_profiles ADD COLUMN IF NOT EXISTS display_name TEXT;
ALTER TABLE user_profiles ADD COLUMN IF NOT EXISTS avatar_url TEXT;
ALTER TABLE user_profiles ADD COLUMN IF NOT EXISTS language_code TEXT;
ALTER TABLE project_members ADD COLUMN IF NOT EXISTS notification_enabled BOOLEAN DEFAULT TRUE;
ALTER TABLE project_members ADD COLUMN IF NOT EXISTS permissions_scope TEXT;