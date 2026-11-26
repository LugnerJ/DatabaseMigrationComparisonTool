DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS service_app;
DROP USER IF EXISTS read_only_user;

CREATE USER service_app WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER read_only_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(50) UNIQUE NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    preferences VARCHAR(255)
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(100) NOT NULL,
    budget NUMERIC(15, 2),
    start_date DATE DEFAULT CURRENT_DATE,
    end_date DATE,
    manager_id INTEGER REFERENCES users(user_id)
);

CREATE TABLE project_members (
    membership_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users(user_id),
    role_name VARCHAR(50) DEFAULT 'contributor',
    joined_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    assignee_id INTEGER REFERENCES users(user_id),
    task_title VARCHAR(200) NOT NULL,
    description TEXT,
    priority INTEGER DEFAULT 1,
    due_date TIMESTAMP WITH TIME ZONE,
    status VARCHAR(20) DEFAULT 'open'
);

INSERT INTO users (username, email, preferences) VALUES ('admin_user', 'admin@corp.com', 'dark_mode');
INSERT INTO users (username, email, preferences) VALUES ('dev_user', 'dev@corp.com', 'light_mode');

INSERT INTO projects (project_name, budget, manager_id) VALUES ('Alpha Project', 50000.00, 1);
INSERT INTO projects (project_name, budget, manager_id) VALUES ('Beta Project', 75000.00, 2);

INSERT INTO project_members (project_id, user_id, role_name) VALUES (1, 1, 'Owner');
INSERT INTO project_members (project_id, user_id, role_name) VALUES (1, 2, 'Lead');

INSERT INTO project_tasks (project_id, assignee_id, task_title, status) VALUES (1, 2, 'Setup DB', 'completed');
INSERT INTO project_tasks (project_id, assignee_id, task_title, status) VALUES (1, 2, 'Create Migrations', 'in_progress');
INSERT INTO project_tasks (project_id, assignee_id, task_title, status) VALUES (2, 1, 'Initial Analysis', 'open');

GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO service_app;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO read_only_user;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO service_app;

ALTER TABLE users ADD COLUMN last_login TIMESTAMP WITH TIME ZONE;
ALTER TABLE users ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE users ADD COLUMN office_location VARCHAR(100);
ALTER TABLE users ADD COLUMN department VARCHAR(100);
ALTER TABLE users ADD COLUMN job_title VARCHAR(100);
ALTER TABLE users ADD COLUMN employee_id VARCHAR(50);
ALTER TABLE users ADD COLUMN social_handle VARCHAR(100);
ALTER TABLE users ADD COLUMN bio TEXT;
ALTER TABLE users ADD COLUMN profile_image_url VARCHAR(500);
ALTER TABLE users ADD COLUMN language_code VARCHAR(10);
ALTER TABLE users ADD COLUMN timezone VARCHAR(50);
ALTER TABLE users ADD COLUMN date_of_birth DATE;
ALTER TABLE users ADD COLUMN emergency_contact_name VARCHAR(100);
ALTER TABLE users ADD COLUMN emergency_contact_phone VARCHAR(20);
ALTER TABLE users ADD COLUMN salary_grade VARCHAR(10);
ALTER TABLE users ADD COLUMN is_remote BOOLEAN;
ALTER TABLE users ADD COLUMN manager_employee_id VARCHAR(50);
ALTER TABLE users ADD COLUMN building_code VARCHAR(10);
ALTER TABLE users ADD COLUMN desk_number VARCHAR(10);
ALTER TABLE users ADD COLUMN laptop_serial_number VARCHAR(50);
ALTER TABLE users ADD COLUMN has_security_clearance BOOLEAN;
ALTER TABLE users ADD COLUMN dietary_restrictions VARCHAR(255);
ALTER TABLE users ADD COLUMN preferred_pronouns VARCHAR(50);
ALTER TABLE users ADD COLUMN slack_id VARCHAR(50);
ALTER TABLE users ADD COLUMN github_username VARCHAR(100);
ALTER TABLE users ADD COLUMN jira_username VARCHAR(100);
ALTER TABLE users ADD COLUMN skype_id VARCHAR(100);
ALTER TABLE users ADD COLUMN personal_website VARCHAR(255);
ALTER TABLE users ADD COLUMN last_updated_by VARCHAR(50);
ALTER TABLE users ADD COLUMN archived_at TIMESTAMP WITH TIME ZONE;
ALTER TABLE users ADD COLUMN secondary_email VARCHAR(100);
ALTER TABLE users ADD COLUMN middle_name VARCHAR(50);
ALTER TABLE users ADD COLUMN suffix VARCHAR(10);
ALTER TABLE users ADD COLUMN marital_status VARCHAR(20);
ALTER TABLE users ADD COLUMN citizenship VARCHAR(50);
ALTER TABLE users ADD COLUMN passport_number VARCHAR(50);
ALTER TABLE users ADD COLUMN passport_expiry DATE;
ALTER TABLE users ADD COLUMN visa_type VARCHAR(50);
ALTER TABLE users ADD COLUMN visa_expiry DATE;
ALTER TABLE users ADD COLUMN tax_id VARCHAR(50);
ALTER TABLE users ADD COLUMN blood_type VARCHAR(5);
ALTER TABLE users ADD COLUMN allergies VARCHAR(255);
ALTER TABLE users ADD COLUMN medical_notes TEXT;
ALTER TABLE users ADD COLUMN emergency_contact_relationship VARCHAR(50);
ALTER TABLE users ADD COLUMN education_level VARCHAR(50);
ALTER TABLE users ADD COLUMN university_name VARCHAR(100);
ALTER TABLE users ADD COLUMN graduation_year INTEGER;
ALTER TABLE users ADD COLUMN major VARCHAR(100);
ALTER TABLE users ADD COLUMN certifications TEXT;
ALTER TABLE users ADD COLUMN previous_employer VARCHAR(100);
ALTER TABLE users ADD COLUMN years_of_experience INTEGER;
ALTER TABLE users ADD COLUMN skill_tags TEXT;
ALTER TABLE users ADD COLUMN current_projects_count INTEGER;
ALTER TABLE users ADD COLUMN annual_leave_days INTEGER;
ALTER TABLE users ADD COLUMN sick_leave_days INTEGER;
ALTER TABLE users ADD COLUMN maternity_paternity_leave_days INTEGER;
ALTER TABLE users ADD COLUMN sabbatical_days INTEGER;
ALTER TABLE users ADD COLUMN performance_rating VARCHAR(10);
ALTER TABLE users ADD COLUMN last_review_date DATE;
ALTER TABLE users ADD COLUMN next_review_date DATE;
ALTER TABLE users ADD COLUMN bonus_percentage NUMERIC(5, 2);
ALTER TABLE users ADD COLUMN stock_options_count INTEGER;
ALTER TABLE users ADD COLUMN locker_number VARCHAR(10);
ALTER TABLE users ADD COLUMN gym_membership_id VARCHAR(50);
ALTER TABLE users ADD COLUMN parking_spot_number VARCHAR(10);
ALTER TABLE users ADD COLUMN security_badge_number VARCHAR(50);
ALTER TABLE users ADD COLUMN keys_assigned VARCHAR(255);
ALTER TABLE users ADD COLUMN internal_messenger_id VARCHAR(50);
ALTER TABLE users ADD COLUMN work_hours_start TIME;
ALTER TABLE users ADD COLUMN work_hours_end TIME;
ALTER TABLE users ADD COLUMN commute_type VARCHAR(50);
ALTER TABLE users ADD COLUMN commute_distance_km NUMERIC(10, 2);
ALTER TABLE users ADD COLUMN favorite_color VARCHAR(20);
ALTER TABLE users ADD COLUMN pet_name VARCHAR(50);
ALTER TABLE users ADD COLUMN hobby VARCHAR(100);
ALTER TABLE users ADD COLUMN motto TEXT;
ALTER TABLE users ADD COLUMN public_profile_enabled BOOLEAN;
ALTER TABLE users ADD COLUMN allow_notifications BOOLEAN;
ALTER TABLE users ADD COLUMN two_factor_enabled BOOLEAN;
ALTER TABLE users ADD COLUMN last_password_change TIMESTAMP WITH TIME ZONE;
ALTER TABLE users ADD COLUMN session_timeout_minutes INTEGER;
ALTER TABLE users ADD COLUMN theme_preference VARCHAR(20);
ALTER TABLE users ADD COLUMN font_size VARCHAR(10);
ALTER TABLE users ADD COLUMN display_density VARCHAR(20);
ALTER TABLE users ADD COLUMN show_tutorial_tips BOOLEAN;
ALTER TABLE users ADD COLUMN dashboard_layout_config TEXT;
ALTER TABLE users ADD COLUMN email_digest_frequency VARCHAR(20);
ALTER TABLE users ADD COLUMN calendar_sync_enabled BOOLEAN;
ALTER TABLE users ADD COLUMN contact_sync_enabled BOOLEAN;
ALTER TABLE users ADD COLUMN auto_save_enabled BOOLEAN;
ALTER TABLE users ADD COLUMN version_control_tool VARCHAR(50);
ALTER TABLE users ADD COLUMN api_key_hashed VARCHAR(255);
ALTER TABLE users ADD COLUMN audit_log_enabled BOOLEAN;
ALTER TABLE users ADD COLUMN ip_whitelist TEXT;
ALTER TABLE users ADD COLUMN allowed_login_days VARCHAR(50);
ALTER TABLE users ADD COLUMN custom_status_message VARCHAR(255)