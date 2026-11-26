DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_milestones;
DROP TABLE IF EXISTS project_details;
DROP TABLE IF EXISTS user_profiles;
DROP TABLE IF EXISTS app_users;
DROP TABLE IF EXISTS organization_departments;
DROP USER IF EXISTS service_account_read;
DROP USER IF EXISTS service_account_write;
CREATE TABLE organization_departments (
    dept_id INTEGER PRIMARY KEY,
    dept_name VARCHAR(255) NOT NULL,
    dept_code VARCHAR(50) UNIQUE NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    manager_name VARCHAR(255),
    budget_allocation NUMERIC(15, 2)
);
CREATE TABLE app_users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(100) UNIQUE NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    dept_id INTEGER REFERENCES organization_departments(dept_id),
    role_level INTEGER DEFAULT 1,
    is_verified BOOLEAN DEFAULT FALSE,
    last_login TIMESTAMP,
    internal_ref_code VARCHAR(100)
);
CREATE TABLE user_profiles (
    profile_id SERIAL PRIMARY KEY,
    user_id INTEGER UNIQUE REFERENCES app_users(user_id),
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    bio TEXT,
    date_of_birth DATE,
    phone_number VARCHAR(50),
    preferred_language VARCHAR(10) DEFAULT 'en'
);
CREATE TABLE project_details (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(500) NOT NULL,
    owner_user_id INTEGER REFERENCES app_users(user_id),
    start_date DATE,
    end_date DATE,
    priority_level INTEGER,
    project_status VARCHAR(50),
    tags TEXT[],
    is_public BOOLEAN DEFAULT TRUE
);
CREATE TABLE project_milestones (
    milestone_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES project_details(project_id),
    milestone_title VARCHAR(255),
    due_date TIMESTAMP,
    is_completed BOOLEAN DEFAULT FALSE,
    description TEXT
);
CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    milestone_id INTEGER REFERENCES project_milestones(milestone_id),
    task_name VARCHAR(255),
    assigned_user_id INTEGER REFERENCES app_users(user_id),
    task_priority VARCHAR(20),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    due_at TIMESTAMP
);
CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(task_id),
    author_id INTEGER REFERENCES app_users(user_id),
    comment_body TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES project_details(project_id),
    user_id INTEGER REFERENCES app_users(user_id),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    role_description TEXT
);
CREATE USER service_account_read WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER service_account_write WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT ON ALL TABLES IN SCHEMA public TO service_account_read;
GRANT SELECT, INSERT, UPDATE ON ALL TABLES IN SCHEMA public TO service_account_write;
INSERT INTO organization_departments (dept_id, dept_name, dept_code, budget_allocation) VALUES (1, 'Engineering', 'ENG-001', 500000.00);
INSERT INTO organization_departments (dept_id, dept_name, dept_code, budget_allocation) VALUES (2, 'Design', 'DES-002', 200000.00);
INSERT INTO app_users (username, email, dept_id, role_level) VALUES ('admin_user', 'admin@corp.com', 1, 10);
INSERT INTO app_users (username, email, dept_id, role_level) VALUES ('dev_one', 'dev1@corp.com', 1, 5);
INSERT INTO user_profiles (user_id, first_name, last_name, bio) VALUES (1, 'System', 'Admin', 'Primary System Admin');
INSERT INTO project_details (project_name, owner_user_id, priority_level, project_status) VALUES ('Migration Alpha', 1, 1, 'Active');
INSERT INTO project_milestones (project_id, milestone_title, due_date) VALUES (1, 'Phase One Completion', CURRENT_DATE + INTERVAL '30 days');
INSERT INTO project_tasks (milestone_id, task_name, assigned_user_id, task_priority) VALUES (1, 'Database Schema Setup', 2, 'High');
INSERT INTO task_comments (task_id, author_id, comment_body) VALUES (1, 2, 'Initial schema definition implemented.');
ALTER TABLE app_users ADD COLUMN is_deleted BOOLEAN DEFAULT FALSE;
ALTER TABLE project_details ADD COLUMN version_number INTEGER DEFAULT 1;
ALTER TABLE task_comments ADD COLUMN sentiment_score NUMERIC(3, 2);
ALTER TABLE project_tasks ADD COLUMN estimated_hours NUMERIC(10, 2);
ALTER TABLE user_profiles ADD COLUMN secondary_email VARCHAR(255);
ALTER TABLE organization_departments ADD COLUMN location_city VARCHAR(100);
ALTER TABLE project_milestones ADD COLUMN progress_percentage INTEGER DEFAULT 0;
ALTER TABLE project_assignments ADD COLUMN is_primary_contact BOOLEAN DEFAULT FALSE;
ALTER TABLE app_users ADD COLUMN authentication_token TEXT;
ALTER TABLE project_details ADD COLUMN archive_reason TEXT;
ALTER TABLE task_comments ADD COLUMN is_hidden BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN tags TEXT[];
ALTER TABLE user_profiles ADD COLUMN profile_picture_url TEXT;
ALTER TABLE organization_departments ADD COLUMN office_floor INTEGER;
ALTER TABLE project_milestones ADD COLUMN internal_notes TEXT;
ALTER TABLE project_assignments ADD COLUMN hourly_rate_override NUMERIC(10, 2);
ALTER TABLE app_users ADD COLUMN mfa_enabled BOOLEAN DEFAULT FALSE;
ALTER TABLE project_details ADD COLUMN budget_estimate NUMERIC(15, 2);
ALTER TABLE task_comments ADD COLUMN reaction_count INTEGER DEFAULT 0;
ALTER TABLE project_tasks ADD COLUMN parent_task_id INTEGER REFERENCES project_tasks(task_id);
ALTER TABLE user_profiles ADD COLUMN timezone VARCHAR(50);
ALTER TABLE organization_departments ADD COLUMN contact_extension VARCHAR(10);
ALTER TABLE project_milestones ADD COLUMN severity_score INTEGER;
ALTER TABLE project_assignments ADD COLUMN access_level VARCHAR(20);
ALTER TABLE app_users ADD COLUMN password_hash TEXT;
ALTER TABLE project_details ADD COLUMN project_logo_url TEXT;
ALTER TABLE task_comments ADD COLUMN thread_depth INTEGER DEFAULT 0;
ALTER TABLE project_tasks ADD COLUMN is_recurring BOOLEAN DEFAULT FALSE;
ALTER TABLE user_profiles ADD COLUMN job_title VARCHAR(100);
ALTER TABLE organization_departments ADD COLUMN regional_office BOOLEAN DEFAULT TRUE;
ALTER TABLE project_milestones ADD COLUMN dependency_milestone_id INTEGER REFERENCES project_milestones(milestone_id);
ALTER TABLE project_assignments ADD COLUMN termination_date DATE;
ALTER TABLE app_users ADD COLUMN last_password_change TIMESTAMP;
ALTER TABLE project_details ADD COLUMN customer_feedback_score NUMERIC(4, 2);
ALTER TABLE task_comments ADD COLUMN edited_at TIMESTAMP;
ALTER TABLE project_tasks ADD COLUMN effort_complexity VARCHAR(20);
ALTER TABLE user_profiles ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE organization_departments ADD COLUMN cost_center_id VARCHAR(20);
ALTER TABLE project_milestones ADD COLUMN stakeholder_email VARCHAR(255);
ALTER TABLE project_assignments ADD COLUMN assigned_manager_id INTEGER REFERENCES app_users(user_id);
ALTER TABLE app_users ADD COLUMN account_expiry_date DATE;
ALTER TABLE project_details ADD COLUMN governance_level VARCHAR(50);
ALTER TABLE task_comments ADD COLUMN file_attachment_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN blockers_list TEXT[];
ALTER TABLE user_profiles ADD COLUMN linkedin_url TEXT;
ALTER TABLE organization_departments ADD COLUMN head_of_department_id INTEGER REFERENCES app_users(user_id);
ALTER TABLE project_milestones ADD COLUMN contingency_fund NUMERIC(15, 2);
ALTER TABLE project_assignments ADD COLUMN utilization_percentage INTEGER;
ALTER TABLE app_users ADD COLUMN signup_ip_address VARCHAR(45);
ALTER TABLE project_details ADD COLUMN compliance_standard VARCHAR(50);
ALTER TABLE task_comments ADD COLUMN ip_address_origin VARCHAR(45);
ALTER TABLE project_tasks ADD COLUMN definition_of_done TEXT;
ALTER TABLE user_profiles ADD COLUMN social_handle VARCHAR(100);
ALTER TABLE organization_departments ADD COLUMN iso_certification_id VARCHAR(50);
ALTER TABLE project_milestones ADD COLUMN risk_assessment_rating VARCHAR(20);
ALTER TABLE project_assignments ADD COLUMN project_role_id INTEGER;
ALTER TABLE app_users ADD COLUMN session_timeout_minutes INTEGER DEFAULT 30;
ALTER TABLE project_details ADD COLUMN funding_source VARCHAR(100);
ALTER TABLE task_comments ADD COLUMN character_count INTEGER;
ALTER TABLE project_tasks ADD COLUMN quality_assurance_passed BOOLEAN DEFAULT FALSE;
ALTER TABLE user_profiles ADD COLUMN work_anniversary DATE;
ALTER TABLE organization_departments ADD COLUMN parent_dept_id INTEGER REFERENCES organization_departments(dept_id);
ALTER TABLE project_milestones ADD COLUMN approval_date TIMESTAMP;
ALTER TABLE project_assignments ADD COLUMN sub_team_name VARCHAR(100);
ALTER TABLE app_users ADD COLUMN biometric_id_enabled BOOLEAN DEFAULT FALSE;
ALTER TABLE project_details ADD COLUMN data_classification VARCHAR(50);
ALTER TABLE task_comments ADD COLUMN language_code VARCHAR(5);
ALTER TABLE project_tasks ADD COLUMN sprint_id INTEGER;
ALTER TABLE user_profiles ADD COLUMN skills_list TEXT[];
ALTER TABLE organization_departments ADD COLUMN is_shared_service BOOLEAN DEFAULT FALSE;
ALTER TABLE project_milestones ADD COLUMN review_cycle_days INTEGER;
ALTER TABLE project_assignments ADD COLUMN activity_log_enabled BOOLEAN DEFAULT TRUE;
ALTER TABLE app_users ADD COLUMN force_password_reset BOOLEAN DEFAULT FALSE;
ALTER TABLE project_details ADD COLUMN total_spent_amount NUMERIC(15, 2);
ALTER TABLE task_comments ADD COLUMN is_system_generated BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN is_blocked BOOLEAN DEFAULT FALSE;
ALTER TABLE user_profiles ADD COLUMN internal_extension VARCHAR(10);
ALTER TABLE organization_departments ADD COLUMN working_days_mask INTEGER;
ALTER TABLE project_milestones ADD COLUMN is_milestone_billed BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN shift_type VARCHAR(20);
ALTER TABLE app_users ADD COLUMN profile_status VARCHAR(20);
ALTER TABLE project_details ADD COLUMN last_audit_date TIMESTAMP;
ALTER TABLE task_comments ADD COLUMN parent_comment_id INTEGER REFERENCES task_comments(comment_id);
ALTER TABLE project_tasks ADD COLUMN sprint_points INTEGER;
ALTER TABLE user_profiles ADD COLUMN department_location_code VARCHAR(20);
ALTER TABLE organization_departments ADD COLUMN business_unit_code VARCHAR(20);
ALTER TABLE project_milestones ADD COLUMN payment_status VARCHAR(20);
ALTER TABLE project_assignments ADD COLUMN notification_preference VARCHAR(20);
ALTER TABLE app_users ADD COLUMN default_view_config VARCHAR(255);
ALTER TABLE project_details ADD COLUMN project_type VARCHAR(50);
ALTER TABLE task_comments ADD COLUMN sentiment_label VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN task_category VARCHAR(50);
ALTER TABLE user_profiles ADD COLUMN availability_status VARCHAR(20);
ALTER TABLE organization_departments ADD COLUMN tax_id_number VARCHAR(50);
ALTER TABLE project_milestones ADD COLUMN completion_verification_user_id INTEGER REFERENCES app_users(user_id);
ALTER TABLE project_assignments ADD COLUMN remote_access_granted BOOLEAN DEFAULT FALSE;
ALTER TABLE app_users ADD COLUMN preferred_theme VARCHAR(20);
ALTER TABLE project_details ADD COLUMN marketing_campaign_id VARCHAR(50);
ALTER TABLE task_comments ADD COLUMN priority_flag BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN verification_evidence_url TEXT;
ALTER TABLE user_profiles ADD COLUMN office_desk_number VARCHAR(20);
ALTER TABLE organization_departments ADD COLUMN emergency_contact_phone VARCHAR(20);
ALTER TABLE project_milestones ADD COLUMN progress_update_interval_days INTEGER;
ALTER TABLE project_assignments ADD COLUMN override_access_rules BOOLEAN DEFAULT FALSE;
ALTER TABLE app_users ADD COLUMN login_attempts_count INTEGER DEFAULT 0;
ALTER TABLE project_details ADD COLUMN access_restriction_group VARCHAR(50);
ALTER TABLE task_comments ADD COLUMN read_by_recipient BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN verification_status VARCHAR(20) DEFAULT 'Pending'