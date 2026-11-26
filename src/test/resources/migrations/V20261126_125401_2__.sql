DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS migration_admin;
DROP USER IF EXISTS app_user;

CREATE USER migration_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    location VARCHAR(100),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    head_of_department VARCHAR(255),
    is_active BOOLEAN DEFAULT TRUE,
    office_code VARCHAR(10)
);

CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    department_id INTEGER REFERENCES departments(id),
    hire_date DATE DEFAULT CURRENT_DATE,
    salary INTEGER,
    job_title VARCHAR(100),
    is_manager BOOLEAN DEFAULT FALSE,
    phone_number VARCHAR(20),
    address_line_1 VARCHAR(255),
    city VARCHAR(100),
    country VARCHAR(100),
    postal_code VARCHAR(20)
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    status VARCHAR(50),
    priority INTEGER,
    manager_id INTEGER REFERENCES employees(id),
    budget_allocated INTEGER,
    compliance_level VARCHAR(50)
);

CREATE TABLE project_members (
    project_id INTEGER REFERENCES projects(id),
    employee_id INTEGER REFERENCES employees(id),
    role VARCHAR(100),
    joined_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (project_id, employee_id)
);

CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    title VARCHAR(255) NOT NULL,
    description TEXT,
    assigned_to INTEGER REFERENCES employees(id),
    due_date TIMESTAMP,
    estimated_hours INTEGER,
    actual_hours INTEGER,
    task_status VARCHAR(50),
    is_billable BOOLEAN DEFAULT TRUE
);

GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO app_user;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO app_user;

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN personal_email VARCHAR(255);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE employees ADD COLUMN license_key VARCHAR(100);
ALTER TABLE employees ADD COLUMN last_login TIMESTAMP;
ALTER TABLE employees ADD COLUMN vacation_days INTEGER DEFAULT 20;
ALTER TABLE employees ADD COLUMN is_remote BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN profile_picture_url VARCHAR(500);
ALTER TABLE employees ADD COLUMN github_username VARCHAR(100);
ALTER TABLE employees ADD COLUMN slack_id VARCHAR(100);
ALTER TABLE employees ADD COLUMN security_clearance_level VARCHAR(50);
ALTER TABLE employees ADD COLUMN performance_rating INTEGER;
ALTER TABLE employees ADD COLUMN bonus_amount INTEGER;
ALTER TABLE employees ADD COLUMN contract_type VARCHAR(50);
ALTER TABLE employees ADD COLUMN preferred_language VARCHAR(50);
ALTER TABLE employees ADD COLUMN timezone VARCHAR(50);
ALTER TABLE employees ADD COLUMN last_updated_by VARCHAR(100);
ALTER TABLE employees ADD COLUMN custom_meta_data VARCHAR(1000);
ALTER TABLE employees ADD COLUMN internal_id VARCHAR(50);
ALTER TABLE employees ADD COLUMN office_seat_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN certifications VARCHAR(500);
ALTER TABLE employees ADD COLUMN primary_skill VARCHAR(100);
ALTER TABLE employees ADD COLUMN secondary_skill VARCHAR(100);
ALTER TABLE employees ADD COLUMN tertiary_skill VARCHAR(100);
ALTER TABLE employees ADD COLUMN is_intern BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN has_parking_permit BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN last_payroll_date DATE;
ALTER TABLE employees ADD COLUMN employee_status VARCHAR(50);
ALTER TABLE employees ADD COLUMN disciplinary_record TEXT;
ALTER TABLE employees ADD COLUMN training_completed BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN health_insurance_plan VARCHAR(100);
ALTER TABLE employees ADD COLUMN dental_insurance_plan VARCHAR(100);
ALTER TABLE employees ADD COLUMN vision_insurance_plan VARCHAR(100);
ALTER TABLE employees ADD COLUMN retirement_plan_id VARCHAR(100);
ALTER TABLE employees ADD COLUMN stock_options_count INTEGER;
ALTER TABLE employees ADD COLUMN vesting_start_date DATE;
ALTER TABLE employees ADD COLUMN exit_date DATE;
ALTER TABLE employees ADD COLUMN exit_reason TEXT;
ALTER TABLE employees ADD COLUMN rehire_eligible BOOLEAN DEFAULT TRUE;
ALTER TABLE employees ADD COLUMN passport_number VARCHAR(50);
ALTER TABLE employees ADD COLUMN tax_id VARCHAR(50);
ALTER TABLE employees ADD COLUMN bank_account_number VARCHAR(50);
ALTER TABLE employees ADD COLUMN routing_number VARCHAR(50);
ALTER TABLE employees ADD COLUMN bank_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN emergency_contact_phone VARCHAR(20);
ALTER TABLE employees ADD COLUMN blood_type VARCHAR(10);
ALTER TABLE employees ADD COLUMN known_allergies TEXT;
ALTER TABLE employees ADD COLUMN dietary_restrictions VARCHAR(255);
ALTER TABLE employees ADD COLUMN medical_notes TEXT;
ALTER TABLE employees ADD COLUMN office_access_card_id VARCHAR(50);
ALTER TABLE employees ADD COLUMN hardware_assigned VARCHAR(255);
ALTER TABLE employees ADD COLUMN software_licenses_assigned VARCHAR(255);
ALTER TABLE employees ADD COLUMN project_assignment_history TEXT;
ALTER TABLE employees ADD COLUMN performance_review_notes TEXT;
ALTER TABLE employees ADD COLUMN current_manager_id INTEGER;
ALTER TABLE employees ADD COLUMN direct_report_count INTEGER DEFAULT 0;
ALTER TABLE employees ADD COLUMN is_part_time BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN weekly_hours_requirement INTEGER DEFAULT 40;
ALTER TABLE employees ADD COLUMN overtime_eligible BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN base_salary_currency VARCHAR(10);
ALTER TABLE employees ADD COLUMN bonus_currency VARCHAR(10);
ALTER TABLE employees ADD COLUMN annual_review_date DATE;
ALTER TABLE employees ADD COLUMN probation_end_date DATE;
ALTER TABLE employees ADD COLUMN notice_period_days INTEGER;
ALTER TABLE employees ADD COLUMN is_on_sabbatical BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN sabbatical_end_date DATE;
ALTER TABLE employees ADD COLUMN employee_handbook_signed BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN ethics_training_date DATE;
ALTER TABLE employees ADD COLUMN security_training_date DATE;
ALTER TABLE employees ADD COLUMN data_privacy_training_date DATE;
ALTER TABLE employees ADD COLUMN non_compete_signed BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN ip_assignment_signed BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN background_check_status VARCHAR(50);
ALTER TABLE employees ADD COLUMN background_check_date DATE;
ALTER TABLE employees ADD COLUMN photo_id_verified BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN proof_of_work_eligibility_type VARCHAR(100);
ALTER TABLE employees ADD COLUMN proof_of_work_eligibility_expiry DATE;
ALTER TABLE employees ADD COLUMN visa_type VARCHAR(50);
ALTER TABLE employees ADD COLUMN visa_expiry_date DATE;
ALTER TABLE employees ADD COLUMN office_key_card_id VARCHAR(50);
ALTER TABLE employees ADD COLUMN locker_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN shoe_size VARCHAR(10);
ALTER TABLE employees ADD COLUMN clothing_size VARCHAR(10);
ALTER TABLE employees ADD COLUMN has_company_car BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN company_car_license_plate VARCHAR(20);
ALTER TABLE employees ADD COLUMN company_car_make VARCHAR(50);
ALTER TABLE employees ADD COLUMN company_car_model VARCHAR(50);
ALTER TABLE employees ADD COLUMN company_phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN company_laptop_serial_number VARCHAR(100);
ALTER TABLE employees ADD COLUMN company_monitor_serial_number VARCHAR(100);
ALTER TABLE employees ADD COLUMN company_headset_id VARCHAR(50);
ALTER TABLE employees ADD COLUMN company_keyboard_id VARCHAR(50);
ALTER TABLE employees ADD COLUMN company_mouse_id VARCHAR(50);
ALTER TABLE employees ADD COLUMN is_active_directory_sync_enabled BOOLEAN DEFAULT TRUE;
ALTER TABLE employees ADD COLUMN active_directory_guid VARCHAR(100);
ALTER TABLE employees ADD COLUMN sso_identifier VARCHAR(100);
ALTER TABLE employees ADD COLUMN last_training_feedback TEXT;
ALTER TABLE employees ADD COLUMN career_path_notes TEXT;
ALTER TABLE employees ADD COLUMN preferred_office_location VARCHAR(100)