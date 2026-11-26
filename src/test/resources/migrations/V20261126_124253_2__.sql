DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_details;
DROP TABLE IF EXISTS employee_records;
DROP TABLE IF EXISTS department_data;
DROP TABLE IF EXISTS company_assets;
DROP TABLE IF EXISTS audit_logs;
DROP TABLE IF EXISTS system_configurations;
DROP USER IF EXISTS admin_user;
DROP USER IF EXISTS auditor_user;

CREATE TABLE department_data (
    department_id SERIAL PRIMARY KEY,
    department_name VARCHAR(100) NOT NULL,
    department_code VARCHAR(20) UNIQUE NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    manager_name VARCHAR(255),
    budget_limit NUMERIC(15, 2),
    location_id INTEGER,
    office_floor INTEGER,
    headcount_target INTEGER
);

CREATE TABLE employee_records (
    employee_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    hire_date DATE NOT NULL,
    department_id INTEGER REFERENCES department_data(department_id),
    job_title VARCHAR(100),
    salary_grade INTEGER,
    is_manager BOOLEAN DEFAULT FALSE,
    termination_date DATE,
    contact_number VARCHAR(20),
    emergency_contact VARCHAR(255),
    home_address TEXT,
    performance_rating INTEGER
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    employee_id INTEGER REFERENCES employee_records(employee_id),
    project_name VARCHAR(255) NOT NULL,
    start_date DATE NOT NULL,
    end_date DATE,
    assignment_role VARCHAR(100),
    allocation_percentage INTEGER DEFAULT 100,
    is_billable BOOLEAN DEFAULT TRUE,
    supervisor_id INTEGER REFERENCES employee_records(employee_id),
    status_label VARCHAR(50),
    internal_notes TEXT
);

CREATE TABLE task_details (
    task_id SERIAL PRIMARY KEY,
    assignment_id INTEGER REFERENCES project_assignments(assignment_id),
    task_description TEXT,
    priority_level VARCHAR(20),
    due_date TIMESTAMP,
    completed_at TIMESTAMP,
    assigned_by INTEGER REFERENCES employee_records(employee_id),
    estimated_hours INTEGER,
    actual_hours INTEGER,
    progress_percentage INTEGER DEFAULT 0,
    is_archived BOOLEAN DEFAULT FALSE
);

CREATE TABLE company_assets (
    asset_id SERIAL PRIMARY KEY,
    asset_name VARCHAR(255) NOT NULL,
    asset_type VARCHAR(50),
    serial_number VARCHAR(100) UNIQUE,
    purchase_date DATE,
    purchase_cost NUMERIC(12, 2),
    current_value NUMERIC(12, 2),
    assigned_to_employee_id INTEGER REFERENCES employee_records(employee_id),
    last_maintenance_date DATE,
    warranty_expiry DATE,
    asset_status VARCHAR(50)
);

CREATE TABLE audit_logs (
    log_id SERIAL PRIMARY KEY,
    action_type VARCHAR(50),
    table_name VARCHAR(100),
    affected_row_id INTEGER,
    performed_by VARCHAR(100),
    execution_time TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    query_fragment TEXT,
    status_code INTEGER,
    error_message TEXT,
    is_system_generated BOOLEAN DEFAULT TRUE
);

CREATE TABLE system_configurations (
    config_key VARCHAR(100) PRIMARY KEY,
    config_value TEXT,
    description TEXT,
    is_read_only BOOLEAN DEFAULT FALSE,
    updated_by VARCHAR(100),
    version_id VARCHAR(50)
);

CREATE USER admin_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER auditor_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA public TO admin_user;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO auditor_user;

ALTER TABLE employee_records ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employee_records ADD COLUMN blood_type VARCHAR(5);
ALTER TABLE employee_records ADD COLUMN passport_number VARCHAR(50);
ALTER TABLE employee_records ADD COLUMN secondary_email VARCHAR(255);
ALTER TABLE employee_records ADD COLUMN office_building VARCHAR(100);
ALTER TABLE employee_records ADD COLUMN desk_number VARCHAR(20);
ALTER TABLE employee_records ADD COLUMN work_station_id VARCHAR(50);
ALTER TABLE employee_records ADD COLUMN remote_work_status BOOLEAN;
ALTER TABLE employee_records ADD COLUMN tax_id VARCHAR(50);
ALTER TABLE employee_records ADD COLUMN social_security_number VARCHAR(50);
ALTER TABLE employee_records ADD COLUMN certification_level VARCHAR(50);
ALTER TABLE employee_records ADD COLUMN language_proficiency TEXT;
ALTER TABLE employee_records ADD COLUMN clearance_level INTEGER;
ALTER TABLE employee_records ADD COLUMN health_insurance_plan VARCHAR(100);
ALTER TABLE employee_records ADD COLUMN pension_plan_id VARCHAR(50);
ALTER TABLE employee_records ADD COLUMN union_member BOOLEAN;
ALTER TABLE employee_records ADD COLUMN previous_employer VARCHAR(255);
ALTER TABLE employee_records ADD COLUMN reason_for_leaving TEXT;
ALTER TABLE employee_records ADD COLUMN has_security_training BOOLEAN;
ALTER TABLE employee_records ADD COLUMN last_training_date DATE;
ALTER TABLE employee_records ADD COLUMN badge_access_id VARCHAR(50);
ALTER TABLE employee_records ADD COLUMN emergency_contact_relationship VARCHAR(50);
ALTER TABLE employee_records ADD COLUMN preferred_name VARCHAR(100);
ALTER TABLE employee_records ADD COLUMN time_zone VARCHAR(50);
ALTER TABLE employee_records ADD COLUMN preferred_contact_method VARCHAR(20);
ALTER TABLE employee_records ADD COLUMN cv_file_path TEXT;
ALTER TABLE employee_records ADD COLUMN salary_review_date DATE;
ALTER TABLE employee_records ADD COLUMN bonus_percentage NUMERIC(5,2);
ALTER TABLE employee_records ADD COLUMN stock_options_granted INTEGER;
ALTER TABLE employee_records ADD COLUMN has_company_car BOOLEAN;
ALTER TABLE employee_records ADD COLUMN car_license_plate VARCHAR(20);
ALTER TABLE employee_records ADD COLUMN gym_membership_active BOOLEAN;
ALTER TABLE employee_records ADD COLUMN dietary_restrictions TEXT;
ALTER TABLE employee_records ADD COLUMN disability_status VARCHAR(50);
ALTER TABLE employee_records ADD COLUMN ethnicity VARCHAR(50);
ALTER TABLE employee_records ADD COLUMN gender VARCHAR(20);
ALTER TABLE employee_records ADD COLUMN marital_status VARCHAR(20);
ALTER TABLE employee_records ADD COLUMN number_of_dependents INTEGER;
ALTER TABLE employee_records ADD COLUMN driver_license_number VARCHAR(50);
ALTER TABLE employee_records ADD COLUMN bank_account_number VARCHAR(50);
ALTER TABLE employee_records ADD COLUMN bank_routing_number VARCHAR(50);
ALTER TABLE employee_records ADD COLUMN payroll_cycle VARCHAR(20);
ALTER TABLE employee_records ADD COLUMN employment_type VARCHAR(20);
ALTER TABLE employee_records ADD COLUMN weekly_hours INTEGER;
ALTER TABLE employee_records ADD COLUMN probation_end_date DATE;
ALTER TABLE employee_records ADD COLUMN notice_period_days INTEGER;
ALTER TABLE employee_records ADD COLUMN resignation_notice_date DATE;
ALTER TABLE employee_records ADD COLUMN rehire_eligible BOOLEAN;
ALTER TABLE employee_records ADD COLUMN secondary_phone VARCHAR(20);
ALTER TABLE employee_records ADD COLUMN personal_website TEXT;
ALTER TABLE employee_records ADD COLUMN linked_in_url TEXT;
ALTER TABLE employee_records ADD COLUMN github_url TEXT;
ALTER TABLE employee_records ADD COLUMN home_country VARCHAR(100);
ALTER TABLE employee_records ADD COLUMN visa_type VARCHAR(50);
ALTER TABLE employee_records ADD COLUMN visa_expiry_date DATE;
ALTER TABLE employee_records ADD COLUMN office_city VARCHAR(100);
ALTER TABLE employee_records ADD COLUMN office_zip_code VARCHAR(20);
ALTER TABLE employee_records ADD COLUMN office_state VARCHAR(50);
ALTER TABLE employee_records ADD COLUMN supervisor_commentary TEXT;
ALTER TABLE employee_records ADD COLUMN key_strengths TEXT;
ALTER TABLE employee_records ADD COLUMN areas_of_improvement TEXT;
ALTER TABLE employee_records ADD COLUMN career_path_interest TEXT;
ALTER TABLE employee_records ADD COLUMN short_term_goal TEXT;
ALTER TABLE employee_records ADD COLUMN long_term_goal TEXT;
ALTER TABLE employee_records ADD COLUMN mentoring_assignment_id INTEGER;
ALTER TABLE employee_records ADD COLUMN mentorship_active BOOLEAN;
ALTER TABLE employee_records ADD COLUMN last_promotion_date DATE;
ALTER TABLE employee_records ADD COLUMN current_department_entry_date DATE;
ALTER TABLE employee_records ADD COLUMN is_high_potential BOOLEAN;
ALTER TABLE employee_records ADD COLUMN talent_pool_category VARCHAR(50);
ALTER TABLE employee_records ADD COLUMN risk_of_attrition VARCHAR(20);
ALTER TABLE employee_records ADD COLUMN retention_score INTEGER;
ALTER TABLE employee_records ADD COLUMN exit_interview_completed BOOLEAN;
ALTER TABLE employee_records ADD COLUMN exit_reason_code VARCHAR(10);
ALTER TABLE employee_records ADD COLUMN post_employment_contact_info TEXT;
ALTER TABLE employee_records ADD COLUMN feedback_on_culture TEXT;
ALTER TABLE employee_records ADD COLUMN internal_transfer_history TEXT;
ALTER TABLE employee_records ADD COLUMN active_project_ids INTEGER[];
ALTER TABLE employee_records ADD COLUMN skills_list TEXT[];
ALTER TABLE employee_records ADD COLUMN access_level_bits INTEGER;
ALTER TABLE employee_records ADD COLUMN multi_factor_enabled BOOLEAN;
ALTER TABLE employee_records ADD COLUMN last_login_ip VARCHAR(45);
ALTER TABLE employee_records ADD COLUMN security_question_one TEXT;
ALTER TABLE employee_records ADD COLUMN security_question_two TEXT;
ALTER TABLE employee_records ADD COLUMN account_status VARCHAR(20);
ALTER TABLE employee_records ADD COLUMN custom_preferences_blob TEXT;
ALTER TABLE employee_records ADD COLUMN last_password_change TIMESTAMP;
ALTER TABLE employee_records ADD COLUMN failed_login_count INTEGER DEFAULT 0;
ALTER TABLE employee_records ADD COLUMN account_locked_at TIMESTAMP;
ALTER TABLE employee_records ADD COLUMN profile_picture_uri TEXT;
ALTER TABLE employee_records ADD COLUMN signature_file_path TEXT;
ALTER TABLE employee_records ADD COLUMN emergency_contact_phone VARCHAR(20);
ALTER TABLE employee_records ADD COLUMN secondary_emergency_contact VARCHAR(255);
ALTER TABLE employee_records ADD COLUMN secondary_emergency_phone VARCHAR(20);
ALTER TABLE employee_records ADD COLUMN has_disability_accommodations BOOLEAN;
ALTER TABLE employee_records ADD COLUMN accommodation_details TEXT;
ALTER TABLE employee_records ADD COLUMN remote_work_start_date DATE;
ALTER TABLE employee_records ADD COLUMN laptop_serial_number VARCHAR(100);
ALTER TABLE employee_records ADD COLUMN phone_model VARCHAR(100);
ALTER TABLE employee_records ADD COLUMN vpn_access_granted BOOLEAN;
ALTER TABLE employee_records ADD COLUMN vpn_last_used TIMESTAMP;
ALTER TABLE employee_records ADD COLUMN parking_spot_number VARCHAR(20);
ALTER TABLE employee_records ADD COLUMN gym_access_code VARCHAR(20)