DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS project_logs;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS migration_user;
CREATE USER migration_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(255) NOT NULL,
    email VARCHAR(255) NOT NULL,
    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    last_login TIMESTAMP,
    login_count INT DEFAULT 0,
    user_role VARCHAR(50) DEFAULT 'viewer',
    bio TEXT,
    phone_number VARCHAR(20)
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    owner_id INT NOT NULL,
    project_name VARCHAR(500) NOT NULL,
    description TEXT,
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    status VARCHAR(50) DEFAULT 'pending',
    priority INT DEFAULT 1,
    department VARCHAR(255),
    is_public BOOLEAN DEFAULT FALSE,
    external_reference VARCHAR(100)
);
CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INT NOT NULL,
    assigned_user_id INT,
    task_name VARCHAR(500) NOT NULL,
    task_details TEXT,
    due_date TIMESTAMP,
    is_completed BOOLEAN DEFAULT FALSE,
    complexity_level INT DEFAULT 1,
    estimated_hours INT DEFAULT 0,
    actual_hours INT DEFAULT 0,
    tags TEXT[],
    CONSTRAINT fk_project FOREIGN KEY (project_id) REFERENCES projects(project_id),
    CONSTRAINT fk_assigned_user FOREIGN KEY (assigned_user_id) REFERENCES users(user_id)
);
CREATE TABLE project_members (
    membership_id SERIAL PRIMARY KEY,
    project_id INT NOT NULL,
    user_id INT NOT NULL,
    role_in_project VARCHAR(100),
    joined_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    permission_level INT DEFAULT 1,
    is_lead BOOLEAN DEFAULT FALSE,
    CONSTRAINT fk_project_mem FOREIGN KEY (project_id) REFERENCES projects(project_id),
    CONSTRAINT fk_user_mem FOREIGN KEY (user_id) REFERENCES users(user_id)
);
CREATE TABLE project_logs (
    log_id SERIAL PRIMARY KEY,
    project_id INT NOT NULL,
    actor_id INT NOT NULL,
    action_type VARCHAR(100),
    log_details TEXT,
    log_timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    ip_address VARCHAR(45),
    severity_level INT DEFAULT 0,
    is_archived BOOLEAN DEFAULT FALSE,
    change_summary TEXT,
    CONSTRAINT fk_project_log FOREIGN KEY (project_id) REFERENCES projects(project_id),
    CONSTRAINT fk_actor_log FOREIGN KEY (actor_id) REFERENCES users(user_id)
);
ALTER TABLE users ADD COLUMN IF NOT EXISTS middle_name VARCHAR(255);
ALTER TABLE users ADD COLUMN IF NOT EXISTS email_verified BOOLEAN DEFAULT FALSE;
ALTER TABLE users ADD COLUMN IF NOT EXISTS office_location VARCHAR(255);
ALTER TABLE users ADD COLUMN IF NOT EXISTS preferred_language VARCHAR(10);
ALTER TABLE users ADD COLUMN IF NOT EXISTS theme_preference VARCHAR(20);
ALTER TABLE projects ADD COLUMN IF NOT EXISTS category VARCHAR(255);
ALTER TABLE projects ADD COLUMN IF NOT EXISTS region VARCHAR(100);
ALTER TABLE projects ADD COLUMN IF NOT EXISTS company_id INT;
ALTER TABLE projects ADD COLUMN IF NOT EXISTS currency_code VARCHAR(3);
ALTER TABLE projects ADD COLUMN IF NOT EXISTS documentation_url TEXT;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS parent_task_id INT;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS blocker_task_id INT;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS review_status VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS quality_score INT;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS sprint_id INT;
ALTER TABLE project_members ADD COLUMN IF NOT EXISTS invited_by INT;
ALTER TABLE project_members ADD COLUMN IF NOT EXISTS invitation_status VARCHAR(50);
ALTER TABLE project_members ADD COLUMN IF NOT EXISTS access_start_date DATE;
ALTER TABLE project_members ADD COLUMN IF NOT EXISTS access_end_date DATE;
ALTER TABLE project_members ADD COLUMN IF NOT EXISTS notify_on_change BOOLEAN DEFAULT TRUE;
ALTER TABLE project_logs ADD COLUMN IF NOT EXISTS session_id VARCHAR(255);
ALTER TABLE project_logs ADD COLUMN IF NOT EXISTS request_id VARCHAR(255);
ALTER TABLE project_logs ADD COLUMN IF NOT EXISTS application_version VARCHAR(20);
ALTER TABLE project_logs ADD COLUMN IF NOT EXISTS environment_name VARCHAR(50);
ALTER TABLE project_logs ADD COLUMN IF NOT EXISTS audit_signature TEXT;
GRANT SELECT, INSERT, UPDATE, DELETE ON users TO migration_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO migration_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO migration_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_members TO migration_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_logs TO migration_user;
INSERT INTO users (username, email, bio) VALUES ('admin', 'admin@example.com', 'System Administrator');
INSERT INTO projects (owner_id, project_name, status) VALUES (1, 'Initial Project', 'active');
INSERT INTO project_tasks (project_id, task_name) VALUES (1, 'Database Initialization');
INSERT INTO project_members (project_id, user_id, role_in_project) VALUES (1, 1, 'Owner');
INSERT INTO project_logs (project_id, actor_id, action_type) VALUES (1, 1, 'CREATE');