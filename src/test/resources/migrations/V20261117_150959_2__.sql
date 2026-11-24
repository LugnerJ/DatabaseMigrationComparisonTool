DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS user_profiles;
DROP TABLE IF EXISTS system_users;
DROP USER IF EXISTS service_app_user;
DROP USER IF EXISTS report_generator_user;

CREATE TABLE system_users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(100) UNIQUE NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    access_level INTEGER DEFAULT 1,
    last_login TIMESTAMP
);

CREATE TABLE user_profiles (
    profile_id SERIAL PRIMARY KEY,
    user_id INTEGER UNIQUE REFERENCES system_users(user_id),
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    bio TEXT,
    phone_number VARCHAR(20),
    emergency_contact VARCHAR(100),
    date_of_birth DATE,
    physical_address VARCHAR(500),
    postal_code VARCHAR(20),
    preferences_theme VARCHAR(50) DEFAULT 'dark',
    notification_email BOOLEAN DEFAULT TRUE
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(200) NOT NULL,
    project_code VARCHAR(20) UNIQUE NOT NULL,
    start_date DATE NOT NULL,
    end_date DATE,
    budget NUMERIC(15, 2),
    client_name VARCHAR(200),
    manager_id INTEGER REFERENCES system_users(user_id),
    status VARCHAR(50) DEFAULT 'planned',
    priority_rank INTEGER DEFAULT 0,
    tags TEXT[],
    is_internal BOOLEAN DEFAULT FALSE
);

CREATE TABLE project_members (
    membership_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES system_users(user_id),
    role_name VARCHAR(100),
    joined_date DATE DEFAULT CURRENT_DATE,
    is_lead BOOLEAN DEFAULT FALSE,
    hourly_rate NUMERIC(10, 2)
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    assigned_to INTEGER REFERENCES system_users(user_id),
    title VARCHAR(255) NOT NULL,
    description TEXT,
    due_date TIMESTAMP,
    is_completed BOOLEAN DEFAULT FALSE,
    difficulty_score INTEGER DEFAULT 1,
    estimated_hours INTEGER DEFAULT 0,
    actual_hours INTEGER DEFAULT 0,
    dependency_task_id INTEGER REFERENCES project_tasks(task_id),
    workflow_step VARCHAR(50)
);

CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(task_id),
    author_id INTEGER REFERENCES system_users(user_id),
    content TEXT NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_flagged BOOLEAN DEFAULT FALSE,
    attachment_ref VARCHAR(255)
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(task_id),
    resource_id INTEGER REFERENCES system_users(user_id),
    allocation_percentage INTEGER DEFAULT 100,
    start_date DATE,
    end_date DATE,
    comments TEXT
);

CREATE USER service_app_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER report_generator_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON system_users TO service_app_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON user_profiles TO service_app_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO service_app_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_members TO service_app_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO service_app_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON task_comments TO service_app_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_assignments TO service_app_user;

GRANT SELECT ON system_users TO report_generator_user;
GRANT SELECT ON projects TO report_generator_user;
GRANT SELECT ON project_tasks TO report_generator_user;
GRANT SELECT ON project_assignments TO report_generator_user;

CREATE INDEX idx_user_username ON system_users(username);
CREATE INDEX idx_project_code ON projects(project_code);
CREATE INDEX idx_task_due_date ON project_tasks(due_date);
CREATE INDEX idx_task_assigned_to ON project_tasks(assigned_to);
CREATE INDEX idx_comment_task_id ON task_comments(task_id);
CREATE INDEX idx_member_project_id ON project_members(project_id);
CREATE INDEX idx_assignment_resource_id ON project_assignments(resource_id);
CREATE INDEX idx_project_manager_id ON projects(manager_id);
CREATE INDEX idx_user_email ON system_users(email);
CREATE INDEX idx_task_workflow ON project_tasks(workflow_step);

INSERT INTO system_users (username, email, access_level) VALUES ('admin', 'admin@sys.local', 99);
INSERT INTO projects (project_name, project_code, start_date, manager_id) VALUES ('Initial Setup', 'SETUP-001', CURRENT_DATE, 1);
INSERT INTO user_profiles (user_id, first_name, last_name) VALUES (1, 'System', 'Admin');

ALTER TABLE system_users ADD COLUMN meta_data TEXT;
ALTER TABLE projects ADD COLUMN version_number INTEGER DEFAULT 1;
ALTER TABLE project_tasks ADD COLUMN priority_level VARCHAR(20) DEFAULT 'medium';
ALTER TABLE project_members ADD COLUMN security_clearance INTEGER DEFAULT 1;
ALTER TABLE task_comments ADD COLUMN edit_count INTEGER DEFAULT 0;
ALTER TABLE project_assignments ADD COLUMN phase_id INTEGER DEFAULT 0;
ALTER TABLE user_profiles ADD COLUMN language_code VARCHAR(5) DEFAULT 'en';
ALTER TABLE projects ADD COLUMN color_code VARCHAR(7) DEFAULT '#FFFFFF';
ALTER TABLE system_users ADD COLUMN phone_region VARCHAR(10) DEFAULT 'US';
ALTER TABLE project_tasks ADD COLUMN labels VARCHAR(100)[];