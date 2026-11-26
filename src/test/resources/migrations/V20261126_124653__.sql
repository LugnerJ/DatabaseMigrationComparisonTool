DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users_profiles;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS team_member;

CREATE TABLE users_profiles (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(100) NOT NULL UNIQUE,
    email_address VARCHAR(255) NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    account_balance NUMERIC(15, 2) DEFAULT 0.00,
    department_code VARCHAR(10),
    job_title VARCHAR(100),
    phone_number VARCHAR(20),
    office_location VARCHAR(100),
    manager_id INTEGER,
    access_level INTEGER DEFAULT 1
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(200) NOT NULL,
    project_description TEXT,
    start_date DATE,
    end_date DATE,
    budget_allocated NUMERIC(15, 2),
    is_public BOOLEAN DEFAULT FALSE,
    project_category VARCHAR(50),
    priority_level INTEGER,
    created_by INTEGER REFERENCES users_profiles(user_id)
);

CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_title VARCHAR(250) NOT NULL,
    task_details TEXT,
    status_code VARCHAR(20),
    due_date TIMESTAMP WITH TIME ZONE,
    assigned_user_id INTEGER REFERENCES users_profiles(user_id),
    estimated_hours INTEGER,
    actual_hours INTEGER,
    is_flagged BOOLEAN DEFAULT FALSE
);

CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    comment_author_id INTEGER REFERENCES users_profiles(user_id),
    comment_body TEXT,
    posted_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_private BOOLEAN DEFAULT FALSE
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users_profiles(user_id),
    role_name VARCHAR(50),
    joined_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER team_member WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON users_profiles TO project_manager;
GRANT SELECT, INSERT, UPDATE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE ON tasks TO project_manager;
GRANT SELECT, INSERT, UPDATE ON task_comments TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO project_manager;

GRANT SELECT ON users_profiles TO team_member;
GRANT SELECT ON projects TO team_member;
GRANT SELECT, UPDATE ON tasks TO team_member;
GRANT SELECT, INSERT ON task_comments TO team_member;
GRANT SELECT ON project_assignments TO team_member;

ALTER TABLE users_profiles ADD COLUMN internal_note TEXT;
ALTER TABLE users_profiles ADD COLUMN last_login TIMESTAMP WITH TIME ZONE;
ALTER TABLE users_profiles ADD COLUMN password_hash VARCHAR(512);
ALTER TABLE users_profiles ADD COLUMN password_salt VARCHAR(128);
ALTER TABLE users_profiles ADD COLUMN mfa_secret VARCHAR(64);
ALTER TABLE users_profiles ADD COLUMN language_preference VARCHAR(10);
ALTER TABLE users_profiles ADD COLUMN theme_preference VARCHAR(20);
ALTER TABLE projects ADD COLUMN version_number INTEGER DEFAULT 1;
ALTER TABLE projects ADD COLUMN archive_status BOOLEAN DEFAULT FALSE;
ALTER TABLE tasks ADD COLUMN parent_task_id INTEGER;
ALTER TABLE tasks ADD COLUMN dependency_task_id INTEGER;
ALTER TABLE tasks ADD COLUMN complexity_score INTEGER DEFAULT 0;
ALTER TABLE tasks ADD COLUMN effort_estimate INTEGER DEFAULT 0;
ALTER TABLE tasks ADD COLUMN quality_gate_passed BOOLEAN DEFAULT FALSE;
ALTER TABLE task_comments ADD COLUMN reaction_count INTEGER DEFAULT 0;
ALTER TABLE task_comments ADD COLUMN edit_count INTEGER DEFAULT 0;
ALTER TABLE project_assignments ADD COLUMN work_allocation_percentage INTEGER DEFAULT 100;
ALTER TABLE project_assignments ADD COLUMN is_primary_assignment BOOLEAN DEFAULT TRUE;

CREATE INDEX idx_users_username ON users_profiles(username);
CREATE INDEX idx_projects_name ON projects(project_name);
CREATE INDEX idx_tasks_project ON tasks(project_id);
CREATE INDEX idx_tasks_assigned ON tasks(assigned_user_id);
CREATE INDEX idx_comments_task ON task_comments(task_id);
CREATE INDEX idx_assignments_user ON project_assignments(user_id);

INSERT INTO users_profiles (username, email_address, job_title) VALUES ('admin_user', 'admin@org.com', 'System Administrator');
INSERT INTO projects (project_name, project_description) VALUES ('Cloud Migration', 'Migrate on-prem servers to cloud');
INSERT INTO tasks (task_title, status_code) VALUES ('Setup VPC', 'IN_PROGRESS');
INSERT INTO task_comments (task_id, comment_author_id, comment_body) VALUES (1, 1, 'Initial setup started');
INSERT INTO project_assignments (project_id, user_id, role_name) VALUES (1, 1, 'Lead');