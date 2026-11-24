DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS user_profiles;
DROP TABLE IF EXISTS app_users;
DROP USER IF EXISTS application_service_user;
DROP USER IF EXISTS reporting_analyst;

CREATE TABLE app_users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(255) NOT NULL UNIQUE,
    email VARCHAR(255) NOT NULL UNIQUE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    last_login TIMESTAMP WITH TIME ZONE
);

CREATE TABLE user_profiles (
    profile_id SERIAL PRIMARY KEY,
    user_id INTEGER NOT NULL UNIQUE,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    bio TEXT,
    date_of_birth DATE,
    CONSTRAINT fk_user FOREIGN KEY (user_id) REFERENCES app_users(user_id)
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    description TEXT,
    start_date DATE DEFAULT CURRENT_DATE,
    end_date DATE,
    budget NUMERIC(15, 2),
    status VARCHAR(50) DEFAULT 'planned'
);

CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER NOT NULL,
    user_id INTEGER NOT NULL,
    role VARCHAR(100),
    joined_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT fk_project FOREIGN KEY (project_id) REFERENCES projects(project_id),
    CONSTRAINT fk_user FOREIGN KEY (user_id) REFERENCES app_users(user_id)
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER NOT NULL,
    assigned_to INTEGER,
    title VARCHAR(255) NOT NULL,
    priority INTEGER DEFAULT 1,
    deadline TIMESTAMP WITH TIME ZONE,
    status VARCHAR(50) DEFAULT 'todo',
    CONSTRAINT fk_project FOREIGN KEY (project_id) REFERENCES projects(project_id),
    CONSTRAINT fk_user FOREIGN KEY (assigned_to) REFERENCES app_users(user_id)
);

CREATE USER application_service_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER reporting_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON app_users TO application_service_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON user_profiles TO application_service_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO application_service_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_members TO application_service_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO application_service_user;

GRANT SELECT ON app_users TO reporting_analyst;
GRANT SELECT ON user_profiles TO reporting_analyst;
GRANT SELECT ON projects TO reporting_analyst;
GRANT SELECT ON project_members TO reporting_analyst;
GRANT SELECT ON project_tasks TO reporting_analyst;

INSERT INTO app_users (username, email) VALUES ('admin', 'admin@internal.corp');
INSERT INTO user_profiles (user_id, first_name, last_name) VALUES (1, 'System', 'Administrator');

INSERT INTO projects (project_name, description, budget) VALUES ('Migration Alpha', 'Core infrastructure migration', 50000.00);

INSERT INTO project_tasks (project_id, title, priority) VALUES (1, 'Initialize Database Schemas', 10);
INSERT INTO project_tasks (project_id, title, priority) VALUES (1, 'Validate User Credentials', 5);
INSERT INTO project_tasks (project_id, title, priority) VALUES (1, 'Optimize Query Performance', 8);

ALTER TABLE projects ADD COLUMN version_number INTEGER DEFAULT 1;
ALTER TABLE projects ADD COLUMN internal_code VARCHAR(20) DEFAULT 'PRJ-000';
ALTER TABLE project_tasks ADD COLUMN estimated_hours INTEGER DEFAULT 0;
ALTER TABLE app_users ADD COLUMN department VARCHAR(100);
ALTER TABLE app_users ADD COLUMN employee_id VARCHAR(50);
ALTER TABLE user_profiles ADD COLUMN emergency_contact_name VARCHAR(100);
ALTER TABLE user_profiles ADD COLUMN emergency_contact_phone VARCHAR(20);
ALTER TABLE project_members ADD COLUMN hours_allocated NUMERIC(10, 2) DEFAULT 0.00;
ALTER TABLE project_tasks ADD COLUMN difficulty_rating INTEGER DEFAULT 1;
ALTER TABLE projects ADD COLUMN department_owner VARCHAR(100);
ALTER TABLE app_users ADD COLUMN primary_language VARCHAR(10) DEFAULT 'en';
ALTER TABLE user_profiles ADD COLUMN address_street VARCHAR(255);
ALTER TABLE user_profiles ADD COLUMN address_city VARCHAR(100);
ALTER TABLE user_profiles ADD COLUMN address_zip VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN is_flagged BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN is_public BOOLEAN DEFAULT FALSE;
ALTER TABLE app_users ADD COLUMN session_timeout_minutes INTEGER DEFAULT 30;
ALTER TABLE projects ADD COLUMN region_id INTEGER DEFAULT 0;
ALTER TABLE project_tasks ADD COLUMN dependency_id INTEGER;
ALTER TABLE app_users ADD COLUMN last_password_change TIMESTAMP WITH TIME ZONE;
ALTER TABLE user_profiles ADD COLUMN social_security_token VARCHAR(255);
ALTER TABLE projects ADD COLUMN risk_level VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN completed_at TIMESTAMP WITH TIME ZONE;
ALTER TABLE project_members ADD COLUMN active_status BOOLEAN DEFAULT TRUE;
ALTER TABLE app_users ADD COLUMN failed_login_count INTEGER DEFAULT 0;
ALTER TABLE projects ADD COLUMN client_reference_id VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN sub_task_count INTEGER DEFAULT 0;
ALTER TABLE user_profiles ADD COLUMN security_clearance_level INTEGER DEFAULT 0;
ALTER TABLE app_users ADD COLUMN mfa_enabled BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN accounting_code VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN reviewer_id INTEGER;
ALTER TABLE project_members ADD COLUMN clearance_date DATE;
ALTER TABLE app_users ADD COLUMN theme_preference VARCHAR(50) DEFAULT 'light';
ALTER TABLE projects ADD COLUMN sustainability_score NUMERIC(5, 2);
ALTER TABLE project_tasks ADD COLUMN category_tag VARCHAR(50);
ALTER TABLE user_profiles ADD COLUMN secondary_email VARCHAR(255);
ALTER TABLE app_users ADD COLUMN notification_preference VARCHAR(20) DEFAULT 'email';
ALTER TABLE projects ADD COLUMN infrastructure_type VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN automation_script_path VARCHAR(500);
ALTER TABLE project_members ADD COLUMN team_lead_id INTEGER;
ALTER TABLE app_users ADD COLUMN office_location VARCHAR(100);
ALTER TABLE projects ADD COLUMN launch_phase VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN last_modified_by INTEGER;
ALTER TABLE user_profiles ADD COLUMN profile_visibility VARCHAR(20) DEFAULT 'private';
ALTER TABLE app_users ADD COLUMN license_key VARCHAR(100);
ALTER TABLE projects ADD COLUMN target_market VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN recurrence_rule VARCHAR(255);
ALTER TABLE project_members ADD COLUMN assignment_type VARCHAR(50);
ALTER TABLE app_users ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN cloud_provider VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN attachment_count INTEGER DEFAULT 0;
ALTER TABLE user_profiles ADD COLUMN linkedin_profile_url VARCHAR(500);
ALTER TABLE app_users ADD COLUMN ip_whitelist_enabled BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN compliance_standard VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN time_spent_minutes INTEGER DEFAULT 0;
ALTER TABLE project_members ADD COLUMN contract_id VARCHAR(50);
ALTER TABLE app_users ADD COLUMN timezone_offset VARCHAR(10) DEFAULT '+00:00';
ALTER TABLE projects ADD COLUMN maintenance_window_start TIME;
ALTER TABLE project_tasks ADD COLUMN slack_channel_id VARCHAR(50);
ALTER TABLE user_profiles ADD COLUMN github_username VARCHAR(100);
ALTER TABLE app_users ADD COLUMN password_reset_token VARCHAR(255);
ALTER TABLE projects ADD COLUMN fiscal_year INTEGER;
ALTER TABLE project_tasks ADD COLUMN sprint_id INTEGER;
ALTER TABLE project_members ADD COLUMN resource_cost_center VARCHAR(50);
ALTER TABLE app_users ADD COLUMN preferred_format VARCHAR(20) DEFAULT 'json';
ALTER TABLE projects ADD COLUMN business_unit_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN error_log_path VARCHAR(500);
ALTER TABLE user_profiles ADD COLUMN skype_handle VARCHAR(100);
ALTER TABLE app_users ADD COLUMN authentication_method VARCHAR(50) DEFAULT 'local';
ALTER TABLE projects ADD COLUMN data_classification VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN sprint_points INTEGER DEFAULT 0;
ALTER TABLE project_members ADD COLUMN max_hours_per_week INTEGER DEFAULT 40;
ALTER TABLE app_users ADD COLUMN user_timezone VARCHAR(50) DEFAULT 'UTC';
ALTER TABLE projects ADD COLUMN disaster_recovery_plan_id VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN milestone_date DATE;
ALTER TABLE user_profiles ADD COLUMN website_url VARCHAR(500);
ALTER TABLE app_users ADD COLUMN session_id VARCHAR(255);
ALTER TABLE projects ADD COLUMN service_level_agreement VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN jira_ticket_id VARCHAR(50);
ALTER TABLE project_members ADD COLUMN remote_enabled BOOLEAN DEFAULT TRUE;
ALTER TABLE app_users ADD COLUMN temporary_access_granted BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN environment_tier VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN blocker_task_id INTEGER;
ALTER TABLE user_profiles ADD COLUMN avatar_path VARCHAR(500);
ALTER TABLE app_users ADD COLUMN last_password_reset_request TIMESTAMP WITH TIME ZONE;
ALTER TABLE projects ADD COLUMN audit_trail_enabled BOOLEAN DEFAULT TRUE;
ALTER TABLE project_tasks ADD COLUMN parent_task_id INTEGER;
ALTER TABLE project_members ADD COLUMN vacation_entitlement_days INTEGER DEFAULT 20;
ALTER TABLE app_users ADD COLUMN security_group_id INTEGER DEFAULT 1;
ALTER TABLE projects ADD COLUMN storage_bucket_name VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN work_log_json_ref VARCHAR(255);
ALTER TABLE user_profiles ADD COLUMN date_last_updated TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE app_users ADD COLUMN last_ip_address VARCHAR(45);
ALTER TABLE projects ADD COLUMN is_deleted BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN is_deleted BOOLEAN DEFAULT FALSE;
ALTER TABLE project_members ADD COLUMN is_deleted BOOLEAN DEFAULT FALSE;
ALTER TABLE user_profiles ADD COLUMN is_deleted BOOLEAN DEFAULT FALSE;
ALTER TABLE app_users ADD COLUMN is_deleted BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN migration_status VARCHAR(20) DEFAULT 'none'