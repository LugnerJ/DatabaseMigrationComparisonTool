DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_milestones;
DROP TABLE IF EXISTS user_projects;
DROP TABLE IF EXISTS users_profiles;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS service_app;
DROP USER IF EXISTS analyst_read;

CREATE USER service_app WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER analyst_read WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(100) NOT NULL UNIQUE,
    email VARCHAR(255) NOT NULL UNIQUE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    last_login TIMESTAMP WITH TIME ZONE,
    department_code VARCHAR(10),
    employment_years INTEGER DEFAULT 0
);

CREATE TABLE users_profiles (
    profile_id SERIAL PRIMARY KEY,
    user_id INTEGER REFERENCES users(user_id),
    bio TEXT,
    timezone VARCHAR(50),
    preferred_language VARCHAR(5),
    notification_level INTEGER DEFAULT 1
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(200) NOT NULL,
    start_date DATE NOT NULL,
    end_date DATE,
    budget NUMERIC(15, 2),
    is_public BOOLEAN DEFAULT FALSE,
    project_code VARCHAR(20) UNIQUE
);

CREATE TABLE user_projects (
    user_id INTEGER REFERENCES users(user_id),
    project_id INTEGER REFERENCES projects(project_id),
    role_name VARCHAR(50),
    assigned_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (user_id, project_id)
);

CREATE TABLE project_milestones (
    milestone_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title VARCHAR(150),
    due_date DATE,
    is_completed BOOLEAN DEFAULT FALSE
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_name VARCHAR(255),
    priority INTEGER,
    status VARCHAR(20),
    assignee_id INTEGER REFERENCES users(user_id)
);

CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(task_id),
    user_id INTEGER REFERENCES users(user_id),
    comment_body TEXT,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(task_id),
    user_id INTEGER REFERENCES users(user_id),
    hours_allocated NUMERIC(5, 2),
    assignment_date DATE
);

GRANT SELECT, INSERT, UPDATE, DELETE ON users TO service_app;
GRANT SELECT, INSERT, UPDATE, DELETE ON users_profiles TO service_app;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO service_app;
GRANT SELECT, INSERT, UPDATE, DELETE ON user_projects TO service_app;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_milestones TO service_app;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO service_app;
GRANT SELECT, INSERT, UPDATE, DELETE ON task_comments TO service_app;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_assignments TO service_app;
GRANT SELECT ON users TO analyst_read;
GRANT SELECT ON projects TO analyst_read;
GRANT SELECT ON project_tasks TO analyst_read;

ALTER TABLE users ADD COLUMN updated_at TIMESTAMP WITH TIME ZONE;
ALTER TABLE users ADD COLUMN login_attempts INTEGER DEFAULT 0;
ALTER TABLE projects ADD COLUMN manager_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN estimated_duration INTEGER;
ALTER TABLE project_tasks ADD COLUMN actual_duration INTEGER;
ALTER TABLE task_comments ADD COLUMN is_flagged BOOLEAN DEFAULT FALSE;
ALTER TABLE users_profiles ADD COLUMN avatar_url TEXT;
ALTER TABLE project_assignments ADD COLUMN skill_level VARCHAR(20);
ALTER TABLE users ADD COLUMN external_id UUID;
ALTER TABLE projects ADD COLUMN region VARCHAR(50);
ALTER TABLE project_milestones ADD COLUMN description TEXT;
ALTER TABLE project_tasks ADD COLUMN dependency_task_id INTEGER;
ALTER TABLE users ADD COLUMN phone_number VARCHAR(30);
ALTER TABLE users ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE projects ADD COLUMN classification VARCHAR(50);
ALTER TABLE users_profiles ADD COLUMN social_handle VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN archieved_at TIMESTAMP WITH TIME ZONE;
ALTER TABLE projects ADD COLUMN priority_score INTEGER;
ALTER TABLE user_projects ADD COLUMN hourly_rate NUMERIC(10, 2);
ALTER TABLE project_assignments ADD COLUMN is_remote BOOLEAN DEFAULT TRUE;