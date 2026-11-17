DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS task_assignments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS team_member;

CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(255) NOT NULL UNIQUE,
    email VARCHAR(255) NOT NULL UNIQUE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    role VARCHAR(50),
    department VARCHAR(100),
    preferences_theme VARCHAR(20) DEFAULT 'dark',
    login_count INTEGER DEFAULT 0,
    last_login TIMESTAMP WITH TIME ZONE
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    description TEXT,
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    status VARCHAR(50) DEFAULT 'planned',
    priority INTEGER DEFAULT 1,
    is_public BOOLEAN DEFAULT FALSE,
    manager_id INTEGER REFERENCES users(user_id)
);

CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_title VARCHAR(255) NOT NULL,
    task_description TEXT,
    due_date TIMESTAMP WITH TIME ZONE,
    status VARCHAR(50) DEFAULT 'todo',
    estimated_hours INTEGER DEFAULT 0,
    actual_hours INTEGER DEFAULT 0,
    difficulty_level INTEGER DEFAULT 1,
    assigned_to_id INTEGER REFERENCES users(user_id)
);

CREATE TABLE task_assignments (
    assignment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    user_id INTEGER REFERENCES users(user_id),
    assigned_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    role_description TEXT
);

CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users(user_id),
    joined_date DATE DEFAULT CURRENT_DATE,
    access_level VARCHAR(50) DEFAULT 'read'
);

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER team_member WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE ON tasks TO project_manager;
GRANT SELECT ON users TO project_manager;
GRANT SELECT ON project_members TO project_manager;

GRANT SELECT ON projects TO team_member;
GRANT SELECT, UPDATE(status, actual_hours) ON tasks TO team_member;
GRANT SELECT ON task_assignments TO team_member;

INSERT INTO users (username, email, role, department) VALUES ('admin_user', 'admin@example.com', 'admin', 'IT');
INSERT INTO users (username, email, role, department) VALUES ('dev_user', 'dev@example.com', 'dev', 'Engineering');

INSERT INTO projects (project_name, description, budget, manager_id) VALUES ('Database Migration', 'Migrating all tables to new structure', 50000.00, 1);
INSERT INTO projects (project_name, description, budget, manager_id) VALUES ('UI Refactoring', 'Updating frontend components', 25000.00, 1);

INSERT INTO tasks (project_id, task_title, status, estimated_hours) VALUES (1, 'Schema Creation', 'in_progress', 10);
INSERT INTO tasks (project_id, task_title, status, estimated_hours) VALUES (1, 'Data Validation', 'todo', 5);
INSERT INTO tasks (project_id, task_title, status, estimated_hours) VALUES (2, 'Fix Navigation', 'todo', 8);

INSERT INTO project_members (project_id, user_id, access_level) VALUES (1, 1, 'admin');
INSERT INTO project_members (project_id, user_id, access_level) VALUES (1, 2, 'read_write');

ALTER TABLE users ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE users ADD COLUMN address TEXT;
ALTER TABLE users ADD COLUMN timezone VARCHAR(50) DEFAULT 'UTC';
ALTER TABLE users ADD COLUMN language VARCHAR(10) DEFAULT 'en';
ALTER TABLE users ADD COLUMN bio TEXT;
ALTER TABLE users ADD COLUMN twitter_handle VARCHAR(50);
ALTER TABLE users ADD COLUMN github_username VARCHAR(50);
ALTER TABLE users ADD COLUMN website_url VARCHAR(255);
ALTER TABLE users ADD COLUMN avatar_url VARCHAR(500);
ALTER TABLE users ADD COLUMN email_verified BOOLEAN DEFAULT FALSE;
ALTER TABLE users ADD COLUMN password_hash VARCHAR(255);
ALTER TABLE users ADD COLUMN recovery_email VARCHAR(255);
ALTER TABLE users ADD COLUMN mfa_enabled BOOLEAN DEFAULT FALSE;
ALTER TABLE users ADD COLUMN mfa_secret VARCHAR(100);
ALTER TABLE users ADD COLUMN last_password_reset TIMESTAMP WITH TIME ZONE;
ALTER TABLE users ADD COLUMN failed_login_attempts INTEGER DEFAULT 0;
ALTER TABLE users ADD COLUMN locked_until TIMESTAMP WITH TIME ZONE;
ALTER TABLE users ADD COLUMN ip_address VARCHAR(45);
ALTER TABLE users ADD COLUMN user_agent VARCHAR(500);
ALTER TABLE users ADD COLUMN tos_accepted BOOLEAN DEFAULT FALSE;
ALTER TABLE users ADD COLUMN tos_accepted_at TIMESTAMP WITH TIME ZONE;
ALTER TABLE users ADD COLUMN privacy_accepted BOOLEAN DEFAULT FALSE;
ALTER TABLE users ADD COLUMN privacy_accepted_at TIMESTAMP WITH TIME ZONE;
ALTER TABLE users ADD COLUMN newsletter_opt_in BOOLEAN DEFAULT FALSE;
ALTER TABLE users ADD COLUMN marketing_opt_in BOOLEAN DEFAULT FALSE;
ALTER TABLE users ADD COLUMN deleted_at TIMESTAMP WITH TIME ZONE;
ALTER TABLE users ADD COLUMN deleted_by INTEGER;
ALTER TABLE users ADD COLUMN version_id INTEGER DEFAULT 1;
ALTER TABLE users ADD COLUMN notes TEXT;
ALTER TABLE users ADD COLUMN emergency_contact_name VARCHAR(100);
ALTER TABLE users ADD COLUMN emergency_contact_phone VARCHAR(20);
ALTER TABLE users ADD COLUMN public_profile BOOLEAN DEFAULT TRUE;
ALTER TABLE users ADD COLUMN profile_visibility VARCHAR(20) DEFAULT 'public';
ALTER TABLE users ADD COLUMN allow_mentions BOOLEAN DEFAULT TRUE;
ALTER TABLE users ADD COLUMN allow_notifications BOOLEAN DEFAULT TRUE;
ALTER TABLE users ADD COLUMN daily_digest_enabled BOOLEAN DEFAULT FALSE;
ALTER TABLE users ADD COLUMN weekly_digest_enabled BOOLEAN DEFAULT TRUE;
ALTER TABLE users ADD COLUMN custom_status_message VARCHAR(255);
ALTER TABLE users ADD COLUMN work_location VARCHAR(100);
ALTER TABLE users ADD COLUMN vacation_mode_enabled BOOLEAN DEFAULT FALSE;
ALTER TABLE users ADD COLUMN vacation_start_date DATE;
ALTER TABLE users ADD COLUMN vacation_end_date DATE;
ALTER TABLE users ADD COLUMN skill_tags TEXT[];
ALTER TABLE users ADD COLUMN certifications TEXT[];
ALTER TABLE users ADD COLUMN education_history TEXT;
ALTER TABLE users ADD COLUMN work_experience TEXT;
ALTER TABLE users ADD COLUMN internal_rank INTEGER DEFAULT 0;
ALTER TABLE users ADD COLUMN salary_grade VARCHAR(10);
ALTER TABLE users ADD COLUMN office_id INTEGER;
ALTER TABLE users ADD COLUMN manager_user_id INTEGER;
ALTER TABLE users ADD COLUMN contractor_status BOOLEAN DEFAULT FALSE;
ALTER TABLE users ADD COLUMN probation_end_date DATE;
ALTER TABLE users ADD COLUMN performance_rating DECIMAL(3,2);
ALTER TABLE users ADD COLUMN last_review_date DATE;
ALTER TABLE users ADD COLUMN next_review_date DATE;
ALTER TABLE users ADD COLUMN security_clearance_level VARCHAR(50);
ALTER TABLE users ADD COLUMN building_access_code VARCHAR(20);
ALTER TABLE users ADD COLUMN parking_permit_number VARCHAR(20);
ALTER TABLE users ADD COLUMN locker_number VARCHAR(20);
ALTER TABLE users ADD COLUMN hardware_assigned TEXT;
ALTER TABLE users ADD COLUMN software_licenses_assigned TEXT;
ALTER TABLE users ADD COLUMN project_tags TEXT[];
ALTER TABLE users ADD COLUMN primary_language_skill VARCHAR(50);
ALTER TABLE users ADD COLUMN secondary_language_skill VARCHAR(50);
ALTER TABLE users ADD COLUMN tertiary_language_skill VARCHAR(50);
ALTER TABLE users ADD COLUMN mentoring_available BOOLEAN DEFAULT FALSE;
ALTER TABLE users ADD COLUMN remote_work_permitted BOOLEAN DEFAULT TRUE;
ALTER TABLE users ADD COLUMN preferred_meeting_times TEXT;
ALTER TABLE users ADD COLUMN preferred_communication_channel VARCHAR(50);
ALTER TABLE users ADD COLUMN bio_short TEXT;
ALTER TABLE users ADD COLUMN bio_long TEXT;
ALTER TABLE users ADD COLUMN display_name VARCHAR(255);
ALTER TABLE users ADD COLUMN nickname VARCHAR(50);
ALTER TABLE users ADD COLUMN profile_picture_id INTEGER;
ALTER TABLE users ADD COLUMN cover_image_id INTEGER;
ALTER TABLE users ADD COLUMN profile_color_code VARCHAR(7);
ALTER TABLE users ADD COLUMN profile_font_family VARCHAR(50);
ALTER TABLE users ADD COLUMN profile_layout_type VARCHAR(50);
ALTER TABLE users ADD COLUMN last_activity_at TIMESTAMP WITH TIME ZONE;
ALTER TABLE users ADD COLUMN session_timeout_minutes INTEGER DEFAULT 30;
ALTER TABLE users ADD COLUMN two_factor_backup_codes TEXT;
ALTER TABLE users ADD COLUMN security_question_1 VARCHAR(255);
ALTER TABLE users ADD COLUMN security_answer_1 VARCHAR(255);
ALTER TABLE users ADD COLUMN security_question_2 VARCHAR(255);
ALTER TABLE users ADD COLUMN security_answer_2 VARCHAR(255);
ALTER TABLE users ADD COLUMN session_id_hash VARCHAR(255);
ALTER TABLE users ADD COLUMN account_status VARCHAR(50) DEFAULT 'active';
ALTER TABLE users ADD COLUMN membership_type VARCHAR(50) DEFAULT 'standard';
ALTER TABLE users ADD COLUMN last_login_ip VARCHAR(45);
ALTER TABLE users ADD COLUMN account_created_source VARCHAR(100);
ALTER TABLE users ADD COLUMN referral_code VARCHAR(50);
ALTER TABLE users ADD COLUMN referred_by_user_id INTEGER;
ALTER TABLE users ADD COLUMN loyalty_points INTEGER DEFAULT 0;
ALTER TABLE users ADD COLUMN subscription_end_date DATE;
ALTER TABLE users ADD COLUMN last_subscription_renewal DATE;
ALTER TABLE users ADD COLUMN auto_renew_enabled BOOLEAN DEFAULT TRUE;
ALTER TABLE users ADD COLUMN stripe_customer_id VARCHAR(100);
ALTER TABLE users ADD COLUMN paypal_email VARCHAR(255);
ALTER TABLE users ADD COLUMN billing_address_line1 VARCHAR(255);
ALTER TABLE users ADD COLUMN billing_address_line2 VARCHAR(255);
ALTER TABLE users ADD COLUMN billing_city VARCHAR(100);
ALTER TABLE users ADD COLUMN billing_state VARCHAR(100);
ALTER TABLE users ADD COLUMN billing_postal_code VARCHAR(20);
ALTER TABLE users ADD COLUMN billing_country VARCHAR(100)