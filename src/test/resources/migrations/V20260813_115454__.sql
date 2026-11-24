DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS department_members;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS migration_admin;
DROP USER IF EXISTS app_user;

CREATE USER migration_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(50) NOT NULL UNIQUE,
    email VARCHAR(255) NOT NULL UNIQUE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    last_login TIMESTAMP WITH TIME ZONE
);

CREATE TABLE departments (
    dept_id SERIAL PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    budget NUMERIC(15, 2),
    location VARCHAR(100)
);

CREATE TABLE department_members (
    member_id SERIAL PRIMARY KEY,
    user_id INTEGER REFERENCES users(user_id),
    dept_id INTEGER REFERENCES departments(dept_id),
    role VARCHAR(50),
    joined_date DATE
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(200) NOT NULL,
    start_date DATE,
    end_date DATE,
    dept_id INTEGER REFERENCES departments(dept_id)
);

CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    assigned_to INTEGER REFERENCES users(user_id),
    title VARCHAR(255) NOT NULL,
    description TEXT,
    priority INTEGER,
    status VARCHAR(50)
);

CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    user_id INTEGER REFERENCES users(user_id),
    comment_text TEXT,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users(user_id),
    assignment_role VARCHAR(50),
    hours_allocated INTEGER
);

GRANT SELECT, INSERT, UPDATE ON users TO app_user;
GRANT SELECT, INSERT, UPDATE ON departments TO app_user;
GRANT SELECT, INSERT, UPDATE ON department_members TO app_user;
GRANT SELECT, INSERT, UPDATE ON projects TO app_user;
GRANT SELECT, INSERT, UPDATE ON tasks TO app_user;
GRANT SELECT, INSERT, UPDATE ON task_comments TO app_user;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO app_user;

ALTER TABLE users ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE users ADD COLUMN address TEXT;
ALTER TABLE users ADD COLUMN preferences TEXT;
ALTER TABLE users ADD COLUMN bio TEXT;
ALTER TABLE users ADD COLUMN linkedin_url VARCHAR(255);
ALTER TABLE users ADD COLUMN github_url VARCHAR(255);
ALTER TABLE users ADD COLUMN twitter_handle VARCHAR(50);
ALTER TABLE users ADD COLUMN skype_id VARCHAR(50);
ALTER TABLE users ADD COLUMN emergency_contact VARCHAR(100);
ALTER TABLE users ADD COLUMN emergency_phone VARCHAR(20);
ALTER TABLE users ADD COLUMN office_number VARCHAR(20);
ALTER TABLE users ADD COLUMN desk_location VARCHAR(50);
ALTER TABLE users ADD COLUMN employee_type VARCHAR(20);
ALTER TABLE users ADD COLUMN grade_level INTEGER;
ALTER TABLE users ADD COLUMN supervisor_id INTEGER;
ALTER TABLE users ADD COLUMN probation_end DATE;
ALTER TABLE users ADD COLUMN contract_type VARCHAR(20);
ALTER TABLE users ADD COLUMN visa_status VARCHAR(50);
ALTER TABLE users ADD COLUMN passport_number VARCHAR(50);
ALTER TABLE users ADD COLUMN nationality VARCHAR(50);
ALTER TABLE users ADD COLUMN blood_type VARCHAR(5);
ALTER TABLE users ADD COLUMN allergies TEXT;
ALTER TABLE users ADD COLUMN dietary_restrictions TEXT;
ALTER TABLE users ADD COLUMN clothing_size VARCHAR(5);
ALTER TABLE users ADD COLUMN emergency_email VARCHAR(255);
ALTER TABLE users ADD COLUMN alternate_email VARCHAR(255);
ALTER TABLE users ADD COLUMN home_phone VARCHAR(20);
ALTER TABLE users ADD COLUMN secondary_address TEXT;
ALTER TABLE users ADD COLUMN city VARCHAR(50);
ALTER TABLE users ADD COLUMN state VARCHAR(50);
ALTER TABLE users ADD COLUMN zip_code VARCHAR(20);
ALTER TABLE users ADD COLUMN country VARCHAR(50);
ALTER TABLE users ADD COLUMN timezone VARCHAR(50);
ALTER TABLE users ADD COLUMN language_preference VARCHAR(10);
ALTER TABLE users ADD COLUMN theme_preference VARCHAR(20);
ALTER TABLE users ADD COLUMN notification_enabled BOOLEAN DEFAULT TRUE;
ALTER TABLE users ADD COLUMN mfa_enabled BOOLEAN DEFAULT FALSE;
ALTER TABLE users ADD COLUMN account_locked BOOLEAN DEFAULT FALSE;
ALTER TABLE users ADD COLUMN password_reset_required BOOLEAN DEFAULT FALSE;
ALTER TABLE users ADD COLUMN last_password_change TIMESTAMP WITH TIME ZONE;
ALTER TABLE users ADD COLUMN failed_login_attempts INTEGER DEFAULT 0;
ALTER TABLE users ADD COLUMN login_ip_restriction VARCHAR(255);
ALTER TABLE users ADD COLUMN mac_address_binding VARCHAR(50);
ALTER TABLE users ADD COLUMN user_group_id INTEGER;
ALTER TABLE users ADD COLUMN security_clearance_level INTEGER;
ALTER TABLE users ADD COLUMN access_scope VARCHAR(100);
ALTER TABLE users ADD COLUMN session_timeout_minutes INTEGER;
ALTER TABLE users ADD COLUMN primary_system_role VARCHAR(50);
ALTER TABLE users ADD COLUMN secondary_system_role VARCHAR(50);
ALTER TABLE users ADD COLUMN api_key_hash VARCHAR(255);
ALTER TABLE users ADD COLUMN oauth_token_provider VARCHAR(50);
ALTER TABLE users ADD COLUMN oauth_external_id VARCHAR(255);
ALTER TABLE users ADD COLUMN is_remote BOOLEAN DEFAULT FALSE;
ALTER TABLE users ADD COLUMN preferred_work_hours VARCHAR(100);
ALTER TABLE users ADD COLUMN vacation_days_accrued NUMERIC(5, 1);
ALTER TABLE users ADD COLUMN sick_days_accrued NUMERIC(5, 1);
ALTER TABLE users ADD COLUMN anniversary_date DATE;
ALTER TABLE users ADD COLUMN retirement_eligibility_date DATE;
ALTER TABLE users ADD COLUMN remote_hardware_assets TEXT;
ALTER TABLE users ADD COLUMN software_access_list TEXT;
ALTER TABLE users ADD COLUMN assigned_workstation_id VARCHAR(50);
ALTER TABLE users ADD COLUMN parking_spot_id VARCHAR(50);
ALTER TABLE users ADD COLUMN locker_id VARCHAR(50);
ALTER TABLE users ADD COLUMN security_badge_id VARCHAR(50);
ALTER TABLE users ADD COLUMN library_card_id VARCHAR(50);
ALTER TABLE users ADD COLUMN cafeteria_account_id VARCHAR(50);
ALTER TABLE users ADD COLUMN corporate_credit_card_mask VARCHAR(20);
ALTER TABLE users ADD COLUMN travel_policy_acknowledgement DATE;
ALTER TABLE users ADD COLUMN code_of_conduct_acknowledgement DATE;
ALTER TABLE users ADD COLUMN ethics_training_completion_date DATE;
ALTER TABLE users ADD COLUMN cybersecurity_training_completion_date DATE;
ALTER TABLE users ADD COLUMN health_safety_training_completion_date DATE;
ALTER TABLE users ADD COLUMN performance_review_last_date DATE;
ALTER TABLE users ADD COLUMN promotion_eligibility_date DATE;
ALTER TABLE users ADD COLUMN bonus_eligibility_status VARCHAR(50);
ALTER TABLE users ADD COLUMN stock_option_grant_id VARCHAR(50);
ALTER TABLE users ADD COLUMN health_insurance_plan_code VARCHAR(50);
ALTER TABLE users ADD COLUMN dental_insurance_plan_code VARCHAR(50);
ALTER TABLE users ADD COLUMN vision_insurance_plan_code VARCHAR(50);
ALTER TABLE users ADD COLUMN retirement_plan_contribution_rate NUMERIC(5, 2);
ALTER TABLE users ADD COLUMN spouse_name VARCHAR(100);
ALTER TABLE users ADD COLUMN children_count INTEGER;
ALTER TABLE users ADD COLUMN preferred_emergency_contact_method VARCHAR(20);
ALTER TABLE users ADD COLUMN special_accommodations_required TEXT;
ALTER TABLE users ADD COLUMN accessibility_profile_data TEXT;
ALTER TABLE users ADD COLUMN bio_verified BOOLEAN DEFAULT FALSE;
ALTER TABLE users ADD COLUMN public_profile_enabled BOOLEAN DEFAULT FALSE;
ALTER TABLE users ADD COLUMN directory_visibility_level INTEGER DEFAULT 1;
ALTER TABLE users ADD COLUMN signature_block TEXT;
ALTER TABLE users ADD COLUMN avatar_url VARCHAR(500);
ALTER TABLE users ADD COLUMN banner_url VARCHAR(500);
ALTER TABLE users ADD COLUMN portfolio_url VARCHAR(500);
ALTER TABLE users ADD COLUMN blog_url VARCHAR(500);
ALTER TABLE users ADD COLUMN personal_statement TEXT;
ALTER TABLE users ADD COLUMN professional_certifications TEXT;
ALTER TABLE users ADD COLUMN education_history TEXT;
ALTER TABLE users ADD COLUMN previous_employers_summary TEXT;
ALTER TABLE users ADD COLUMN industry_experience_years INTEGER;
ALTER TABLE users ADD COLUMN skill_tags TEXT;
ALTER TABLE users ADD COLUMN project_interests TEXT;
ALTER TABLE users ADD COLUMN mentorship_status VARCHAR(50);
ALTER TABLE users ADD COLUMN coaching_availability_status VARCHAR(50);
ALTER TABLE users ADD COLUMN internal_referral_count INTEGER;
ALTER TABLE users ADD COLUMN internal_rating_score NUMERIC(3, 2);
ALTER TABLE users ADD COLUMN peer_feedback_summary TEXT;
ALTER TABLE users ADD COLUMN management_notes TEXT;
ALTER TABLE users ADD COLUMN last_audit_id VARCHAR(50);
ALTER TABLE users ADD COLUMN last_audit_timestamp TIMESTAMP WITH TIME ZONE;
ALTER TABLE users ADD COLUMN is_archived BOOLEAN DEFAULT FALSE