DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS user_projects;
DROP TABLE IF EXISTS project_milestones;
DROP TABLE IF EXISTS system_projects;
DROP TABLE IF EXISTS user_profiles;
DROP TABLE IF EXISTS user_accounts;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS system_auditor;

CREATE TABLE user_accounts (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(100) NOT NULL UNIQUE,
    email VARCHAR(255) NOT NULL UNIQUE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    failed_attempts INTEGER DEFAULT 0,
    last_login TIMESTAMP WITH TIME ZONE
);

CREATE TABLE user_profiles (
    profile_id SERIAL PRIMARY KEY,
    user_id INTEGER NOT NULL REFERENCES user_accounts(user_id),
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    bio TEXT,
    date_of_birth DATE,
    department VARCHAR(50),
    office_location VARCHAR(100)
);

CREATE TABLE system_projects (
    project_id SERIAL PRIMARY KEY,
    project_code VARCHAR(20) UNIQUE NOT NULL,
    project_name VARCHAR(200) NOT NULL,
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    priority INTEGER DEFAULT 1,
    status VARCHAR(20) DEFAULT 'draft'
);

CREATE TABLE project_milestones (
    milestone_id SERIAL PRIMARY KEY,
    project_id INTEGER NOT NULL REFERENCES system_projects(project_id),
    milestone_name VARCHAR(150),
    target_date DATE,
    is_completed BOOLEAN DEFAULT FALSE,
    completion_notes TEXT
);

CREATE TABLE user_projects (
    assignment_id SERIAL PRIMARY KEY,
    user_id INTEGER NOT NULL REFERENCES user_accounts(user_id),
    project_id INTEGER NOT NULL REFERENCES system_projects(project_id),
    role_description TEXT,
    allocated_hours INTEGER DEFAULT 0,
    assigned_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER NOT NULL REFERENCES system_projects(project_id),
    task_name VARCHAR(255),
    estimated_duration INTEGER,
    task_description TEXT,
    difficulty_level VARCHAR(20),
    assigned_user_id INTEGER REFERENCES user_accounts(user_id)
);

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER system_auditor WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON user_accounts TO project_manager;
GRANT SELECT, INSERT, UPDATE ON user_profiles TO project_manager;
GRANT SELECT, INSERT, UPDATE ON system_projects TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_milestones TO project_manager;
GRANT SELECT, INSERT, UPDATE ON user_projects TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO project_manager;

GRANT SELECT ON user_accounts TO system_auditor;
GRANT SELECT ON user_profiles TO system_auditor;
GRANT SELECT ON system_projects TO system_auditor;
GRANT SELECT ON project_milestones TO system_auditor;
GRANT SELECT ON user_projects TO system_auditor;
GRANT SELECT ON project_tasks TO system_auditor;

ALTER TABLE user_accounts ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE user_accounts ADD COLUMN authentication_token VARCHAR(500);
ALTER TABLE user_accounts ADD COLUMN preferred_language VARCHAR(10);
ALTER TABLE user_accounts ADD COLUMN two_factor_enabled BOOLEAN DEFAULT FALSE;
ALTER TABLE user_accounts ADD COLUMN security_question TEXT;
ALTER TABLE user_accounts ADD COLUMN security_answer_hash VARCHAR(255);
ALTER TABLE user_accounts ADD COLUMN last_password_change TIMESTAMP WITH TIME ZONE;
ALTER TABLE user_accounts ADD COLUMN account_locked_at TIMESTAMP WITH TIME ZONE;
ALTER TABLE user_accounts ADD COLUMN secondary_email VARCHAR(255);
ALTER TABLE user_accounts ADD COLUMN notification_preference VARCHAR(20);

ALTER TABLE user_profiles ADD COLUMN internal_rank INTEGER;
ALTER TABLE user_profiles ADD COLUMN skills TEXT;
ALTER TABLE user_profiles ADD COLUMN certification_level VARCHAR(50);
ALTER TABLE user_profiles ADD COLUMN emergency_contact_name VARCHAR(100);
ALTER TABLE user_profiles ADD COLUMN emergency_contact_phone VARCHAR(20);
ALTER TABLE user_profiles ADD COLUMN blood_type VARCHAR(5);
ALTER TABLE user_profiles ADD COLUMN allergies TEXT;
ALTER TABLE user_profiles ADD COLUMN dietary_restrictions TEXT;
ALTER TABLE user_profiles ADD COLUMN remote_work_status BOOLEAN DEFAULT FALSE;
ALTER TABLE user_profiles ADD COLUMN manager_id INTEGER;

ALTER TABLE system_projects ADD COLUMN project_manager_id INTEGER;
ALTER TABLE system_projects ADD COLUMN technical_lead_id INTEGER;
ALTER TABLE system_projects ADD COLUMN is_confidential BOOLEAN DEFAULT FALSE;
ALTER TABLE system_projects ADD COLUMN external_client_name VARCHAR(255);
ALTER TABLE system_projects ADD COLUMN vendor_contact VARCHAR(255);
ALTER TABLE system_projects ADD COLUMN total_man_hours_allocated INTEGER;
ALTER TABLE system_projects ADD COLUMN overhead_cost NUMERIC(15, 2);
ALTER TABLE system_projects ADD COLUMN risk_assessment_score INTEGER;
ALTER TABLE system_projects ADD COLUMN compliance_tags TEXT;
ALTER TABLE system_projects ADD COLUMN archiving_status BOOLEAN DEFAULT FALSE;

ALTER TABLE project_tasks ADD COLUMN priority_weighting INTEGER;
ALTER TABLE project_tasks ADD COLUMN dependencies TEXT;
ALTER TABLE project_tasks ADD COLUMN blocked_by_task_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN completion_percentage INTEGER;
ALTER TABLE project_tasks ADD COLUMN quality_assurance_passed BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN tester_user_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN deployment_environment VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN log_entry TEXT;
ALTER TABLE project_tasks ADD COLUMN created_by_user_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN last_modified_date TIMESTAMP WITH TIME ZONE;