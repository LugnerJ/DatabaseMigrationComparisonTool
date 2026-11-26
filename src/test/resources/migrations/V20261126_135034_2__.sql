DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users_profiles;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS developer_user;

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    description TEXT,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    budget NUMERIC(15, 2),
    is_active BOOLEAN DEFAULT TRUE,
    priority INT DEFAULT 1,
    client_name VARCHAR(100),
    department_code VARCHAR(10)
);

CREATE TABLE users_profiles (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(50) UNIQUE NOT NULL,
    email VARCHAR(255) NOT NULL,
    hire_date DATE,
    department_id INT,
    is_admin BOOLEAN DEFAULT FALSE,
    security_clearance_level INT DEFAULT 0,
    last_login TIMESTAMP WITH TIME ZONE
);

CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(id),
    title VARCHAR(200) NOT NULL,
    assigned_to INT REFERENCES users_profiles(user_id),
    due_date DATE,
    status_code INT DEFAULT 0,
    estimated_hours FLOAT,
    actual_hours FLOAT,
    task_complexity INT
);

CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INT REFERENCES tasks(task_id),
    author_id INT REFERENCES users_profiles(user_id),
    comment_body TEXT,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(id),
    user_id INT REFERENCES users_profiles(user_id),
    role_description VARCHAR(100),
    start_date DATE
);

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER developer_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE ON tasks TO project_manager;
GRANT SELECT ON users_profiles TO project_manager;
GRANT SELECT ON task_comments TO project_manager;
GRANT SELECT ON project_assignments TO project_manager;

GRANT SELECT ON projects TO developer_user;
GRANT SELECT, UPDATE (status_code, actual_hours) ON tasks TO developer_user;
GRANT SELECT, INSERT ON task_comments TO developer_user;

ALTER TABLE projects ADD COLUMN version_number INT DEFAULT 1;
ALTER TABLE projects ADD COLUMN last_modified_by VARCHAR(50);
ALTER TABLE projects ADD COLUMN internal_tag VARCHAR(50);
ALTER TABLE projects ADD COLUMN region_id INT;
ALTER TABLE projects ADD COLUMN audit_log_ref UUID;

ALTER TABLE tasks ADD COLUMN severity_level INT DEFAULT 1;
ALTER TABLE tasks ADD COLUMN blocker_task_id INT;
ALTER TABLE tasks ADD COLUMN environment_target VARCHAR(20);
ALTER TABLE tasks ADD COLUMN is_archived BOOLEAN DEFAULT FALSE;
ALTER TABLE tasks ADD COLUMN updated_at TIMESTAMP WITH TIME ZONE;

ALTER TABLE users_profiles ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE users_profiles ADD COLUMN emergency_contact VARCHAR(100);
ALTER TABLE users_profiles ADD COLUMN office_location VARCHAR(50);
ALTER TABLE users_profiles ADD COLUMN access_key_id VARCHAR(100);
ALTER TABLE users_profiles ADD COLUMN is_remote BOOLEAN DEFAULT FALSE;

ALTER TABLE task_comments ADD COLUMN reaction_count INT DEFAULT 0;
ALTER TABLE task_comments ADD COLUMN is_internal_only BOOLEAN DEFAULT FALSE;
ALTER TABLE task_comments ADD COLUMN edited_at TIMESTAMP WITH TIME ZONE;
ALTER TABLE task_comments ADD COLUMN attachment_path TEXT;
ALTER TABLE task_comments ADD COLUMN sentiment_score FLOAT;

ALTER TABLE project_assignments ADD COLUMN end_date DATE;
ALTER TABLE project_assignments ADD COLUMN utilization_percentage INT;
ALTER TABLE project_assignments ADD COLUMN cost_center VARCHAR(20);
ALTER TABLE project_assignments ADD COLUMN reporting_manager_id INT;
ALTER TABLE project_assignments ADD COLUMN security_group_id INT;

INSERT INTO projects (name, description, budget, client_name) VALUES ('Alpha', 'Core infrastructure', 50000.00, 'Acme Corp');
INSERT INTO users_profiles (username, email) VALUES ('admin_user', 'admin@company.com');
INSERT INTO tasks (project_id, title, assigned_to) VALUES (1, 'Initial Setup', 1);
INSERT INTO task_comments (task_id, author_id, comment_body) VALUES (1, 1, 'Starting phase one');
INSERT INTO project_assignments (project_id, user_id, role_description) VALUES (1, 1, 'Lead Architect');

CREATE INDEX idx_projects_name ON projects(name);
CREATE INDEX idx_tasks_project ON tasks(project_id);
CREATE INDEX idx_tasks_status ON tasks(status_code);
CREATE INDEX idx_comments_task ON task_comments(task_id);
CREATE INDEX idx_profiles_username ON users_profiles(username);
CREATE INDEX idx_assignments_user ON project_assignments(user_id);
CREATE INDEX idx_projects_client ON projects(client_name);
CREATE INDEX idx_tasks_due ON tasks(due_date);
CREATE INDEX idx_comments_author ON task_comments(author_id);
CREATE INDEX idx_assignments_project ON project_assignments(project_id);
CREATE INDEX idx_projects_active ON projects(is_active);
CREATE INDEX idx_profiles_email ON users_profiles(email);
CREATE INDEX idx_tasks_severity ON tasks(severity_level);
CREATE INDEX idx_comments_created ON task_comments(created_at);
CREATE INDEX idx_projects_budget ON projects(budget);
CREATE INDEX idx_tasks_complexity ON tasks(task_complexity);
CREATE INDEX idx_profiles_location ON users_profiles(office_location);
CREATE INDEX idx_assignments_role ON project_assignments(role_description);
CREATE INDEX idx_projects_dept ON projects(department_code);
CREATE INDEX idx_tasks_env ON tasks(environment_target);