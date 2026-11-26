DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS user_profiles;
DROP TABLE IF EXISTS application_users;
DROP USER IF EXISTS web_app_service;
DROP USER IF EXISTS reporting_manager;

CREATE TABLE application_users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(100) NOT NULL UNIQUE,
    email VARCHAR(255) NOT NULL UNIQUE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    last_login_date TIMESTAMP WITH TIME ZONE,
    failed_attempts INTEGER DEFAULT 0,
    user_metadata TEXT,
    account_status VARCHAR(50) DEFAULT 'verified'
);

CREATE TABLE user_profiles (
    profile_id SERIAL PRIMARY KEY,
    user_id INTEGER NOT NULL UNIQUE,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    date_of_birth DATE,
    department VARCHAR(100),
    office_location VARCHAR(150),
    emergency_contact_name VARCHAR(100),
    emergency_contact_phone VARCHAR(50),
    bio TEXT,
    CONSTRAINT fk_user FOREIGN KEY (user_id) REFERENCES application_users(user_id)
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(200) NOT NULL,
    start_date DATE NOT NULL,
    end_date DATE,
    budget NUMERIC(15, 2),
    priority_level INTEGER DEFAULT 1,
    client_name VARCHAR(200),
    project_manager_id INTEGER,
    description TEXT,
    status VARCHAR(50) DEFAULT 'planning'
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER NOT NULL,
    assigned_to_user_id INTEGER,
    task_name VARCHAR(255) NOT NULL,
    description TEXT,
    due_date TIMESTAMP WITH TIME ZONE,
    is_completed BOOLEAN DEFAULT FALSE,
    completion_percentage INTEGER DEFAULT 0,
    priority_score INTEGER DEFAULT 0,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT fk_project FOREIGN KEY (project_id) REFERENCES projects(project_id),
    CONSTRAINT fk_assignee FOREIGN KEY (assigned_to_user_id) REFERENCES application_users(user_id)
);

CREATE USER web_app_service WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER reporting_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE application_users TO web_app_service;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE user_profiles TO web_app_service;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE projects TO web_app_service;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE project_tasks TO web_app_service;

GRANT SELECT ON TABLE application_users TO reporting_manager;
GRANT SELECT ON TABLE user_profiles TO reporting_manager;
GRANT SELECT ON TABLE projects TO reporting_manager;
GRANT SELECT ON TABLE project_tasks TO reporting_manager;

ALTER TABLE projects ADD COLUMN version_number INTEGER DEFAULT 1;
ALTER TABLE projects ADD COLUMN created_by_id INTEGER;
ALTER TABLE projects ADD COLUMN last_modified_by_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE project_tasks ADD COLUMN actual_hours INTEGER;
ALTER TABLE application_users ADD COLUMN password_hash TEXT;
ALTER TABLE application_users ADD COLUMN mfa_enabled BOOLEAN DEFAULT FALSE;
ALTER TABLE user_profiles ADD COLUMN preferred_language VARCHAR(10) DEFAULT 'en';
ALTER TABLE user_profiles ADD COLUMN timezone VARCHAR(100) DEFAULT 'UTC';
ALTER TABLE projects ADD COLUMN is_archived BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN category_code VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN tag_list TEXT;
ALTER TABLE project_tasks ADD COLUMN documentation_url VARCHAR(500);
ALTER TABLE application_users ADD COLUMN role_name VARCHAR(50) DEFAULT 'employee';
ALTER TABLE user_profiles ADD COLUMN salary_band VARCHAR(20);
ALTER TABLE projects ADD COLUMN client_email VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN dependency_task_id INTEGER;
ALTER TABLE projects ADD COLUMN internal_code VARCHAR(50);
ALTER TABLE application_users ADD COLUMN verification_token VARCHAR(255);
ALTER TABLE user_profiles ADD COLUMN linkedin_url VARCHAR(500);
ALTER TABLE projects ADD COLUMN risk_score INTEGER DEFAULT 0;
ALTER TABLE project_tasks ADD COLUMN resolution_notes TEXT;
ALTER TABLE application_users ADD COLUMN last_password_change TIMESTAMP WITH TIME ZONE;
ALTER TABLE user_profiles ADD COLUMN security_clearance_level INTEGER DEFAULT 0;
ALTER TABLE projects ADD COLUMN department_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN review_status VARCHAR(50);
ALTER TABLE application_users ADD COLUMN session_timeout INTEGER DEFAULT 3600;
ALTER TABLE user_profiles ADD COLUMN emergency_email VARCHAR(255);
ALTER TABLE projects ADD COLUMN billing_cycle VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN sub_task_count INTEGER DEFAULT 0;
ALTER TABLE application_users ADD COLUMN lockout_time TIMESTAMP WITH TIME ZONE;
ALTER TABLE user_profiles ADD COLUMN home_address TEXT;
ALTER TABLE projects ADD COLUMN delivery_phase VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN quality_gate_passed BOOLEAN DEFAULT FALSE;
ALTER TABLE application_users ADD COLUMN registration_ip VARCHAR(50);
ALTER TABLE user_profiles ADD COLUMN blood_type VARCHAR(5);
ALTER TABLE projects ADD COLUMN kpi_target_value NUMERIC(10, 2);
ALTER TABLE project_tasks ADD COLUMN escalation_level INTEGER DEFAULT 0;
ALTER TABLE application_users ADD COLUMN audit_trail_log TEXT;
ALTER TABLE user_profiles ADD COLUMN skype_handle VARCHAR(100);
ALTER TABLE projects ADD COLUMN sustainability_index NUMERIC(5, 2);
ALTER TABLE project_tasks ADD COLUMN blocked_reason TEXT;
ALTER TABLE application_users ADD COLUMN recovery_email VARCHAR(255);
ALTER TABLE user_profiles ADD COLUMN twitter_handle VARCHAR(100);
ALTER TABLE projects ADD COLUMN vendor_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN verification_code VARCHAR(20)