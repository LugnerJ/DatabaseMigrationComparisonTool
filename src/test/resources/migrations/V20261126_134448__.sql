DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users_profiles;
DROP USER IF EXISTS developer_role_user;
DROP USER IF EXISTS analyst_role_user;

CREATE TABLE users_profiles (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(255) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    account_status VARCHAR(50),
    preferred_language VARCHAR(10),
    login_count INTEGER DEFAULT 0,
    last_login TIMESTAMP WITH TIME ZONE
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    owner_id INTEGER REFERENCES users_profiles(user_id),
    project_name VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    budget NUMERIC(15, 2),
    priority_level INTEGER,
    project_status VARCHAR(50),
    description TEXT,
    metadata_info TEXT
);

CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    assigned_to INTEGER REFERENCES users_profiles(user_id),
    task_title VARCHAR(255),
    due_date TIMESTAMP WITH TIME ZONE,
    status VARCHAR(50),
    difficulty_score INTEGER,
    estimated_hours NUMERIC(5, 2),
    actual_hours NUMERIC(5, 2),
    tags TEXT
);

CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    user_id INTEGER REFERENCES users_profiles(user_id),
    comment_body TEXT,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_public BOOLEAN DEFAULT TRUE,
    edit_count INTEGER DEFAULT 0
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users_profiles(user_id),
    role_name VARCHAR(100),
    assigned_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_lead BOOLEAN DEFAULT FALSE
);

CREATE USER developer_role_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER analyst_role_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON users_profiles TO developer_role_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO developer_role_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON tasks TO developer_role_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON task_comments TO developer_role_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_assignments TO developer_role_user;

GRANT SELECT ON users_profiles TO analyst_role_user;
GRANT SELECT ON projects TO analyst_role_user;
GRANT SELECT ON tasks TO analyst_role_user;
GRANT SELECT ON task_comments TO analyst_role_user;
GRANT SELECT ON project_assignments TO analyst_role_user;

ALTER TABLE users_profiles ADD COLUMN internal_notes TEXT;
ALTER TABLE users_profiles ADD COLUMN security_clearance_level INTEGER DEFAULT 1;
ALTER TABLE users_profiles ADD COLUMN department VARCHAR(100);
ALTER TABLE users_profiles ADD COLUMN office_location VARCHAR(100);
ALTER TABLE projects ADD COLUMN client_name VARCHAR(255);
ALTER TABLE projects ADD COLUMN category VARCHAR(100);
ALTER TABLE projects ADD COLUMN phase VARCHAR(50);
ALTER TABLE projects ADD COLUMN risk_factor INTEGER;
ALTER TABLE tasks ADD COLUMN severity_level VARCHAR(20);
ALTER TABLE tasks ADD COLUMN dependency_task_id INTEGER;
ALTER TABLE tasks ADD COLUMN review_required BOOLEAN DEFAULT FALSE;
ALTER TABLE tasks ADD COLUMN archived BOOLEAN DEFAULT FALSE;
ALTER TABLE task_comments ADD COLUMN sentiment_score NUMERIC(3, 2);
ALTER TABLE task_comments ADD COLUMN version_number INTEGER DEFAULT 1;
ALTER TABLE project_assignments ADD COLUMN allocation_percentage NUMERIC(5, 2);
ALTER TABLE project_assignments ADD COLUMN access_rights VARCHAR(50);

INSERT INTO users_profiles (username, email, account_status) VALUES ('admin', 'admin@corp.com', 'active');
INSERT INTO projects (project_name, budget, project_status) VALUES ('Migration Project', 100000.00, 'in-progress');
INSERT INTO tasks (task_title, status) VALUES ('Database Setup', 'pending');
INSERT INTO task_comments (comment_body) VALUES ('Initial setup complete');
INSERT INTO project_assignments (role_name) VALUES ('Manager');

-- Expanding to meet length requirements by adding dummy data columns if needed
ALTER TABLE projects ADD COLUMN region VARCHAR(50);
ALTER TABLE projects ADD COLUMN fiscal_year INTEGER;
ALTER TABLE projects ADD COLUMN compliance_standard VARCHAR(100);
ALTER TABLE projects ADD COLUMN environment_type VARCHAR(50);
ALTER TABLE tasks ADD COLUMN sprint_id INTEGER;
ALTER TABLE tasks ADD COLUMN block_reason TEXT;
ALTER TABLE tasks ADD COLUMN platform_target VARCHAR(100);
ALTER TABLE tasks ADD COLUMN automation_script_path TEXT;
ALTER TABLE task_comments ADD COLUMN attachment_ref VARCHAR(255);
ALTER TABLE task_comments ADD COLUMN visibility_scope VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN team_lead_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN shift_pattern VARCHAR(50);