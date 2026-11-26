DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS employee_details;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS data_analyst_user;
DROP USER IF EXISTS hr_manager_user;

CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    dept_name VARCHAR(255) NOT NULL,
    location_code VARCHAR(50),
    budget_allocation NUMERIC(15, 2),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    manager_name VARCHAR(255),
    is_active BOOLEAN DEFAULT TRUE,
    priority_level INTEGER
);

CREATE TABLE employees (
    emp_id INTEGER PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE,
    hire_date DATE,
    dept_id INTEGER,
    salary_grade INTEGER,
    job_title VARCHAR(150),
    status VARCHAR(50),
    years_of_service INTEGER,
    performance_score FLOAT,
    contact_number VARCHAR(20)
);

CREATE TABLE employee_details (
    detail_id INTEGER PRIMARY KEY,
    emp_id INTEGER REFERENCES employees(emp_id),
    address_line1 VARCHAR(255),
    city VARCHAR(100),
    state VARCHAR(100),
    postal_code VARCHAR(20),
    emergency_contact VARCHAR(100),
    blood_type VARCHAR(5),
    notes TEXT,
    last_review_date DATE,
    next_review_date DATE
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    budget NUMERIC(15, 2),
    client_name VARCHAR(255),
    status VARCHAR(50),
    complexity_index FLOAT,
    is_confidential BOOLEAN DEFAULT FALSE,
    assigned_region VARCHAR(100)
);

CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    emp_id INTEGER REFERENCES employees(emp_id),
    project_id INTEGER REFERENCES projects(project_id),
    role_description VARCHAR(255),
    hours_allocated INTEGER,
    start_date DATE,
    is_lead BOOLEAN DEFAULT FALSE,
    contribution_percentage FLOAT
);

CREATE USER data_analyst_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER hr_manager_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT ON departments TO data_analyst_user;
GRANT SELECT ON employees TO data_analyst_user;
GRANT SELECT ON projects TO data_analyst_user;
GRANT SELECT ON project_assignments TO data_analyst_user;

GRANT SELECT, INSERT, UPDATE ON employees TO hr_manager_user;
GRANT SELECT, INSERT, UPDATE ON employee_details TO hr_manager_user;
GRANT SELECT ON departments TO hr_manager_user;

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN birth_date DATE;
ALTER TABLE employees ADD COLUMN nationality VARCHAR(50);
ALTER TABLE employees ADD COLUMN work_shift VARCHAR(20);
ALTER TABLE employees ADD COLUMN has_security_clearance BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN last_login TIMESTAMP WITH TIME ZONE;
ALTER TABLE employees ADD COLUMN ip_address VARCHAR(45);
ALTER TABLE employees ADD COLUMN internal_rank INTEGER;
ALTER TABLE employees ADD COLUMN favorite_color VARCHAR(20);
ALTER TABLE employees ADD COLUMN office_building VARCHAR(50);
ALTER TABLE employees ADD COLUMN desk_number VARCHAR(10);
ALTER TABLE employees ADD COLUMN remote_allowed BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN subscription_status VARCHAR(20);
ALTER TABLE employees ADD COLUMN payroll_id VARCHAR(50);
ALTER TABLE employees ADD COLUMN tax_residency VARCHAR(50);
ALTER TABLE employees ADD COLUMN visa_status VARCHAR(50);
ALTER TABLE employees ADD COLUMN education_level VARCHAR(100);
ALTER TABLE employees ADD COLUMN certifications TEXT;
ALTER TABLE employees ADD COLUMN language_spoken VARCHAR(100);
ALTER TABLE employees ADD COLUMN blood_donor_status BOOLEAN;
ALTER TABLE employees ADD COLUMN emergency_contact_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN emergency_contact_phone VARCHAR(20);
ALTER TABLE employees ADD COLUMN marital_status VARCHAR(20);
ALTER TABLE employees ADD COLUMN number_of_dependents INTEGER;
ALTER TABLE employees ADD COLUMN house_number VARCHAR(10);
ALTER TABLE employees ADD COLUMN street_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN city_district VARCHAR(100);
ALTER TABLE employees ADD COLUMN region_code VARCHAR(20);
ALTER TABLE employees ADD COLUMN country_code VARCHAR(5);
ALTER TABLE employees ADD COLUMN membership_id VARCHAR(50);
ALTER TABLE employees ADD COLUMN project_lead_count INTEGER;
ALTER TABLE employees ADD COLUMN annual_leave_days INTEGER;
ALTER TABLE employees ADD COLUMN sick_leave_days INTEGER;
ALTER TABLE employees ADD COLUMN previous_employer VARCHAR(100);
ALTER TABLE employees ADD COLUMN years_experience_total INTEGER;
ALTER TABLE employees ADD COLUMN skill_set_primary TEXT;
ALTER TABLE employees ADD COLUMN skill_set_secondary TEXT;
ALTER TABLE employees ADD COLUMN software_proficiency TEXT;
ALTER TABLE employees ADD COLUMN hardware_preferences TEXT;
ALTER TABLE employees ADD COLUMN dietary_restrictions TEXT;
ALTER TABLE employees ADD COLUMN travel_preference VARCHAR(50);
ALTER TABLE employees ADD COLUMN relocation_willingness BOOLEAN;
ALTER TABLE employees ADD COLUMN pension_fund_code VARCHAR(50);
ALTER TABLE employees ADD COLUMN bank_account_iban VARCHAR(50);
ALTER TABLE employees ADD COLUMN bank_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN swift_code VARCHAR(20);
ALTER TABLE employees ADD COLUMN insurance_provider VARCHAR(100);
ALTER TABLE employees ADD COLUMN policy_number VARCHAR(50);
ALTER TABLE employees ADD COLUMN badge_access_id VARCHAR(50);
ALTER TABLE employees ADD COLUMN parking_spot_id VARCHAR(20);
ALTER TABLE employees ADD COLUMN locker_id VARCHAR(20);
ALTER TABLE employees ADD COLUMN fleet_vehicle_id VARCHAR(20);
ALTER TABLE employees ADD COLUMN security_badge_type VARCHAR(20);
ALTER TABLE employees ADD COLUMN access_card_serial VARCHAR(50);
ALTER TABLE employees ADD COLUMN termination_date DATE;
ALTER TABLE employees ADD COLUMN exit_reason TEXT;
ALTER TABLE employees ADD COLUMN rehire_eligibility BOOLEAN;
ALTER TABLE employees ADD COLUMN last_promotion_date DATE;
ALTER TABLE employees ADD COLUMN career_path_trajectory VARCHAR(100);
ALTER TABLE employees ADD COLUMN mentor_assigned_id INTEGER;
ALTER TABLE employees ADD COLUMN mentee_assigned_id INTEGER;
ALTER TABLE employees ADD COLUMN total_bonus_earned NUMERIC(15, 2);
ALTER TABLE employees ADD COLUMN performance_multiplier FLOAT;
ALTER TABLE employees ADD COLUMN overtime_eligible BOOLEAN;
ALTER TABLE employees ADD COLUMN social_security_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN passport_number VARCHAR(50);
ALTER TABLE employees ADD COLUMN license_number VARCHAR(50);
ALTER TABLE employees ADD COLUMN union_membership_id VARCHAR(50);
ALTER TABLE employees ADD COLUMN contract_type VARCHAR(50);
ALTER TABLE employees ADD COLUMN probation_end_date DATE;
ALTER TABLE employees ADD COLUMN security_clearance_level INTEGER;
ALTER TABLE employees ADD COLUMN ip_restriction_mask VARCHAR(50);
ALTER TABLE employees ADD COLUMN mfa_enabled BOOLEAN DEFAULT TRUE;
ALTER TABLE employees ADD COLUMN password_expiry_date DATE;
ALTER TABLE employees ADD COLUMN bio_data_hash TEXT;
ALTER TABLE employees ADD COLUMN facial_recognition_id VARCHAR(100);
ALTER TABLE employees ADD COLUMN fingerprints_stored BOOLEAN;
ALTER TABLE employees ADD COLUMN background_check_status VARCHAR(50);
ALTER TABLE employees ADD COLUMN drug_test_date DATE;
ALTER TABLE employees ADD COLUMN medical_clearance_date DATE;
ALTER TABLE employees ADD COLUMN emergency_evacuation_zone VARCHAR(10);
ALTER TABLE employees ADD COLUMN training_status_overall VARCHAR(50);
ALTER TABLE employees ADD COLUMN ethics_compliance_verified BOOLEAN;
ALTER TABLE employees ADD COLUMN handbook_acknowledgment_date DATE;
ALTER TABLE employees ADD COLUMN nda_signed_date DATE;
ALTER TABLE employees ADD COLUMN ip_assignment_signed BOOLEAN;
ALTER TABLE employees ADD COLUMN intellectual_property_rights_clauses BOOLEAN;
ALTER TABLE employees ADD COLUMN conflict_of_interest_declaration BOOLEAN;
ALTER TABLE employees ADD COLUMN gift_policy_acknowledgment BOOLEAN;
ALTER TABLE employees ADD COLUMN travel_policy_agreement BOOLEAN;
ALTER TABLE employees ADD COLUMN social_media_policy_agreement BOOLEAN;
ALTER TABLE employees ADD COLUMN cybersecurity_training_completed BOOLEAN;
ALTER TABLE employees ADD COLUMN data_privacy_training_date DATE;
ALTER TABLE employees ADD COLUMN anti_harassment_training_completed BOOLEAN;
ALTER TABLE employees ADD COLUMN diversity_training_session_id INTEGER;
ALTER TABLE employees ADD COLUMN leadership_development_eligible BOOLEAN;
ALTER TABLE employees ADD COLUMN internal_newsletter_subscription BOOLEAN;
ALTER TABLE employees ADD COLUMN volunteer_hours_total INTEGER;
ALTER TABLE employees ADD COLUMN club_memberships TEXT;
ALTER TABLE employees ADD COLUMN hobby_interests TEXT;
ALTER TABLE employees ADD COLUMN office_equipment_assigned TEXT;
ALTER TABLE employees ADD COLUMN laptop_serial_number VARCHAR(50);
ALTER TABLE employees ADD COLUMN mobile_phone_assigned BOOLEAN;
ALTER TABLE employees ADD COLUMN monitor_count INTEGER;
ALTER TABLE employees ADD COLUMN printer_access_id VARCHAR(20);
ALTER TABLE employees ADD COLUMN vpn_access_granted BOOLEAN;
ALTER TABLE employees ADD COLUMN cloud_resource_quotas INTEGER;
ALTER TABLE employees ADD COLUMN server_room_access BOOLEAN;
ALTER TABLE employees ADD COLUMN archival_access_level VARCHAR(20);
ALTER TABLE employees ADD COLUMN master_key_id VARCHAR(20);
ALTER TABLE employees ADD COLUMN parking_zone_access VARCHAR(20);
ALTER TABLE employees ADD COLUMN shuttle_service_usage BOOLEAN;
ALTER TABLE employees ADD COLUMN cafeteria_meal_plan_active BOOLEAN;
ALTER TABLE employees ADD COLUMN wellness_program_enrolled BOOLEAN;
ALTER TABLE employees ADD COLUMN fitness_center_access_granted BOOLEAN;
ALTER TABLE employees ADD COLUMN child_care_support_eligible BOOLEAN;
ALTER TABLE employees ADD COLUMN parental_leave_status VARCHAR(50);
ALTER TABLE employees ADD COLUMN sabbatical_balance_months INTEGER;
ALTER TABLE employees ADD COLUMN awards_received_text TEXT;
ALTER TABLE employees ADD COLUMN commendation_count INTEGER;
ALTER TABLE employees ADD COLUMN formal_disciplinary_records_count INTEGER