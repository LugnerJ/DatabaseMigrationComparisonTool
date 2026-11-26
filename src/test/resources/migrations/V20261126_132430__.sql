DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS project_admin;
DROP USER IF EXISTS project_viewer;

CREATE USER project_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER project_viewer WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE users (
    user_id INTEGER PRIMARY KEY,
    username VARCHAR(100) NOT NULL,
    email VARCHAR(255) NOT NULL,
    created_at TIMESTAMP NOT NULL,
    is_active BOOLEAN DEFAULT TRUE,
    last_login TIMESTAMP,
    first_name VARCHAR(50),
    last_name VARCHAR(50),
    phone_number VARCHAR(20),
    address_line_1 VARCHAR(255),
    address_line_2 VARCHAR(255),
    city VARCHAR(100),
    state_province VARCHAR(100),
    postal_code VARCHAR(20),
    country VARCHAR(100),
    bio TEXT,
    profile_picture_url VARCHAR(500),
    preferences_theme VARCHAR(20),
    preferences_notifications BOOLEAN DEFAULT TRUE,
    account_status VARCHAR(50)
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    owner_id INTEGER NOT NULL,
    name VARCHAR(200) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    budget NUMERIC(15, 2),
    currency VARCHAR(3),
    status VARCHAR(50),
    priority INTEGER,
    tags TEXT[],
    is_public BOOLEAN DEFAULT FALSE,
    created_at TIMESTAMP NOT NULL,
    updated_at TIMESTAMP,
    version_number INTEGER DEFAULT 1,
    category VARCHAR(100),
    department VARCHAR(100),
    access_level VARCHAR(50),
    compliance_standard VARCHAR(100),
    documentation_link VARCHAR(500)
);

CREATE TABLE project_members (
    member_id INTEGER PRIMARY KEY,
    project_id INTEGER NOT NULL,
    user_id INTEGER NOT NULL,
    role VARCHAR(50),
    joined_at TIMESTAMP NOT NULL,
    access_expiry TIMESTAMP,
    is_lead BOOLEAN DEFAULT FALSE,
    department_code VARCHAR(20),
    security_clearance_level INTEGER,
    notes TEXT
);

CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER NOT NULL,
    assigned_to_user_id INTEGER,
    title VARCHAR(255) NOT NULL,
    description TEXT,
    status VARCHAR(50),
    due_date TIMESTAMP,
    estimated_hours INTEGER,
    actual_hours INTEGER,
    priority VARCHAR(20),
    completion_percentage INTEGER,
    is_blocked BOOLEAN DEFAULT FALSE,
    blocker_reason TEXT,
    created_at TIMESTAMP NOT NULL,
    updated_at TIMESTAMP,
    dependency_task_id INTEGER,
    milestone_name VARCHAR(100),
    is_urgent BOOLEAN DEFAULT FALSE,
    attachment_path VARCHAR(500),
    reviewer_user_id INTEGER
);

GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE users TO project_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE projects TO project_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE project_members TO project_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE project_tasks TO project_admin;

GRANT SELECT ON TABLE users TO project_viewer;
GRANT SELECT ON TABLE projects TO project_viewer;
GRANT SELECT ON TABLE project_members TO project_viewer;
GRANT SELECT ON TABLE project_tasks TO project_viewer;

ALTER TABLE users ADD COLUMN last_updated_by VARCHAR(100);
ALTER TABLE users ADD COLUMN preferred_language VARCHAR(10);
ALTER TABLE users ADD COLUMN timezone VARCHAR(50);
ALTER TABLE users ADD COLUMN backup_email VARCHAR(255);
ALTER TABLE users ADD COLUMN employment_type VARCHAR(50);

ALTER TABLE projects ADD COLUMN region VARCHAR(50);
ALTER TABLE projects ADD COLUMN risk_score INTEGER;
ALTER TABLE projects ADD COLUMN audit_trail_log TEXT;
ALTER TABLE projects ADD COLUMN cost_center VARCHAR(50);
ALTER TABLE projects ADD COLUMN sponsor_name VARCHAR(255);

ALTER TABLE project_members ADD COLUMN reporting_manager_id INTEGER;
ALTER TABLE project_members ADD COLUMN work_email VARCHAR(255);
ALTER TABLE project_members ADD COLUMN office_location VARCHAR(100);
ALTER TABLE project_members ADD COLUMN contract_type VARCHAR(50);
ALTER TABLE project_members ADD COLUMN internal_id VARCHAR(50);

ALTER TABLE project_tasks ADD COLUMN sprint_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN story_points INTEGER;
ALTER TABLE project_tasks ADD COLUMN error_code VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN solution_notes TEXT;
ALTER TABLE project_tasks ADD COLUMN validation_result VARCHAR(50);

ALTER TABLE users ADD COLUMN auth_token_hash VARCHAR(255);
ALTER TABLE users ADD COLUMN password_reset_token VARCHAR(255);
ALTER TABLE users ADD COLUMN mfa_enabled BOOLEAN DEFAULT FALSE;
ALTER TABLE users ADD COLUMN login_attempts INTEGER DEFAULT 0;
ALTER TABLE users ADD COLUMN account_locked_until TIMESTAMP;

ALTER TABLE projects ADD COLUMN deployment_url VARCHAR(500);
ALTER TABLE projects ADD COLUMN server_environment VARCHAR(50);
ALTER TABLE projects ADD COLUMN maintenance_window_start TIME;
ALTER TABLE projects ADD COLUMN maintenance_window_end TIME;
ALTER TABLE projects ADD COLUMN scaling_strategy VARCHAR(50);

ALTER TABLE project_members ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE project_members ADD COLUMN skill_set TEXT[];
ALTER TABLE project_members ADD COLUMN certification_id VARCHAR(100);
ALTER TABLE project_members ADD COLUMN team_alias VARCHAR(100);
ALTER TABLE project_members ADD COLUMN payroll_id VARCHAR(50);

ALTER TABLE project_tasks ADD COLUMN environment_target VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN log_reference_id VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN qa_status VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN design_ref_link VARCHAR(500);
ALTER TABLE project_tasks ADD COLUMN feedback_score INTEGER;

ALTER TABLE users ADD COLUMN avatar_blob_path VARCHAR(500);
ALTER TABLE users ADD COLUMN bio_summary TEXT;
ALTER TABLE users ADD COLUMN public_profile_enabled BOOLEAN DEFAULT TRUE;
ALTER TABLE users ADD COLUMN social_linkedin_url VARCHAR(255);
ALTER TABLE users ADD COLUMN social_github_url VARCHAR(255);

ALTER TABLE projects ADD COLUMN client_name VARCHAR(255);
ALTER TABLE projects ADD COLUMN client_contact_email VARCHAR(255);
ALTER TABLE projects ADD COLUMN billing_cycle_days INTEGER;
ALTER TABLE projects ADD COLUMN contract_value_usd NUMERIC(15,2);
ALTER TABLE projects ADD COLUMN project_manager_id INTEGER;