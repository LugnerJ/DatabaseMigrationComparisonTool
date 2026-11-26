DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS user_profiles;
DROP TABLE IF EXISTS system_users;
DROP USER IF EXISTS application_admin;
DROP USER IF EXISTS application_reporter;
CREATE USER application_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER application_reporter WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE system_users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(100) UNIQUE NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    last_login TIMESTAMP,
    login_count INTEGER DEFAULT 0,
    failed_attempts INTEGER DEFAULT 0
);
CREATE TABLE user_profiles (
    profile_id SERIAL PRIMARY KEY,
    user_id INTEGER UNIQUE NOT NULL REFERENCES system_users(user_id),
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    bio TEXT,
    date_of_birth DATE,
    department VARCHAR(50),
    office_location VARCHAR(100),
    phone_number VARCHAR(20),
    emergency_contact VARCHAR(100),
    preferences TEXT
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(200) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    budget NUMERIC(15, 2),
    priority INTEGER,
    status VARCHAR(50),
    manager_id INTEGER REFERENCES system_users(user_id),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    project_code VARCHAR(10) UNIQUE,
    is_internal BOOLEAN DEFAULT TRUE,
    client_name VARCHAR(200)
);
CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_name VARCHAR(255) NOT NULL,
    description TEXT,
    assigned_to INTEGER REFERENCES system_users(user_id),
    due_date TIMESTAMP,
    completion_date TIMESTAMP,
    is_completed BOOLEAN DEFAULT FALSE,
    estimated_hours INTEGER,
    actual_hours INTEGER,
    difficulty_level VARCHAR(20),
    tags TEXT[],
    category VARCHAR(50)
);
CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(task_id),
    user_id INTEGER REFERENCES system_users(user_id),
    comment_text TEXT NOT NULL,
    posted_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_edited BOOLEAN DEFAULT FALSE
);
CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES system_users(user_id),
    role VARCHAR(50),
    assigned_date DATE DEFAULT CURRENT_DATE,
    access_level INTEGER
);
INSERT INTO system_users (username, email) VALUES ('admin_user', 'admin@enterprise.com');
INSERT INTO projects (project_name, project_code, budget) VALUES ('System Migration', 'SYSMIG', 50000.00);
GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO application_admin;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO application_reporter;
ALTER TABLE system_users ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE system_users ADD COLUMN nickname VARCHAR(50);
ALTER TABLE system_users ADD COLUMN employee_id VARCHAR(20);
ALTER TABLE system_users ADD COLUMN job_title VARCHAR(100);
ALTER TABLE system_users ADD COLUMN reporting_manager_id INTEGER;
ALTER TABLE projects ADD COLUMN progress_percentage INTEGER DEFAULT 0;
ALTER TABLE projects ADD COLUMN compliance_flag BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN audit_trail_id INTEGER;
ALTER TABLE projects ADD COLUMN owner_group VARCHAR(100);
ALTER TABLE projects ADD COLUMN visibility_level VARCHAR(20);
ALTER TABLE projects ADD COLUMN archived_status BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN priority_score INTEGER;
ALTER TABLE project_tasks ADD COLUMN dependency_task_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN quality_rating INTEGER;
ALTER TABLE project_tasks ADD COLUMN attachment_path VARCHAR(500);
ALTER TABLE project_tasks ADD COLUMN is_flagged BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN review_required BOOLEAN DEFAULT TRUE;
ALTER TABLE task_comments ADD COLUMN reaction_code VARCHAR(10);
ALTER TABLE task_comments ADD COLUMN thread_id INTEGER;
ALTER TABLE task_comments ADD COLUMN ip_address VARCHAR(45);
ALTER TABLE task_comments ADD COLUMN user_agent VARCHAR(255);
ALTER TABLE task_comments ADD COLUMN is_pinned BOOLEAN DEFAULT FALSE;
ALTER TABLE task_comments ADD COLUMN is_resolved BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN workload_allocation INTEGER;
ALTER TABLE project_assignments ADD COLUMN clearance_level VARCHAR(20);
ALTER TABLE project_assignments ADD COLUMN contract_type VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN manager_approval BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN evaluation_score INTEGER;
ALTER TABLE project_assignments ADD COLUMN termination_date DATE;
ALTER TABLE user_profiles ADD COLUMN social_security_last4 VARCHAR(4);
ALTER TABLE user_profiles ADD COLUMN tax_residency_country VARCHAR(100);
ALTER TABLE user_profiles ADD COLUMN language_skill_primary VARCHAR(50);
ALTER TABLE user_profiles ADD COLUMN language_skill_secondary VARCHAR(50);
ALTER TABLE user_profiles ADD COLUMN passport_number VARCHAR(50);
ALTER TABLE user_profiles ADD COLUMN blood_type VARCHAR(5);
ALTER TABLE system_users ADD COLUMN security_question VARCHAR(255);
ALTER TABLE system_users ADD COLUMN security_answer VARCHAR(255);
ALTER TABLE system_users ADD COLUMN password_reset_token VARCHAR(255);
ALTER TABLE system_users ADD COLUMN token_expiry TIMESTAMP;
ALTER TABLE system_users ADD COLUMN mfa_enabled BOOLEAN DEFAULT FALSE;
ALTER TABLE system_users ADD COLUMN mfa_secret VARCHAR(100);
ALTER TABLE system_users ADD COLUMN preferred_theme VARCHAR(20);
ALTER TABLE system_users ADD COLUMN timezone VARCHAR(50);
ALTER TABLE system_users ADD COLUMN locale VARCHAR(10);
ALTER TABLE system_users ADD COLUMN notification_setting_email BOOLEAN DEFAULT TRUE;
ALTER TABLE system_users ADD COLUMN notification_setting_sms BOOLEAN DEFAULT FALSE;
ALTER TABLE system_users ADD COLUMN last_password_change TIMESTAMP;
ALTER TABLE projects ADD COLUMN legacy_system_id VARCHAR(50);
ALTER TABLE projects ADD COLUMN primary_technology_stack VARCHAR(200);
ALTER TABLE projects ADD COLUMN secondary_technology_stack VARCHAR(200);
ALTER TABLE projects ADD COLUMN dev_environment_url VARCHAR(500);
ALTER TABLE projects ADD COLUMN prod_environment_url VARCHAR(500);
ALTER TABLE projects ADD COLUMN server_cluster_id VARCHAR(50);
ALTER TABLE projects ADD COLUMN hosting_provider VARCHAR(100);
ALTER TABLE projects ADD COLUMN data_classification_level VARCHAR(20);
ALTER TABLE projects ADD COLUMN incident_response_plan VARCHAR(255);
ALTER TABLE projects ADD COLUMN dr_site_location VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN complexity_score INTEGER;
ALTER TABLE project_tasks ADD COLUMN risk_assessment_value INTEGER;
ALTER TABLE project_tasks ADD COLUMN effort_variance INTEGER;
ALTER TABLE project_tasks ADD COLUMN milestone_marker BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN sprint_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN epic_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN acceptance_criteria_text TEXT;
ALTER TABLE project_tasks ADD COLUMN definition_of_done TEXT;
ALTER TABLE project_tasks ADD COLUMN test_coverage_percentage INTEGER;
ALTER TABLE project_tasks ADD COLUMN code_review_status VARCHAR(50);
ALTER TABLE task_comments ADD COLUMN visibility_scope VARCHAR(20);
ALTER TABLE task_comments ADD COLUMN notification_sent BOOLEAN DEFAULT FALSE;
ALTER TABLE task_comments ADD COLUMN attachment_reference_id INTEGER;
ALTER TABLE task_comments ADD COLUMN mood_emoji VARCHAR(10);
ALTER TABLE task_comments ADD COLUMN original_content_text TEXT;
ALTER TABLE task_comments ADD COLUMN moderation_flag BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN time_off_allocation INTEGER;
ALTER TABLE project_assignments ADD COLUMN billable_rate_override NUMERIC(10,2);
ALTER TABLE project_assignments ADD COLUMN reporting_to_user_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN performance_review_required BOOLEAN DEFAULT TRUE;
ALTER TABLE project_assignments ADD COLUMN project_billing_code VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN access_expiry_date DATE;
ALTER TABLE user_profiles ADD COLUMN personal_email VARCHAR(255);
ALTER TABLE user_profiles ADD COLUMN LinkedIn_url VARCHAR(255);
ALTER TABLE user_profiles ADD COLUMN GitHub_url VARCHAR(255);
ALTER TABLE user_profiles ADD COLUMN dietary_restrictions TEXT;
ALTER TABLE user_profiles ADD COLUMN uniform_size VARCHAR(10);
ALTER TABLE user_profiles ADD COLUMN badge_access_code VARCHAR(20)