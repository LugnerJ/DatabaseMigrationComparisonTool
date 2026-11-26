DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employee_contacts;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS developer_user;

CREATE TABLE departments (
    department_id INT PRIMARY KEY,
    department_name VARCHAR(255) NOT NULL,
    office_location VARCHAR(255),
    budget NUMERIC(15, 2),
    established_date DATE,
    head_of_department VARCHAR(100),
    is_active BOOLEAN DEFAULT TRUE,
    cost_center_code VARCHAR(50),
    region_code VARCHAR(10),
    manager_email VARCHAR(255),
    meta_info TEXT
);

CREATE TABLE employees (
    employee_id INT PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE,
    hire_date DATE DEFAULT CURRENT_DATE,
    job_title VARCHAR(100),
    salary INT,
    department_id INT REFERENCES departments(department_id),
    ssn_last_four VARCHAR(4),
    emergency_contact_name VARCHAR(200),
    is_full_time BOOLEAN,
    performance_rating INT,
    manager_id INT
);

CREATE TABLE employee_contacts (
    contact_id INT PRIMARY KEY,
    employee_id INT REFERENCES employees(employee_id),
    phone_number VARCHAR(20),
    address_line1 VARCHAR(255),
    address_line2 VARCHAR(255),
    city VARCHAR(100),
    state_province VARCHAR(100),
    postal_code VARCHAR(20),
    country VARCHAR(100),
    personal_email VARCHAR(255),
    skype_handle VARCHAR(100),
    linked_in_url VARCHAR(500),
    last_updated TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE projects (
    project_id INT PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    status VARCHAR(50),
    budget_allocated INT,
    priority_level INT,
    lead_employee_id INT REFERENCES employees(employee_id),
    department_id INT REFERENCES departments(department_id),
    description TEXT,
    client_name VARCHAR(255),
    is_internal BOOLEAN,
    project_category VARCHAR(100)
);

CREATE TABLE project_tasks (
    task_id INT PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    task_description TEXT,
    assigned_to INT REFERENCES employees(employee_id),
    due_date DATE,
    status VARCHAR(50),
    hours_estimated INT,
    hours_actual INT,
    is_milestone BOOLEAN,
    complexity_score INT,
    dependency_task_id INT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER developer_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON departments TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON employee_contacts TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO project_manager;

GRANT SELECT ON departments TO developer_user;
GRANT SELECT ON employees TO developer_user;
GRANT SELECT, UPDATE ON project_tasks TO developer_user;

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN home_phone VARCHAR(20);
ALTER TABLE employees ADD COLUMN work_phone VARCHAR(20);
ALTER TABLE employees ADD COLUMN date_of_birth DATE;
ALTER TABLE employees ADD COLUMN blood_type VARCHAR(5);
ALTER TABLE employees ADD COLUMN graduation_year INT;
ALTER TABLE employees ADD COLUMN university_name VARCHAR(255);
ALTER TABLE employees ADD COLUMN certification_level VARCHAR(50);
ALTER TABLE employees ADD COLUMN language_spoken VARCHAR(100);
ALTER TABLE employees ADD COLUMN marital_status VARCHAR(20);
ALTER TABLE employees ADD COLUMN spouse_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN number_of_children INT;
ALTER TABLE employees ADD COLUMN military_service BOOLEAN;
ALTER TABLE employees ADD COLUMN previous_employer VARCHAR(255);
ALTER TABLE employees ADD COLUMN years_of_experience INT;
ALTER TABLE employees ADD COLUMN internal_rank INT;
ALTER TABLE employees ADD COLUMN has_security_clearance BOOLEAN;
ALTER TABLE employees ADD COLUMN office_desk_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN building_id INT;
ALTER TABLE employees ADD COLUMN shift_start_time TIME;
ALTER TABLE employees ADD COLUMN shift_end_time TIME;
ALTER TABLE employees ADD COLUMN preferred_vacation_month VARCHAR(20);
ALTER TABLE employees ADD COLUMN has_parking_permit BOOLEAN;
ALTER TABLE employees ADD COLUMN parking_spot_number VARCHAR(10);
ALTER TABLE employees ADD COLUMN uniform_size VARCHAR(10);
ALTER TABLE employees ADD COLUMN shoe_size VARCHAR(10);
ALTER TABLE employees ADD COLUMN dietary_restrictions TEXT;
ALTER TABLE employees ADD COLUMN favorite_color VARCHAR(50);
ALTER TABLE employees ADD COLUMN hobby_interest TEXT;
ALTER TABLE employees ADD COLUMN commute_distance_miles INT;
ALTER TABLE employees ADD COLUMN uses_public_transport BOOLEAN;
ALTER TABLE employees ADD COLUMN passport_number VARCHAR(50);
ALTER TABLE employees ADD COLUMN visa_status VARCHAR(50);
ALTER TABLE employees ADD COLUMN employment_contract_type VARCHAR(50);
ALTER TABLE employees ADD COLUMN notice_period_days INT;
ALTER TABLE employees ADD COLUMN disciplinary_record TEXT;
ALTER TABLE employees ADD COLUMN award_count INT;
ALTER TABLE employees ADD COLUMN membership_id VARCHAR(100);
ALTER TABLE employees ADD COLUMN remote_access_enabled BOOLEAN;
ALTER TABLE employees ADD COLUMN hardware_laptop_id VARCHAR(50);
ALTER TABLE employees ADD COLUMN hardware_phone_id VARCHAR(50);
ALTER TABLE employees ADD COLUMN assigned_car_plate VARCHAR(20);
ALTER TABLE employees ADD COLUMN health_insurance_plan VARCHAR(100);
ALTER TABLE employees ADD COLUMN life_insurance_amount INT;
ALTER TABLE employees ADD COLUMN pension_fund_code VARCHAR(50);
ALTER TABLE employees ADD COLUMN union_member BOOLEAN;
ALTER TABLE employees ADD COLUMN next_of_kin_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN next_of_kin_phone VARCHAR(20);
ALTER TABLE employees ADD COLUMN special_needs_accommodations TEXT;
ALTER TABLE employees ADD COLUMN driver_license_number VARCHAR(50);
ALTER TABLE employees ADD COLUMN driver_license_expiry DATE;
ALTER TABLE employees ADD COLUMN social_media_profile_link VARCHAR(500);
ALTER TABLE employees ADD COLUMN current_project_count INT;
ALTER TABLE employees ADD COLUMN training_hours_total INT;
ALTER TABLE employees ADD COLUMN profile_summary TEXT;
ALTER TABLE employees ADD COLUMN bio_text TEXT;
ALTER TABLE employees ADD COLUMN internal_notes TEXT;
ALTER TABLE employees ADD COLUMN last_review_date DATE;
ALTER TABLE employees ADD COLUMN next_review_date DATE;
ALTER TABLE employees ADD COLUMN mentor_employee_id INT;
ALTER TABLE employees ADD COLUMN office_floor INT;
ALTER TABLE employees ADD COLUMN workspace_type VARCHAR(50);
ALTER TABLE employees ADD COLUMN vpn_account_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN email_alias VARCHAR(100);
ALTER TABLE employees ADD COLUMN security_badge_number VARCHAR(50);
ALTER TABLE employees ADD COLUMN biometric_id_status BOOLEAN;
ALTER TABLE employees ADD COLUMN corporate_credit_card_limit INT;
ALTER TABLE employees ADD COLUMN travel_allowance_annual INT;
ALTER TABLE employees ADD COLUMN bonus_percentage_target INT;
ALTER TABLE employees ADD COLUMN stock_options_granted INT;
ALTER TABLE employees ADD COLUMN vesting_period_years INT;
ALTER TABLE employees ADD COLUMN retirement_age_target INT;
ALTER TABLE employees ADD COLUMN secondary_emergency_contact VARCHAR(100);
ALTER TABLE employees ADD COLUMN eye_color VARCHAR(20);
ALTER TABLE employees ADD COLUMN hair_color VARCHAR(20);
ALTER TABLE employees ADD COLUMN height_cm INT;
ALTER TABLE employees ADD COLUMN weight_kg INT;
ALTER TABLE employees ADD COLUMN allergies TEXT;
ALTER TABLE employees ADD COLUMN vaccination_status VARCHAR(50);
ALTER TABLE employees ADD COLUMN blood_donor_status BOOLEAN;
ALTER TABLE employees ADD COLUMN volunteer_hours_annual INT;
ALTER TABLE employees ADD COLUMN local_community_service_group VARCHAR(255);
ALTER TABLE employees ADD COLUMN preferred_programming_language VARCHAR(50);
ALTER TABLE employees ADD COLUMN os_preference VARCHAR(50);
ALTER TABLE employees ADD COLUMN keyboard_layout_type VARCHAR(50);
ALTER TABLE employees ADD COLUMN screen_count INT;
ALTER TABLE employees ADD COLUMN requires_standing_desk BOOLEAN;
ALTER TABLE employees ADD COLUMN personal_web_page_url VARCHAR(500);
ALTER TABLE employees ADD COLUMN professional_blog_url VARCHAR(500);
ALTER TABLE employees ADD COLUMN github_username VARCHAR(100);
ALTER TABLE employees ADD COLUMN stackoverflow_reputation INT;
ALTER TABLE employees ADD COLUMN patent_count INT;
ALTER TABLE employees ADD COLUMN publication_count INT;
ALTER TABLE employees ADD COLUMN public_speaking_frequency VARCHAR(50);
ALTER TABLE employees ADD COLUMN prefers_remote_work BOOLEAN;
ALTER TABLE employees ADD COLUMN home_office_setup_verified BOOLEAN;
ALTER TABLE employees ADD COLUMN bandwidth_capacity_mbps INT;
ALTER TABLE employees ADD COLUMN time_zone_offset INT;
ALTER TABLE employees ADD COLUMN language_proficiency_score INT;