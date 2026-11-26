DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS user_profiles;
DROP TABLE IF EXISTS system_users;
DROP USER IF EXISTS project_manager_app;
DROP USER IF EXISTS reporting_service_app;

CREATE TABLE system_users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(50) NOT NULL UNIQUE,
    email VARCHAR(255) NOT NULL UNIQUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    last_login TIMESTAMP
);

CREATE TABLE user_profiles (
    profile_id SERIAL PRIMARY KEY,
    user_id INTEGER NOT NULL REFERENCES system_users(user_id),
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    bio TEXT,
    date_of_birth DATE,
    department VARCHAR(50)
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    name VARCHAR(200) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    budget NUMERIC(15, 2),
    status VARCHAR(20) DEFAULT 'planned'
);

CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER NOT NULL REFERENCES projects(project_id),
    user_id INTEGER NOT NULL REFERENCES system_users(user_id),
    role VARCHAR(50),
    joined_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER NOT NULL REFERENCES projects(project_id),
    assigned_to INTEGER REFERENCES system_users(user_id),
    title VARCHAR(255) NOT NULL,
    description TEXT,
    priority INTEGER DEFAULT 1,
    due_date TIMESTAMP,
    status VARCHAR(20) DEFAULT 'open'
);

CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER NOT NULL REFERENCES project_tasks(task_id),
    user_id INTEGER NOT NULL REFERENCES system_users(user_id),
    comment_text TEXT NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER NOT NULL REFERENCES projects(project_id),
    task_id INTEGER NOT NULL REFERENCES project_tasks(task_id),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE USER project_manager_app WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER reporting_service_app WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON system_users TO project_manager_app;
GRANT SELECT, INSERT, UPDATE, DELETE ON user_profiles TO project_manager_app;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO project_manager_app;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_members TO project_manager_app;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO project_manager_app;
GRANT SELECT, INSERT, UPDATE, DELETE ON task_comments TO project_manager_app;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_assignments TO project_manager_app;

GRANT SELECT ON system_users TO reporting_service_app;
GRANT SELECT ON user_profiles TO reporting_service_app;
GRANT SELECT ON projects TO reporting_service_app;
GRANT SELECT ON project_members TO reporting_service_app;
GRANT SELECT ON project_tasks TO reporting_service_app;
GRANT SELECT ON task_comments TO reporting_service_app;
GRANT SELECT ON project_assignments TO reporting_service_app;

ALTER TABLE system_users ADD COLUMN IF NOT EXISTS phone_number VARCHAR(20);
ALTER TABLE system_users ADD COLUMN IF NOT EXISTS address TEXT;
ALTER TABLE system_users ADD COLUMN IF NOT EXISTS preferences TEXT;
ALTER TABLE system_users ADD COLUMN IF NOT EXISTS login_attempts INTEGER DEFAULT 0;
ALTER TABLE system_users ADD COLUMN IF NOT EXISTS failed_login_count INTEGER DEFAULT 0;

ALTER TABLE projects ADD COLUMN IF NOT EXISTS manager_id INTEGER REFERENCES system_users(user_id);
ALTER TABLE projects ADD COLUMN IF NOT EXISTS company_name VARCHAR(100);
ALTER TABLE projects ADD COLUMN IF NOT EXISTS priority_level VARCHAR(10);
ALTER TABLE projects ADD COLUMN IF NOT EXISTS project_type VARCHAR(50);
ALTER TABLE projects ADD COLUMN IF NOT EXISTS notes TEXT;

ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS estimated_hours INTEGER;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS actual_hours INTEGER;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS category VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS tags TEXT;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS completion_percentage INTEGER DEFAULT 0;

ALTER TABLE user_profiles ADD COLUMN IF NOT EXISTS office_location VARCHAR(100);
ALTER TABLE user_profiles ADD COLUMN IF NOT EXISTS emergency_contact_name VARCHAR(100);
ALTER TABLE user_profiles ADD COLUMN IF NOT EXISTS emergency_contact_phone VARCHAR(20);
ALTER TABLE user_profiles ADD COLUMN IF NOT EXISTS skill_set TEXT;
ALTER TABLE user_profiles ADD COLUMN IF NOT EXISTS certification_details TEXT;

ALTER TABLE task_comments ADD COLUMN IF NOT EXISTS is_internal BOOLEAN DEFAULT FALSE;
ALTER TABLE task_comments ADD COLUMN IF NOT EXISTS attachment_path VARCHAR(255);
ALTER TABLE task_comments ADD COLUMN IF NOT EXISTS read_by_user BOOLEAN DEFAULT FALSE;
ALTER TABLE task_comments ADD COLUMN IF NOT EXISTS reaction_code INTEGER;
ALTER TABLE task_comments ADD COLUMN IF NOT EXISTS visibility_level VARCHAR(20);

ALTER TABLE project_members ADD COLUMN IF NOT EXISTS access_level INTEGER DEFAULT 1;
ALTER TABLE project_members ADD COLUMN IF NOT EXISTS last_activity TIMESTAMP;
ALTER TABLE project_members ADD COLUMN IF NOT EXISTS notifications_enabled BOOLEAN DEFAULT TRUE;
ALTER TABLE project_members ADD COLUMN IF NOT EXISTS status_message VARCHAR(255);
ALTER TABLE project_members ADD COLUMN IF NOT EXISTS assigned_region VARCHAR(50);