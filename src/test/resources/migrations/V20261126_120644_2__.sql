DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS employee_benefits;
DROP TABLE IF EXISTS inventory_logs;
DROP TABLE IF EXISTS product_inventory;
DROP TABLE IF EXISTS product_categories;
DROP TABLE IF EXISTS user_profiles;
DROP TABLE IF EXISTS system_users;
DROP USER IF EXISTS application_manager;
DROP USER IF EXISTS data_analyst;

CREATE TABLE system_users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(50) UNIQUE NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    last_login TIMESTAMP,
    login_count INTEGER DEFAULT 0,
    failed_attempts INTEGER DEFAULT 0,
    account_locked BOOLEAN DEFAULT FALSE,
    password_hash VARCHAR(255) NOT NULL,
    internal_ref_code UUID DEFAULT gen_random_uuid(),
    session_timeout_minutes INTEGER DEFAULT 30,
    theme_preference VARCHAR(20) DEFAULT 'dark',
    language_code VARCHAR(5) DEFAULT 'en_US',
    timezone VARCHAR(50) DEFAULT 'UTC',
    is_admin BOOLEAN DEFAULT FALSE
);

CREATE TABLE user_profiles (
    profile_id SERIAL PRIMARY KEY,
    user_id INTEGER UNIQUE REFERENCES system_users(user_id),
    first_name VARCHAR(50),
    last_name VARCHAR(50),
    date_of_birth DATE,
    department VARCHAR(50),
    job_title VARCHAR(50),
    salary_grade INTEGER,
    office_location VARCHAR(100),
    emergency_contact_name VARCHAR(100),
    emergency_contact_phone VARCHAR(20),
    hire_date DATE,
    contract_type VARCHAR(20),
    bio TEXT,
    social_handle VARCHAR(50),
    is_remote BOOLEAN DEFAULT FALSE
);

CREATE TABLE product_categories (
    category_id SERIAL PRIMARY KEY,
    category_name VARCHAR(100) NOT NULL,
    parent_category_id INTEGER REFERENCES product_categories(category_id),
    is_taxable BOOLEAN DEFAULT TRUE,
    margin_percentage DECIMAL(5,2),
    stock_warning_threshold INTEGER,
    created_by VARCHAR(50),
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE product_inventory (
    product_id SERIAL PRIMARY KEY,
    category_id INTEGER REFERENCES product_categories(category_id),
    sku VARCHAR(50) UNIQUE NOT NULL,
    product_name VARCHAR(200) NOT NULL,
    base_price DECIMAL(12,2),
    weight_kg DECIMAL(8,3),
    is_discontinued BOOLEAN DEFAULT FALSE,
    stock_quantity INTEGER DEFAULT 0,
    supplier_id INTEGER,
    storage_bin VARCHAR(20),
    batch_number VARCHAR(50),
    expiry_date DATE,
    quality_score INTEGER,
    warehouse_zone VARCHAR(10)
);

CREATE TABLE inventory_logs (
    log_id SERIAL PRIMARY KEY,
    product_id INTEGER REFERENCES product_inventory(product_id),
    change_type VARCHAR(20),
    quantity_delta INTEGER,
    timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    actor_id INTEGER REFERENCES system_users(user_id),
    notes TEXT,
    ip_address VARCHAR(45),
    verification_code VARCHAR(20),
    transaction_id UUID DEFAULT gen_random_uuid()
);

CREATE TABLE employee_benefits (
    benefit_id SERIAL PRIMARY KEY,
    user_id INTEGER REFERENCES system_users(user_id),
    benefit_type VARCHAR(50),
    coverage_amount DECIMAL(15,2),
    start_date DATE,
    end_date DATE,
    is_active BOOLEAN DEFAULT TRUE,
    provider_name VARCHAR(100),
    policy_number VARCHAR(50),
    monthly_premium DECIMAL(10,2)
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    user_id INTEGER REFERENCES system_users(user_id),
    project_name VARCHAR(100),
    start_date DATE,
    end_date DATE,
    role_assignment VARCHAR(50),
    allocation_percentage INTEGER DEFAULT 100,
    is_billable BOOLEAN DEFAULT TRUE,
    priority_level VARCHAR(10),
    status VARCHAR(20)
);

CREATE USER application_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER data_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON system_users TO application_manager;
GRANT SELECT, INSERT, UPDATE ON user_profiles TO application_manager;
GRANT SELECT, INSERT, UPDATE ON product_inventory TO application_manager;
GRANT SELECT, INSERT, UPDATE ON inventory_logs TO application_manager;
GRANT SELECT ON product_categories TO application_manager;

GRANT SELECT ON system_users TO data_analyst;
GRANT SELECT ON user_profiles TO data_analyst;
GRANT SELECT ON product_inventory TO data_analyst;
GRANT SELECT ON product_categories TO data_analyst;
GRANT SELECT ON inventory_logs TO data_analyst;
GRANT SELECT ON employee_benefits TO data_analyst;
GRANT SELECT ON project_assignments TO data_analyst;

ALTER TABLE system_users ADD COLUMN IF NOT EXISTS middle_name VARCHAR(50);
ALTER TABLE system_users ADD COLUMN IF NOT EXISTS secondary_email VARCHAR(100);
ALTER TABLE system_users ADD COLUMN IF NOT EXISTS security_question_id INTEGER;
ALTER TABLE system_users ADD COLUMN IF NOT EXISTS security_answer_hash VARCHAR(255);
ALTER TABLE system_users ADD COLUMN IF NOT EXISTS failed_login_timestamp TIMESTAMP;
ALTER TABLE system_users ADD COLUMN IF NOT EXISTS mfa_enabled BOOLEAN DEFAULT FALSE;
ALTER TABLE system_users ADD COLUMN IF NOT EXISTS mfa_secret VARCHAR(100);
ALTER TABLE system_users ADD COLUMN IF NOT EXISTS last_password_reset TIMESTAMP;
ALTER TABLE system_users ADD COLUMN IF NOT EXISTS password_expiry_days INTEGER;
ALTER TABLE system_users ADD COLUMN IF NOT EXISTS preferred_currency VARCHAR(3);
ALTER TABLE system_users ADD COLUMN IF NOT EXISTS notification_settings_json TEXT;
ALTER TABLE system_users ADD COLUMN IF NOT EXISTS access_token_key VARCHAR(128);
ALTER TABLE system_users ADD COLUMN IF NOT EXISTS refresh_token_key VARCHAR(128);
ALTER TABLE system_users ADD COLUMN IF NOT EXISTS audit_trail_enabled BOOLEAN DEFAULT TRUE;
ALTER TABLE system_users ADD COLUMN IF NOT EXISTS profile_image_url VARCHAR(500);
ALTER TABLE system_users ADD COLUMN IF NOT EXISTS status_message VARCHAR(255);
ALTER TABLE system_users ADD COLUMN IF NOT EXISTS workspace_id INTEGER;
ALTER TABLE system_users ADD COLUMN IF NOT EXISTS organization_id INTEGER;
ALTER TABLE system_users ADD COLUMN IF NOT EXISTS user_group_id INTEGER;
ALTER TABLE system_users ADD COLUMN IF NOT EXISTS primary_language VARCHAR(5);
ALTER TABLE system_users ADD COLUMN IF NOT EXISTS secondary_language VARCHAR(5);
ALTER TABLE system_users ADD COLUMN IF NOT EXISTS tertiary_language VARCHAR(5);
ALTER TABLE system_users ADD COLUMN IF NOT EXISTS phone_number_office VARCHAR(20);
ALTER TABLE system_users ADD COLUMN IF NOT EXISTS phone_number_mobile VARCHAR(20);
ALTER TABLE system_users ADD COLUMN IF NOT EXISTS fax_number VARCHAR(20);
ALTER TABLE system_users ADD COLUMN IF NOT EXISTS skype_handle VARCHAR(50);
ALTER TABLE system_users ADD COLUMN IF NOT EXISTS linkedin_url VARCHAR(255);
ALTER TABLE system_users ADD COLUMN IF NOT EXISTS github_url VARCHAR(255);
ALTER TABLE system_users ADD COLUMN IF NOT EXISTS personal_website VARCHAR(255);
ALTER TABLE system_users ADD COLUMN IF NOT EXISTS bio_short VARCHAR(255);
ALTER TABLE system_users ADD COLUMN IF NOT EXISTS skills_list_tags TEXT;
ALTER TABLE system_users ADD COLUMN IF NOT EXISTS certifications_held TEXT;
ALTER TABLE system_users ADD COLUMN IF NOT EXISTS education_history TEXT;
ALTER TABLE system_users ADD COLUMN IF NOT EXISTS employment_history TEXT;
ALTER TABLE system_users ADD COLUMN IF NOT EXISTS volunteer_work TEXT;
ALTER TABLE system_users ADD COLUMN IF NOT EXISTS reference_names TEXT;
ALTER TABLE system_users ADD COLUMN IF NOT EXISTS reference_contacts TEXT;
ALTER TABLE system_users ADD COLUMN IF NOT EXISTS salary_expectation DECIMAL(15,2);
ALTER TABLE system_users ADD COLUMN IF NOT EXISTS preferred_work_days TEXT;
ALTER TABLE system_users ADD COLUMN IF NOT EXISTS dietary_restrictions VARCHAR(255);
ALTER TABLE system_users ADD COLUMN IF NOT EXISTS emergency_contact_address VARCHAR(255);
ALTER TABLE system_users ADD COLUMN IF NOT EXISTS blood_type VARCHAR(5);
ALTER TABLE system_users ADD COLUMN IF NOT EXISTS medical_notes TEXT;
ALTER TABLE system_users ADD COLUMN IF NOT EXISTS insurance_details TEXT;
ALTER TABLE system_users ADD COLUMN IF NOT EXISTS parking_space_id VARCHAR(20);
ALTER TABLE system_users ADD COLUMN IF NOT EXISTS office_key_id VARCHAR(20);
ALTER TABLE system_users ADD COLUMN IF NOT EXISTS company_car_id VARCHAR(20);
ALTER TABLE system_users ADD COLUMN IF NOT EXISTS laptop_serial_number VARCHAR(50);
ALTER TABLE system_users ADD COLUMN IF NOT EXISTS phone_serial_number VARCHAR(50);
ALTER TABLE system_users ADD COLUMN IF NOT EXISTS badge_number VARCHAR(20);
ALTER TABLE system_users ADD COLUMN IF NOT EXISTS locker_number VARCHAR(10);
ALTER TABLE system_users ADD COLUMN IF NOT EXISTS security_clearance_level INTEGER;
ALTER TABLE system_users ADD COLUMN IF NOT EXISTS clearance_expiry_date DATE;
ALTER TABLE system_users ADD COLUMN IF NOT EXISTS clearance_agency VARCHAR(100);
ALTER TABLE system_users ADD COLUMN IF NOT EXISTS has_signed_nda BOOLEAN DEFAULT FALSE;
ALTER TABLE system_users ADD COLUMN IF NOT EXISTS nda_signed_date DATE;
ALTER TABLE system_users ADD COLUMN IF NOT EXISTS has_signed_contract BOOLEAN DEFAULT FALSE;
ALTER TABLE system_users ADD COLUMN IF NOT EXISTS contract_signed_date DATE;
ALTER TABLE system_users ADD COLUMN IF NOT EXISTS payroll_account_number VARCHAR(50);
ALTER TABLE system_users ADD COLUMN IF NOT EXISTS tax_id_number VARCHAR(50);
ALTER TABLE system_users ADD COLUMN IF NOT EXISTS bank_name VARCHAR(100);
ALTER TABLE system_users ADD COLUMN IF NOT EXISTS bank_branch_code VARCHAR(20);
ALTER TABLE system_users ADD COLUMN IF NOT EXISTS pension_fund_account VARCHAR(50);
ALTER TABLE system_users ADD COLUMN IF NOT EXISTS union_member BOOLEAN DEFAULT FALSE;
ALTER TABLE system_users ADD COLUMN IF NOT EXISTS union_name VARCHAR(100);
ALTER TABLE system_users ADD COLUMN IF NOT EXISTS working_hours_start TIME;
ALTER TABLE system_users ADD COLUMN IF NOT EXISTS working_hours_end TIME;
ALTER TABLE system_users ADD COLUMN IF NOT EXISTS lunch_break_start TIME;
ALTER TABLE system_users ADD COLUMN IF NOT EXISTS lunch_break_end TIME;
ALTER TABLE system_users ADD COLUMN IF NOT EXISTS flexible_hours_allowed BOOLEAN DEFAULT FALSE;
ALTER TABLE system_users ADD COLUMN IF NOT EXISTS overtime_eligible BOOLEAN DEFAULT TRUE;
ALTER TABLE system_users ADD COLUMN IF NOT EXISTS holiday_entitlement_days INTEGER;
ALTER TABLE system_users ADD COLUMN IF NOT EXISTS remaining_holiday_days INTEGER;
ALTER TABLE system_users ADD COLUMN IF NOT EXISTS sickness_leave_days INTEGER;
ALTER TABLE system_users ADD COLUMN IF NOT EXISTS maternity_paternity_leave_days INTEGER;
ALTER TABLE system_users ADD COLUMN IF NOT EXISTS sabbaticals_taken INTEGER;
ALTER TABLE system_users ADD COLUMN IF NOT EXISTS annual_bonus_eligible BOOLEAN DEFAULT FALSE;
ALTER TABLE system_users ADD COLUMN IF NOT EXISTS bonus_target_percentage DECIMAL(5,2);
ALTER TABLE system_users ADD COLUMN IF NOT EXISTS stock_options_granted INTEGER;
ALTER TABLE system_users ADD COLUMN IF NOT EXISTS stock_options_vested INTEGER;
ALTER TABLE system_users ADD COLUMN IF NOT EXISTS performance_rating_last INTEGER;
ALTER TABLE system_users ADD COLUMN IF NOT EXISTS last_performance_review_date DATE;
ALTER TABLE system_users ADD COLUMN IF NOT EXISTS manager_user_id INTEGER;
ALTER TABLE system_users ADD COLUMN IF NOT EXISTS team_lead_user_id INTEGER;
ALTER TABLE system_users ADD COLUMN IF NOT EXISTS mentor_user_id INTEGER;
ALTER TABLE system_users ADD COLUMN IF NOT EXISTS career_path_json TEXT;
ALTER TABLE system_users ADD COLUMN IF NOT EXISTS goal_tracking_json TEXT;
ALTER TABLE system_users ADD COLUMN IF NOT EXISTS training_completed_ids TEXT;
ALTER TABLE system_users ADD COLUMN IF NOT EXISTS pending_training_ids TEXT;
ALTER TABLE system_users ADD COLUMN IF NOT EXISTS is_external_consultant BOOLEAN DEFAULT FALSE;
ALTER TABLE system_users ADD COLUMN IF NOT EXISTS consultancy_firm_name VARCHAR(100);
ALTER TABLE system_users ADD COLUMN IF NOT EXISTS consultancy_contract_end DATE;
ALTER TABLE system_users ADD COLUMN IF NOT EXISTS last_ip_address VARCHAR(45)