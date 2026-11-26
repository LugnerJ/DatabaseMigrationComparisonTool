DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users_auth;
DROP USER IF EXISTS app_manager;
DROP USER IF EXISTS app_read_only;

CREATE USER app_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_read_only WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE users_auth (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(255) NOT NULL UNIQUE,
    email VARCHAR(255) NOT NULL UNIQUE,
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    last_login TIMESTAMP,
    login_count INT DEFAULT 0,
    biography TEXT,
    preferences_theme VARCHAR(50) DEFAULT 'dark',
    notification_enabled BOOLEAN DEFAULT TRUE
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    owner_id INT REFERENCES users_auth(user_id),
    start_date DATE DEFAULT CURRENT_DATE,
    deadline DATE,
    budget NUMERIC(15, 2),
    status VARCHAR(50) DEFAULT 'planned',
    priority INT DEFAULT 1,
    description TEXT,
    tags TEXT[],
    is_public BOOLEAN DEFAULT FALSE,
    version_number INT DEFAULT 1
);

CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    user_id INT REFERENCES users_auth(user_id),
    role VARCHAR(50) DEFAULT 'contributor',
    joined_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    access_level INT DEFAULT 1
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    task_name VARCHAR(255) NOT NULL,
    assigned_to INT REFERENCES users_auth(user_id),
    due_date TIMESTAMP,
    priority VARCHAR(20),
    progress_percentage INT DEFAULT 0,
    is_completed BOOLEAN DEFAULT FALSE,
    estimated_hours INT DEFAULT 0,
    actual_hours INT DEFAULT 0,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INT REFERENCES project_tasks(task_id),
    user_id INT REFERENCES users_auth(user_id),
    content TEXT,
    posted_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_edited BOOLEAN DEFAULT FALSE,
    visibility VARCHAR(20) DEFAULT 'public'
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    assigned_by INT REFERENCES users_auth(user_id),
    assigned_to INT REFERENCES users_auth(user_id),
    task_description TEXT,
    is_approved BOOLEAN DEFAULT FALSE,
    approval_date TIMESTAMP,
    notes TEXT,
    category VARCHAR(100),
    external_reference_id VARCHAR(100),
    audit_log TEXT,
    record_version INT DEFAULT 1
);

GRANT SELECT ON ALL TABLES IN SCHEMA public TO app_read_only;
GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO app_manager;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO app_manager;

INSERT INTO users_auth (username, email, biography) VALUES ('admin_user', 'admin@corp.com', 'Primary system administrator');
INSERT INTO projects (project_name, owner_id, budget, status) VALUES ('Initial Infrastructure', 1, 50000.00, 'active');
INSERT INTO project_tasks (project_id, task_name, assigned_to) VALUES (1, 'Database Setup', 1);
INSERT INTO task_comments (task_id, user_id, content) VALUES (1, 1, 'Task initiated for the new PostgreSQL migration.');

ALTER TABLE projects ADD COLUMN last_updated_by VARCHAR(255);
ALTER TABLE projects ADD COLUMN audit_timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE project_tasks ADD COLUMN difficulty_score INT;
ALTER TABLE project_tasks ADD COLUMN quality_rating INT;
ALTER TABLE users_auth ADD COLUMN recovery_email VARCHAR(255);
ALTER TABLE users_auth ADD COLUMN preferred_language VARCHAR(10);
ALTER TABLE project_members ADD COLUMN reporting_manager_id INT;
ALTER TABLE project_members ADD COLUMN contract_type VARCHAR(50);
ALTER TABLE task_comments ADD COLUMN reaction_code INT;
ALTER TABLE task_comments ADD COLUMN attachment_path VARCHAR(500);
ALTER TABLE project_assignments ADD COLUMN severity_level INT;
ALTER TABLE project_assignments ADD COLUMN completion_verification VARCHAR(255);
ALTER TABLE project_assignments ADD COLUMN review_deadline TIMESTAMP;
ALTER TABLE project_assignments ADD COLUMN client_id INT;
ALTER TABLE projects ADD COLUMN geographical_region VARCHAR(100);
ALTER TABLE projects ADD COLUMN encryption_enabled BOOLEAN DEFAULT TRUE;
ALTER TABLE users_auth ADD COLUMN mfa_enabled BOOLEAN DEFAULT FALSE;
ALTER TABLE users_auth ADD COLUMN password_reset_token VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN dependency_task_id INT;
ALTER TABLE project_tasks ADD COLUMN milestone_marker BOOLEAN DEFAULT FALSE;
ALTER TABLE project_members ADD COLUMN hours_allocated_weekly INT;
ALTER TABLE project_members ADD COLUMN vacation_days_available INT;
ALTER TABLE task_comments ADD COLUMN thread_id INT;
ALTER TABLE task_comments ADD COLUMN emoji_count INT;
ALTER TABLE project_assignments ADD COLUMN cost_center_code VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN compliance_flag BOOLEAN DEFAULT TRUE;
ALTER TABLE projects ADD COLUMN internal_project_code VARCHAR(50);
ALTER TABLE projects ADD COLUMN parent_project_id INT;
ALTER TABLE users_auth ADD COLUMN sso_identifier VARCHAR(255);
ALTER TABLE users_auth ADD COLUMN department_id INT;
ALTER TABLE project_tasks ADD COLUMN task_category VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN task_priority_level VARCHAR(50);
ALTER TABLE projects ADD COLUMN project_lead_id INT;
ALTER TABLE projects ADD COLUMN business_unit_id INT;
ALTER TABLE project_members ADD COLUMN location_code VARCHAR(50);
ALTER TABLE project_members ADD COLUMN employment_start_date DATE;
ALTER TABLE task_comments ADD COLUMN is_flagged BOOLEAN DEFAULT FALSE;
ALTER TABLE task_comments ADD COLUMN flagged_reason TEXT;
ALTER TABLE project_assignments ADD COLUMN resource_allocation_rate NUMERIC(10, 2);
ALTER TABLE project_assignments ADD COLUMN time_spent_in_minutes INT DEFAULT 0;
ALTER TABLE users_auth ADD COLUMN office_building_code VARCHAR(50);
ALTER TABLE users_auth ADD COLUMN emergency_contact_name VARCHAR(255);
ALTER TABLE projects ADD COLUMN compliance_standard_id INT;
ALTER TABLE projects ADD COLUMN project_phase VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN sub_task_count INT DEFAULT 0;
ALTER TABLE project_tasks ADD COLUMN task_url_link VARCHAR(500);
ALTER TABLE project_members ADD COLUMN is_active_member BOOLEAN DEFAULT TRUE;
ALTER TABLE project_members ADD COLUMN security_clearance_level INT DEFAULT 0;
ALTER TABLE task_comments ADD COLUMN sentiment_score NUMERIC(5, 2);
ALTER TABLE task_comments ADD COLUMN user_timezone VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN billing_status VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN project_milestone_id INT;
ALTER TABLE users_auth ADD COLUMN last_ip_address VARCHAR(45);
ALTER TABLE users_auth ADD COLUMN failed_login_attempts INT DEFAULT 0;
ALTER TABLE projects ADD COLUMN risk_assessment_score INT;
ALTER TABLE projects ADD COLUMN stakeholder_group_id INT;
ALTER TABLE project_tasks ADD COLUMN automation_script_path VARCHAR(500);
ALTER TABLE project_tasks ADD COLUMN version_control_tag VARCHAR(100);
ALTER TABLE project_members ADD COLUMN performance_rating INT;
ALTER TABLE project_members ADD COLUMN training_status VARCHAR(50);
ALTER TABLE task_comments ADD COLUMN is_system_generated BOOLEAN DEFAULT FALSE;
ALTER TABLE task_comments ADD COLUMN reply_to_comment_id INT;
ALTER TABLE project_assignments ADD COLUMN delivery_region_id INT;
ALTER TABLE project_assignments ADD COLUMN resource_group_id INT;
ALTER TABLE users_auth ADD COLUMN employment_status VARCHAR(50);
ALTER TABLE users_auth ADD COLUMN job_title VARCHAR(255);
ALTER TABLE projects ADD COLUMN project_type_id INT;
ALTER TABLE projects ADD COLUMN client_segment VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN qc_check_date TIMESTAMP;
ALTER TABLE project_tasks ADD COLUMN reviewer_id INT;
ALTER TABLE project_members ADD COLUMN skill_set_tags TEXT;
ALTER TABLE project_members ADD COLUMN internal_rank INT;
ALTER TABLE task_comments ADD COLUMN character_count INT;
ALTER TABLE task_comments ADD COLUMN formatting_metadata JSON;
ALTER TABLE project_assignments ADD COLUMN contract_id INT;
ALTER TABLE project_assignments ADD COLUMN billing_cycle_days INT;
ALTER TABLE users_auth ADD COLUMN secondary_phone_number VARCHAR(50);
ALTER TABLE users_auth ADD COLUMN user_profile_picture_url VARCHAR(500)