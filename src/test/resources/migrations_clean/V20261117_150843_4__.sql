DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS task_dependencies;
DROP TABLE IF EXISTS task_history;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS team_members;
DROP TABLE IF EXISTS teams;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS app_admin;
DROP USER IF EXISTS app_user;
CREATE USER app_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    last_login TIMESTAMP WITH TIME ZONE,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    phone_number VARCHAR(20),
    department VARCHAR(100)
);
CREATE TABLE teams (
    team_id SERIAL PRIMARY KEY,
    team_name VARCHAR(100) NOT NULL,
    created_by_user_id INTEGER REFERENCES users(user_id),
    description TEXT,
    office_location VARCHAR(100)
);
CREATE TABLE team_members (
    member_id SERIAL PRIMARY KEY,
    team_id INTEGER REFERENCES teams(team_id),
    user_id INTEGER REFERENCES users(user_id),
    role VARCHAR(50),
    joined_date DATE DEFAULT CURRENT_DATE
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(200) NOT NULL,
    manager_id INTEGER REFERENCES users(user_id),
    start_date DATE,
    end_date DATE,
    budget NUMERIC(15, 2),
    status VARCHAR(50)
);
CREATE TABLE project_members (
    pm_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users(user_id),
    access_level INTEGER
);
CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title VARCHAR(255) NOT NULL,
    description TEXT,
    priority INTEGER,
    assigned_to INTEGER REFERENCES users(user_id),
    due_date TIMESTAMP WITH TIME ZONE,
    status VARCHAR(50)
);
CREATE TABLE task_history (
    history_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(task_id),
    changed_by INTEGER REFERENCES users(user_id),
    old_status VARCHAR(50),
    new_status VARCHAR(50),
    change_date TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE task_dependencies (
    dependency_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(task_id),
    depends_on_task_id INTEGER REFERENCES project_tasks(task_id)
);
CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(task_id),
    user_id INTEGER REFERENCES users(user_id),
    comment_text TEXT,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_id INTEGER REFERENCES project_tasks(task_id),
    user_id INTEGER REFERENCES users(user_id),
    hours_allocated INTEGER
);
GRANT SELECT, INSERT, UPDATE ON ALL TABLES IN SCHEMA public TO app_user;
GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA public TO app_admin;
ALTER TABLE users ADD COLUMN bio TEXT;
ALTER TABLE projects ADD COLUMN priority_score INTEGER;
ALTER TABLE projects ADD COLUMN is_archived BOOLEAN DEFAULT FALSE;
ALTER TABLE teams ADD COLUMN budget_center_code VARCHAR(20);
ALTER TABLE task_comments ADD COLUMN is_internal BOOLEAN DEFAULT FALSE;
ALTER TABLE task_comments ADD COLUMN attachment_path TEXT;
ALTER TABLE users ADD COLUMN timezone VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE project_tasks ADD COLUMN actual_hours INTEGER;
ALTER TABLE project_tasks ADD COLUMN is_billable BOOLEAN DEFAULT TRUE;
ALTER TABLE project_members ADD COLUMN added_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE project_members ADD COLUMN can_edit BOOLEAN DEFAULT FALSE;
ALTER TABLE team_members ADD COLUMN is_lead BOOLEAN DEFAULT FALSE;
ALTER TABLE teams ADD COLUMN primary_contact_id INTEGER REFERENCES users(user_id);
ALTER TABLE projects ADD COLUMN client_name VARCHAR(255);
ALTER TABLE projects ADD COLUMN client_email VARCHAR(255);
ALTER TABLE task_history ADD COLUMN comment_note TEXT;
ALTER TABLE task_dependencies ADD COLUMN dependency_type VARCHAR(20);
ALTER TABLE project_assignments ADD COLUMN role_description TEXT;
ALTER TABLE users ADD COLUMN security_level INTEGER DEFAULT 1;
ALTER TABLE users ADD COLUMN password_hash TEXT;
ALTER TABLE project_tasks ADD COLUMN severity_level VARCHAR(20);
ALTER TABLE projects ADD COLUMN risk_assessment TEXT;
ALTER TABLE teams ADD COLUMN project_capacity_limit INTEGER;
ALTER TABLE project_members ADD COLUMN temporary_access_end_date DATE;
ALTER TABLE task_comments ADD COLUMN was_edited BOOLEAN DEFAULT FALSE;
ALTER TABLE task_comments ADD COLUMN edit_timestamp TIMESTAMP WITH TIME ZONE;
ALTER TABLE users ADD COLUMN failed_login_attempts INTEGER DEFAULT 0;
ALTER TABLE projects ADD COLUMN region VARCHAR(50);
ALTER TABLE team_members ADD COLUMN vacation_days_balance INTEGER;
ALTER TABLE project_tasks ADD COLUMN tags TEXT;
ALTER TABLE project_assignments ADD COLUMN hourly_rate NUMERIC(10,2);
ALTER TABLE task_dependencies ADD COLUMN lag_days INTEGER DEFAULT 0;
ALTER TABLE project_tasks ADD COLUMN version_number INTEGER DEFAULT 1;
ALTER TABLE projects ADD COLUMN category VARCHAR(50);
ALTER TABLE users ADD COLUMN preferred_language VARCHAR(5);
ALTER TABLE teams ADD COLUMN department_id INTEGER;
ALTER TABLE task_history ADD COLUMN ip_address VARCHAR(45);
ALTER TABLE project_members ADD COLUMN last_login_to_project TIMESTAMP WITH TIME ZONE;
ALTER TABLE project_tasks ADD COLUMN original_due_date TIMESTAMP WITH TIME ZONE;
ALTER TABLE projects ADD COLUMN owner_id INTEGER REFERENCES users(user_id);