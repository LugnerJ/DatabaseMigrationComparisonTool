DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employee_details;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS migration_admin;
DROP USER IF EXISTS app_user;

CREATE USER migration_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    last_login TIMESTAMP,
    login_count INT DEFAULT 0,
    user_role VARCHAR(50)
);

CREATE TABLE departments (
    dept_id SERIAL PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    location VARCHAR(200),
    budget NUMERIC(15, 2),
    manager_id INT REFERENCES users(user_id)
);

CREATE TABLE employee_details (
    emp_id SERIAL PRIMARY KEY,
    user_id INT UNIQUE REFERENCES users(user_id),
    salary INT,
    hire_date DATE,
    job_title VARCHAR(100),
    department_id INT REFERENCES departments(dept_id),
    tax_id VARCHAR(50),
    emergency_contact VARCHAR(200)
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(200) NOT NULL,
    start_date DATE,
    end_date DATE,
    status VARCHAR(50),
    priority_level INT
);

CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    user_id INT REFERENCES users(user_id),
    role_in_project VARCHAR(100)
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    task_description TEXT,
    assigned_to INT REFERENCES users(user_id),
    due_date DATE,
    is_completed BOOLEAN DEFAULT FALSE
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    task_id INT REFERENCES project_tasks(task_id),
    employee_id INT REFERENCES employee_details(emp_id),
    hours_allocated INT,
    notes TEXT
);

INSERT INTO users (username, email, user_role) VALUES ('admin_user', 'admin@example.com', 'admin');
INSERT INTO users (username, email, user_role) VALUES ('dev_user', 'dev@example.com', 'developer');
INSERT INTO departments (dept_name, location) VALUES ('Engineering', 'Building A');
INSERT INTO projects (project_name, status, priority_level) VALUES ('Migration Project', 'Active', 1);

GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO app_user;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO app_user;

ALTER TABLE users ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE users ADD COLUMN address TEXT;
ALTER TABLE users ADD COLUMN profile_picture_url TEXT;
ALTER TABLE users ADD COLUMN bio TEXT;
ALTER TABLE users ADD COLUMN preferred_language VARCHAR(10);
ALTER TABLE users ADD COLUMN timezone VARCHAR(50);
ALTER TABLE users ADD COLUMN email_notifications BOOLEAN DEFAULT TRUE;
ALTER TABLE users ADD COLUMN security_question VARCHAR(255);
ALTER TABLE users ADD COLUMN security_answer VARCHAR(255);
ALTER TABLE users ADD COLUMN sso_enabled BOOLEAN DEFAULT FALSE;
ALTER TABLE users ADD COLUMN backup_email VARCHAR(255);
ALTER TABLE users ADD COLUMN last_password_change TIMESTAMP;
ALTER TABLE users ADD COLUMN is_locked BOOLEAN DEFAULT FALSE;
ALTER TABLE users ADD COLUMN lock_reason TEXT;
ALTER TABLE users ADD COLUMN failed_login_attempts INT DEFAULT 0;
ALTER TABLE users ADD COLUMN two_factor_enabled BOOLEAN DEFAULT FALSE;
ALTER TABLE users ADD COLUMN organization_id INT;
ALTER TABLE users ADD COLUMN tenant_id INT;
ALTER TABLE users ADD COLUMN custom_theme VARCHAR(50);
ALTER TABLE users ADD COLUMN newsletter_optin BOOLEAN DEFAULT FALSE;
ALTER TABLE users ADD COLUMN referral_code VARCHAR(50);
ALTER TABLE users ADD COLUMN loyalty_points INT DEFAULT 0;
ALTER TABLE users ADD COLUMN account_verified BOOLEAN DEFAULT FALSE;
ALTER TABLE users ADD COLUMN verification_token VARCHAR(255);
ALTER TABLE users ADD COLUMN password_reset_token VARCHAR(255);
ALTER TABLE users ADD COLUMN reset_token_expiry TIMESTAMP;
ALTER TABLE users ADD COLUMN ip_address VARCHAR(45);
ALTER TABLE users ADD COLUMN browser_agent TEXT;
ALTER TABLE users ADD COLUMN registration_source VARCHAR(100);
ALTER TABLE users ADD COLUMN internal_notes TEXT;
ALTER TABLE users ADD COLUMN legacy_id INT;
ALTER TABLE users ADD COLUMN is_staff BOOLEAN DEFAULT FALSE;
ALTER TABLE users ADD COLUMN is_superuser BOOLEAN DEFAULT FALSE;
ALTER TABLE users ADD COLUMN group_membership TEXT;
ALTER TABLE users ADD COLUMN department_access TEXT;
ALTER TABLE users ADD COLUMN feature_flags TEXT;
ALTER TABLE users ADD COLUMN rating INT DEFAULT 0;
ALTER TABLE users ADD COLUMN kudos_count INT DEFAULT 0;
ALTER TABLE users ADD COLUMN certification_level VARCHAR(50);
ALTER TABLE users ADD COLUMN badge_list TEXT;
ALTER TABLE users ADD COLUMN social_links TEXT;
ALTER TABLE users ADD COLUMN portfolio_url TEXT;
ALTER TABLE users ADD COLUMN education_history TEXT;
ALTER TABLE users ADD COLUMN work_history TEXT;
ALTER TABLE users ADD COLUMN references_list TEXT;
ALTER TABLE users ADD COLUMN availability_status VARCHAR(50);
ALTER TABLE users ADD COLUMN work_hours_preference VARCHAR(100);
ALTER TABLE users ADD COLUMN remote_work_eligibility BOOLEAN DEFAULT TRUE;
ALTER TABLE users ADD COLUMN equipment_inventory TEXT;
ALTER TABLE users ADD COLUMN access_level_id INT;
ALTER TABLE users ADD COLUMN auth_provider VARCHAR(50);
ALTER TABLE users ADD COLUMN external_uid VARCHAR(255);
ALTER TABLE users ADD COLUMN audit_trail_id INT;
ALTER TABLE users ADD COLUMN data_classification VARCHAR(50);
ALTER TABLE users ADD COLUMN retention_policy_id INT;
ALTER TABLE users ADD COLUMN compliance_flag BOOLEAN DEFAULT FALSE;
ALTER TABLE users ADD COLUMN last_audit_date TIMESTAMP;
ALTER TABLE users ADD COLUMN archived BOOLEAN DEFAULT FALSE;
ALTER TABLE users ADD COLUMN archiving_date TIMESTAMP;
ALTER TABLE users ADD COLUMN signature_data TEXT;
ALTER TABLE users ADD COLUMN digital_certificate_id VARCHAR(255);
ALTER TABLE users ADD COLUMN session_timeout_minutes INT;
ALTER TABLE users ADD COLUMN max_concurrent_sessions INT;
ALTER TABLE users ADD COLUMN mfa_secret_key VARCHAR(255);
ALTER TABLE users ADD COLUMN mfa_backup_codes TEXT;
ALTER TABLE users ADD COLUMN last_mfa_attempt TIMESTAMP;
ALTER TABLE users ADD COLUMN login_history_snapshot TEXT;
ALTER TABLE users ADD COLUMN password_history TEXT;
ALTER TABLE users ADD COLUMN password_strength_score INT;
ALTER TABLE users ADD COLUMN terms_accepted_date TIMESTAMP;
ALTER TABLE users ADD COLUMN privacy_accepted_date TIMESTAMP;
ALTER TABLE users ADD COLUMN cookie_consent_date TIMESTAMP;
ALTER TABLE users ADD COLUMN marketing_consent_date TIMESTAMP;
ALTER TABLE users ADD COLUMN data_sharing_consent_date TIMESTAMP;
ALTER TABLE users ADD COLUMN user_preferences_json TEXT;
ALTER TABLE users ADD COLUMN ui_layout_config TEXT;
ALTER TABLE users ADD COLUMN dashboard_widgets TEXT;
ALTER TABLE users ADD COLUMN default_view VARCHAR(50);
ALTER TABLE users ADD COLUMN shortcut_keys TEXT;
ALTER TABLE users ADD COLUMN accessibility_mode BOOLEAN DEFAULT FALSE;
ALTER TABLE users ADD COLUMN font_size_preference INT;
ALTER TABLE users ADD COLUMN high_contrast_mode BOOLEAN DEFAULT FALSE;
ALTER TABLE users ADD COLUMN screen_reader_support BOOLEAN DEFAULT FALSE;
ALTER TABLE users ADD COLUMN keyboard_navigation_only BOOLEAN DEFAULT FALSE;
ALTER TABLE users ADD COLUMN voice_command_enabled BOOLEAN DEFAULT FALSE;
ALTER TABLE users ADD COLUMN auto_save_interval_seconds INT;
ALTER TABLE users ADD COLUMN cache_duration_minutes INT;
ALTER TABLE users ADD COLUMN api_key_hashed VARCHAR(255);
ALTER TABLE users ADD COLUMN api_usage_quota_mb INT;
ALTER TABLE users ADD COLUMN rate_limit_tier VARCHAR(20);
ALTER TABLE users ADD COLUMN allowed_ip_ranges TEXT;
ALTER TABLE users ADD COLUMN webhook_url VARCHAR(255);
ALTER TABLE users ADD COLUMN webhook_secret VARCHAR(255);
ALTER TABLE users ADD COLUMN last_webhook_success TIMESTAMP;
ALTER TABLE users ADD COLUMN web_socket_session_id VARCHAR(255);
ALTER TABLE users ADD COLUMN push_notification_token VARCHAR(255);
ALTER TABLE users ADD COLUMN desktop_app_installed BOOLEAN DEFAULT FALSE;
ALTER TABLE users ADD COLUMN mobile_app_installed BOOLEAN DEFAULT FALSE;
ALTER TABLE users ADD COLUMN last_sync_time TIMESTAMP;
ALTER TABLE users ADD COLUMN sync_status VARCHAR(50);
ALTER TABLE users ADD COLUMN conflict_resolution_policy VARCHAR(50);
ALTER TABLE users ADD COLUMN storage_limit_gb INT;
ALTER TABLE users ADD COLUMN current_storage_usage_mb INT;
ALTER TABLE users ADD COLUMN data_retention_days INT;
ALTER TABLE users ADD COLUMN auto_delete_old_data BOOLEAN DEFAULT TRUE;
ALTER TABLE users ADD COLUMN last_cleanup_date TIMESTAMP;