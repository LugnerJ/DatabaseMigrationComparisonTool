DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS project_milestones;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users;
DROP ROLE IF EXISTS app_user_role;
DROP ROLE IF EXISTS app_read_only_role;
DROP ROLE IF EXISTS app_admin_user;
CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(255) NOT NULL UNIQUE,
    email VARCHAR(255) NOT NULL UNIQUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    account_status VARCHAR(50) DEFAULT 'verified',
    last_login TIMESTAMP,
    preferences_theme VARCHAR(20) DEFAULT 'light',
    notification_level INTEGER DEFAULT 1,
    failed_attempts INTEGER DEFAULT 0
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    description TEXT,
    owner_id INTEGER REFERENCES users(user_id),
    start_date DATE,
    end_date DATE,
    budget NUMERIC(15, 2),
    is_public BOOLEAN DEFAULT FALSE,
    project_code VARCHAR(10) UNIQUE,
    status VARCHAR(50) DEFAULT 'planning'
);
CREATE TABLE project_milestones (
    milestone_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    milestone_name VARCHAR(255),
    due_date DATE,
    is_completed BOOLEAN DEFAULT FALSE,
    priority_level INTEGER DEFAULT 1,
    assigned_reviewer INTEGER REFERENCES users(user_id),
    comments TEXT,
    internal_notes TEXT,
    last_updated TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users(user_id),
    role_title VARCHAR(100),
    joined_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_lead BOOLEAN DEFAULT FALSE,
    permission_level INTEGER DEFAULT 1,
    department VARCHAR(100),
    contract_type VARCHAR(50),
    is_remote BOOLEAN DEFAULT TRUE
);
CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_name VARCHAR(255),
    assignee_id INTEGER REFERENCES users(user_id),
    deadline TIMESTAMP,
    is_critical BOOLEAN DEFAULT FALSE,
    hours_estimated NUMERIC(10, 2),
    category VARCHAR(100),
    task_sequence INTEGER,
    parent_task_id INTEGER REFERENCES project_tasks(task_id)
);
CREATE ROLE app_user_role;
CREATE ROLE app_read_only_role;
CREATE USER app_admin_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT ON users TO app_read_only_role;
GRANT SELECT ON projects TO app_read_only_role;
GRANT SELECT ON project_milestones TO app_read_only_role;
GRANT SELECT ON project_members TO app_read_only_role;
GRANT SELECT ON project_tasks TO app_read_only_role;
GRANT SELECT, INSERT, UPDATE, DELETE ON users TO app_user_role;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO app_user_role;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_milestones TO app_user_role;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_members TO app_user_role;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO app_user_role;
GRANT app_user_role TO app_admin_user;
ALTER TABLE users ADD COLUMN bio TEXT;
ALTER TABLE users ADD COLUMN avatar_url VARCHAR(500);
ALTER TABLE users ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE users ADD COLUMN date_of_birth DATE;
ALTER TABLE users ADD COLUMN timezone VARCHAR(100);
ALTER TABLE users ADD COLUMN country VARCHAR(100);
ALTER TABLE users ADD COLUMN display_name VARCHAR(255);
ALTER TABLE users ADD COLUMN external_id VARCHAR(100);
ALTER TABLE users ADD COLUMN security_question VARCHAR(255);
ALTER TABLE users ADD COLUMN security_answer VARCHAR(255);
ALTER TABLE projects ADD COLUMN client_name VARCHAR(255);
ALTER TABLE projects ADD COLUMN contact_email VARCHAR(255);
ALTER TABLE projects ADD COLUMN site_location VARCHAR(255);
ALTER TABLE projects ADD COLUMN priority_score INTEGER;
ALTER TABLE projects ADD COLUMN tags VARCHAR(255);
ALTER TABLE projects ADD COLUMN version_number INTEGER;
ALTER TABLE projects ADD COLUMN license_key VARCHAR(255);
ALTER TABLE projects ADD COLUMN data_retention_days INTEGER;
ALTER TABLE projects ADD COLUMN archive_status VARCHAR(50);
ALTER TABLE projects ADD COLUMN access_key VARCHAR(255);
ALTER TABLE project_milestones ADD COLUMN complexity_factor NUMERIC(5, 2);
ALTER TABLE project_milestones ADD COLUMN resolution_date TIMESTAMP;
ALTER TABLE project_milestones ADD COLUMN attachment_path VARCHAR(500);
ALTER TABLE project_milestones ADD COLUMN milestone_type VARCHAR(100);
ALTER TABLE project_milestones ADD COLUMN verification_code VARCHAR(100);
ALTER TABLE project_milestones ADD COLUMN risk_rating INTEGER;
ALTER TABLE project_milestones ADD COLUMN target_audience VARCHAR(255);
ALTER TABLE project_milestones ADD COLUMN estimated_cost NUMERIC(15, 2);
ALTER TABLE project_milestones ADD COLUMN approval_status VARCHAR(50);
ALTER TABLE project_milestones ADD COLUMN documentation_url VARCHAR(500);
ALTER TABLE project_tasks ADD COLUMN sub_category VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN recurrence_rule VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN blocker_task_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN time_spent NUMERIC(10, 2);
ALTER TABLE project_tasks ADD COLUMN completion_percentage INTEGER;
ALTER TABLE project_tasks ADD COLUMN flag_color VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN priority_index INTEGER;
ALTER TABLE project_tasks ADD COLUMN effort_log TEXT;
ALTER TABLE project_tasks ADD COLUMN review_needed BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN sprint_id INTEGER;
ALTER TABLE project_members ADD COLUMN supervisor_id INTEGER;
ALTER TABLE project_members ADD COLUMN availability_percent INTEGER;
ALTER TABLE project_members ADD COLUMN work_shift VARCHAR(50);
ALTER TABLE project_members ADD COLUMN security_clearance VARCHAR(50);
ALTER TABLE project_members ADD COLUMN hourly_rate NUMERIC(10, 2);
ALTER TABLE project_members ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE project_members ADD COLUMN skills_list TEXT;
ALTER TABLE project_members ADD COLUMN language_preference VARCHAR(50);
ALTER TABLE project_members ADD COLUMN office_building VARCHAR(100);
ALTER TABLE project_members ADD COLUMN desk_number VARCHAR(20)