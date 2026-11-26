DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS application_user;
CREATE USER application_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(255) NOT NULL,
    email VARCHAR(255) NOT NULL,
    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    last_login TIMESTAMP,
    profile_bio TEXT,
    phone_number VARCHAR(50),
    preferred_language VARCHAR(10) DEFAULT 'en',
    timezone VARCHAR(100) DEFAULT 'UTC',
    account_status VARCHAR(50) DEFAULT 'verified',
    failed_attempts INT DEFAULT 0,
    lockout_time TIMESTAMP,
    two_factor_enabled BOOLEAN DEFAULT FALSE,
    avatar_url VARCHAR(500)
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    owner_id INT NOT NULL REFERENCES users(user_id),
    name VARCHAR(255) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    budget NUMERIC(15, 2),
    is_public BOOLEAN DEFAULT FALSE,
    project_status VARCHAR(50) DEFAULT 'planning',
    priority_level INT DEFAULT 1,
    client_name VARCHAR(255),
    internal_code VARCHAR(100),
    last_audit_date TIMESTAMP,
    risk_score FLOAT DEFAULT 0.0,
    documentation_path VARCHAR(500)
);
CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INT NOT NULL REFERENCES projects(project_id),
    assignee_id INT REFERENCES users(user_id),
    title VARCHAR(255) NOT NULL,
    details TEXT,
    due_date TIMESTAMP,
    completion_percentage INT DEFAULT 0,
    is_milestone BOOLEAN DEFAULT FALSE,
    complexity_points INT DEFAULT 1,
    tags VARCHAR(255),
    dependency_task_id INT,
    created_by_user_id INT REFERENCES users(user_id),
    task_category VARCHAR(100),
    feedback_notes TEXT,
    resolution_summary TEXT
);
CREATE TABLE project_members (
    membership_id SERIAL PRIMARY KEY,
    project_id INT NOT NULL REFERENCES projects(project_id),
    user_id INT NOT NULL REFERENCES users(user_id),
    role_name VARCHAR(100) DEFAULT 'contributor',
    joined_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_lead BOOLEAN DEFAULT FALSE,
    access_level INT DEFAULT 1,
    weekly_capacity_hours INT DEFAULT 40,
    notes TEXT,
    is_remote BOOLEAN DEFAULT TRUE,
    contract_type VARCHAR(100),
    department_code VARCHAR(50)
);
GRANT SELECT, INSERT, UPDATE ON users TO application_user;
GRANT SELECT, INSERT, UPDATE ON projects TO application_user;
GRANT SELECT, INSERT, UPDATE ON tasks TO application_user;
GRANT SELECT, INSERT, UPDATE ON project_members TO application_user;
ALTER TABLE users ADD COLUMN IF NOT EXISTS middle_name VARCHAR(255);
ALTER TABLE users ADD COLUMN IF NOT EXISTS secondary_email VARCHAR(255);
ALTER TABLE users ADD COLUMN IF NOT EXISTS mailing_address TEXT;
ALTER TABLE users ADD COLUMN IF NOT EXISTS emergency_contact_name VARCHAR(255);
ALTER TABLE users ADD COLUMN IF NOT EXISTS emergency_contact_phone VARCHAR(50);
ALTER TABLE users ADD COLUMN IF NOT EXISTS date_of_birth DATE;
ALTER TABLE users ADD COLUMN IF NOT EXISTS gender VARCHAR(50);
ALTER TABLE users ADD COLUMN IF NOT EXISTS nationality VARCHAR(100);
ALTER TABLE projects ADD COLUMN IF NOT EXISTS objective_statement TEXT;
ALTER TABLE projects ADD COLUMN IF NOT EXISTS success_criteria TEXT;
ALTER TABLE projects ADD COLUMN IF NOT EXISTS resource_allocation_notes TEXT;
ALTER TABLE projects ADD COLUMN IF NOT EXISTS cloud_provider_id VARCHAR(200);
ALTER TABLE projects ADD COLUMN IF NOT EXISTS server_environment VARCHAR(100);
ALTER TABLE projects ADD COLUMN IF NOT EXISTS git_repository_url VARCHAR(500);
ALTER TABLE tasks ADD COLUMN IF NOT EXISTS sprint_number INT;
ALTER TABLE tasks ADD COLUMN IF NOT EXISTS effort_estimate_hours FLOAT;
ALTER TABLE tasks ADD COLUMN IF NOT EXISTS qa_verified_by INT;
ALTER TABLE tasks ADD COLUMN IF NOT EXISTS bug_severity_level INT;
ALTER TABLE tasks ADD COLUMN IF NOT EXISTS platform_target VARCHAR(100);
ALTER TABLE project_members ADD COLUMN IF NOT EXISTS approved_by_manager_id INT;
ALTER TABLE project_members ADD COLUMN IF NOT EXISTS performance_rating FLOAT;
ALTER TABLE project_members ADD COLUMN IF NOT EXISTS termination_reason TEXT;
INSERT INTO users (username, email) VALUES ('admin_system', 'admin@example.com');
INSERT INTO projects (owner_id, name) VALUES (1, 'Alpha Migration Project');
INSERT INTO tasks (project_id, title, assignee_id) VALUES (1, 'Database Schema Setup', 1);
INSERT INTO project_members (project_id, user_id) VALUES (1, 1);
UPDATE users SET is_active = TRUE WHERE username = 'admin_system';
UPDATE projects SET project_status = 'active' WHERE name = 'Alpha Migration Project';
UPDATE tasks SET completion_percentage = 100 WHERE title = 'Database Schema Setup';
UPDATE project_members SET role_name = 'Architect' WHERE user_id = 1;