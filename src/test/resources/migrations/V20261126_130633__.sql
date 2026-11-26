DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS task_history;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users_roles;
DROP TABLE IF EXISTS roles;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS application_manager;
DROP USER IF EXISTS report_viewer;
CREATE USER application_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER report_viewer WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(100) NOT NULL UNIQUE,
    email VARCHAR(255) NOT NULL UNIQUE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    last_login TIMESTAMP WITH TIME ZONE,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    department_code VARCHAR(50),
    employment_date DATE,
    phone_number VARCHAR(20)
);
CREATE TABLE roles (
    role_id SERIAL PRIMARY KEY,
    role_name VARCHAR(50) NOT NULL UNIQUE,
    description VARCHAR(255),
    priority_level INTEGER
);
CREATE TABLE users_roles (
    user_id INTEGER REFERENCES users(user_id),
    role_id INTEGER REFERENCES roles(role_id),
    assigned_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (user_id, role_id)
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(200) NOT NULL,
    start_date DATE,
    end_date DATE,
    budget NUMERIC(15, 2),
    status VARCHAR(20),
    owner_id INTEGER REFERENCES users(user_id),
    priority VARCHAR(20),
    project_code VARCHAR(20) UNIQUE
);
CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    assigned_user_id INTEGER REFERENCES users(user_id),
    task_name VARCHAR(200) NOT NULL,
    description TEXT,
    due_date TIMESTAMP WITH TIME ZONE,
    estimated_hours INTEGER,
    actual_hours INTEGER,
    task_status VARCHAR(20),
    is_blocked BOOLEAN DEFAULT FALSE,
    blocked_reason TEXT,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE task_history (
    history_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    changed_by INTEGER REFERENCES users(user_id),
    change_type VARCHAR(50),
    previous_value TEXT,
    new_value TEXT,
    change_date TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    user_id INTEGER REFERENCES users(user_id),
    comment_text TEXT NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_public BOOLEAN DEFAULT TRUE
);
CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users(user_id),
    role_name VARCHAR(50),
    start_date DATE,
    end_date DATE,
    is_active BOOLEAN DEFAULT TRUE
);
GRANT SELECT, INSERT, UPDATE, DELETE ON users TO application_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON roles TO application_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON users_roles TO application_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO application_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON tasks TO application_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON task_history TO application_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON task_comments TO application_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_assignments TO application_manager;
GRANT SELECT ON users TO report_viewer;
GRANT SELECT ON roles TO report_viewer;
GRANT SELECT ON projects TO report_viewer;
GRANT SELECT ON tasks TO report_viewer;
GRANT SELECT ON task_comments TO report_viewer;
GRANT SELECT ON project_assignments TO report_viewer;
INSERT INTO roles (role_name, description, priority_level) VALUES ('ADMIN', 'Full system access', 1);
INSERT INTO roles (role_name, description, priority_level) VALUES ('MANAGER', 'Project management access', 2);
INSERT INTO roles (role_name, description, priority_level) VALUES ('DEVELOPER', 'Standard task access', 3);
INSERT INTO users (username, email, first_name, last_name) VALUES ('admin_user', 'admin@org.com', 'System', 'Admin');
INSERT INTO users (username, email, first_name, last_name) VALUES ('manager_user', 'manager@org.com', 'Project', 'Manager');
INSERT INTO users (username, email, first_name, last_name) VALUES ('dev_user', 'dev@org.com', 'Dev', 'User');
ALTER TABLE users ALTER COLUMN username SET NOT NULL;
ALTER TABLE projects ALTER COLUMN project_name SET NOT NULL;
ALTER TABLE tasks ALTER COLUMN task_name SET NOT NULL;
ALTER TABLE task_comments ALTER COLUMN comment_text SET NOT NULL;
ALTER TABLE projects ADD COLUMN version_number INTEGER DEFAULT 1;
ALTER TABLE tasks ADD COLUMN severity_level INTEGER DEFAULT 1;
ALTER TABLE users ADD COLUMN bio TEXT;
ALTER TABLE projects ADD COLUMN classification VARCHAR(20);
ALTER TABLE tasks ADD COLUMN sprint_id INTEGER;
ALTER TABLE users ADD COLUMN office_location VARCHAR(100);
ALTER TABLE projects ADD COLUMN is_confidential BOOLEAN DEFAULT FALSE;
ALTER TABLE tasks ADD COLUMN is_archived BOOLEAN DEFAULT FALSE;
ALTER TABLE task_comments ADD COLUMN reaction_count INTEGER DEFAULT 0;
ALTER TABLE project_assignments ADD COLUMN allocation_percentage INTEGER DEFAULT 100;
ALTER TABLE users ADD COLUMN twitter_handle VARCHAR(50);
ALTER TABLE projects ADD COLUMN region_code VARCHAR(10);
ALTER TABLE tasks ADD COLUMN dependency_task_id INTEGER;
ALTER TABLE task_history ADD COLUMN comment_ref TEXT;
ALTER TABLE project_assignments ADD COLUMN hourly_rate NUMERIC(10, 2);
ALTER TABLE users ADD COLUMN last_updated_by INTEGER;
ALTER TABLE projects ADD COLUMN target_market VARCHAR(50);
ALTER TABLE tasks ADD COLUMN quality_score INTEGER;
ALTER TABLE task_comments ADD COLUMN edit_count INTEGER DEFAULT 0;
ALTER TABLE project_assignments ADD COLUMN project_role_notes TEXT;
ALTER TABLE users ADD COLUMN slack_id VARCHAR(50);
ALTER TABLE projects ADD COLUMN parent_project_id INTEGER;
ALTER TABLE tasks ADD COLUMN environment_scope VARCHAR(50);
ALTER TABLE task_history ADD COLUMN is_reverted BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN project_access_level VARCHAR(20);
ALTER TABLE users ADD COLUMN timezone_offset INTEGER;
ALTER TABLE projects ADD COLUMN documentation_url TEXT;
ALTER TABLE tasks ADD COLUMN verification_status VARCHAR(20);
ALTER TABLE task_comments ADD COLUMN attachment_flag BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN primary_assignment BOOLEAN DEFAULT TRUE;