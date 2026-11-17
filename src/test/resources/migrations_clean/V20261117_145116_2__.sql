DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS department_staff;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS user_profiles;
DROP TABLE IF EXISTS system_logs;
DROP TABLE IF EXISTS audit_trails;
DROP TABLE IF EXISTS system_configurations;
DROP TABLE IF EXISTS company_assets;
DROP TABLE IF EXISTS office_locations;
DROP TABLE IF EXISTS employee_records;
DROP USER IF EXISTS service_app_user;
DROP USER IF EXISTS data_analyst_user;

CREATE TABLE department_staff (
    staff_id SERIAL PRIMARY KEY,
    staff_code VARCHAR(50) UNIQUE NOT NULL,
    full_name VARCHAR(150) NOT NULL,
    hire_date DATE DEFAULT CURRENT_DATE,
    salary_grade INTEGER,
    active_status BOOLEAN DEFAULT TRUE,
    remote_flag BOOLEAN DEFAULT FALSE,
    office_floor INTEGER,
    emergency_contact_name VARCHAR(100),
    emergency_contact_phone VARCHAR(20)
);

CREATE TABLE departments (
    dept_id SERIAL PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    dept_head_id INTEGER,
    budget_limit NUMERIC(15, 2),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    priority_level INTEGER,
    is_internal BOOLEAN,
    budget_allocated NUMERIC(15, 2),
    project_code VARCHAR(20) UNIQUE
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_description TEXT,
    assigned_to INTEGER,
    due_date TIMESTAMP WITH TIME ZONE,
    is_completed BOOLEAN DEFAULT FALSE,
    estimated_hours NUMERIC(5, 1),
    actual_hours NUMERIC(5, 1)
);

CREATE TABLE user_profiles (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(50) UNIQUE NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    last_login TIMESTAMP WITH TIME ZONE,
    is_admin BOOLEAN DEFAULT FALSE,
    preferred_language VARCHAR(10) DEFAULT 'en',
    theme_setting VARCHAR(20) DEFAULT 'light'
);

CREATE TABLE audit_trails (
    audit_id SERIAL PRIMARY KEY,
    event_name VARCHAR(100),
    event_timestamp TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    performed_by VARCHAR(50),
    affected_row_id INTEGER,
    change_details TEXT
);

CREATE TABLE system_configurations (
    config_key VARCHAR(100) PRIMARY KEY,
    config_value VARCHAR(255),
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_read_only BOOLEAN DEFAULT FALSE
);

CREATE TABLE company_assets (
    asset_id SERIAL PRIMARY KEY,
    asset_name VARCHAR(100),
    serial_number VARCHAR(100) UNIQUE,
    purchase_date DATE,
    current_value NUMERIC(15, 2),
    maintenance_interval_days INTEGER
);

CREATE TABLE employee_records (
    record_id SERIAL PRIMARY KEY,
    staff_id INTEGER UNIQUE,
    education_level VARCHAR(50),
    years_experience INTEGER,
    performance_score NUMERIC(3, 2),
    review_date DATE,
    notes TEXT
);

CREATE TABLE office_locations (
    location_id SERIAL PRIMARY KEY,
    building_name VARCHAR(100),
    city VARCHAR(100),
    max_capacity INTEGER,
    is_open_24_7 BOOLEAN DEFAULT FALSE
);

CREATE TABLE system_logs (
    log_id SERIAL PRIMARY KEY,
    log_level VARCHAR(10),
    message TEXT,
    source_module VARCHAR(50),
    execution_time_ms INTEGER
);

CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    staff_id INTEGER REFERENCES department_staff(staff_id),
    role_assignment VARCHAR(50),
    joined_date DATE
);

CREATE USER service_app_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER data_analyst_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO service_app_user;
GRANT SELECT, INSERT, UPDATE ON projects TO service_app_user;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO service_app_user;
GRANT SELECT, INSERT, UPDATE ON project_members TO service_app_user;

GRANT SELECT ON departments TO data_analyst_user;
GRANT SELECT ON projects TO data_analyst_user;
GRANT SELECT ON project_tasks TO data_analyst_user;
GRANT SELECT ON employee_records TO data_analyst_user;
GRANT SELECT ON user_profiles TO data_analyst_user;

ALTER TABLE department_staff ADD COLUMN social_security_hash VARCHAR(256);
ALTER TABLE department_staff ADD COLUMN passport_number VARCHAR(50);
ALTER TABLE department_staff ADD COLUMN tax_identification_number VARCHAR(50);
ALTER TABLE department_staff ADD COLUMN bank_account_iban VARCHAR(60);
ALTER TABLE department_staff ADD COLUMN dietary_restrictions TEXT;
ALTER TABLE department_staff ADD COLUMN job_title VARCHAR(100);
ALTER TABLE department_staff ADD COLUMN home_address TEXT;
ALTER TABLE department_staff ADD COLUMN city VARCHAR(100);
ALTER TABLE department_staff ADD COLUMN postal_code VARCHAR(20);
ALTER TABLE department_staff ADD COLUMN country VARCHAR(50);
ALTER TABLE department_staff ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE department_staff ADD COLUMN maiden_name VARCHAR(100);
ALTER TABLE department_staff ADD COLUMN blood_type VARCHAR(5);
ALTER TABLE department_staff ADD COLUMN next_of_kin VARCHAR(150);
ALTER TABLE department_staff ADD COLUMN driving_license_number VARCHAR(50);
ALTER TABLE department_staff ADD COLUMN visa_status VARCHAR(50);
ALTER TABLE department_staff ADD COLUMN linkedin_profile VARCHAR(255);
ALTER TABLE department_staff ADD COLUMN personal_email VARCHAR(255);
ALTER TABLE department_staff ADD COLUMN secondary_phone VARCHAR(20);
ALTER TABLE department_staff ADD COLUMN preferred_pronouns VARCHAR(20);

ALTER TABLE projects ADD COLUMN client_name VARCHAR(255);
ALTER TABLE projects ADD COLUMN project_manager_id INTEGER;
ALTER TABLE projects ADD COLUMN technical_stack VARCHAR(255);
ALTER TABLE projects ADD COLUMN deployment_url VARCHAR(255);
ALTER TABLE projects ADD COLUMN repository_url VARCHAR(255);
ALTER TABLE projects ADD COLUMN status_code VARCHAR(20);
ALTER TABLE projects ADD COLUMN risk_score INTEGER;
ALTER TABLE projects ADD COLUMN project_phase VARCHAR(50);
ALTER TABLE projects ADD COLUMN complexity_factor NUMERIC(3, 1);
ALTER TABLE projects ADD COLUMN documentation_link VARCHAR(255);
ALTER TABLE projects ADD COLUMN is_confidential BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN slack_channel VARCHAR(100);
ALTER TABLE projects ADD COLUMN jira_project_key VARCHAR(10);
ALTER TABLE projects ADD COLUMN milestone_date DATE;
ALTER TABLE projects ADD COLUMN final_approval_date DATE;
ALTER TABLE projects ADD COLUMN stakeholder_email VARCHAR(255);
ALTER TABLE projects ADD COLUMN testing_environment_ip VARCHAR(50);
ALTER TABLE projects ADD COLUMN staging_environment_ip VARCHAR(50);
ALTER TABLE projects ADD COLUMN production_environment_ip VARCHAR(50);
ALTER TABLE projects ADD COLUMN last_audit_date DATE;

ALTER TABLE user_profiles ADD COLUMN password_hash VARCHAR(256);
ALTER TABLE user_profiles ADD COLUMN mfa_enabled BOOLEAN DEFAULT FALSE;
ALTER TABLE user_profiles ADD COLUMN security_question_1 VARCHAR(255);
ALTER TABLE user_profiles ADD COLUMN security_answer_1 VARCHAR(255);
ALTER TABLE user_profiles ADD COLUMN security_question_2 VARCHAR(255);
ALTER TABLE user_profiles ADD COLUMN security_answer_2 VARCHAR(255);
ALTER TABLE user_profiles ADD COLUMN last_password_change TIMESTAMP;
ALTER TABLE user_profiles ADD COLUMN account_locked BOOLEAN DEFAULT FALSE;
ALTER TABLE user_profiles ADD COLUMN failed_login_attempts INTEGER DEFAULT 0;
ALTER TABLE user_profiles ADD COLUMN account_expiry_date DATE;
ALTER TABLE user_profiles ADD COLUMN timezone VARCHAR(50);
ALTER TABLE user_profiles ADD COLUMN profile_picture_url VARCHAR(255);
ALTER TABLE user_profiles ADD COLUMN biography TEXT;
ALTER TABLE user_profiles ADD COLUMN display_name VARCHAR(150);
ALTER TABLE user_profiles ADD COLUMN user_role_code VARCHAR(20);
ALTER TABLE user_profiles ADD COLUMN department_id INTEGER;
ALTER TABLE user_profiles ADD COLUMN manager_user_id INTEGER;
ALTER TABLE user_profiles ADD COLUMN is_remote_worker BOOLEAN;
ALTER TABLE user_profiles ADD COLUMN login_ip_restriction VARCHAR(255);
ALTER TABLE user_profiles ADD COLUMN oauth_provider VARCHAR(50);