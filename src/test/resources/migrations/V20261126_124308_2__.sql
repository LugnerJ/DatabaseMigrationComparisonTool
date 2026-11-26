DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users_system;
DROP USER IF EXISTS service_app_user;

CREATE USER service_app_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE users_system (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(100) NOT NULL UNIQUE,
    email VARCHAR(255) NOT NULL UNIQUE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    account_balance NUMERIC(15, 2) DEFAULT 0.00,
    user_metadata TEXT
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(200) NOT NULL,
    description TEXT,
    owner_id INTEGER REFERENCES users_system(user_id),
    budget NUMERIC(18, 2),
    start_date DATE,
    end_date DATE,
    status VARCHAR(50) DEFAULT 'draft',
    priority_level INTEGER DEFAULT 1,
    is_public BOOLEAN DEFAULT FALSE,
    project_category VARCHAR(100),
    project_tags TEXT[]
);

CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users_system(user_id),
    role_name VARCHAR(50) NOT NULL,
    joined_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_admin BOOLEAN DEFAULT FALSE,
    permissions_mask INTEGER DEFAULT 0
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    assigned_to INTEGER REFERENCES users_system(user_id),
    task_name VARCHAR(255) NOT NULL,
    task_description TEXT,
    due_date TIMESTAMP WITH TIME ZONE,
    is_completed BOOLEAN DEFAULT FALSE,
    estimated_hours INTEGER,
    actual_hours INTEGER,
    task_sequence INTEGER DEFAULT 0,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

INSERT INTO users_system (username, email, user_metadata) VALUES ('admin_user', 'admin@example.com', 'System administrator account');
INSERT INTO users_system (username, email, user_metadata) VALUES ('guest_user', 'guest@example.com', 'Standard guest access');

GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO service_app_user;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO service_app_user;

ALTER TABLE projects ADD COLUMN version_number INTEGER DEFAULT 1;
ALTER TABLE projects ADD COLUMN internal_code VARCHAR(50);
ALTER TABLE projects ADD COLUMN archival_date TIMESTAMP WITH TIME ZONE;

ALTER TABLE project_tasks ADD COLUMN priority_value VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN dependency_task_id INTEGER;

ALTER TABLE users_system ADD COLUMN last_login TIMESTAMP WITH TIME ZONE;
ALTER TABLE users_system ADD COLUMN preferred_language VARCHAR(10);
ALTER TABLE users_system ADD COLUMN theme_preference VARCHAR(20);

INSERT INTO projects (project_name, description, owner_id, budget, status) VALUES ('Initial Project Alpha', 'Primary operational project', 1, 50000.00, 'active');
INSERT INTO project_tasks (project_id, task_name, task_description, estimated_hours) VALUES (1, 'Setup DB', 'Initialize database tables', 8);

ALTER TABLE projects ADD COLUMN created_by_user_id INTEGER;
ALTER TABLE projects ADD COLUMN modified_by_user_id INTEGER;
ALTER TABLE projects ADD COLUMN log_file_path TEXT;
ALTER TABLE projects ADD COLUMN encryption_enabled BOOLEAN DEFAULT TRUE;

ALTER TABLE project_members ADD COLUMN notification_preference BOOLEAN DEFAULT TRUE;
ALTER TABLE project_members ADD COLUMN reporting_line_id INTEGER;

ALTER TABLE users_system ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE users_system ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE users_system ADD COLUMN security_clearance_level INTEGER DEFAULT 1;

ALTER TABLE project_tasks ADD COLUMN is_flagged BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN sprint_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN complexity_score INTEGER;

INSERT INTO project_tasks (project_id, task_name, task_description, estimated_hours) VALUES (1, 'Data Migration', 'Import legacy data', 24);
INSERT INTO project_tasks (project_id, task_name, task_description, estimated_hours) VALUES (1, 'User Auth', 'Implement security policies', 16);

ALTER TABLE projects ADD COLUMN department_id INTEGER;
ALTER TABLE projects ADD COLUMN parent_project_id INTEGER;
ALTER TABLE projects ADD COLUMN risk_rating VARCHAR(20);

ALTER TABLE users_system ADD COLUMN office_location VARCHAR(100);
ALTER TABLE users_system ADD COLUMN job_title VARCHAR(100);
ALTER TABLE users_system ADD COLUMN department_name VARCHAR(100);

ALTER TABLE project_members ADD COLUMN access_start_date DATE;
ALTER TABLE project_members ADD COLUMN access_end_date DATE;

ALTER TABLE project_tasks ADD COLUMN reviewer_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN task_type VARCHAR(50);

ALTER TABLE projects ADD COLUMN sustainability_score INTEGER;
ALTER TABLE projects ADD COLUMN target_market VARCHAR(100);

ALTER TABLE users_system ADD COLUMN profile_picture_url TEXT;
ALTER TABLE users_system ADD COLUMN bio_content TEXT;
ALTER TABLE users_system ADD COLUMN signature_block TEXT;

ALTER TABLE project_tasks ADD COLUMN resolution_notes TEXT;
ALTER TABLE project_tasks ADD COLUMN feedback_score INTEGER;

ALTER TABLE projects ADD COLUMN validation_status VARCHAR(50);
ALTER TABLE projects ADD COLUMN audit_trail_enabled BOOLEAN DEFAULT TRUE;

ALTER TABLE project_members ADD COLUMN activity_log_summary TEXT;
ALTER TABLE project_members ADD COLUMN performance_metric_score INTEGER;

ALTER TABLE users_system ADD COLUMN identity_provider_id VARCHAR(255);
ALTER TABLE users_system ADD COLUMN mfa_enabled BOOLEAN DEFAULT FALSE;

ALTER TABLE project_tasks ADD COLUMN blocker_reason TEXT;
ALTER TABLE project_tasks ADD COLUMN completion_verification_user_id INTEGER;

ALTER TABLE projects ADD COLUMN data_classification VARCHAR(50);
ALTER TABLE projects ADD COLUMN compliance_requirement_id INTEGER;

ALTER TABLE users_system ADD COLUMN last_password_change TIMESTAMP WITH TIME ZONE;
ALTER TABLE users_system ADD COLUMN password_expiry_date TIMESTAMP WITH TIME ZONE;

ALTER TABLE project_members ADD COLUMN custom_role_definition TEXT;
ALTER TABLE project_members ADD COLUMN override_permission_level INTEGER;

ALTER TABLE project_tasks ADD COLUMN time_spent_in_minutes INTEGER;
ALTER TABLE project_tasks ADD COLUMN work_in_progress_status BOOLEAN DEFAULT FALSE;

ALTER TABLE projects ADD COLUMN auto_archive_days INTEGER;
ALTER TABLE projects ADD COLUMN auto_delete_days INTEGER;

ALTER TABLE users_system ADD COLUMN account_locked BOOLEAN DEFAULT FALSE;
ALTER TABLE users_system ADD COLUMN failed_login_attempts INTEGER DEFAULT 0;

ALTER TABLE project_members ADD COLUMN team_alias VARCHAR(50);
ALTER TABLE project_members ADD COLUMN direct_manager_id INTEGER;

ALTER TABLE project_tasks ADD COLUMN tag_list TEXT;
ALTER TABLE project_tasks ADD COLUMN parent_task_id INTEGER;

ALTER TABLE projects ADD COLUMN fiscal_year INTEGER;
ALTER TABLE projects ADD COLUMN region_id INTEGER;

ALTER TABLE users_system ADD COLUMN alternate_email VARCHAR(255);
ALTER TABLE users_system ADD COLUMN ip_whitelist TEXT;

ALTER TABLE project_members ADD COLUMN subscription_type VARCHAR(20);
ALTER TABLE project_members ADD COLUMN hourly_rate NUMERIC(10, 2);

ALTER TABLE project_tasks ADD COLUMN automation_script_path TEXT;
ALTER TABLE project_tasks ADD COLUMN script_execution_status VARCHAR(50);

ALTER TABLE projects ADD COLUMN business_unit_code VARCHAR(50);
ALTER TABLE projects ADD COLUMN priority_weighting INTEGER;

ALTER TABLE users_system ADD COLUMN last_ip_address VARCHAR(45);
ALTER TABLE users_system ADD COLUMN registration_source VARCHAR(100);

ALTER TABLE project_members ADD COLUMN project_access_token VARCHAR(255);
ALTER TABLE project_members ADD COLUMN token_issued_at TIMESTAMP WITH TIME ZONE;

ALTER TABLE project_tasks ADD COLUMN milestone_marker BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN priority_override_date TIMESTAMP WITH TIME ZONE;