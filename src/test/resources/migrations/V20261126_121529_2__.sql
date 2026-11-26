DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS developer_role;

CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(50) UNIQUE NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    full_name VARCHAR(100),
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    last_login TIMESTAMP,
    bio TEXT,
    phone_number VARCHAR(20),
    department_id INTEGER
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(150) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    budget NUMERIC(15, 2),
    manager_id INTEGER REFERENCES users(user_id),
    status VARCHAR(50),
    priority INTEGER,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users(user_id),
    role_assigned VARCHAR(50),
    joined_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_lead BOOLEAN DEFAULT FALSE
);

CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    assigned_to INTEGER REFERENCES users(user_id),
    title VARCHAR(200) NOT NULL,
    details TEXT,
    due_date TIMESTAMP,
    estimated_hours INTEGER,
    actual_hours INTEGER,
    completion_percentage INTEGER DEFAULT 0,
    status VARCHAR(50)
);

CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    user_id INTEGER REFERENCES users(user_id),
    content TEXT NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_edited BOOLEAN DEFAULT FALSE
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users(user_id),
    assignment_date DATE DEFAULT CURRENT_DATE,
    assignment_type VARCHAR(50)
);

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER developer_role WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON users TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_members TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON tasks TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON task_comments TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_assignments TO project_manager;

GRANT SELECT ON users TO developer_role;
GRANT SELECT ON projects TO developer_role;
GRANT SELECT ON project_members TO developer_role;
GRANT SELECT, INSERT, UPDATE ON tasks TO developer_role;
GRANT SELECT, INSERT, UPDATE ON task_comments TO developer_role;
GRANT SELECT ON project_assignments TO developer_role;

ALTER TABLE users ADD COLUMN IF NOT EXISTS secondary_email VARCHAR(255);
ALTER TABLE users ADD COLUMN IF NOT EXISTS timezone VARCHAR(50) DEFAULT 'UTC';
ALTER TABLE users ADD COLUMN IF NOT EXISTS notification_settings VARCHAR(255);
ALTER TABLE users ADD COLUMN IF NOT EXISTS avatar_url VARCHAR(500);
ALTER TABLE users ADD COLUMN IF NOT EXISTS preferred_language VARCHAR(10);
ALTER TABLE users ADD COLUMN IF NOT EXISTS account_status VARCHAR(20);
ALTER TABLE users ADD COLUMN IF NOT EXISTS office_location VARCHAR(100);
ALTER TABLE users ADD COLUMN IF NOT EXISTS internal_notes TEXT;
ALTER TABLE users ADD COLUMN IF NOT EXISTS manager_id INTEGER;
ALTER TABLE users ADD COLUMN IF NOT EXISTS employee_id VARCHAR(50);

ALTER TABLE projects ADD COLUMN IF NOT EXISTS category VARCHAR(100);
ALTER TABLE projects ADD COLUMN IF NOT EXISTS tags TEXT[];
ALTER TABLE projects ADD COLUMN IF NOT EXISTS client_name VARCHAR(150);
ALTER TABLE projects ADD COLUMN IF NOT EXISTS contract_id VARCHAR(50);
ALTER TABLE projects ADD COLUMN IF NOT EXISTS internal_code VARCHAR(20);
ALTER TABLE projects ADD COLUMN IF NOT EXISTS visibility_level VARCHAR(20);
ALTER TABLE projects ADD COLUMN IF NOT EXISTS project_owner_email VARCHAR(255);
ALTER TABLE projects ADD COLUMN IF NOT EXISTS methodology VARCHAR(50);
ALTER TABLE projects ADD COLUMN IF NOT EXISTS risk_level VARCHAR(20);
ALTER TABLE projects ADD COLUMN IF NOT EXISTS documentation_url VARCHAR(500);

ALTER TABLE tasks ADD COLUMN IF NOT EXISTS created_by INTEGER;
ALTER TABLE tasks ADD COLUMN IF NOT EXISTS updated_by INTEGER;
ALTER TABLE tasks ADD COLUMN IF NOT EXISTS resolution_summary TEXT;
ALTER TABLE tasks ADD COLUMN IF NOT EXISTS blockers TEXT;
ALTER TABLE tasks ADD COLUMN IF NOT EXISTS dependency_ids INTEGER[];
ALTER TABLE tasks ADD COLUMN IF NOT EXISTS sprint_number INTEGER;
ALTER TABLE tasks ADD COLUMN IF NOT EXISTS environment VARCHAR(50);
ALTER TABLE tasks ADD COLUMN IF NOT EXISTS test_coverage NUMERIC(5, 2);
ALTER TABLE tasks ADD COLUMN IF NOT EXISTS qa_status VARCHAR(50);
ALTER TABLE tasks ADD COLUMN IF NOT EXISTS deploy_date TIMESTAMP;

ALTER TABLE task_comments ADD COLUMN IF NOT EXISTS reaction_code VARCHAR(10);
ALTER TABLE task_comments ADD COLUMN IF NOT EXISTS attachment_path VARCHAR(500);
ALTER TABLE task_comments ADD COLUMN IF NOT EXISTS is_pinned BOOLEAN DEFAULT FALSE;
ALTER TABLE task_comments ADD COLUMN IF NOT EXISTS thread_id INTEGER;
ALTER TABLE task_comments ADD COLUMN IF NOT EXISTS view_count INTEGER DEFAULT 0;
ALTER TABLE task_comments ADD COLUMN IF NOT EXISTS last_modified_at TIMESTAMP;
ALTER TABLE task_comments ADD COLUMN IF NOT EXISTS edit_history TEXT;
ALTER TABLE task_comments ADD COLUMN IF NOT EXISTS sentiment_score NUMERIC(3, 2);
ALTER TABLE task_comments ADD COLUMN IF NOT EXISTS category VARCHAR(50);
ALTER TABLE task_comments ADD COLUMN IF NOT EXISTS priority_tag VARCHAR(20);

ALTER TABLE project_assignments ADD COLUMN IF NOT EXISTS hours_allocated NUMERIC(8, 2);
ALTER TABLE project_assignments ADD COLUMN IF NOT EXISTS efficiency_ratio NUMERIC(5, 2);
ALTER TABLE project_assignments ADD COLUMN IF NOT EXISTS feedback_score INTEGER;
ALTER TABLE project_assignments ADD COLUMN IF NOT EXISTS is_active BOOLEAN DEFAULT TRUE;
ALTER TABLE project_assignments ADD COLUMN IF NOT EXISTS note_description TEXT;
ALTER TABLE project_assignments ADD COLUMN IF NOT EXISTS start_period DATE;
ALTER TABLE project_assignments ADD COLUMN IF NOT EXISTS end_period DATE;
ALTER TABLE project_assignments ADD COLUMN IF NOT EXISTS resource_level VARCHAR(20);
ALTER TABLE project_assignments ADD COLUMN IF NOT EXISTS supervisor_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN IF NOT EXISTS approval_status VARCHAR(20);