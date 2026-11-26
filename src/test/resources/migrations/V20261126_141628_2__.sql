DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS service_app;
CREATE USER service_app WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username TEXT NOT NULL UNIQUE,
    email TEXT NOT NULL UNIQUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    last_login TIMESTAMP,
    profile_data TEXT,
    phone_number TEXT,
    department TEXT,
    employee_level INTEGER,
    office_location TEXT,
    primary_skill TEXT,
    secondary_skill TEXT,
    years_experience INTEGER,
    bio TEXT
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    owner_id INTEGER REFERENCES users(user_id),
    title TEXT NOT NULL,
    description TEXT,
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    priority TEXT,
    status TEXT,
    category TEXT,
    region TEXT,
    risk_level TEXT,
    managed_by TEXT,
    client_name TEXT,
    contract_type TEXT
);
CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users(user_id),
    role TEXT,
    joined_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_lead BOOLEAN,
    allocation_percentage INTEGER,
    reports_to INTEGER,
    access_level TEXT,
    notes TEXT,
    performance_score INTEGER,
    shift_pattern TEXT,
    availability_status TEXT,
    security_clearance TEXT,
    training_required BOOLEAN
);
CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    assigned_to INTEGER REFERENCES users(user_id),
    task_name TEXT NOT NULL,
    description TEXT,
    due_date TIMESTAMP,
    status TEXT,
    priority TEXT,
    estimated_hours INTEGER,
    actual_hours INTEGER,
    completion_percentage INTEGER,
    tag_list TEXT,
    is_urgent BOOLEAN,
    dependency_task_id INTEGER,
    created_by INTEGER REFERENCES users(user_id)
);
INSERT INTO users (username, email, bio) VALUES ('admin', 'admin@sys.local', 'System Administrator');
INSERT INTO users (username, email, bio) VALUES ('manager', 'mgr@sys.local', 'Project Manager');
INSERT INTO projects (title, status, priority) VALUES ('Cloud Migration', 'IN_PROGRESS', 'HIGH');
INSERT INTO project_tasks (task_name, status, priority) VALUES ('Database Setup', 'OPEN', 'HIGH');
GRANT SELECT, INSERT, UPDATE, DELETE ON users TO service_app;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO service_app;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_members TO service_app;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO service_app;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO service_app;
ALTER TABLE users ADD COLUMN IF NOT EXISTS middle_name TEXT;
ALTER TABLE users ADD COLUMN IF NOT EXISTS alternative_email TEXT;
ALTER TABLE users ADD COLUMN IF NOT EXISTS date_of_birth DATE;
ALTER TABLE users ADD COLUMN IF NOT EXISTS mailing_address TEXT;
ALTER TABLE users ADD COLUMN IF NOT EXISTS city TEXT;
ALTER TABLE users ADD COLUMN IF NOT EXISTS state_province TEXT;
ALTER TABLE users ADD COLUMN IF NOT EXISTS postal_code TEXT;
ALTER TABLE users ADD COLUMN IF NOT EXISTS country TEXT;
ALTER TABLE users ADD COLUMN IF NOT EXISTS emergency_contact_name TEXT;
ALTER TABLE users ADD COLUMN IF NOT EXISTS emergency_contact_phone TEXT;
ALTER TABLE users ADD COLUMN IF NOT EXISTS blood_type TEXT;
ALTER TABLE users ADD COLUMN IF NOT EXISTS allergies TEXT;
ALTER TABLE users ADD COLUMN IF NOT EXISTS visa_status TEXT;
ALTER TABLE users ADD COLUMN IF NOT EXISTS passport_number TEXT;
ALTER TABLE users ADD COLUMN IF NOT EXISTS linkedin_url TEXT;
ALTER TABLE users ADD COLUMN IF NOT EXISTS twitter_handle TEXT;
ALTER TABLE users ADD COLUMN IF NOT EXISTS github_username TEXT;
ALTER TABLE users ADD COLUMN IF NOT EXISTS slack_id TEXT;
ALTER TABLE users ADD COLUMN IF NOT EXISTS jira_id TEXT;
ALTER TABLE users ADD COLUMN IF NOT EXISTS zoom_id TEXT;
ALTER TABLE users ADD COLUMN IF NOT EXISTS home_phone TEXT;
ALTER TABLE users ADD COLUMN IF NOT EXISTS mobile_phone TEXT;
ALTER TABLE users ADD COLUMN IF NOT EXISTS desk_phone TEXT;
ALTER TABLE users ADD COLUMN IF NOT EXISTS fax_number TEXT;
ALTER TABLE users ADD COLUMN IF NOT EXISTS skype_id TEXT;
ALTER TABLE users ADD COLUMN IF NOT EXISTS pager_number TEXT;
ALTER TABLE users ADD COLUMN IF NOT EXISTS ip_address TEXT;
ALTER TABLE users ADD COLUMN IF NOT EXISTS mac_address TEXT;
ALTER TABLE users ADD COLUMN IF NOT EXISTS last_ip_used TEXT;
ALTER TABLE users ADD COLUMN IF NOT EXISTS security_question TEXT;
ALTER TABLE users ADD COLUMN IF NOT EXISTS security_answer TEXT;
ALTER TABLE users ADD COLUMN IF NOT EXISTS terms_accepted BOOLEAN;
ALTER TABLE users ADD COLUMN IF NOT EXISTS accepted_date TIMESTAMP;
ALTER TABLE users ADD COLUMN IF NOT EXISTS marketing_opt_in BOOLEAN;
ALTER TABLE users ADD COLUMN IF NOT EXISTS newsletter_frequency TEXT;
ALTER TABLE users ADD COLUMN IF NOT EXISTS preferences_json TEXT;
ALTER TABLE users ADD COLUMN IF NOT EXISTS avatar_url TEXT;
ALTER TABLE users ADD COLUMN IF NOT EXISTS signature_image TEXT;
ALTER TABLE users ADD COLUMN IF NOT EXISTS status_message TEXT;
ALTER TABLE users ADD COLUMN IF NOT EXISTS mood_indicator TEXT;
ALTER TABLE users ADD COLUMN IF NOT EXISTS user_timezone TEXT;
ALTER TABLE users ADD COLUMN IF NOT EXISTS language_preference TEXT;
ALTER TABLE users ADD COLUMN IF NOT EXISTS theme_preference TEXT;
ALTER TABLE users ADD COLUMN IF NOT EXISTS font_size INTEGER;
ALTER TABLE users ADD COLUMN IF NOT EXISTS notifications_enabled BOOLEAN;
ALTER TABLE users ADD COLUMN IF NOT EXISTS desktop_notifications BOOLEAN;
ALTER TABLE users ADD COLUMN IF NOT EXISTS email_notifications BOOLEAN;
ALTER TABLE users ADD COLUMN IF NOT EXISTS sms_notifications BOOLEAN;
ALTER TABLE users ADD COLUMN IF NOT EXISTS sound_alerts BOOLEAN;
ALTER TABLE users ADD COLUMN IF NOT EXISTS auto_save_interval INTEGER;
ALTER TABLE users ADD COLUMN IF NOT EXISTS session_timeout INTEGER;
ALTER TABLE users ADD COLUMN IF NOT EXISTS multi_factor_enabled BOOLEAN;
ALTER TABLE users ADD COLUMN IF NOT EXISTS password_expiry_date TIMESTAMP;
ALTER TABLE users ADD COLUMN IF NOT EXISTS failed_login_attempts INTEGER;
ALTER TABLE users ADD COLUMN IF NOT EXISTS account_locked BOOLEAN;
ALTER TABLE users ADD COLUMN IF NOT EXISTS last_locked_reason TEXT;
ALTER TABLE users ADD COLUMN IF NOT EXISTS reset_token TEXT;
ALTER TABLE users ADD COLUMN IF NOT EXISTS reset_token_expiry TIMESTAMP;
ALTER TABLE users ADD COLUMN IF NOT EXISTS ip_whitelist TEXT;
ALTER TABLE users ADD COLUMN IF NOT EXISTS geo_location_restriction BOOLEAN;
ALTER TABLE users ADD COLUMN IF NOT EXISTS company_id INTEGER;
ALTER TABLE users ADD COLUMN IF NOT EXISTS branch_id INTEGER;
ALTER TABLE users ADD COLUMN IF NOT EXISTS team_id INTEGER;
ALTER TABLE users ADD COLUMN IF NOT EXISTS group_id INTEGER;
ALTER TABLE users ADD COLUMN IF NOT EXISTS role_id INTEGER;
ALTER TABLE users ADD COLUMN IF NOT EXISTS job_title TEXT;
ALTER TABLE users ADD COLUMN IF NOT EXISTS salary_grade TEXT;
ALTER TABLE users ADD COLUMN IF NOT EXISTS supervisor_id INTEGER;
ALTER TABLE users ADD COLUMN IF NOT EXISTS cost_center TEXT;
ALTER TABLE users ADD COLUMN IF NOT EXISTS business_unit TEXT;
ALTER TABLE users ADD COLUMN IF NOT EXISTS vendor_id INTEGER;
ALTER TABLE users ADD COLUMN IF NOT EXISTS contract_start_date DATE;
ALTER TABLE users ADD COLUMN IF NOT EXISTS contract_end_date DATE;
ALTER TABLE users ADD COLUMN IF NOT EXISTS hourly_rate NUMERIC;
ALTER TABLE users ADD COLUMN IF NOT EXISTS tax_id TEXT;
ALTER TABLE users ADD COLUMN IF NOT EXISTS ssn_last_four TEXT;
ALTER TABLE users ADD COLUMN IF NOT EXISTS direct_deposit_routing TEXT;
ALTER TABLE users ADD COLUMN IF NOT EXISTS direct_deposit_account TEXT;
ALTER TABLE users ADD COLUMN IF NOT EXISTS bank_name TEXT;
ALTER TABLE users ADD COLUMN IF NOT EXISTS emergency_contact_relationship TEXT;
ALTER TABLE users ADD COLUMN IF NOT EXISTS native_language TEXT;
ALTER TABLE users ADD COLUMN IF NOT EXISTS second_language TEXT;
ALTER TABLE users ADD COLUMN IF NOT EXISTS third_language TEXT;
ALTER TABLE users ADD COLUMN IF NOT EXISTS education_level TEXT;
ALTER TABLE users ADD COLUMN IF NOT EXISTS school_name TEXT;
ALTER TABLE users ADD COLUMN IF NOT EXISTS graduation_year INTEGER;
ALTER TABLE users ADD COLUMN IF NOT EXISTS certification_list TEXT;
ALTER TABLE users ADD COLUMN IF NOT EXISTS awards_received TEXT;
ALTER TABLE users ADD COLUMN IF NOT EXISTS volunteer_hours INTEGER;
ALTER TABLE users ADD COLUMN IF NOT EXISTS hobbies TEXT;
ALTER TABLE users ADD COLUMN IF NOT EXISTS public_profile_visible BOOLEAN;
ALTER TABLE users ADD COLUMN IF NOT EXISTS show_email_public BOOLEAN;
ALTER TABLE users ADD COLUMN IF NOT EXISTS show_phone_public BOOLEAN;
ALTER TABLE users ADD COLUMN IF NOT EXISTS visibility_settings TEXT;
ALTER TABLE users ADD COLUMN IF NOT EXISTS search_indexing BOOLEAN;
ALTER TABLE users ADD COLUMN IF NOT EXISTS analytics_tracking BOOLEAN;
ALTER TABLE users ADD COLUMN IF NOT EXISTS cookies_accepted BOOLEAN;
ALTER TABLE users ADD COLUMN IF NOT EXISTS gdpr_consent BOOLEAN;
ALTER TABLE users ADD COLUMN IF NOT EXISTS ccpa_consent BOOLEAN;
ALTER TABLE users ADD COLUMN IF NOT EXISTS last_audit_date TIMESTAMP;
ALTER TABLE users ADD COLUMN IF NOT EXISTS audit_notes TEXT;
ALTER TABLE users ADD COLUMN IF NOT EXISTS legacy_system_id TEXT;
ALTER TABLE users ADD COLUMN IF NOT EXISTS migration_batch_id TEXT;
ALTER TABLE users ADD COLUMN IF NOT EXISTS data_source TEXT;
ALTER TABLE users ADD COLUMN IF NOT EXISTS sync_status TEXT;
ALTER TABLE users ADD COLUMN IF NOT EXISTS last_sync_at TIMESTAMP;