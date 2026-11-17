DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS developer_user;

CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(255) NOT NULL,
    email VARCHAR(255) NOT NULL,
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    last_login TIMESTAMP WITH TIME ZONE,
    department VARCHAR(100),
    employee_code VARCHAR(50),
    preferred_language VARCHAR(10) DEFAULT 'en'
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    status VARCHAR(50),
    manager_id INTEGER REFERENCES users(user_id)
);

CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title VARCHAR(255) NOT NULL,
    description TEXT,
    priority INTEGER,
    due_date TIMESTAMP WITH TIME ZONE,
    assigned_to INTEGER REFERENCES users(user_id)
);

CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    author_id INTEGER REFERENCES users(user_id),
    content TEXT,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users(user_id),
    role VARCHAR(100),
    assigned_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER developer_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON users TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON tasks TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON task_comments TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_assignments TO project_manager;

GRANT SELECT ON users TO developer_user;
GRANT SELECT ON projects TO developer_user;
GRANT SELECT, INSERT, UPDATE ON tasks TO developer_user;
GRANT SELECT, INSERT ON task_comments TO developer_user;

ALTER TABLE users ADD COLUMN bio TEXT;
ALTER TABLE users ADD COLUMN avatar_url VARCHAR(500);
ALTER TABLE users ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE users ADD COLUMN office_location VARCHAR(100);
ALTER TABLE users ADD COLUMN manager_id INTEGER REFERENCES users(user_id);
ALTER TABLE users ADD COLUMN salary_grade INTEGER;
ALTER TABLE users ADD COLUMN shift_pattern VARCHAR(50);
ALTER TABLE users ADD COLUMN security_clearance_level INTEGER;
ALTER TABLE users ADD COLUMN is_remote BOOLEAN DEFAULT FALSE;
ALTER TABLE users ADD COLUMN emergency_contact_name VARCHAR(255);
ALTER TABLE users ADD COLUMN emergency_contact_phone VARCHAR(20);
ALTER TABLE users ADD COLUMN date_of_birth DATE;
ALTER TABLE users ADD COLUMN hire_date DATE;
ALTER TABLE users ADD COLUMN termination_date DATE;
ALTER TABLE users ADD COLUMN job_title VARCHAR(255);
ALTER TABLE users ADD COLUMN cost_center VARCHAR(50);
ALTER TABLE users ADD COLUMN region VARCHAR(100);
ALTER TABLE users ADD COLUMN time_zone VARCHAR(100);
ALTER TABLE users ADD COLUMN last_updated_by INTEGER REFERENCES users(user_id);
ALTER TABLE users ADD COLUMN internal_notes TEXT;
ALTER TABLE users ADD COLUMN login_attempts INTEGER DEFAULT 0;
ALTER TABLE users ADD COLUMN is_locked BOOLEAN DEFAULT FALSE;
ALTER TABLE users ADD COLUMN password_expiry_date TIMESTAMP WITH TIME ZONE;
ALTER TABLE users ADD COLUMN access_level VARCHAR(50);
ALTER TABLE users ADD COLUMN secondary_email VARCHAR(255);
ALTER TABLE users ADD COLUMN github_username VARCHAR(255);
ALTER TABLE users ADD COLUMN slack_id VARCHAR(255);
ALTER TABLE users ADD COLUMN twitter_handle VARCHAR(255);
ALTER TABLE users ADD COLUMN website_url VARCHAR(500);
ALTER TABLE users ADD COLUMN profile_visibility VARCHAR(50);
ALTER TABLE users ADD COLUMN notification_preferences VARCHAR(500);
ALTER TABLE users ADD COLUMN two_factor_enabled BOOLEAN DEFAULT FALSE;
ALTER TABLE users ADD COLUMN last_password_reset TIMESTAMP WITH TIME ZONE;
ALTER TABLE users ADD COLUMN ip_whitelist TEXT;
ALTER TABLE users ADD COLUMN login_history TEXT;
ALTER TABLE users ADD COLUMN session_timeout_minutes INTEGER DEFAULT 30;
ALTER TABLE users ADD COLUMN theme_preference VARCHAR(50);
ALTER TABLE users ADD COLUMN date_format VARCHAR(20);
ALTER TABLE users ADD COLUMN unit_system VARCHAR(20);
ALTER TABLE users ADD COLUMN currency_preference VARCHAR(10);
ALTER TABLE users ADD COLUMN display_density VARCHAR(20);
ALTER TABLE users ADD COLUMN enable_desktop_notifications BOOLEAN DEFAULT TRUE;
ALTER TABLE users ADD COLUMN auto_save_interval_seconds INTEGER DEFAULT 60;
ALTER TABLE users ADD COLUMN read_receipts_enabled BOOLEAN DEFAULT TRUE;
ALTER TABLE users ADD COLUMN default_view_type VARCHAR(50);
ALTER TABLE users ADD COLUMN focus_mode_enabled BOOLEAN DEFAULT FALSE;
ALTER TABLE users ADD COLUMN ai_assistant_enabled BOOLEAN DEFAULT TRUE;
ALTER TABLE users ADD COLUMN experimental_features_enabled BOOLEAN DEFAULT FALSE;
ALTER TABLE users ADD COLUMN referral_source VARCHAR(100);
ALTER TABLE users ADD COLUMN user_group_id INTEGER;
ALTER TABLE users ADD COLUMN contract_type VARCHAR(50);
ALTER TABLE users ADD COLUMN probationary_period_end DATE;
ALTER TABLE users ADD COLUMN performance_review_date DATE;
ALTER TABLE users ADD COLUMN compliance_training_complete BOOLEAN DEFAULT FALSE;
ALTER TABLE users ADD COLUMN vpn_access_required BOOLEAN DEFAULT FALSE;
ALTER TABLE users ADD COLUMN building_access_code VARCHAR(20);
ALTER TABLE users ADD COLUMN equipment_assigned TEXT;
ALTER TABLE users ADD COLUMN medical_notes TEXT;
ALTER TABLE users ADD COLUMN disability_status VARCHAR(50);
ALTER TABLE users ADD COLUMN veteran_status VARCHAR(50);
ALTER TABLE users ADD COLUMN ethnicity VARCHAR(100);
ALTER TABLE users ADD COLUMN gender VARCHAR(50);
ALTER TABLE users ADD COLUMN marital_status VARCHAR(50);
ALTER TABLE users ADD COLUMN education_level VARCHAR(100);
ALTER TABLE users ADD COLUMN skills_list TEXT;
ALTER TABLE users ADD COLUMN certifications TEXT;
ALTER TABLE users ADD COLUMN previous_employers TEXT;
ALTER TABLE users ADD COLUMN hobbies TEXT;
ALTER TABLE users ADD COLUMN public_bio TEXT;
ALTER TABLE users ADD COLUMN personal_email VARCHAR(255);
ALTER TABLE users ADD COLUMN home_address TEXT;
ALTER TABLE users ADD COLUMN mailing_address TEXT;
ALTER TABLE users ADD COLUMN bank_account_number VARCHAR(50);
ALTER TABLE users ADD COLUMN bank_routing_number VARCHAR(50);
ALTER TABLE users ADD COLUMN tax_id_number VARCHAR(50);
ALTER TABLE users ADD COLUMN passport_number VARCHAR(50);
ALTER TABLE users ADD COLUMN visa_status VARCHAR(50);
ALTER TABLE users ADD COLUMN citizenship VARCHAR(100);
ALTER TABLE users ADD COLUMN blood_type VARCHAR(5);
ALTER TABLE users ADD COLUMN allergy_information TEXT;
ALTER TABLE users ADD COLUMN primary_physician_contact TEXT;
ALTER TABLE users ADD COLUMN insurance_provider VARCHAR(255);
ALTER TABLE users ADD COLUMN policy_number VARCHAR(255);
ALTER TABLE users ADD COLUMN dependents_count INTEGER DEFAULT 0;
ALTER TABLE users ADD COLUMN union_member BOOLEAN DEFAULT FALSE;
ALTER TABLE users ADD COLUMN disciplinary_record TEXT;
ALTER TABLE users ADD COLUMN awards_received TEXT;
ALTER TABLE users ADD COLUMN publications TEXT;
ALTER TABLE users ADD COLUMN project_tags TEXT;
ALTER TABLE users ADD COLUMN interests TEXT;
ALTER TABLE users ADD COLUMN preferred_pronouns VARCHAR(50);
ALTER TABLE users ADD COLUMN work_history_summary TEXT;
ALTER TABLE users ADD COLUMN management_style VARCHAR(255);
ALTER TABLE users ADD COLUMN leadership_experience_years INTEGER DEFAULT 0;
ALTER TABLE users ADD COLUMN total_years_experience INTEGER DEFAULT 0;
ALTER TABLE users ADD COLUMN availability_status VARCHAR(50);
ALTER TABLE users ADD COLUMN current_project_load INTEGER DEFAULT 0;
ALTER TABLE users ADD COLUMN skill_matrix_score INTEGER DEFAULT 0;
ALTER TABLE users ADD COLUMN kpi_targets TEXT;
ALTER TABLE users ADD COLUMN quarterly_goals TEXT;
ALTER TABLE users ADD COLUMN mentor_id INTEGER REFERENCES users(user_id);
ALTER TABLE users ADD COLUMN mentee_id INTEGER REFERENCES users(user_id);
ALTER TABLE users ADD COLUMN security_training_date DATE;
ALTER TABLE users ADD COLUMN data_privacy_consent BOOLEAN DEFAULT FALSE;
ALTER TABLE users ADD COLUMN data_retention_policy_accepted BOOLEAN DEFAULT FALSE;
ALTER TABLE users ADD COLUMN profile_last_synced TIMESTAMP WITH TIME ZONE;
ALTER TABLE users ADD COLUMN sync_source VARCHAR(100);