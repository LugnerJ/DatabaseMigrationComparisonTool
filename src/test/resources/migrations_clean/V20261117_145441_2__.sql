DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS project_manager_app;
DROP USER IF EXISTS developer_app;

CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(100) UNIQUE NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    full_name VARCHAR(255),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    role VARCHAR(50) DEFAULT 'user',
    last_login TIMESTAMP,
    preferences TEXT,
    account_status VARCHAR(50)
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    description TEXT,
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    owner_id INTEGER REFERENCES users(user_id),
    status VARCHAR(50),
    priority_level INTEGER,
    client_name VARCHAR(255),
    tags TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users(user_id),
    role_in_project VARCHAR(50),
    joined_date DATE DEFAULT CURRENT_DATE,
    permission_level INTEGER,
    is_lead BOOLEAN DEFAULT FALSE
);

CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    assigned_to INTEGER REFERENCES users(user_id),
    title VARCHAR(255) NOT NULL,
    description TEXT,
    status VARCHAR(50),
    due_date TIMESTAMP,
    priority INTEGER,
    estimated_hours INTEGER,
    actual_hours INTEGER,
    completion_percentage INTEGER,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    user_id INTEGER REFERENCES users(user_id),
    comment_text TEXT NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_internal BOOLEAN DEFAULT FALSE,
    attachment_ref VARCHAR(255),
    edit_count INTEGER DEFAULT 0
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    assigned_user_id INTEGER REFERENCES users(user_id),
    assignment_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    notes TEXT,
    is_active BOOLEAN DEFAULT TRUE,
    hours_allocated INTEGER,
    review_required BOOLEAN DEFAULT FALSE
);

CREATE USER project_manager_app WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER developer_app WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON users TO project_manager_app;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO project_manager_app;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_members TO project_manager_app;
GRANT SELECT, INSERT, UPDATE, DELETE ON tasks TO project_manager_app;
GRANT SELECT, INSERT, UPDATE, DELETE ON task_comments TO project_manager_app;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_assignments TO project_manager_app;

GRANT SELECT ON users TO developer_app;
GRANT SELECT ON projects TO developer_app;
GRANT SELECT ON project_members TO developer_app;
GRANT SELECT, INSERT, UPDATE ON tasks TO developer_app;
GRANT SELECT, INSERT, UPDATE ON task_comments TO developer_app;
GRANT SELECT ON project_assignments TO developer_app;

ALTER TABLE users ADD COLUMN bio TEXT;
ALTER TABLE users ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE users ADD COLUMN department VARCHAR(100);
ALTER TABLE users ADD COLUMN office_location VARCHAR(100);
ALTER TABLE users ADD COLUMN timezone VARCHAR(50);
ALTER TABLE users ADD COLUMN language_preference VARCHAR(10);
ALTER TABLE users ADD COLUMN theme_setting VARCHAR(20);
ALTER TABLE projects ADD COLUMN version_number INTEGER DEFAULT 1;
ALTER TABLE projects ADD COLUMN category VARCHAR(100);
ALTER TABLE projects ADD COLUMN department_id INTEGER;
ALTER TABLE projects ADD COLUMN is_archived BOOLEAN DEFAULT FALSE;
ALTER TABLE tasks ADD COLUMN story_points INTEGER;
ALTER TABLE tasks ADD COLUMN blocker_id INTEGER;
ALTER TABLE tasks ADD COLUMN verification_status VARCHAR(50);
ALTER TABLE tasks ADD COLUMN review_comments TEXT;
ALTER TABLE task_comments ADD COLUMN reaction_code VARCHAR(10);
ALTER TABLE task_comments ADD COLUMN visibility_scope VARCHAR(20);

INSERT INTO users (username, email, full_name, role) VALUES ('admin', 'admin@corp.com', 'System Admin', 'admin');
INSERT INTO projects (name, description, status) VALUES ('Initial Infrastructure', 'Setup base databases', 'in_progress');

COMMENT ON TABLE users IS 'Master table for all system users';
COMMENT ON COLUMN users.email IS 'Primary contact email for users';
COMMENT ON TABLE projects IS 'Table containing details about ongoing projects';
COMMENT ON COLUMN projects.budget IS 'Financial budget for the project';