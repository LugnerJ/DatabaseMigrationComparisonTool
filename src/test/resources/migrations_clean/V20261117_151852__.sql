DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS task_assignments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS developer_user;

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER developer_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(100) NOT NULL UNIQUE,
    email VARCHAR(255) NOT NULL UNIQUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    access_level INTEGER DEFAULT 1,
    last_login TIMESTAMP,
    user_profile_data TEXT,
    phone_number VARCHAR(20),
    department_code VARCHAR(10),
    preferred_language VARCHAR(5) DEFAULT 'en',
    timezone_offset INTEGER DEFAULT 0,
    notification_preference VARCHAR(20),
    bio_text TEXT,
    account_status VARCHAR(50)
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(200) NOT NULL,
    start_date DATE NOT NULL,
    end_date DATE,
    budget NUMERIC(15, 2),
    manager_id INTEGER REFERENCES users(user_id),
    status VARCHAR(50),
    priority_level INTEGER,
    description_text TEXT,
    department_origin VARCHAR(50),
    is_internal BOOLEAN DEFAULT TRUE,
    client_name VARCHAR(200),
    contract_number VARCHAR(100),
    completion_percentage INTEGER DEFAULT 0,
    tags_array TEXT[]
);

CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title VARCHAR(255) NOT NULL,
    description TEXT,
    due_date TIMESTAMP,
    status VARCHAR(50),
    assignee_id INTEGER REFERENCES users(user_id),
    severity_level VARCHAR(20),
    estimated_hours INTEGER,
    actual_hours INTEGER,
    created_by_id INTEGER REFERENCES users(user_id),
    updated_at TIMESTAMP,
    category_label VARCHAR(100),
    is_milestone BOOLEAN DEFAULT FALSE,
    dependency_task_id INTEGER
);

CREATE TABLE task_assignments (
    assignment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    user_id INTEGER REFERENCES users(user_id),
    assigned_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    role_description VARCHAR(100),
    workload_weight INTEGER,
    is_lead BOOLEAN DEFAULT FALSE,
    comments_log TEXT,
    approval_status VARCHAR(50),
    reporting_manager_id INTEGER REFERENCES users(user_id)
);

CREATE TABLE project_members (
    membership_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users(user_id),
    joined_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    member_role VARCHAR(50),
    permission_scope VARCHAR(50),
    is_visible BOOLEAN DEFAULT TRUE,
    notes_metadata TEXT,
    review_cycle_id INTEGER,
    access_token_hash TEXT
);

GRANT SELECT, INSERT, UPDATE ON users TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON tasks TO project_manager;
GRANT SELECT, INSERT ON task_assignments TO project_manager;
GRANT SELECT, INSERT ON project_members TO project_manager;
GRANT SELECT ON users TO developer_user;
GRANT SELECT, UPDATE ON tasks TO developer_user;
GRANT SELECT ON projects TO developer_user;

INSERT INTO users (username, email, account_status) VALUES ('admin_user', 'admin@enterprise.com', 'active');
INSERT INTO users (username, email, account_status) VALUES ('dev_one', 'dev1@enterprise.com', 'active');
INSERT INTO projects (project_name, start_date, status) VALUES ('Migration Alpha', '2023-01-01', 'in-progress');
INSERT INTO tasks (title, status, project_id) VALUES ('Database Schema Setup', 'pending', 1);

ALTER TABLE users ADD COLUMN last_updated_by VARCHAR(100);
ALTER TABLE users ADD COLUMN audit_trail_id UUID;
ALTER TABLE users ADD COLUMN password_hash TEXT;
ALTER TABLE users ADD COLUMN security_question_one TEXT;
ALTER TABLE users ADD COLUMN security_answer_one TEXT;
ALTER TABLE users ADD COLUMN security_question_two TEXT;
ALTER TABLE users ADD COLUMN security_answer_two TEXT;
ALTER TABLE users ADD COLUMN failed_login_attempts INTEGER DEFAULT 0;
ALTER TABLE users ADD COLUMN account_locked_at TIMESTAMP;
ALTER TABLE users ADD COLUMN is_two_factor_enabled BOOLEAN DEFAULT FALSE;
ALTER TABLE users ADD COLUMN backup_email VARCHAR(255);
ALTER TABLE users ADD COLUMN profile_picture_url TEXT;
ALTER TABLE users ADD COLUMN custom_theme_settings TEXT;
ALTER TABLE users ADD COLUMN session_timeout_minutes INTEGER DEFAULT 30;
ALTER TABLE users ADD COLUMN is_archived BOOLEAN DEFAULT FALSE;
ALTER TABLE users ADD COLUMN archival_date TIMESTAMP;
ALTER TABLE users ADD COLUMN subscription_type VARCHAR(50);
ALTER TABLE users ADD COLUMN referral_code VARCHAR(50);
ALTER TABLE users ADD COLUMN employment_start_date DATE;
ALTER TABLE users ADD COLUMN employment_end_date DATE;
ALTER TABLE users ADD COLUMN work_location_coordinates TEXT;
ALTER TABLE users ADD COLUMN preferred_currency VARCHAR(5);
ALTER TABLE users ADD COLUMN signature_block TEXT;
ALTER TABLE users ADD COLUMN emergency_contact_name VARCHAR(200);
ALTER TABLE users ADD COLUMN emergency_contact_phone VARCHAR(50);
ALTER TABLE users ADD COLUMN remote_work_eligibility BOOLEAN DEFAULT TRUE;
ALTER TABLE users ADD COLUMN social_handle_twitter VARCHAR(100);
ALTER TABLE users ADD COLUMN social_handle_linkedin VARCHAR(100);
ALTER TABLE users ADD COLUMN social_handle_github VARCHAR(100);
ALTER TABLE users ADD COLUMN personal_website_url TEXT;
ALTER TABLE users ADD COLUMN primary_skill_set TEXT[];
ALTER TABLE users ADD COLUMN certifications_list TEXT[];
ALTER TABLE users ADD COLUMN office_building_id INTEGER;
ALTER TABLE users ADD COLUMN desk_assignment_number VARCHAR(20);
ALTER TABLE users ADD COLUMN parking_spot_id VARCHAR(20);
ALTER TABLE users ADD COLUMN dietary_restrictions TEXT;
ALTER TABLE users ADD COLUMN is_public_profile BOOLEAN DEFAULT FALSE;
ALTER TABLE users ADD COLUMN last_password_change TIMESTAMP;
ALTER TABLE users ADD COLUMN temporary_access_code VARCHAR(20);
ALTER TABLE users ADD COLUMN temporary_access_expiry TIMESTAMP;
ALTER TABLE users ADD COLUMN display_name VARCHAR(255);
ALTER TABLE users ADD COLUMN seniority_level INTEGER;
ALTER TABLE users ADD COLUMN managed_team_id INTEGER;
ALTER TABLE users ADD COLUMN project_participation_count INTEGER DEFAULT 0;
ALTER TABLE users ADD COLUMN awards_received TEXT[];
ALTER TABLE users ADD COLUMN training_hours_completed INTEGER DEFAULT 0;
ALTER TABLE users ADD COLUMN key_access_badge_number VARCHAR(50);
ALTER TABLE users ADD COLUMN equipment_issued_list TEXT[];
ALTER TABLE users ADD COLUMN security_clearance_level VARCHAR(50);
ALTER TABLE users ADD COLUMN home_address_line1 TEXT;
ALTER TABLE users ADD COLUMN home_address_line2 TEXT;
ALTER TABLE users ADD COLUMN home_city VARCHAR(100);
ALTER TABLE users ADD COLUMN home_state VARCHAR(50);
ALTER TABLE users ADD COLUMN home_zip_code VARCHAR(20);
ALTER TABLE users ADD COLUMN home_country VARCHAR(100);
ALTER TABLE users ADD COLUMN tax_id_number VARCHAR(50);
ALTER TABLE users ADD COLUMN bank_account_iban VARCHAR(50);
ALTER TABLE users ADD COLUMN bank_swift_code VARCHAR(20);
ALTER TABLE users ADD COLUMN emergency_access_code VARCHAR(50);
ALTER TABLE users ADD COLUMN ip_whitelist TEXT;
ALTER TABLE users ADD COLUMN vpn_required BOOLEAN DEFAULT TRUE;
ALTER TABLE users ADD COLUMN machine_hostname_limit INTEGER DEFAULT 5;
ALTER TABLE users ADD COLUMN last_device_ip_address VARCHAR(50);
ALTER TABLE users ADD COLUMN last_device_browser_info TEXT;
ALTER TABLE users ADD COLUMN account_recovery_token VARCHAR(255);
ALTER TABLE users ADD COLUMN account_recovery_expiry TIMESTAMP;
ALTER TABLE users ADD COLUMN is_admin_delegate BOOLEAN DEFAULT FALSE;
ALTER TABLE users ADD COLUMN secondary_department VARCHAR(100);
ALTER TABLE users ADD COLUMN vacation_days_accrued NUMERIC(5, 1);
ALTER TABLE users ADD COLUMN vacation_days_used NUMERIC(5, 1);
ALTER TABLE users ADD COLUMN performance_rating_latest INTEGER;
ALTER TABLE users ADD COLUMN last_performance_review TIMESTAMP;
ALTER TABLE users ADD COLUMN mentoring_id INTEGER;
ALTER TABLE users ADD COLUMN is_on_leave BOOLEAN DEFAULT FALSE;
ALTER TABLE users ADD COLUMN expected_return_date DATE;
ALTER TABLE users ADD COLUMN remote_setup_allowance_usd NUMERIC(10, 2);
ALTER TABLE users ADD COLUMN is_contractor BOOLEAN DEFAULT FALSE;
ALTER TABLE users ADD COLUMN vendor_name VARCHAR(200);
ALTER TABLE users ADD COLUMN contractor_end_date DATE;
ALTER TABLE users ADD COLUMN project_allocation_percentage INTEGER;
ALTER TABLE users ADD COLUMN weekly_capacity_hours INTEGER DEFAULT 40;
ALTER TABLE users ADD COLUMN daily_standup_time TIME;
ALTER TABLE users ADD COLUMN meeting_availability_window_start TIME;
ALTER TABLE users ADD COLUMN meeting_availability_window_end TIME;
ALTER TABLE users ADD COLUMN preferred_meeting_platform VARCHAR(50);
ALTER TABLE users ADD COLUMN internal_wiki_page_url TEXT;
ALTER TABLE users ADD COLUMN is_board_member BOOLEAN DEFAULT FALSE;
ALTER TABLE users ADD COLUMN board_position_title VARCHAR(100);
ALTER TABLE users ADD COLUMN stock_options_granted INTEGER DEFAULT 0;
ALTER TABLE users ADD COLUMN vesting_completion_date DATE;
ALTER TABLE users ADD COLUMN blood_type VARCHAR(5);
ALTER TABLE users ADD COLUMN allergies_list TEXT;
ALTER TABLE users ADD COLUMN medical_notes TEXT;
ALTER TABLE users ADD COLUMN is_emergency_responder BOOLEAN DEFAULT FALSE;
ALTER TABLE users ADD COLUMN responder_certification_id VARCHAR(50);
ALTER TABLE users ADD COLUMN last_fire_drill_participation TIMESTAMP;
ALTER TABLE users ADD COLUMN is_key_holder BOOLEAN DEFAULT FALSE;
ALTER TABLE users ADD COLUMN access_card_expiry_date DATE;
ALTER TABLE users ADD COLUMN building_gate_code VARCHAR(20);
ALTER TABLE users ADD COLUMN parking_gate_code VARCHAR(20);
ALTER TABLE users ADD COLUMN last_login_device_os VARCHAR(100);
ALTER TABLE users ADD COLUMN favorite_color VARCHAR(20);
ALTER TABLE users ADD COLUMN user_bio_short VARCHAR(255);
ALTER TABLE users ADD COLUMN newsletter_subscription BOOLEAN DEFAULT FALSE;
ALTER TABLE users ADD COLUMN marketing_preferences_mask INTEGER;
ALTER TABLE users ADD COLUMN tracking_pixel_id VARCHAR(100);
ALTER TABLE users ADD COLUMN referral_source VARCHAR(100)