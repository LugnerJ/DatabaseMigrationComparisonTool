DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS data_analyst;

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER data_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    hire_date DATE NOT NULL DEFAULT CURRENT_DATE,
    salary NUMERIC(12, 2) NOT NULL,
    is_active BOOLEAN DEFAULT TRUE,
    department_code VARCHAR(10)
);

CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    department_name VARCHAR(100) NOT NULL,
    location_city VARCHAR(100),
    budget NUMERIC(15, 2)
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(200) NOT NULL,
    start_date DATE NOT NULL,
    end_date DATE,
    lead_employee_id INT REFERENCES employees(employee_id),
    status VARCHAR(50) DEFAULT 'planned'
);

CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    employee_id INT REFERENCES employees(employee_id),
    role_title VARCHAR(100),
    joined_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    assigned_to INT REFERENCES employees(employee_id),
    task_description TEXT,
    priority INT DEFAULT 1,
    due_date TIMESTAMP,
    is_completed BOOLEAN DEFAULT FALSE
);

INSERT INTO employees (first_name, last_name, email, salary, department_code) VALUES ('Alice', 'Smith', 'alice.smith@example.com', 75000, 'ENG');
INSERT INTO employees (first_name, last_name, email, salary, department_code) VALUES ('Bob', 'Jones', 'bob.jones@example.com', 68000, 'MKT');
INSERT INTO departments (department_name, location_city, budget) VALUES ('Engineering', 'New York', 1000000.00);
INSERT INTO departments (department_name, location_city, budget) VALUES ('Marketing', 'San Francisco', 500000.00);
INSERT INTO projects (project_name, start_date, lead_employee_id) VALUES ('Cloud Migration', '2023-01-01', 1);
INSERT INTO projects (project_name, start_date, lead_employee_id) VALUES ('Q1 Campaign', '2023-02-01', 2);

GRANT SELECT, INSERT, UPDATE ON ALL TABLES IN SCHEMA public TO project_manager;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO data_analyst;

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN internal_rank INT;
ALTER TABLE employees ADD COLUMN last_login TIMESTAMP;
ALTER TABLE employees ADD COLUMN office_building VARCHAR(50);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE employees ADD COLUMN skills TEXT;
ALTER TABLE employees ADD COLUMN clearance_level INT;
ALTER TABLE employees ADD COLUMN preferred_language VARCHAR(5);
ALTER TABLE employees ADD COLUMN remote_work_eligibility BOOLEAN;
ALTER TABLE employees ADD COLUMN bonus_percentage NUMERIC(5, 2);
ALTER TABLE employees ADD COLUMN probation_end_date DATE;
ALTER TABLE employees ADD COLUMN vacation_days_accrued INT;
ALTER TABLE employees ADD COLUMN previous_employer VARCHAR(255);
ALTER TABLE employees ADD COLUMN education_level VARCHAR(100);
ALTER TABLE employees ADD COLUMN certification_code VARCHAR(50);
ALTER TABLE employees ADD COLUMN review_cycle_months INT;
ALTER TABLE employees ADD COLUMN time_zone VARCHAR(50);
ALTER TABLE employees ADD COLUMN dietary_restrictions VARCHAR(255);
ALTER TABLE employees ADD COLUMN emergency_phone VARCHAR(20);
ALTER TABLE employees ADD COLUMN profile_summary TEXT;
ALTER TABLE employees ADD COLUMN social_handle VARCHAR(100);
ALTER TABLE employees ADD COLUMN work_station_id VARCHAR(50);
ALTER TABLE employees ADD COLUMN access_badge_id VARCHAR(50);
ALTER TABLE employees ADD COLUMN laptop_serial_number VARCHAR(100);
ALTER TABLE employees ADD COLUMN parking_spot_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN health_insurance_id VARCHAR(100);
ALTER TABLE employees ADD COLUMN tax_id VARCHAR(50);
ALTER TABLE employees ADD COLUMN blood_type VARCHAR(5);
ALTER TABLE employees ADD COLUMN nationality VARCHAR(100);
ALTER TABLE employees ADD COLUMN spouse_name VARCHAR(255);
ALTER TABLE employees ADD COLUMN number_of_dependents INT;
ALTER TABLE employees ADD COLUMN commute_distance_km NUMERIC(10, 2);
ALTER TABLE employees ADD COLUMN car_plate_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN fitness_membership_type VARCHAR(100);
ALTER TABLE employees ADD COLUMN pantry_access_level INT;
ALTER TABLE employees ADD COLUMN printer_access_code VARCHAR(50);
ALTER TABLE employees ADD COLUMN library_card_id VARCHAR(100);
ALTER TABLE employees ADD COLUMN locker_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN personal_web_url VARCHAR(255);
ALTER TABLE employees ADD COLUMN primary_project_id INT;
ALTER TABLE employees ADD COLUMN secondary_project_id INT;
ALTER TABLE employees ADD COLUMN mentorship_focus VARCHAR(255);
ALTER TABLE employees ADD COLUMN volunteer_hours_annual INT;
ALTER TABLE employees ADD COLUMN award_recognition_count INT;
ALTER TABLE employees ADD COLUMN patent_count INT;
ALTER TABLE employees ADD COLUMN paper_publication_count INT;
ALTER TABLE employees ADD COLUMN conference_attendance_count INT;
ALTER TABLE employees ADD COLUMN speaking_engagements_count INT;
ALTER TABLE employees ADD COLUMN membership_organization_list TEXT;
ALTER TABLE employees ADD COLUMN retirement_plan_contribution_rate NUMERIC(5, 2);
ALTER TABLE employees ADD COLUMN stock_option_grant_date DATE;
ALTER TABLE employees ADD COLUMN vest_start_date DATE;
ALTER TABLE employees ADD COLUMN vest_period_years INT;
ALTER TABLE employees ADD COLUMN severance_package_months INT;
ALTER TABLE employees ADD COLUMN union_membership_status BOOLEAN;
ALTER TABLE employees ADD COLUMN disability_status BOOLEAN;
ALTER TABLE employees ADD COLUMN veteran_status BOOLEAN;
ALTER TABLE employees ADD COLUMN gender_identity VARCHAR(50);
ALTER TABLE employees ADD COLUMN sexual_orientation VARCHAR(50);
ALTER TABLE employees ADD COLUMN race_ethnicity VARCHAR(100);
ALTER TABLE employees ADD COLUMN religious_affiliation VARCHAR(100);
ALTER TABLE employees ADD COLUMN political_affiliation VARCHAR(100);
ALTER TABLE employees ADD COLUMN civic_engagement_type VARCHAR(100);
ALTER TABLE employees ADD COLUMN preferred_pronouns VARCHAR(20);
ALTER TABLE employees ADD COLUMN has_security_clearance BOOLEAN;
ALTER TABLE employees ADD COLUMN clearance_agency VARCHAR(100);
ALTER TABLE employees ADD COLUMN clearance_expiration_date DATE;
ALTER TABLE employees ADD COLUMN background_check_date DATE;
ALTER TABLE employees ADD COLUMN drug_test_date DATE;
ALTER TABLE employees ADD COLUMN intellectual_property_agreement_signed BOOLEAN;
ALTER TABLE employees ADD COLUMN non_compete_agreement_signed BOOLEAN;
ALTER TABLE employees ADD COLUMN non_solicitation_agreement_signed BOOLEAN;
ALTER TABLE employees ADD COLUMN data_privacy_training_completed BOOLEAN;
ALTER TABLE employees ADD COLUMN information_security_training_completed BOOLEAN;
ALTER TABLE employees ADD COLUMN harassment_prevention_training_completed BOOLEAN;
ALTER TABLE employees ADD COLUMN code_of_conduct_signed BOOLEAN;
ALTER TABLE employees ADD COLUMN ethics_training_date DATE;
ALTER TABLE employees ADD COLUMN compliance_audit_date DATE;
ALTER TABLE employees ADD COLUMN key_card_access_expiration DATE;
ALTER TABLE employees ADD COLUMN remote_vpn_access_enabled BOOLEAN;
ALTER TABLE employees ADD COLUMN mfa_enabled BOOLEAN;
ALTER TABLE employees ADD COLUMN secondary_email VARCHAR(255);
ALTER TABLE employees ADD COLUMN emergency_contact_email VARCHAR(255);
ALTER TABLE employees ADD COLUMN personal_email VARCHAR(255);
ALTER TABLE employees ADD COLUMN mailing_address_street VARCHAR(255);
ALTER TABLE employees ADD COLUMN mailing_address_city VARCHAR(100);
ALTER TABLE employees ADD COLUMN mailing_address_state VARCHAR(50);
ALTER TABLE employees ADD COLUMN mailing_address_zip VARCHAR(20);
ALTER TABLE employees ADD COLUMN mailing_address_country VARCHAR(100);
ALTER TABLE employees ADD COLUMN local_tax_jurisdiction VARCHAR(100);
ALTER TABLE employees ADD COLUMN state_tax_withholding_rate NUMERIC(5, 2);
ALTER TABLE employees ADD COLUMN federal_tax_withholding_status VARCHAR(50);
ALTER TABLE employees ADD COLUMN social_security_number_mask VARCHAR(20);
ALTER TABLE employees ADD COLUMN bank_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN bank_routing_number VARCHAR(50);
ALTER TABLE employees ADD COLUMN bank_account_number_mask VARCHAR(50);
ALTER TABLE employees ADD COLUMN pay_frequency VARCHAR(50);
ALTER TABLE employees ADD COLUMN hourly_rate_if_applicable NUMERIC(12, 2);
ALTER TABLE employees ADD COLUMN overtime_eligible BOOLEAN;
ALTER TABLE employees ADD COLUMN max_overtime_hours_per_week INT;
ALTER TABLE employees ADD COLUMN cost_center_code VARCHAR(50);
ALTER TABLE employees ADD COLUMN supervisor_id INT;
ALTER TABLE employees ADD COLUMN business_unit_id INT;
ALTER TABLE employees ADD COLUMN organization_level_tier INT;
ALTER TABLE employees ADD COLUMN performance_rating_history TEXT;
ALTER TABLE employees ADD COLUMN disciplinary_record_summary TEXT