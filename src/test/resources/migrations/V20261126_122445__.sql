DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS company_departments;
DROP TABLE IF EXISTS users_profiles;
DROP ROLE IF EXISTS manager_user;
DROP ROLE IF EXISTS developer_user;

CREATE TABLE users_profiles (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(255) NOT NULL,
    email VARCHAR(255) NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    access_level INTEGER DEFAULT 1,
    bio TEXT
);

CREATE TABLE company_departments (
    dept_id SERIAL PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    location_code VARCHAR(10) DEFAULT 'HQ',
    budget_allocation NUMERIC(15, 2) DEFAULT 0.00
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    owner_id INTEGER REFERENCES users_profiles(user_id),
    dept_id INTEGER REFERENCES company_departments(dept_id),
    title VARCHAR(500) NOT NULL,
    description TEXT,
    start_date DATE DEFAULT CURRENT_DATE,
    deadline DATE,
    priority_rating INTEGER DEFAULT 5
);

CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users_profiles(user_id),
    role_name VARCHAR(100),
    joined_date DATE DEFAULT CURRENT_DATE
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    assigned_user_id INTEGER REFERENCES users_profiles(user_id),
    task_name VARCHAR(500) NOT NULL,
    status VARCHAR(50) DEFAULT 'PENDING',
    due_date TIMESTAMP,
    estimated_hours INTEGER DEFAULT 0,
    actual_hours INTEGER DEFAULT 0
);

CREATE ROLE manager_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE developer_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON users_profiles TO manager_user;
GRANT SELECT, INSERT, UPDATE ON company_departments TO manager_user;
GRANT SELECT, INSERT, UPDATE ON projects TO manager_user;
GRANT SELECT, INSERT, UPDATE ON project_members TO manager_user;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO manager_user;

GRANT SELECT ON users_profiles TO developer_user;
GRANT SELECT ON company_departments TO developer_user;
GRANT SELECT, UPDATE ON project_tasks TO developer_user;

ALTER TABLE users_profiles ADD COLUMN internal_code VARCHAR(50) DEFAULT 'DEFAULT_VAL';
ALTER TABLE users_profiles ADD COLUMN last_login TIMESTAMP;
ALTER TABLE users_profiles ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE users_profiles ADD COLUMN address_line1 VARCHAR(255);
ALTER TABLE users_profiles ADD COLUMN address_line2 VARCHAR(255);
ALTER TABLE users_profiles ADD COLUMN city VARCHAR(100);
ALTER TABLE users_profiles ADD COLUMN postal_code VARCHAR(20);
ALTER TABLE users_profiles ADD COLUMN country_code VARCHAR(5);
ALTER TABLE users_profiles ADD COLUMN preferences TEXT;
ALTER TABLE users_profiles ADD COLUMN settings_json TEXT;
ALTER TABLE users_profiles ADD COLUMN login_attempts INTEGER DEFAULT 0;
ALTER TABLE users_profiles ADD COLUMN password_reset_token VARCHAR(255);
ALTER TABLE users_profiles ADD COLUMN token_expiry TIMESTAMP;
ALTER TABLE users_profiles ADD COLUMN secondary_email VARCHAR(255);
ALTER TABLE users_profiles ADD COLUMN email_verified BOOLEAN DEFAULT FALSE;
ALTER TABLE users_profiles ADD COLUMN identity_provider VARCHAR(50);
ALTER TABLE users_profiles ADD COLUMN external_id VARCHAR(255);
ALTER TABLE users_profiles ADD COLUMN avatar_url VARCHAR(1024);
ALTER TABLE users_profiles ADD COLUMN user_title VARCHAR(100);
ALTER TABLE users_profiles ADD COLUMN date_of_birth DATE;
ALTER TABLE users_profiles ADD COLUMN language_preference VARCHAR(10);
ALTER TABLE users_profiles ADD COLUMN timezone VARCHAR(100);
ALTER TABLE users_profiles ADD COLUMN theme_setting VARCHAR(50);
ALTER TABLE users_profiles ADD COLUMN notifications_enabled BOOLEAN DEFAULT TRUE;
ALTER TABLE users_profiles ADD COLUMN subscription_type VARCHAR(50);
ALTER TABLE users_profiles ADD COLUMN membership_level VARCHAR(50);
ALTER TABLE users_profiles ADD COLUMN bio_verified BOOLEAN DEFAULT FALSE;
ALTER TABLE users_profiles ADD COLUMN social_linkedin VARCHAR(255);
ALTER TABLE users_profiles ADD COLUMN social_twitter VARCHAR(255);
ALTER TABLE users_profiles ADD COLUMN social_github VARCHAR(255);
ALTER TABLE users_profiles ADD COLUMN is_deleted BOOLEAN DEFAULT FALSE;
ALTER TABLE users_profiles ADD COLUMN deleted_at TIMESTAMP;
ALTER TABLE users_profiles ADD COLUMN audit_log_id INTEGER;
ALTER TABLE users_profiles ADD COLUMN department_reference_id INTEGER;
ALTER TABLE users_profiles ADD COLUMN manager_id INTEGER;
ALTER TABLE users_profiles ADD COLUMN office_building VARCHAR(100);
ALTER TABLE users_profiles ADD COLUMN desk_number VARCHAR(20);
ALTER TABLE users_profiles ADD COLUMN security_clearance_level INTEGER DEFAULT 0;
ALTER TABLE users_profiles ADD COLUMN emergency_contact_name VARCHAR(255);
ALTER TABLE users_profiles ADD COLUMN emergency_contact_phone VARCHAR(20);
ALTER TABLE users_profiles ADD COLUMN tax_id VARCHAR(50);
ALTER TABLE users_profiles ADD COLUMN bank_account_iban VARCHAR(50);
ALTER TABLE users_profiles ADD COLUMN payroll_id VARCHAR(50);
ALTER TABLE users_profiles ADD COLUMN employment_status VARCHAR(50);
ALTER TABLE users_profiles ADD COLUMN hire_date DATE;
ALTER TABLE users_profiles ADD COLUMN contract_type VARCHAR(50);
ALTER TABLE users_profiles ADD COLUMN probation_end_date DATE;
ALTER TABLE users_profiles ADD COLUMN salary_band VARCHAR(50);
ALTER TABLE users_profiles ADD COLUMN performance_rating_last_cycle INTEGER;
ALTER TABLE users_profiles ADD COLUMN certification_list TEXT;
ALTER TABLE users_profiles ADD COLUMN training_status VARCHAR(255);
ALTER TABLE users_profiles ADD COLUMN skill_tags TEXT;
ALTER TABLE users_profiles ADD COLUMN team_name VARCHAR(100);
ALTER TABLE users_profiles ADD COLUMN building_access_card_id VARCHAR(100);
ALTER TABLE users_profiles ADD COLUMN laptop_serial_number VARCHAR(100);
ALTER TABLE users_profiles ADD COLUMN is_remote BOOLEAN DEFAULT FALSE;
ALTER TABLE users_profiles ADD COLUMN preferred_work_days VARCHAR(100);
ALTER TABLE users_profiles ADD COLUMN weekly_hours_contracted INTEGER DEFAULT 40;
ALTER TABLE users_profiles ADD COLUMN sabbatical_balance INTEGER DEFAULT 0;
ALTER TABLE users_profiles ADD COLUMN vacation_days_accrued INTEGER DEFAULT 0;
ALTER TABLE users_profiles ADD COLUMN total_bonus_eligible BOOLEAN DEFAULT FALSE;
ALTER TABLE users_profiles ADD COLUMN preferred_currency VARCHAR(10);
ALTER TABLE users_profiles ADD COLUMN last_salary_adjustment_date DATE;
ALTER TABLE users_profiles ADD COLUMN remote_vpn_access_enabled BOOLEAN DEFAULT FALSE;
ALTER TABLE users_profiles ADD COLUMN last_training_date DATE;
ALTER TABLE users_profiles ADD COLUMN active_project_count INTEGER DEFAULT 0;
ALTER TABLE users_profiles ADD COLUMN is_mentor BOOLEAN DEFAULT FALSE;
ALTER TABLE users_profiles ADD COLUMN mentee_count INTEGER DEFAULT 0;
ALTER TABLE users_profiles ADD COLUMN primary_specialization VARCHAR(100);
ALTER TABLE users_profiles ADD COLUMN secondary_specialization VARCHAR(100);
ALTER TABLE users_profiles ADD COLUMN has_security_token BOOLEAN DEFAULT FALSE;
ALTER TABLE users_profiles ADD COLUMN security_token_id VARCHAR(100);
ALTER TABLE users_profiles ADD COLUMN parking_spot_number VARCHAR(20);
ALTER TABLE users_profiles ADD COLUMN locker_id VARCHAR(20);
ALTER TABLE users_profiles ADD COLUMN internal_notes TEXT;
ALTER TABLE users_profiles ADD COLUMN compliance_training_completed BOOLEAN DEFAULT FALSE;
ALTER TABLE users_profiles ADD COLUMN public_profile_enabled BOOLEAN DEFAULT TRUE;
ALTER TABLE users_profiles ADD COLUMN profile_visibility_scope VARCHAR(50);
ALTER TABLE users_profiles ADD COLUMN profile_last_updated TIMESTAMP;
ALTER TABLE users_profiles ADD COLUMN account_locked BOOLEAN DEFAULT FALSE;
ALTER TABLE users_profiles ADD COLUMN account_locked_reason VARCHAR(255);
ALTER TABLE users_profiles ADD COLUMN session_timeout_minutes INTEGER DEFAULT 30;
ALTER TABLE users_profiles ADD COLUMN force_password_change BOOLEAN DEFAULT FALSE;
ALTER TABLE users_profiles ADD COLUMN password_history_list TEXT;
ALTER TABLE users_profiles ADD COLUMN mfa_enabled BOOLEAN DEFAULT FALSE;
ALTER TABLE users_profiles ADD COLUMN mfa_method VARCHAR(50);
ALTER TABLE users_profiles ADD COLUMN mfa_secret_key VARCHAR(255);
ALTER TABLE users_profiles ADD COLUMN recovery_codes TEXT;
ALTER TABLE users_profiles ADD COLUMN email_notifications_config TEXT;
ALTER TABLE users_profiles ADD COLUMN push_notifications_enabled BOOLEAN DEFAULT FALSE;
ALTER TABLE users_profiles ADD COLUMN last_password_change_date TIMESTAMP;
ALTER TABLE users_profiles ADD COLUMN login_ip_address_history TEXT;
ALTER TABLE users_profiles ADD COLUMN failed_login_count INTEGER DEFAULT 0;
ALTER TABLE users_profiles ADD COLUMN last_failed_login_timestamp TIMESTAMP;
ALTER TABLE users_profiles ADD COLUMN temporary_access_enabled BOOLEAN DEFAULT FALSE;
ALTER TABLE users_profiles ADD COLUMN temporary_access_expiry TIMESTAMP;
ALTER TABLE users_profiles ADD COLUMN access_logs_enabled BOOLEAN DEFAULT TRUE;
ALTER TABLE users_profiles ADD COLUMN data_export_permitted BOOLEAN DEFAULT FALSE;
ALTER TABLE users_profiles ADD COLUMN is_service_account BOOLEAN DEFAULT FALSE;
ALTER TABLE users_profiles ADD COLUMN service_account_token_expiry TIMESTAMP