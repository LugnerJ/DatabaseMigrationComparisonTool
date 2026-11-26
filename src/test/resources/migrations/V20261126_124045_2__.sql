DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_milestones;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS team_members;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS app_user_read;
DROP USER IF EXISTS app_user_write;

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name TEXT NOT NULL,
    code TEXT UNIQUE NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE users (
    id SERIAL PRIMARY KEY,
    username TEXT UNIQUE NOT NULL,
    email TEXT UNIQUE NOT NULL,
    department_id INTEGER REFERENCES departments(id),
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE team_members (
    id SERIAL PRIMARY KEY,
    user_id INTEGER NOT NULL REFERENCES users(id),
    role_name TEXT NOT NULL,
    joined_at DATE DEFAULT CURRENT_DATE
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    name TEXT NOT NULL,
    description TEXT,
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    manager_id INTEGER REFERENCES users(id)
);

CREATE TABLE project_milestones (
    id SERIAL PRIMARY KEY,
    project_id INTEGER NOT NULL REFERENCES projects(id),
    title TEXT NOT NULL,
    due_date DATE,
    is_completed BOOLEAN DEFAULT FALSE
);

CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER NOT NULL REFERENCES projects(id),
    milestone_id INTEGER REFERENCES project_milestones(id),
    title TEXT NOT NULL,
    priority INTEGER DEFAULT 1,
    assigned_to INTEGER REFERENCES users(id)
);

CREATE TABLE task_comments (
    id SERIAL PRIMARY KEY,
    task_id INTEGER NOT NULL REFERENCES project_tasks(id),
    author_id INTEGER NOT NULL REFERENCES users(id),
    content TEXT NOT NULL,
    posted_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    id SERIAL PRIMARY KEY,
    project_id INTEGER NOT NULL REFERENCES projects(id),
    user_id INTEGER NOT NULL REFERENCES users(id),
    access_level TEXT DEFAULT 'viewer'
);

CREATE USER app_user_read WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_user_write WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT ON departments TO app_user_read;
GRANT SELECT ON users TO app_user_read;
GRANT SELECT ON team_members TO app_user_read;
GRANT SELECT ON projects TO app_user_read;
GRANT SELECT ON project_milestones TO app_user_read;
GRANT SELECT ON project_tasks TO app_user_read;
GRANT SELECT ON task_comments TO app_user_read;
GRANT SELECT ON project_assignments TO app_user_read;

GRANT SELECT, INSERT, UPDATE ON departments TO app_user_write;
GRANT SELECT, INSERT, UPDATE ON users TO app_user_write;
GRANT SELECT, INSERT, UPDATE ON team_members TO app_user_write;
GRANT SELECT, INSERT, UPDATE ON projects TO app_user_write;
GRANT SELECT, INSERT, UPDATE ON project_milestones TO app_user_write;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO app_user_write;
GRANT SELECT, INSERT, UPDATE ON task_comments TO app_user_write;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO app_user_write;

ALTER TABLE users ADD COLUMN last_login_ip TEXT;
ALTER TABLE users ADD COLUMN preferred_language TEXT DEFAULT 'en';
ALTER TABLE users ADD COLUMN notification_preference BOOLEAN DEFAULT TRUE;
ALTER TABLE projects ADD COLUMN status TEXT DEFAULT 'planned';
ALTER TABLE projects ADD COLUMN priority_level INTEGER DEFAULT 5;
ALTER TABLE project_tasks ADD COLUMN estimated_hours REAL;
ALTER TABLE project_tasks ADD COLUMN actual_hours REAL;
ALTER TABLE task_comments ADD COLUMN is_flagged BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN office_location TEXT;
ALTER TABLE departments ADD COLUMN manager_id INTEGER REFERENCES users(id);
ALTER TABLE team_members ADD COLUMN security_clearance INTEGER;
ALTER TABLE team_members ADD COLUMN emergency_contact TEXT;
ALTER TABLE project_milestones ADD COLUMN completion_percentage INTEGER;
ALTER TABLE project_milestones ADD COLUMN notes TEXT;
ALTER TABLE project_assignments ADD COLUMN created_by INTEGER REFERENCES users(id);
ALTER TABLE project_assignments ADD COLUMN updated_at TIMESTAMP WITH TIME ZONE;
ALTER TABLE users ALTER COLUMN username SET NOT NULL;
ALTER TABLE projects ALTER COLUMN name SET NOT NULL;
ALTER TABLE project_tasks ALTER COLUMN title SET NOT NULL;
ALTER TABLE task_comments ALTER COLUMN content SET NOT NULL;
ALTER TABLE departments ALTER COLUMN name SET NOT NULL;
ALTER TABLE team_members ALTER COLUMN user_id SET NOT NULL;
ALTER TABLE project_milestones ALTER COLUMN title SET NOT NULL;
ALTER TABLE project_assignments ALTER COLUMN project_id SET NOT NULL;
ALTER TABLE project_assignments ALTER COLUMN user_id SET NOT NULL;
ALTER TABLE users ADD COLUMN internal_code TEXT;
ALTER TABLE projects ADD COLUMN internal_budget_code TEXT;
ALTER TABLE project_tasks ADD COLUMN internal_jira_id TEXT;
ALTER TABLE departments ADD COLUMN budget_center_id TEXT;
ALTER TABLE team_members ADD COLUMN hourly_rate NUMERIC(10,2);
ALTER TABLE project_milestones ADD COLUMN risk_score INTEGER;
ALTER TABLE project_assignments ADD COLUMN role_description TEXT;