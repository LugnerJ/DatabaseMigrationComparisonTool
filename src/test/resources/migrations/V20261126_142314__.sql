DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS lead_developer;

CREATE TABLE departments (
    department_id INTEGER PRIMARY KEY,
    department_name VARCHAR(255) NOT NULL,
    office_location VARCHAR(255),
    budget_allocation NUMERIC(15, 2),
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    employee_id INTEGER PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    hire_date DATE NOT NULL,
    department_id INTEGER,
    job_title VARCHAR(100),
    salary INTEGER,
    phone_number VARCHAR(20)
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    start_date DATE NOT NULL,
    end_date DATE,
    department_id INTEGER REFERENCES departments(department_id),
    status VARCHAR(50),
    description TEXT
);

CREATE TABLE project_members (
    member_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    role_in_project VARCHAR(100),
    assigned_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_description TEXT,
    priority_level INTEGER,
    estimated_hours INTEGER,
    actual_hours INTEGER,
    completed BOOLEAN DEFAULT FALSE
);

CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(task_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    assignment_date DATE
);

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER lead_developer WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO project_manager;
GRANT SELECT, INSERT, UPDATE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_members TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO project_manager;

GRANT SELECT ON departments TO lead_developer;
GRANT SELECT ON employees TO lead_developer;
GRANT SELECT, UPDATE ON projects TO lead_developer;
GRANT SELECT ON project_members TO lead_developer;
GRANT SELECT, UPDATE ON project_tasks TO lead_developer;
GRANT SELECT ON project_assignments TO lead_developer;

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN gender CHAR(1);
ALTER TABLE employees ADD COLUMN date_of_birth DATE;
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE employees ADD COLUMN blood_type VARCHAR(5);
ALTER TABLE employees ADD COLUMN home_address TEXT;
ALTER TABLE employees ADD COLUMN nationality VARCHAR(100);
ALTER TABLE employees ADD COLUMN passport_number VARCHAR(50);
ALTER TABLE employees ADD COLUMN social_security_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN marital_status VARCHAR(20);
ALTER TABLE employees ADD COLUMN military_status VARCHAR(20);
ALTER TABLE employees ADD COLUMN educational_level VARCHAR(100);
ALTER TABLE employees ADD COLUMN university_name VARCHAR(255);
ALTER TABLE employees ADD COLUMN graduation_year INTEGER;
ALTER TABLE employees ADD COLUMN certification_details TEXT;
ALTER TABLE employees ADD COLUMN languages_spoken TEXT;
ALTER TABLE employees ADD COLUMN hobbies TEXT;
ALTER TABLE employees ADD COLUMN preferred_workspace_location VARCHAR(255);
ALTER TABLE employees ADD COLUMN remote_work_eligibility BOOLEAN;
ALTER TABLE employees ADD COLUMN equipment_issued TEXT;
ALTER TABLE employees ADD COLUMN security_clearance_level VARCHAR(50);
ALTER TABLE employees ADD COLUMN previous_employer VARCHAR(255);
ALTER TABLE employees ADD COLUMN years_of_experience INTEGER;
ALTER TABLE employees ADD COLUMN retirement_plan_enrolled BOOLEAN;
ALTER TABLE employees ADD COLUMN health_insurance_plan VARCHAR(100);
ALTER TABLE employees ADD COLUMN union_member BOOLEAN;
ALTER TABLE employees ADD COLUMN annual_leave_days INTEGER;
ALTER TABLE employees ADD COLUMN sick_leave_days INTEGER;
ALTER TABLE employees ADD COLUMN bonus_percentage NUMERIC(5, 2);
ALTER TABLE employees ADD COLUMN performance_rating_last_year INTEGER;
ALTER TABLE employees ADD COLUMN supervisor_id INTEGER REFERENCES employees(employee_id);
ALTER TABLE employees ADD COLUMN is_full_time BOOLEAN;
ALTER TABLE employees ADD COLUMN contract_expiry_date DATE;
ALTER TABLE employees ADD COLUMN time_zone_preference VARCHAR(50);
ALTER TABLE employees ADD COLUMN internal_messenger_handle VARCHAR(100);
ALTER TABLE employees ADD COLUMN video_conference_id VARCHAR(100);
ALTER TABLE employees ADD COLUMN parking_spot_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN locker_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN keycard_id VARCHAR(50);
ALTER TABLE employees ADD COLUMN access_rights_profile VARCHAR(100);
ALTER TABLE employees ADD COLUMN assigned_mentor_id INTEGER REFERENCES employees(employee_id);
ALTER TABLE employees ADD COLUMN probation_end_date DATE;
ALTER TABLE employees ADD COLUMN relocation_package_utilized BOOLEAN;
ALTER TABLE employees ADD COLUMN travel_authorization_status VARCHAR(50);
ALTER TABLE employees ADD COLUMN visa_type VARCHAR(50);
ALTER TABLE employees ADD COLUMN visa_expiry_date DATE;
ALTER TABLE employees ADD COLUMN citizenship_status VARCHAR(50);
ALTER TABLE employees ADD COLUMN tax_residency_country VARCHAR(100);
ALTER TABLE employees ADD COLUMN preferred_payment_currency VARCHAR(10);
ALTER TABLE employees ADD COLUMN bank_account_iban VARCHAR(50);
ALTER TABLE employees ADD COLUMN tax_identification_number VARCHAR(50);
ALTER TABLE employees ADD COLUMN employee_status VARCHAR(50);
ALTER TABLE employees ADD COLUMN last_login_time TIMESTAMP;
ALTER TABLE employees ADD COLUMN account_locked BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN last_password_change TIMESTAMP;
ALTER TABLE employees ADD COLUMN mfa_enabled BOOLEAN;
ALTER TABLE employees ADD COLUMN default_language_code VARCHAR(10);
ALTER TABLE employees ADD COLUMN theme_preference VARCHAR(20);
ALTER TABLE employees ADD COLUMN notification_preference_email BOOLEAN;
ALTER TABLE employees ADD COLUMN notification_preference_sms BOOLEAN;
ALTER TABLE employees ADD COLUMN notification_preference_push BOOLEAN;
ALTER TABLE employees ADD COLUMN bio_text TEXT;
ALTER TABLE employees ADD COLUMN profile_picture_url TEXT;
ALTER TABLE employees ADD COLUMN linkedin_profile_url TEXT;
ALTER TABLE employees ADD COLUMN github_profile_url TEXT;
ALTER TABLE employees ADD COLUMN twitter_profile_url TEXT;
ALTER TABLE employees ADD COLUMN personal_website_url TEXT;
ALTER TABLE employees ADD COLUMN custom_metadata_field_one TEXT;
ALTER TABLE employees ADD COLUMN custom_metadata_field_two TEXT;
ALTER TABLE employees ADD COLUMN custom_metadata_field_three TEXT;
ALTER TABLE employees ADD COLUMN custom_metadata_field_four TEXT;
ALTER TABLE employees ADD COLUMN custom_metadata_field_five TEXT;
ALTER TABLE employees ADD COLUMN custom_metadata_field_six TEXT;
ALTER TABLE employees ADD COLUMN custom_metadata_field_seven TEXT;
ALTER TABLE employees ADD COLUMN custom_metadata_field_eight TEXT;
ALTER TABLE employees ADD COLUMN custom_metadata_field_nine TEXT;
ALTER TABLE employees ADD COLUMN custom_metadata_field_ten TEXT;
ALTER TABLE employees ADD COLUMN tag_list TEXT;
ALTER TABLE employees ADD COLUMN flags_binary_mask INTEGER;
ALTER TABLE employees ADD COLUMN version_number INTEGER;
ALTER TABLE employees ADD COLUMN last_modified_by VARCHAR(100);
ALTER TABLE employees ADD COLUMN last_modified_at TIMESTAMP;
ALTER TABLE employees ADD COLUMN deleted_flag BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN archived_at TIMESTAMP;
ALTER TABLE employees ADD COLUMN temporary_access_code VARCHAR(20);
ALTER TABLE employees ADD COLUMN temporary_access_expiry TIMESTAMP;
ALTER TABLE employees ADD COLUMN biometric_hash TEXT;
ALTER TABLE employees ADD COLUMN digital_signature_public_key TEXT;
ALTER TABLE employees ADD COLUMN internal_review_comments TEXT;
ALTER TABLE employees ADD COLUMN management_approval_status VARCHAR(50);
ALTER TABLE employees ADD COLUMN salary_review_date DATE;
ALTER TABLE employees ADD COLUMN health_screening_date DATE;
ALTER TABLE employees ADD COLUMN vaccination_status VARCHAR(50);
ALTER TABLE employees ADD COLUMN dietary_restrictions TEXT;
ALTER TABLE employees ADD COLUMN emergency_contact_relationship VARCHAR(50);
ALTER TABLE employees ADD COLUMN alternative_phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN family_size INTEGER;
ALTER TABLE employees ADD COLUMN dependents_count INTEGER;
ALTER TABLE employees ADD COLUMN spouse_name VARCHAR(255);
ALTER TABLE employees ADD COLUMN secondary_emergency_contact VARCHAR(255);
ALTER TABLE employees ADD COLUMN primary_language VARCHAR(50);
ALTER TABLE employees ADD COLUMN secondary_language VARCHAR(50);
ALTER TABLE employees ADD COLUMN third_language VARCHAR(50);
ALTER TABLE employees ADD COLUMN work_from_home_days_per_week INTEGER;
ALTER TABLE employees ADD COLUMN desk_location_grid VARCHAR(20);
ALTER TABLE employees ADD COLUMN floor_number INTEGER;
ALTER TABLE employees ADD COLUMN building_code VARCHAR(20);
ALTER TABLE employees ADD COLUMN campus_code VARCHAR(20);
ALTER TABLE employees ADD COLUMN regional_office_id INTEGER;
ALTER TABLE employees ADD COLUMN division_code VARCHAR(50);
ALTER TABLE employees ADD COLUMN group_code VARCHAR(50);
ALTER TABLE employees ADD COLUMN cost_center_id VARCHAR(50);
ALTER TABLE employees ADD COLUMN gl_account_code VARCHAR(50);
ALTER TABLE employees ADD COLUMN payroll_frequency VARCHAR(20);
ALTER TABLE employees ADD COLUMN payroll_tax_jurisdiction VARCHAR(100);
ALTER TABLE employees ADD COLUMN local_labor_law_compliance_code VARCHAR(50)