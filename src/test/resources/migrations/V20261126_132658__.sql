DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users_system;
DROP USER IF EXISTS application_user;
CREATE USER application_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE users_system (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(100) NOT NULL,
    email VARCHAR(255) NOT NULL,
    active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    last_login TIMESTAMP,
    profile_data TEXT,
    department VARCHAR(100),
    rank_level INTEGER DEFAULT 1,
    is_admin BOOLEAN DEFAULT FALSE,
    failed_attempts INTEGER DEFAULT 0,
    locked_until TIMESTAMP,
    security_token UUID DEFAULT gen_random_uuid(),
    session_timeout INTEGER DEFAULT 3600,
    preferences TEXT
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    description TEXT,
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    status VARCHAR(50) DEFAULT 'planned',
    priority INTEGER DEFAULT 1,
    manager_id INTEGER REFERENCES users_system(user_id),
    category VARCHAR(100),
    is_public BOOLEAN DEFAULT FALSE,
    tags TEXT[],
    repo_url VARCHAR(500),
    documentation_link VARCHAR(500),
    archive_status BOOLEAN DEFAULT FALSE
);
CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users_system(user_id),
    role VARCHAR(100),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    contribution_score INTEGER DEFAULT 0,
    notes TEXT,
    reporting_line INTEGER
);
CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title VARCHAR(255) NOT NULL,
    task_details TEXT,
    assigned_to INTEGER REFERENCES users_system(user_id),
    due_date TIMESTAMP,
    completed_at TIMESTAMP,
    difficulty_rating INTEGER,
    estimated_hours INTEGER,
    actual_hours INTEGER,
    dependency_task_id INTEGER,
    status_code VARCHAR(20) DEFAULT 'TODO',
    version_number INTEGER DEFAULT 1,
    audit_log TEXT,
    is_blocked BOOLEAN DEFAULT FALSE,
    flag_urgent BOOLEAN DEFAULT FALSE,
    attachment_path VARCHAR(1000)
);
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE users_system TO application_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE projects TO application_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE project_members TO application_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE project_tasks TO application_user;
INSERT INTO users_system (username, email, department, rank_level, is_admin) VALUES ('admin_root', 'admin@corp.com', 'IT', 10, TRUE);
INSERT INTO projects (project_name, budget, status) VALUES ('Migration Project', 50000.00, 'active');
INSERT INTO project_tasks (project_id, title, status_code) VALUES (1, 'Initial Schema Setup', 'IN_PROGRESS');
INSERT INTO project_tasks (project_id, title, status_code) VALUES (1, 'Security Audit', 'TODO');
INSERT INTO project_tasks (project_id, title, status_code) VALUES (1, 'User Permissions', 'TODO');
INSERT INTO project_tasks (project_id, title, status_code) VALUES (1, 'Documentation Draft', 'TODO');
INSERT INTO project_tasks (project_id, title, status_code) VALUES (1, 'API Integration', 'TODO');
INSERT INTO project_tasks (project_id, title, status_code) VALUES (1, 'Performance Tuning', 'TODO');
INSERT INTO project_tasks (project_id, title, status_code) VALUES (1, 'Load Testing', 'TODO');
INSERT INTO project_tasks (project_id, title, status_code) VALUES (1, 'User Acceptance Testing', 'TODO');
INSERT INTO project_tasks (project_id, title, status_code) VALUES (1, 'Deployment Preparation', 'TODO');
INSERT INTO project_tasks (project_id, title, status_code) VALUES (1, 'Post-Migration cleanup', 'TODO');
ALTER TABLE users_system ADD COLUMN IF NOT EXISTS phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN IF NOT EXISTS customer_reference VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS reviewer_id INTEGER REFERENCES users_system(user_id);
ALTER TABLE project_members ADD COLUMN IF NOT EXISTS hourly_rate NUMERIC(10, 2);
ALTER TABLE users_system ADD COLUMN IF NOT EXISTS country_code CHAR(3);
ALTER TABLE projects ADD COLUMN IF NOT EXISTS internal_code CHAR(10);
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS sprint_id INTEGER;
ALTER TABLE users_system ADD COLUMN IF NOT EXISTS timezone VARCHAR(50);
ALTER TABLE projects ADD COLUMN IF NOT EXISTS color_theme VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS epic_name VARCHAR(100);
ALTER TABLE users_system ADD COLUMN IF NOT EXISTS last_ip_address VARCHAR(45);
ALTER TABLE projects ADD COLUMN IF NOT EXISTS location_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS external_id VARCHAR(100);
ALTER TABLE users_system ADD COLUMN IF NOT EXISTS signature_blob TEXT;
ALTER TABLE projects ADD COLUMN IF NOT EXISTS template_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS milestone_id INTEGER;
ALTER TABLE users_system ADD COLUMN IF NOT EXISTS bio_content TEXT;
ALTER TABLE projects ADD COLUMN IF NOT EXISTS visibility_scope VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS work_order_id VARCHAR(50);
ALTER TABLE users_system ADD COLUMN IF NOT EXISTS avatar_url VARCHAR(500);
ALTER TABLE projects ADD COLUMN IF NOT EXISTS phase_count INTEGER;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS resource_id INTEGER;
ALTER TABLE users_system ADD COLUMN IF NOT EXISTS social_handle VARCHAR(100);
ALTER TABLE projects ADD COLUMN IF NOT EXISTS recurrence_pattern VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS subtask_count INTEGER;
ALTER TABLE users_system ADD COLUMN IF NOT EXISTS notification_settings TEXT;
ALTER TABLE projects ADD COLUMN IF NOT EXISTS legal_entity_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS severity_level VARCHAR(20);
ALTER TABLE users_system ADD COLUMN IF NOT EXISTS encryption_key_id VARCHAR(100);
ALTER TABLE projects ADD COLUMN IF NOT EXISTS industry_sector VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS closure_reason TEXT;
ALTER TABLE users_system ADD COLUMN IF NOT EXISTS referral_code VARCHAR(50);
ALTER TABLE projects ADD COLUMN IF NOT EXISTS cost_center_id VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS ticket_id VARCHAR(50)