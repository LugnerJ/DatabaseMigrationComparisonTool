DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users_profiles;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS viewer_role;
DROP ROLE IF EXISTS app_user_admin;
DROP ROLE IF EXISTS app_user_guest;

CREATE ROLE manager_role;
CREATE ROLE viewer_role;
CREATE ROLE app_user_admin WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE app_user_guest WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

GRANT manager_role TO app_user_admin;
GRANT viewer_role TO app_user_guest;

CREATE TABLE users_profiles (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(100) NOT NULL UNIQUE,
    email VARCHAR(255) NOT NULL UNIQUE,
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    last_login TIMESTAMP WITH TIME ZONE,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    department VARCHAR(50),
    salary_grade INTEGER,
    security_clearance INTEGER DEFAULT 1
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(200) NOT NULL,
    description TEXT,
    budget NUMERIC(15, 2),
    start_date DATE NOT NULL,
    end_date DATE,
    manager_id INTEGER REFERENCES users_profiles(user_id),
    status VARCHAR(20) DEFAULT 'planned',
    priority_level INTEGER DEFAULT 5,
    client_name VARCHAR(100)
);

CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title VARCHAR(255) NOT NULL,
    details TEXT,
    assigned_to INTEGER REFERENCES users_profiles(user_id),
    due_date TIMESTAMP WITH TIME ZONE,
    estimated_hours NUMERIC(10, 2),
    actual_hours NUMERIC(10, 2),
    is_milestone BOOLEAN DEFAULT FALSE,
    complexity_score INTEGER,
    progress_percent INTEGER DEFAULT 0
);

CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    author_id INTEGER REFERENCES users_profiles(user_id),
    content TEXT NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_flagged BOOLEAN DEFAULT FALSE,
    visibility_level VARCHAR(20) DEFAULT 'internal'
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users_profiles(user_id),
    role_description VARCHAR(100),
    joined_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_primary_lead BOOLEAN DEFAULT FALSE,
    allocation_percentage INTEGER DEFAULT 100
);

GRANT SELECT, INSERT, UPDATE, DELETE ON users_profiles TO manager_role;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO manager_role;
GRANT SELECT, INSERT, UPDATE, DELETE ON tasks TO manager_role;
GRANT SELECT, INSERT, UPDATE, DELETE ON task_comments TO manager_role;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_assignments TO manager_role;

GRANT SELECT ON users_profiles TO viewer_role;
GRANT SELECT ON projects TO viewer_role;
GRANT SELECT ON tasks TO viewer_role;
GRANT SELECT ON task_comments TO viewer_role;
GRANT SELECT ON project_assignments TO viewer_role;

ALTER TABLE users_profiles ADD COLUMN internal_code UUID DEFAULT gen_random_uuid();
ALTER TABLE users_profiles ADD COLUMN bio TEXT;
ALTER TABLE users_profiles ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE users_profiles ADD COLUMN office_location VARCHAR(50);
ALTER TABLE users_profiles ADD COLUMN region VARCHAR(50);
ALTER TABLE users_profiles ADD COLUMN preferred_language VARCHAR(10);
ALTER TABLE users_profiles ADD COLUMN notification_preference VARCHAR(20);
ALTER TABLE users_profiles ADD COLUMN subscription_type VARCHAR(20);
ALTER TABLE users_profiles ADD COLUMN account_locked BOOLEAN DEFAULT FALSE;
ALTER TABLE users_profiles ADD COLUMN lock_reason TEXT;
ALTER TABLE users_profiles ADD COLUMN failed_attempts INTEGER DEFAULT 0;
ALTER TABLE users_profiles ADD COLUMN password_last_changed TIMESTAMP WITH TIME ZONE;
ALTER TABLE users_profiles ADD COLUMN auth_token TEXT;
ALTER TABLE users_profiles ADD COLUMN token_expires TIMESTAMP WITH TIME ZONE;
ALTER TABLE users_profiles ADD COLUMN avatar_url TEXT;
ALTER TABLE users_profiles ADD COLUMN signature_data TEXT;
ALTER TABLE users_profiles ADD COLUMN emergency_contact_name VARCHAR(100);
ALTER TABLE users_profiles ADD COLUMN emergency_contact_phone VARCHAR(20);
ALTER TABLE users_profiles ADD COLUMN employment_type VARCHAR(20);
ALTER TABLE users_profiles ADD COLUMN hire_date DATE;
ALTER TABLE users_profiles ADD COLUMN termination_date DATE;
ALTER TABLE users_profiles ADD COLUMN manager_ref_id INTEGER;
ALTER TABLE users_profiles ADD COLUMN remote_work_status BOOLEAN DEFAULT FALSE;
ALTER TABLE users_profiles ADD COLUMN travel_allowance BOOLEAN DEFAULT FALSE;
ALTER TABLE users_profiles ADD COLUMN health_insurance_id VARCHAR(50);
ALTER TABLE users_profiles ADD COLUMN emergency_address TEXT;
ALTER TABLE users_profiles ADD COLUMN marital_status VARCHAR(20);
ALTER TABLE users_profiles ADD COLUMN tax_id VARCHAR(50);
ALTER TABLE users_profiles ADD COLUMN bank_account_iban VARCHAR(50);
ALTER TABLE users_profiles ADD COLUMN work_hours_per_week INTEGER;
ALTER TABLE users_profiles ADD COLUMN profile_completeness_percent INTEGER;
ALTER TABLE users_profiles ADD COLUMN secondary_email VARCHAR(255);
ALTER TABLE users_profiles ADD COLUMN github_handle VARCHAR(100);
ALTER TABLE users_profiles ADD COLUMN linkedin_url TEXT;
ALTER TABLE users_profiles ADD COLUMN skype_id VARCHAR(100);
ALTER TABLE users_profiles ADD COLUMN slack_id VARCHAR(100);
ALTER TABLE users_profiles ADD COLUMN timezone VARCHAR(50);
ALTER TABLE users_profiles ADD COLUMN custom_theme_settings TEXT;
ALTER TABLE users_profiles ADD COLUMN dashboard_layout_json TEXT;
ALTER TABLE users_profiles ADD COLUMN last_ip_address VARCHAR(45);
ALTER TABLE users_profiles ADD COLUMN registration_ip VARCHAR(45);
ALTER TABLE users_profiles ADD COLUMN newsletter_opt_in BOOLEAN DEFAULT FALSE;
ALTER TABLE users_profiles ADD COLUMN terms_accepted_date TIMESTAMP WITH TIME ZONE;
ALTER TABLE users_profiles ADD COLUMN mfa_enabled BOOLEAN DEFAULT FALSE;
ALTER TABLE users_profiles ADD COLUMN backup_email VARCHAR(255);
ALTER TABLE users_profiles ADD COLUMN identity_verification_status VARCHAR(20) DEFAULT 'pending';
ALTER TABLE users_profiles ADD COLUMN user_group_id INTEGER;
ALTER TABLE users_profiles ADD COLUMN license_key VARCHAR(100);
ALTER TABLE users_profiles ADD COLUMN hardware_id VARCHAR(100);
ALTER TABLE users_profiles ADD COLUMN ip_whitelist TEXT;
ALTER TABLE users_profiles ADD COLUMN last_updated_by INTEGER;
ALTER TABLE users_profiles ADD COLUMN created_by INTEGER;
ALTER TABLE users_profiles ADD COLUMN deleted_at TIMESTAMP WITH TIME ZONE;
ALTER TABLE users_profiles ADD COLUMN is_archived BOOLEAN DEFAULT FALSE;