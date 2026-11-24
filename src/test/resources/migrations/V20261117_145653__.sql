DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users_app;
DROP USER IF EXISTS app_user_manager;
DROP USER IF EXISTS app_user_read;

CREATE USER app_user_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_user_read WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE users_app (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(100) NOT NULL UNIQUE,
    email VARCHAR(255) NOT NULL UNIQUE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    last_login TIMESTAMP WITH TIME ZONE,
    failed_attempts INTEGER DEFAULT 0,
    user_metadata TEXT,
    full_name VARCHAR(255),
    phone_number VARCHAR(50),
    department VARCHAR(100),
    job_title VARCHAR(100)
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    description TEXT,
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    status VARCHAR(50),
    created_by_user INTEGER REFERENCES users_app(user_id),
    priority_level INTEGER,
    is_public BOOLEAN DEFAULT FALSE,
    updated_at TIMESTAMP WITH TIME ZONE
);

CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_title VARCHAR(255) NOT NULL,
    description TEXT,
    due_date TIMESTAMP WITH TIME ZONE,
    assigned_to INTEGER REFERENCES users_app(user_id),
    status VARCHAR(50),
    estimated_hours INTEGER,
    actual_hours INTEGER,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    user_id INTEGER REFERENCES users_app(user_id),
    comment_body TEXT,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users_app(user_id),
    role_name VARCHAR(100),
    assigned_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

GRANT SELECT ON users_app TO app_user_read;
GRANT SELECT ON projects TO app_user_read;
GRANT SELECT ON tasks TO app_user_read;
GRANT SELECT ON task_comments TO app_user_read;
GRANT SELECT ON project_assignments TO app_user_read;

GRANT ALL PRIVILEGES ON TABLE users_app TO app_user_manager;
GRANT ALL PRIVILEGES ON TABLE projects TO app_user_manager;
GRANT ALL PRIVILEGES ON TABLE tasks TO app_user_manager;
GRANT ALL PRIVILEGES ON TABLE task_comments TO app_user_manager;
GRANT ALL PRIVILEGES ON TABLE project_assignments TO app_user_manager;

GRANT ALL PRIVILEGES ON ALL SEQUENCES IN SCHEMA public TO app_user_manager;

INSERT INTO users_app (username, email, full_name) VALUES ('admin_sys', 'admin@sys.local', 'System Administrator');
INSERT INTO projects (project_id, project_name, budget, status) VALUES (1, 'Migration Project', 50000.00, 'active');
INSERT INTO tasks (project_id, task_title, status) SELECT project_id, 'Init DB', 'pending' FROM projects WHERE project_name = 'Migration Project';

ALTER TABLE users_app ADD COLUMN bio TEXT;
ALTER TABLE users_app ADD COLUMN avatar_url VARCHAR(500);
ALTER TABLE users_app ADD COLUMN login_count INTEGER DEFAULT 0;
ALTER TABLE users_app ADD COLUMN preferred_language VARCHAR(10);
ALTER TABLE users_app ADD COLUMN notification_preference BOOLEAN DEFAULT TRUE;
ALTER TABLE users_app ADD COLUMN security_question VARCHAR(255);
ALTER TABLE users_app ADD COLUMN security_answer VARCHAR(255);
ALTER TABLE users_app ADD COLUMN date_of_birth DATE;
ALTER TABLE users_app ADD COLUMN workplace_id INTEGER;
ALTER TABLE users_app ADD COLUMN employee_id VARCHAR(50);
ALTER TABLE users_app ADD COLUMN signature_text TEXT;
ALTER TABLE users_app ADD COLUMN dark_mode_enabled BOOLEAN DEFAULT FALSE;
ALTER TABLE users_app ADD COLUMN timezone VARCHAR(50);
ALTER TABLE users_app ADD COLUMN secondary_email VARCHAR(255);
ALTER TABLE users_app ADD COLUMN skype_handle VARCHAR(100);
ALTER TABLE users_app ADD COLUMN slack_handle VARCHAR(100);
ALTER TABLE users_app ADD COLUMN github_handle VARCHAR(100);
ALTER TABLE users_app ADD COLUMN linkedin_url VARCHAR(500);
ALTER TABLE users_app ADD COLUMN twitter_handle VARCHAR(100);
ALTER TABLE users_app ADD COLUMN mailing_address TEXT;
ALTER TABLE users_app ADD COLUMN office_number VARCHAR(20);
ALTER TABLE users_app ADD COLUMN personal_website VARCHAR(500);
ALTER TABLE users_app ADD COLUMN emergency_contact_name VARCHAR(255);
ALTER TABLE users_app ADD COLUMN emergency_contact_phone VARCHAR(50);
ALTER TABLE users_app ADD COLUMN internal_rank INTEGER;
ALTER TABLE users_app ADD COLUMN is_remote BOOLEAN DEFAULT TRUE;
ALTER TABLE users_app ADD COLUMN probation_end_date DATE;
ALTER TABLE users_app ADD COLUMN last_salary_adjustment DATE;
ALTER TABLE users_app ADD COLUMN current_manager_id INTEGER;
ALTER TABLE users_app ADD COLUMN is_verified BOOLEAN DEFAULT FALSE;
ALTER TABLE users_app ADD COLUMN verification_token VARCHAR(255);
ALTER TABLE users_app ADD COLUMN password_reset_token VARCHAR(255);
ALTER TABLE users_app ADD COLUMN password_reset_expiry TIMESTAMP WITH TIME ZONE;
ALTER TABLE users_app ADD COLUMN mfa_enabled BOOLEAN DEFAULT FALSE;
ALTER TABLE users_app ADD COLUMN mfa_secret VARCHAR(100);
ALTER TABLE users_app ADD COLUMN last_password_change TIMESTAMP WITH TIME ZONE;
ALTER TABLE users_app ADD COLUMN terms_accepted BOOLEAN DEFAULT FALSE;
ALTER TABLE users_app ADD COLUMN terms_accepted_date TIMESTAMP WITH TIME ZONE;
ALTER TABLE users_app ADD COLUMN email_verified_at TIMESTAMP WITH TIME ZONE;
ALTER TABLE users_app ADD COLUMN deleted_at TIMESTAMP WITH TIME ZONE;
ALTER TABLE users_app ADD COLUMN account_locked BOOLEAN DEFAULT FALSE;
ALTER TABLE users_app ADD COLUMN lock_reason TEXT;
ALTER TABLE users_app ADD COLUMN locked_at TIMESTAMP WITH TIME ZONE;
ALTER TABLE users_app ADD COLUMN last_ip_address VARCHAR(45);
ALTER TABLE users_app ADD COLUMN current_session_id VARCHAR(255);
ALTER TABLE users_app ADD COLUMN audit_trail_log TEXT;
ALTER TABLE users_app ADD COLUMN access_level_integer INTEGER;
ALTER TABLE users_app ADD COLUMN profile_completeness_percent INTEGER;
ALTER TABLE users_app ADD COLUMN storage_quota_bytes BIGINT;
ALTER TABLE users_app ADD COLUMN storage_used_bytes BIGINT;
ALTER TABLE users_app ADD COLUMN last_backup_timestamp TIMESTAMP WITH TIME ZONE;
ALTER TABLE users_app ADD COLUMN last_sync_timestamp TIMESTAMP WITH TIME ZONE;
ALTER TABLE users_app ADD COLUMN custom_theme_color VARCHAR(20);
ALTER TABLE users_app ADD COLUMN dashboard_layout_config TEXT;
ALTER TABLE users_app ADD COLUMN favorite_color VARCHAR(20);
ALTER TABLE users_app ADD COLUMN hobby_list TEXT;
ALTER TABLE users_app ADD COLUMN travel_preference VARCHAR(100);
ALTER TABLE users_app ADD COLUMN dietary_restriction VARCHAR(255);
ALTER TABLE users_app ADD COLUMN clothing_size VARCHAR(10);
ALTER TABLE users_app ADD COLUMN eye_color VARCHAR(20);
ALTER TABLE users_app ADD COLUMN height_cm INTEGER;
ALTER TABLE users_app ADD COLUMN weight_kg INTEGER;
ALTER TABLE users_app ADD COLUMN vaccination_status VARCHAR(50);
ALTER TABLE users_app ADD COLUMN union_member BOOLEAN DEFAULT FALSE;
ALTER TABLE users_app ADD COLUMN previous_employer VARCHAR(255);
ALTER TABLE users_app ADD COLUMN years_of_experience INTEGER;
ALTER TABLE users_app ADD COLUMN certification_list TEXT;
ALTER TABLE users_app ADD COLUMN university_name VARCHAR(255);
ALTER TABLE users_app ADD COLUMN degree_type VARCHAR(100);
ALTER TABLE users_app ADD COLUMN graduation_year INTEGER;
ALTER TABLE users_app ADD COLUMN professional_summary TEXT;
ALTER TABLE users_app ADD COLUMN volunteer_hours_total INTEGER;
ALTER TABLE users_app ADD COLUMN public_profile_visible BOOLEAN DEFAULT TRUE;
ALTER TABLE users_app ADD COLUMN portfolio_link VARCHAR(500);
ALTER TABLE users_app ADD COLUMN references_available BOOLEAN DEFAULT TRUE;
ALTER TABLE users_app ADD COLUMN preferred_contact_method VARCHAR(50);
ALTER TABLE users_app ADD COLUMN work_days_per_week INTEGER;
ALTER TABLE users_app ADD COLUMN flexible_hours_allowed BOOLEAN DEFAULT TRUE;
ALTER TABLE users_app ADD COLUMN salary_currency VARCHAR(5);
ALTER TABLE users_app ADD COLUMN bank_account_number VARCHAR(50);
ALTER TABLE users_app ADD COLUMN tax_id_number VARCHAR(50);
ALTER TABLE users_app ADD COLUMN visa_status VARCHAR(100);
ALTER TABLE users_app ADD COLUMN passport_expiry_date DATE;
ALTER TABLE users_app ADD COLUMN driver_license_number VARCHAR(50);
ALTER TABLE users_app ADD COLUMN criminal_background_check_date DATE;
ALTER TABLE users_app ADD COLUMN drug_test_result VARCHAR(50);
ALTER TABLE users_app ADD COLUMN onboarding_status VARCHAR(50);
ALTER TABLE users_app ADD COLUMN feedback_score NUMERIC(3, 2);
ALTER TABLE users_app ADD COLUMN mentor_assigned_id INTEGER;
ALTER TABLE users_app ADD COLUMN direct_report_count INTEGER;
ALTER TABLE users_app ADD COLUMN bonus_percentage_target NUMERIC(5, 2);
ALTER TABLE users_app ADD COLUMN equity_shares_allocated INTEGER;
ALTER TABLE users_app ADD COLUMN remote_work_stipend_amount NUMERIC(10, 2);
ALTER TABLE users_app ADD COLUMN hardware_provisioning_date DATE;
ALTER TABLE users_app ADD COLUMN software_access_levels TEXT;
ALTER TABLE users_app ADD COLUMN training_completion_status TEXT;
ALTER TABLE users_app ADD COLUMN notes_from_hr TEXT;
ALTER TABLE users_app ADD COLUMN exit_interview_date DATE;
ALTER TABLE users_app ADD COLUMN termination_reason TEXT;
ALTER TABLE users_app ADD COLUMN forwarding_email VARCHAR(255);
ALTER TABLE users_app ADD COLUMN rehire_eligibility BOOLEAN DEFAULT TRUE;
ALTER TABLE users_app ADD COLUMN last_performance_rating VARCHAR(20);
ALTER TABLE users_app ADD COLUMN project_tags_interested TEXT;
ALTER TABLE users_app ADD COLUMN work_mode_preference VARCHAR(50)