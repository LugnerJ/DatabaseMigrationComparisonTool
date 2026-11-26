DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS employee_performance;
DROP TABLE IF EXISTS employee_records;
DROP TABLE IF EXISTS company_departments;
DROP USER IF EXISTS hr_admin;
DROP USER IF EXISTS project_manager;

CREATE USER hr_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE company_departments (
    department_id SERIAL PRIMARY KEY,
    department_name VARCHAR(100) NOT NULL,
    office_location VARCHAR(100),
    budget_allocation NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    last_audit_date DATE,
    department_head_email VARCHAR(255)
);

CREATE TABLE employee_records (
    employee_id SERIAL PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email_address VARCHAR(255) UNIQUE NOT NULL,
    department_id INT REFERENCES company_departments(department_id),
    hire_date DATE NOT NULL,
    job_title VARCHAR(100),
    salary_level INT,
    is_active BOOLEAN DEFAULT TRUE,
    emergency_contact_phone VARCHAR(20)
);

CREATE TABLE employee_performance (
    review_id SERIAL PRIMARY KEY,
    employee_id INT REFERENCES employee_records(employee_id),
    review_period_start DATE NOT NULL,
    review_period_end DATE NOT NULL,
    rating_score INT,
    supervisor_notes TEXT,
    completed_by_manager_id INT,
    finalized_timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    employee_id INT REFERENCES employee_records(employee_id),
    project_code VARCHAR(20) NOT NULL,
    assignment_start_date DATE NOT NULL,
    assignment_end_date DATE,
    allocation_percentage INT,
    task_priority_level VARCHAR(20),
    is_billable BOOLEAN DEFAULT TRUE
);

INSERT INTO company_departments (department_name, office_location, budget_allocation) VALUES ('Engineering', 'New York', 5000000.00);
INSERT INTO company_departments (department_name, office_location, budget_allocation) VALUES ('Human Resources', 'Chicago', 1200000.00);
INSERT INTO company_departments (department_name, office_location, budget_allocation) VALUES ('Finance', 'San Francisco', 3500000.00);
INSERT INTO company_departments (department_name, office_location, budget_allocation) VALUES ('Marketing', 'Austin', 2200000.00);
INSERT INTO company_departments (department_name, office_location, budget_allocation) VALUES ('Operations', 'Seattle', 4100000.00);

INSERT INTO employee_records (first_name, last_name, email_address, department_id, hire_date, job_title) VALUES ('Alice', 'Smith', 'alice.smith@corp.com', 1, '2020-01-15', 'Senior Engineer');
INSERT INTO employee_records (first_name, last_name, email_address, department_id, hire_date, job_title) VALUES ('Bob', 'Johnson', 'bob.johnson@corp.com', 2, '2019-03-22', 'HR Manager');
INSERT INTO employee_records (first_name, last_name, email_address, department_id, hire_date, job_title) VALUES ('Charlie', 'Davis', 'charlie.davis@corp.com', 3, '2021-06-10', 'Financial Analyst');
INSERT INTO employee_records (first_name, last_name, email_address, department_id, hire_date, job_title) VALUES ('Diana', 'Evans', 'diana.evans@corp.com', 1, '2022-02-28', 'Junior Developer');
INSERT INTO employee_records (first_name, last_name, email_address, department_id, hire_date, job_title) VALUES ('Evan', 'White', 'evan.white@corp.com', 4, '2018-11-05', 'Marketing Lead');

GRANT SELECT, INSERT, UPDATE ON company_departments TO hr_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON employee_records TO hr_admin;
GRANT SELECT ON employee_performance TO hr_admin;
GRANT SELECT, INSERT ON project_assignments TO project_manager;
GRANT SELECT ON employee_records TO project_manager;

ALTER TABLE employee_records ADD COLUMN middle_name VARCHAR(50);
ALTER TABLE employee_records ADD COLUMN tax_id VARCHAR(20);
ALTER TABLE employee_records ADD COLUMN home_address VARCHAR(255);
ALTER TABLE employee_records ADD COLUMN bank_account_number VARCHAR(30);
ALTER TABLE employee_records ADD COLUMN emergency_contact_name VARCHAR(100);
ALTER TABLE employee_records ADD COLUMN spouse_name VARCHAR(100);
ALTER TABLE employee_records ADD COLUMN number_of_dependents INT;
ALTER TABLE employee_records ADD COLUMN education_level VARCHAR(50);
ALTER TABLE employee_records ADD COLUMN blood_type VARCHAR(5);
ALTER TABLE employee_records ADD COLUMN personal_email VARCHAR(255);
ALTER TABLE employee_records ADD COLUMN social_security_number VARCHAR(15);
ALTER TABLE employee_records ADD COLUMN driving_license_number VARCHAR(30);
ALTER TABLE employee_records ADD COLUMN passport_number VARCHAR(30);
ALTER TABLE employee_records ADD COLUMN visa_status VARCHAR(50);
ALTER TABLE employee_records ADD COLUMN work_permit_expiry DATE;
ALTER TABLE employee_records ADD COLUMN military_service_years INT;
ALTER TABLE employee_records ADD COLUMN language_skills TEXT;
ALTER TABLE employee_records ADD COLUMN awards_received TEXT;
ALTER TABLE employee_records ADD COLUMN professional_certifications TEXT;
ALTER TABLE employee_records ADD COLUMN current_project_status VARCHAR(50);
ALTER TABLE employee_records ADD COLUMN office_building_code VARCHAR(10);
ALTER TABLE employee_records ADD COLUMN cubicle_number VARCHAR(10);
ALTER TABLE employee_records ADD COLUMN parking_spot_number VARCHAR(10);
ALTER TABLE employee_records ADD COLUMN security_clearance_level VARCHAR(20);
ALTER TABLE employee_records ADD COLUMN primary_skill_tag VARCHAR(50);
ALTER TABLE employee_records ADD COLUMN secondary_skill_tag VARCHAR(50);
ALTER TABLE employee_records ADD COLUMN tertiary_skill_tag VARCHAR(50);
ALTER TABLE employee_records ADD COLUMN years_of_experience INT;
ALTER TABLE employee_records ADD COLUMN base_annual_salary NUMERIC(15, 2);
ALTER TABLE employee_records ADD COLUMN hourly_rate NUMERIC(10, 2);
ALTER TABLE employee_records ADD COLUMN pension_fund_id VARCHAR(50);
ALTER TABLE employee_records ADD COLUMN health_insurance_plan VARCHAR(50);
ALTER TABLE employee_records ADD COLUMN vision_insurance_plan VARCHAR(50);
ALTER TABLE employee_records ADD COLUMN dental_insurance_plan VARCHAR(50);
ALTER TABLE employee_records ADD COLUMN life_insurance_coverage NUMERIC(15, 2);
ALTER TABLE employee_records ADD COLUMN preferred_vacation_month INT;
ALTER TABLE employee_records ADD COLUMN remote_work_days_per_week INT;
ALTER TABLE employee_records ADD COLUMN laptop_serial_number VARCHAR(50);
ALTER TABLE employee_records ADD COLUMN mobile_phone_number VARCHAR(20);
ALTER TABLE employee_records ADD COLUMN company_car_plate VARCHAR(20);
ALTER TABLE employee_records ADD COLUMN union_member_status BOOLEAN;
ALTER TABLE employee_records ADD COLUMN uniform_size VARCHAR(10);
ALTER TABLE employee_records ADD COLUMN shoe_size VARCHAR(10);
ALTER TABLE employee_records ADD COLUMN food_allergies TEXT;
ALTER TABLE employee_records ADD COLUMN emergency_contact_relation VARCHAR(50);
ALTER TABLE employee_records ADD COLUMN secondary_emergency_contact VARCHAR(100);
ALTER TABLE employee_records ADD COLUMN internal_messenger_id VARCHAR(50);
ALTER TABLE employee_records ADD COLUMN previous_employer VARCHAR(100);
ALTER TABLE employee_records ADD COLUMN reference_name VARCHAR(100);
ALTER TABLE employee_records ADD COLUMN reference_contact VARCHAR(50);
ALTER TABLE employee_records ADD COLUMN signed_nda BOOLEAN;
ALTER TABLE employee_records ADD COLUMN signed_code_of_conduct BOOLEAN;
ALTER TABLE employee_records ADD COLUMN biometric_id_reference VARCHAR(100);
ALTER TABLE employee_records ADD COLUMN office_key_id VARCHAR(50);
ALTER TABLE employee_records ADD COLUMN locker_id VARCHAR(20);
ALTER TABLE employee_records ADD COLUMN library_card_id VARCHAR(50);
ALTER TABLE employee_records ADD COLUMN corporate_credit_card_limit NUMERIC(10, 2);
ALTER TABLE employee_records ADD COLUMN fitness_membership_id VARCHAR(50);
ALTER TABLE employee_records ADD COLUMN corporate_email_signature TEXT;
ALTER TABLE employee_records ADD COLUMN work_from_home_setup_allowance NUMERIC(10, 2);
ALTER TABLE employee_records ADD COLUMN sabbatical_balance_days INT;
ALTER TABLE employee_records ADD COLUMN bonus_tier VARCHAR(20);
ALTER TABLE employee_records ADD COLUMN is_exempt_from_overtime BOOLEAN;
ALTER TABLE employee_records ADD COLUMN stock_options_granted INT;
ALTER TABLE employee_records ADD COLUMN vesting_start_date DATE;
ALTER TABLE employee_records ADD COLUMN total_vesting_months INT;
ALTER TABLE employee_records ADD COLUMN manager_employee_id INT;
ALTER TABLE employee_records ADD COLUMN office_floor_number INT;
ALTER TABLE employee_records ADD COLUMN entry_badge_id VARCHAR(50);
ALTER TABLE employee_records ADD COLUMN last_promotion_date DATE;
ALTER TABLE employee_records ADD COLUMN performance_rating_history TEXT;
ALTER TABLE employee_records ADD COLUMN disciplinary_record_summary TEXT;
ALTER TABLE employee_records ADD COLUMN training_hours_completed INT;
ALTER TABLE employee_records ADD COLUMN certifications_expiry_date DATE;
ALTER TABLE employee_records ADD COLUMN last_security_training_date DATE;
ALTER TABLE employee_records ADD COLUMN preferred_pronouns VARCHAR(20);
ALTER TABLE employee_records ADD COLUMN date_of_birth DATE;
ALTER TABLE employee_records ADD COLUMN marital_status VARCHAR(20);
ALTER TABLE employee_records ADD COLUMN nationality VARCHAR(50);
ALTER TABLE employee_records ADD COLUMN religion VARCHAR(50);
ALTER TABLE employee_records ADD COLUMN veteran_status BOOLEAN;
ALTER TABLE employee_records ADD COLUMN disability_status BOOLEAN;
ALTER TABLE employee_records ADD COLUMN gender VARCHAR(20);
ALTER TABLE employee_records ADD COLUMN ethnic_group VARCHAR(50);
ALTER TABLE employee_records ADD COLUMN height_cm INT;
ALTER TABLE employee_records ADD COLUMN weight_kg INT;
ALTER TABLE employee_records ADD COLUMN has_drivers_license BOOLEAN;
ALTER TABLE employee_records ADD COLUMN eye_color VARCHAR(20);
ALTER TABLE employee_records ADD COLUMN hair_color VARCHAR(20);
ALTER TABLE employee_records ADD COLUMN smoker_status BOOLEAN;
ALTER TABLE employee_records ADD COLUMN vaccination_status VARCHAR(50);
ALTER TABLE employee_records ADD COLUMN last_medical_checkup_date DATE;
ALTER TABLE employee_records ADD COLUMN preferred_language VARCHAR(20);
ALTER TABLE employee_records ADD COLUMN hobby_list TEXT;
ALTER TABLE employee_records ADD COLUMN travel_preference VARCHAR(50);
ALTER TABLE employee_records ADD COLUMN room_preference VARCHAR(50);
ALTER TABLE employee_records ADD COLUMN meal_preference VARCHAR(50);
ALTER TABLE employee_records ADD COLUMN preferred_commute_method VARCHAR(50);
ALTER TABLE employee_records ADD COLUMN office_access_hours VARCHAR(50);
ALTER TABLE employee_records ADD COLUMN desk_ergonomic_assessment_date DATE;
ALTER TABLE employee_records ADD COLUMN computer_setup_type VARCHAR(50)