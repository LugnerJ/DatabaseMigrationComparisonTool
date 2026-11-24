DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS service_app;
DROP USER IF EXISTS reporting_user;

CREATE USER service_app WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER reporting_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(100) UNIQUE NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    last_login TIMESTAMP,
    profile_bio TEXT,
    phone_number VARCHAR(20),
    department VARCHAR(100),
    job_title VARCHAR(100),
    office_location VARCHAR(100)
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(200) NOT NULL,
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    status VARCHAR(50),
    priority INTEGER,
    manager_id INTEGER REFERENCES users(user_id),
    description TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users(user_id),
    role VARCHAR(50),
    assigned_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_name VARCHAR(255),
    task_description TEXT,
    assigned_to INTEGER REFERENCES users(user_id),
    due_date TIMESTAMP,
    estimated_hours INTEGER,
    actual_hours INTEGER,
    status VARCHAR(50),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(task_id),
    user_id INTEGER REFERENCES users(user_id),
    comment_body TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users(user_id),
    allocation_percentage INTEGER,
    start_date DATE,
    end_date DATE
);

GRANT SELECT ON users TO reporting_user;
GRANT SELECT ON projects TO reporting_user;
GRANT SELECT ON project_tasks TO reporting_user;
GRANT SELECT, INSERT, UPDATE ON projects TO service_app;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO service_app;
GRANT SELECT, INSERT, UPDATE ON task_comments TO service_app;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO service_app;

ALTER TABLE users ADD COLUMN preferred_language VARCHAR(10) DEFAULT 'en';
ALTER TABLE projects ADD COLUMN category VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN is_flagged BOOLEAN DEFAULT FALSE;
ALTER TABLE users ADD COLUMN theme_preference VARCHAR(20) DEFAULT 'light';
ALTER TABLE projects ADD COLUMN tags VARCHAR(255);
ALTER TABLE task_comments ADD COLUMN is_private BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN notes TEXT;
ALTER TABLE users ADD COLUMN timezone VARCHAR(50) DEFAULT 'UTC';
ALTER TABLE projects ADD COLUMN version_number INTEGER DEFAULT 1;
ALTER TABLE project_tasks ADD COLUMN difficulty_level INTEGER DEFAULT 1;
ALTER TABLE project_members ADD COLUMN notifications_enabled BOOLEAN DEFAULT TRUE;
ALTER TABLE users ADD COLUMN authentication_method VARCHAR(50) DEFAULT 'password';
ALTER TABLE projects ADD COLUMN project_code VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN recurrence_rule TEXT;
ALTER TABLE task_comments ADD COLUMN attachment_reference VARCHAR(255);
ALTER TABLE project_assignments ADD COLUMN capacity_role VARCHAR(50);
ALTER TABLE users ADD COLUMN avatar_url VARCHAR(500);
ALTER TABLE projects ADD COLUMN external_reference_id VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN sprint_name VARCHAR(100);
ALTER TABLE project_members ADD COLUMN access_level INTEGER DEFAULT 1;
ALTER TABLE users ADD COLUMN mfa_enabled BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN progress_percentage INTEGER DEFAULT 0;
ALTER TABLE project_tasks ADD COLUMN blockers_list TEXT;
ALTER TABLE task_comments ADD COLUMN edit_history TEXT;
ALTER TABLE project_assignments ADD COLUMN supervisor_id INTEGER;
ALTER TABLE users ADD COLUMN email_notifications_enabled BOOLEAN DEFAULT TRUE;
ALTER TABLE projects ADD COLUMN archived BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN milestone_marker BOOLEAN DEFAULT FALSE;
ALTER TABLE project_members ADD COLUMN vacation_mode BOOLEAN DEFAULT FALSE;
ALTER TABLE users ADD COLUMN password_expiry_date TIMESTAMP;
ALTER TABLE projects ADD COLUMN risk_score INTEGER DEFAULT 0;
ALTER TABLE project_tasks ADD COLUMN original_estimate INTEGER;
ALTER TABLE task_comments ADD COLUMN reaction_data TEXT;
ALTER TABLE project_assignments ADD COLUMN compliance_flag BOOLEAN DEFAULT FALSE;
ALTER TABLE users ADD COLUMN last_ip_address VARCHAR(45);
ALTER TABLE projects ADD COLUMN steering_committee_lead VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN quality_assurance_passed BOOLEAN DEFAULT FALSE;
ALTER TABLE project_members ADD COLUMN approval_required BOOLEAN DEFAULT FALSE;
ALTER TABLE users ADD COLUMN account_locked BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN legal_entity VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN dependencies_list TEXT;
ALTER TABLE task_comments ADD COLUMN metadata_tags TEXT;
ALTER TABLE project_assignments ADD COLUMN resource_group VARCHAR(100);
ALTER TABLE users ADD COLUMN soft_delete BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN reporting_period VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN sub_task_count INTEGER DEFAULT 0;
ALTER TABLE project_members ADD COLUMN temporary_access_expiry TIMESTAMP;
ALTER TABLE users ADD COLUMN social_login_provider VARCHAR(50);
ALTER TABLE projects ADD COLUMN financial_code VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN resolution_date TIMESTAMP;
ALTER TABLE task_comments ADD COLUMN ip_address VARCHAR(45);
ALTER TABLE project_assignments ADD COLUMN shift_pattern VARCHAR(50);
ALTER TABLE users ADD COLUMN secondary_email VARCHAR(255);
ALTER TABLE projects ADD COLUMN project_logo_url VARCHAR(500);
ALTER TABLE project_tasks ADD COLUMN automated_test_result VARCHAR(100);
ALTER TABLE project_members ADD COLUMN department_override VARCHAR(100);
ALTER TABLE users ADD COLUMN full_name VARCHAR(255);
ALTER TABLE projects ADD COLUMN business_unit VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN validation_code VARCHAR(50);
ALTER TABLE task_comments ADD COLUMN signature_key VARCHAR(255);
ALTER TABLE project_assignments ADD COLUMN project_phase VARCHAR(50);