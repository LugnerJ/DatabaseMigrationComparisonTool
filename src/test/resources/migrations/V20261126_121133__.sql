DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS project_milestones;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS user_profiles;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS service_app;
DROP USER IF EXISTS reporting_user;

CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(100) NOT NULL UNIQUE,
    email VARCHAR(255) NOT NULL UNIQUE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    last_login TIMESTAMP WITH TIME ZONE
);

CREATE TABLE user_profiles (
    profile_id SERIAL PRIMARY KEY,
    user_id INTEGER NOT NULL UNIQUE REFERENCES users(user_id),
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    bio TEXT,
    date_of_birth DATE,
    department VARCHAR(50)
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(200) NOT NULL,
    description TEXT,
    start_date DATE NOT NULL,
    end_date DATE,
    budget NUMERIC(15, 2),
    status VARCHAR(20) DEFAULT 'planned'
);

CREATE TABLE project_members (
    membership_id SERIAL PRIMARY KEY,
    project_id INTEGER NOT NULL REFERENCES projects(project_id),
    user_id INTEGER NOT NULL REFERENCES users(user_id),
    role VARCHAR(50),
    joined_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER NOT NULL REFERENCES projects(project_id),
    assigned_to INTEGER REFERENCES users(user_id),
    task_name VARCHAR(255) NOT NULL,
    priority INTEGER DEFAULT 1,
    due_date DATE,
    completed BOOLEAN DEFAULT FALSE
);

CREATE TABLE project_milestones (
    milestone_id SERIAL PRIMARY KEY,
    project_id INTEGER NOT NULL REFERENCES projects(project_id),
    milestone_name VARCHAR(255) NOT NULL,
    target_date DATE NOT NULL,
    is_reached BOOLEAN DEFAULT FALSE
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    task_id INTEGER NOT NULL REFERENCES project_tasks(task_id),
    user_id INTEGER NOT NULL REFERENCES users(user_id),
    assigned_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE USER service_app WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER reporting_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON users TO service_app;
GRANT SELECT, INSERT, UPDATE ON user_profiles TO service_app;
GRANT SELECT, INSERT, UPDATE ON projects TO service_app;
GRANT SELECT, INSERT, UPDATE ON project_members TO service_app;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO service_app;
GRANT SELECT, INSERT, UPDATE ON project_milestones TO service_app;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO service_app;

GRANT SELECT ON users TO reporting_user;
GRANT SELECT ON user_profiles TO reporting_user;
GRANT SELECT ON projects TO reporting_user;
GRANT SELECT ON project_tasks TO reporting_user;
GRANT SELECT ON project_milestones TO reporting_user;

INSERT INTO users (username, email) VALUES ('admin_user', 'admin@internal.local');
INSERT INTO user_profiles (user_id, first_name, last_name, department) VALUES (1, 'System', 'Admin', 'IT');
INSERT INTO projects (project_name, description, start_date, budget) VALUES ('Core Migration', 'Database migration project', '2023-01-01', 50000.00);

ALTER TABLE projects ADD COLUMN version_code VARCHAR(10);
ALTER TABLE users ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE project_milestones ADD COLUMN completion_percentage INTEGER;
ALTER TABLE user_profiles ADD COLUMN internal_id VARCHAR(50);
ALTER TABLE project_members ADD COLUMN security_clearance_level INTEGER;
ALTER TABLE project_assignments ADD COLUMN comment TEXT;
ALTER TABLE users ADD COLUMN last_updated_by INTEGER;
ALTER TABLE projects ADD COLUMN project_lead_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN task_category VARCHAR(30);
ALTER TABLE user_profiles ADD COLUMN avatar_url VARCHAR(500);
ALTER TABLE project_milestones ADD COLUMN risk_factor INTEGER;
ALTER TABLE projects ADD COLUMN is_archived BOOLEAN DEFAULT FALSE;
ALTER TABLE users ADD COLUMN preferred_language VARCHAR(5);
ALTER TABLE projects ADD COLUMN client_name VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN dependency_task_id INTEGER;
ALTER TABLE project_members ADD COLUMN vacation_days_available INTEGER;
ALTER TABLE project_assignments ADD COLUMN is_billable BOOLEAN DEFAULT TRUE;
ALTER TABLE users ADD COLUMN secondary_email VARCHAR(255);
ALTER TABLE projects ADD COLUMN region VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN complexity_score INTEGER;
ALTER TABLE user_profiles ADD COLUMN office_location VARCHAR(100);
ALTER TABLE project_milestones ADD COLUMN documentation_link VARCHAR(500);
ALTER TABLE projects ADD COLUMN currency VARCHAR(3);
ALTER TABLE users ADD COLUMN account_expiry_date DATE;
ALTER TABLE project_tasks ADD COLUMN time_spent_total INTEGER;
ALTER TABLE project_members ADD COLUMN hourly_rate NUMERIC(10, 2);
ALTER TABLE project_assignments ADD COLUMN role_description TEXT;
ALTER TABLE user_profiles ADD COLUMN emergency_contact_name VARCHAR(100);
ALTER TABLE projects ADD COLUMN contact_person VARCHAR(100);
ALTER TABLE project_milestones ADD COLUMN owner_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN approval_required BOOLEAN DEFAULT FALSE;
ALTER TABLE users ADD COLUMN mfa_enabled BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN sector VARCHAR(50);
ALTER TABLE project_members ADD COLUMN project_access_level VARCHAR(20);
ALTER TABLE project_assignments ADD COLUMN audit_log_reference VARCHAR(100);
ALTER TABLE user_profiles ADD COLUMN job_title VARCHAR(100);
ALTER TABLE projects ADD COLUMN annual_maintenance_cost NUMERIC(15, 2);
ALTER TABLE project_tasks ADD COLUMN quality_assurance_status VARCHAR(20);
ALTER TABLE project_milestones ADD COLUMN approval_date DATE;
ALTER TABLE users ADD COLUMN last_password_change TIMESTAMP WITH TIME ZONE;
ALTER TABLE projects ADD COLUMN project_type VARCHAR(20);
ALTER TABLE project_members ADD COLUMN onboarding_completed BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN priority_level VARCHAR(10);
ALTER TABLE user_profiles ADD COLUMN direct_manager_id INTEGER;
ALTER TABLE projects ADD COLUMN project_code VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN blocked_reason TEXT;
ALTER TABLE project_milestones ADD COLUMN notification_sent BOOLEAN DEFAULT FALSE;
ALTER TABLE users ADD COLUMN login_attempts INTEGER DEFAULT 0;
ALTER TABLE projects ADD COLUMN stakeholder_list TEXT;
ALTER TABLE project_members ADD COLUMN primary_skillset TEXT;
ALTER TABLE project_assignments ADD COLUMN status_update_frequency VARCHAR(20);
ALTER TABLE user_profiles ADD COLUMN social_handle VARCHAR(50);
ALTER TABLE projects ADD COLUMN internal_visibility_level VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN external_reference_id VARCHAR(50);
ALTER TABLE project_milestones ADD COLUMN status_history TEXT;
ALTER TABLE users ADD COLUMN password_reset_token VARCHAR(100);
ALTER TABLE projects ADD COLUMN compliance_standard VARCHAR(50);
ALTER TABLE project_members ADD COLUMN remote_work_eligibility BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN verification_status VARCHAR(20) DEFAULT 'pending';
ALTER TABLE user_profiles ADD COLUMN employment_type VARCHAR(20);
ALTER TABLE projects ADD COLUMN legal_terms_accepted BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN archive_ready BOOLEAN DEFAULT FALSE;
ALTER TABLE project_milestones ADD COLUMN milestone_type VARCHAR(20);
ALTER TABLE users ADD COLUMN ip_whitelist TEXT;
ALTER TABLE projects ADD COLUMN launch_date DATE;
ALTER TABLE project_members ADD COLUMN certification_id VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN access_revocation_date DATE;
ALTER TABLE user_profiles ADD COLUMN office_phone VARCHAR(20);
ALTER TABLE projects ADD COLUMN project_owner_org VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN reviewer_user_id INTEGER;
ALTER TABLE project_milestones ADD COLUMN budget_impact NUMERIC(15, 2);
ALTER TABLE users ADD COLUMN session_timeout_minutes INTEGER;
ALTER TABLE projects ADD COLUMN project_template_id INTEGER;
ALTER TABLE project_members ADD COLUMN performance_rating NUMERIC(3, 2);
ALTER TABLE project_assignments ADD COLUMN manager_approval_id INTEGER;
ALTER TABLE user_profiles ADD COLUMN home_address TEXT;
ALTER TABLE projects ADD COLUMN data_classification VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN sprint_id INTEGER;
ALTER TABLE project_milestones ADD COLUMN stakeholders_informed BOOLEAN DEFAULT FALSE;
ALTER TABLE users ADD COLUMN is_bot BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN priority_index INTEGER;
ALTER TABLE project_members ADD COLUMN contract_expiry_date DATE;
ALTER TABLE project_assignments ADD COLUMN escalation_contact VARCHAR(100);
ALTER TABLE user_profiles ADD COLUMN emergency_phone VARCHAR(20);
ALTER TABLE projects ADD COLUMN project_notes TEXT;
ALTER TABLE project_tasks ADD COLUMN automated_testing_enabled BOOLEAN DEFAULT FALSE;
ALTER TABLE project_milestones ADD COLUMN progress_notes TEXT;
ALTER TABLE users ADD COLUMN last_activity_timestamp TIMESTAMP WITH TIME ZONE;
ALTER TABLE projects ADD COLUMN storage_bucket_path VARCHAR(500);
ALTER TABLE project_members ADD COLUMN training_completed_date DATE;
ALTER TABLE project_assignments ADD COLUMN work_location_type VARCHAR(20);
ALTER TABLE user_profiles ADD COLUMN personal_email VARCHAR(255);
ALTER TABLE projects ADD COLUMN retention_policy_years INTEGER;
ALTER TABLE project_tasks ADD COLUMN resource_requirements TEXT;
ALTER TABLE project_milestones ADD COLUMN review_status VARCHAR(20);
ALTER TABLE users ADD COLUMN theme_preference VARCHAR(20);
ALTER TABLE projects ADD COLUMN logo_blob_reference VARCHAR(100);
ALTER TABLE project_members ADD COLUMN team_lead_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN workflow_stage VARCHAR(20)