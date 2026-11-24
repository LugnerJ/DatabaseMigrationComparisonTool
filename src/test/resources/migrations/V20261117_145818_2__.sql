DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS user_profiles;
DROP TABLE IF EXISTS app_users;
DROP USER IF EXISTS service_app_user;

CREATE TABLE app_users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(255) NOT NULL UNIQUE,
    email VARCHAR(255) NOT NULL UNIQUE,
    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    failed_login_attempts INTEGER DEFAULT 0,
    last_login TIMESTAMP,
    internal_role VARCHAR(50)
);

CREATE TABLE user_profiles (
    profile_id SERIAL PRIMARY KEY,
    user_id INTEGER NOT NULL UNIQUE,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    bio TEXT,
    date_of_birth DATE,
    preferences_theme VARCHAR(20),
    CONSTRAINT fk_user_profiles_user_id FOREIGN KEY (user_id) REFERENCES app_users(user_id)
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    owner_id INTEGER NOT NULL,
    project_name VARCHAR(255) NOT NULL,
    description TEXT,
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    status VARCHAR(50),
    CONSTRAINT fk_projects_owner_id FOREIGN KEY (owner_id) REFERENCES app_users(user_id)
);

CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER NOT NULL,
    user_id INTEGER NOT NULL,
    role_in_project VARCHAR(100),
    joined_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT fk_members_project_id FOREIGN KEY (project_id) REFERENCES projects(project_id),
    CONSTRAINT fk_members_user_id FOREIGN KEY (user_id) REFERENCES app_users(user_id)
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER NOT NULL,
    assigned_to INTEGER,
    title VARCHAR(255) NOT NULL,
    priority INTEGER,
    estimated_hours NUMERIC(5, 1),
    actual_hours NUMERIC(5, 1),
    deadline TIMESTAMP,
    is_completed BOOLEAN DEFAULT FALSE,
    CONSTRAINT fk_tasks_project_id FOREIGN KEY (project_id) REFERENCES projects(project_id),
    CONSTRAINT fk_tasks_assigned_to FOREIGN KEY (assigned_to) REFERENCES app_users(user_id)
);

CREATE USER service_app_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON app_users TO service_app_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON user_profiles TO service_app_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO service_app_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_members TO service_app_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO service_app_user;

ALTER TABLE app_users ADD COLUMN last_password_change TIMESTAMP;
ALTER TABLE app_users ADD COLUMN secondary_email VARCHAR(255);
ALTER TABLE app_users ADD COLUMN mfa_enabled BOOLEAN DEFAULT FALSE;
ALTER TABLE app_users ADD COLUMN login_ip_address VARCHAR(45);
ALTER TABLE app_users ADD COLUMN account_locked_until TIMESTAMP;
ALTER TABLE user_profiles ADD COLUMN avatar_url VARCHAR(500);
ALTER TABLE user_profiles ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE user_profiles ADD COLUMN nationality VARCHAR(100);
ALTER TABLE user_profiles ADD COLUMN language_preference VARCHAR(10);
ALTER TABLE user_profiles ADD COLUMN timezone VARCHAR(100);
ALTER TABLE projects ADD COLUMN category VARCHAR(100);
ALTER TABLE projects ADD COLUMN priority_level VARCHAR(20);
ALTER TABLE projects ADD COLUMN is_public BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN tag_list VARCHAR(1000);
ALTER TABLE projects ADD COLUMN department_id INTEGER;
ALTER TABLE project_members ADD COLUMN permission_level INTEGER;
ALTER TABLE project_members ADD COLUMN is_manager BOOLEAN DEFAULT FALSE;
ALTER TABLE project_members ADD COLUMN weekly_capacity_hours NUMERIC(4, 1);
ALTER TABLE project_members ADD COLUMN vacation_start_date DATE;
ALTER TABLE project_members ADD COLUMN vacation_end_date DATE;
ALTER TABLE project_tasks ADD COLUMN subtask_parent_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN complexity_score INTEGER;
ALTER TABLE project_tasks ADD COLUMN is_billable BOOLEAN DEFAULT TRUE;
ALTER TABLE project_tasks ADD COLUMN dependency_task_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN progress_percentage INTEGER;

CREATE INDEX idx_user_username ON app_users(username);
CREATE INDEX idx_user_email ON app_users(email);
CREATE INDEX idx_project_owner ON projects(owner_id);
CREATE INDEX idx_task_project ON project_tasks(project_id);
CREATE INDEX idx_task_assignee ON project_tasks(assigned_to);
CREATE INDEX idx_member_project ON project_members(project_id);
CREATE INDEX idx_member_user ON project_members(user_id);
CREATE INDEX idx_profiles_user ON user_profiles(user_id);
CREATE INDEX idx_projects_status ON projects(status);
CREATE INDEX idx_tasks_deadline ON project_tasks(deadline);
CREATE INDEX idx_tasks_completed ON project_tasks(is_completed);
CREATE INDEX idx_app_users_active ON app_users(is_active);
CREATE INDEX idx_projects_budget ON projects(budget);
CREATE INDEX idx_tasks_priority ON project_tasks(priority);
CREATE INDEX idx_user_last_login ON app_users(last_login);
CREATE INDEX idx_project_name ON projects(project_name);
CREATE INDEX idx_task_title ON project_tasks(title);
CREATE INDEX idx_member_role ON project_members(role_in_project);
CREATE INDEX idx_profiles_name ON user_profiles(last_name, first_name);
CREATE INDEX idx_app_users_created ON app_users(created_at);