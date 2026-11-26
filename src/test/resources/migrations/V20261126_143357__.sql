DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS data_analyst;

CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    location VARCHAR(100),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    emp_id INTEGER PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    hire_date DATE NOT NULL,
    salary INTEGER,
    dept_id INTEGER REFERENCES departments(dept_id),
    status VARCHAR(20)
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(150) NOT NULL,
    start_date DATE,
    end_date DATE,
    dept_id INTEGER REFERENCES departments(dept_id),
    priority INTEGER DEFAULT 1
);

CREATE TABLE project_members (
    member_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    emp_id INTEGER REFERENCES employees(emp_id),
    role VARCHAR(50),
    joined_date DATE
);

CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_name VARCHAR(200) NOT NULL,
    assigned_to INTEGER REFERENCES employees(emp_id),
    due_date TIMESTAMP,
    is_completed BOOLEAN DEFAULT FALSE
);

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER data_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON departments TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_members TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO project_manager;

GRANT SELECT ON departments TO data_analyst;
GRANT SELECT ON employees TO data_analyst;
GRANT SELECT ON projects TO data_analyst;
GRANT SELECT ON project_members TO data_analyst;
GRANT SELECT ON project_tasks TO data_analyst;

INSERT INTO departments VALUES (1, 'Engineering', 'Building A', 500000.00, CURRENT_TIMESTAMP);
INSERT INTO departments VALUES (2, 'Marketing', 'Building B', 250000.00, CURRENT_TIMESTAMP);
INSERT INTO employees VALUES (101, 'Alice', 'Smith', 'alice@company.com', '2020-01-15', 85000, 1, 'Active');
INSERT INTO employees VALUES (102, 'Bob', 'Jones', 'bob@company.com', '2021-03-22', 72000, 1, 'Active');
INSERT INTO employees VALUES (103, 'Charlie', 'Brown', 'charlie@company.com', '2019-11-05', 65000, 2, 'Active');
INSERT INTO projects VALUES (501, 'Cloud Migration', '2023-01-01', '2023-12-31', 1, 3);
INSERT INTO projects VALUES (502, 'Brand Overhaul', '2023-06-01', '2024-06-01', 2, 2);
INSERT INTO project_members VALUES (1001, 501, 101, 'Lead', '2023-01-05');
INSERT INTO project_members VALUES (1002, 501, 102, 'Developer', '2023-02-10');
INSERT INTO project_tasks VALUES (2001, 501, 'Setup AWS environment', 101, '2023-02-01 17:00:00', TRUE);
INSERT INTO project_tasks VALUES (2002, 501, 'Migrate databases', 102, '2023-05-01 17:00:00', FALSE);
INSERT INTO project_tasks VALUES (2003, 502, 'Market research', 103, '2023-07-01 17:00:00', FALSE);

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(50);
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN address TEXT;
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(100);
ALTER TABLE employees ADD COLUMN passport_number VARCHAR(50);
ALTER TABLE employees ADD COLUMN office_room VARCHAR(20);
ALTER TABLE employees ADD COLUMN vacation_days INTEGER DEFAULT 20;
ALTER TABLE employees ADD COLUMN sick_days INTEGER DEFAULT 10;
ALTER TABLE employees ADD COLUMN remote_work_eligibility BOOLEAN DEFAULT TRUE;
ALTER TABLE employees ADD COLUMN preferred_language VARCHAR(20) DEFAULT 'en';
ALTER TABLE employees ADD COLUMN last_review_date DATE;
ALTER TABLE employees ADD COLUMN performance_rating INTEGER;
ALTER TABLE employees ADD COLUMN direct_manager_id INTEGER;
ALTER TABLE employees ADD COLUMN social_security_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN blood_type VARCHAR(5);
ALTER TABLE employees ADD COLUMN marital_status VARCHAR(20);
ALTER TABLE employees ADD COLUMN nationality VARCHAR(50);
ALTER TABLE employees ADD COLUMN tax_id VARCHAR(50);
ALTER TABLE employees ADD COLUMN bank_account_number VARCHAR(50);
ALTER TABLE employees ADD COLUMN emergency_phone VARCHAR(20);
ALTER TABLE employees ADD COLUMN personal_email VARCHAR(100);
ALTER TABLE employees ADD COLUMN linkedin_url TEXT;
ALTER TABLE employees ADD COLUMN github_url TEXT;
ALTER TABLE employees ADD COLUMN university_degree VARCHAR(100);
ALTER TABLE employees ADD COLUMN graduation_year INTEGER;
ALTER TABLE employees ADD COLUMN skills TEXT;
ALTER TABLE employees ADD COLUMN hobbies TEXT;
ALTER TABLE employees ADD COLUMN certifications TEXT;
ALTER TABLE employees ADD COLUMN volunteer_work TEXT;
ALTER TABLE employees ADD COLUMN previous_employer VARCHAR(100);
ALTER TABLE employees ADD COLUMN years_of_experience INTEGER;
ALTER TABLE employees ADD COLUMN retirement_plan_contribution NUMERIC(5,2);
ALTER TABLE employees ADD COLUMN health_insurance_plan VARCHAR(50);
ALTER TABLE employees ADD COLUMN life_insurance_amount NUMERIC(15,2);
ALTER TABLE employees ADD COLUMN parking_spot_number VARCHAR(10);
ALTER TABLE employees ADD COLUMN laptop_serial_number VARCHAR(50);
ALTER TABLE employees ADD COLUMN mobile_phone_serial VARCHAR(50);
ALTER TABLE employees ADD COLUMN desk_location VARCHAR(50);
ALTER TABLE employees ADD COLUMN access_card_id VARCHAR(50);
ALTER TABLE employees ADD COLUMN security_clearance_level VARCHAR(20);
ALTER TABLE employees ADD COLUMN union_member BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN contract_type VARCHAR(20);
ALTER TABLE employees ADD COLUMN notice_period_months INTEGER DEFAULT 1;
ALTER TABLE employees ADD COLUMN overtime_eligible BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN bonus_percentage NUMERIC(5,2);
ALTER TABLE employees ADD COLUMN stock_options_granted INTEGER;
ALTER TABLE employees ADD COLUMN mentor_assigned_id INTEGER;
ALTER TABLE employees ADD COLUMN probation_end_date DATE;
ALTER TABLE employees ADD COLUMN office_building VARCHAR(20);
ALTER TABLE employees ADD COLUMN primary_project_id INTEGER;
ALTER TABLE employees ADD COLUMN secondary_project_id INTEGER;
ALTER TABLE employees ADD COLUMN dietary_restrictions TEXT;
ALTER TABLE employees ADD COLUMN shoe_size INTEGER;
ALTER TABLE employees ADD COLUMN clothing_size VARCHAR(5);
ALTER TABLE employees ADD COLUMN eyeglass_prescription_date DATE;
ALTER TABLE employees ADD COLUMN favorite_color VARCHAR(20);
ALTER TABLE employees ADD COLUMN commute_method VARCHAR(50);
ALTER TABLE employees ADD COLUMN driving_license_number VARCHAR(50);
ALTER TABLE employees ADD COLUMN membership_id VARCHAR(50);
ALTER TABLE employees ADD COLUMN library_card_number VARCHAR(50);
ALTER TABLE employees ADD COLUMN gym_membership_number VARCHAR(50);
ALTER TABLE employees ADD COLUMN emergency_contact_relationship VARCHAR(50);
ALTER TABLE employees ADD COLUMN spouse_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN number_of_children INTEGER;
ALTER TABLE employees ADD COLUMN pets_info TEXT;
ALTER TABLE employees ADD COLUMN house_type VARCHAR(50);
ALTER TABLE employees ADD COLUMN car_model VARCHAR(50);
ALTER TABLE employees ADD COLUMN car_color VARCHAR(50);
ALTER TABLE employees ADD COLUMN registration_plate VARCHAR(20);
ALTER TABLE employees ADD COLUMN insurance_provider VARCHAR(100);
ALTER TABLE employees ADD COLUMN utility_provider VARCHAR(100);
ALTER TABLE employees ADD COLUMN internet_provider VARCHAR(100);
ALTER TABLE employees ADD COLUMN alarm_code VARCHAR(10);
ALTER TABLE employees ADD COLUMN safe_combination VARCHAR(10);
ALTER TABLE employees ADD COLUMN locker_number VARCHAR(10);
ALTER TABLE employees ADD COLUMN locker_combination VARCHAR(10);
ALTER TABLE employees ADD COLUMN office_key_number VARCHAR(10);
ALTER TABLE employees ADD COLUMN badge_color VARCHAR(20);
ALTER TABLE employees ADD COLUMN photo_filename VARCHAR(100);
ALTER TABLE employees ADD COLUMN signature_filename VARCHAR(100);
ALTER TABLE employees ADD COLUMN cv_filename VARCHAR(100);
ALTER TABLE employees ADD COLUMN background_check_date DATE;
ALTER TABLE employees ADD COLUMN drug_test_date DATE;
ALTER TABLE employees ADD COLUMN orientation_date DATE;
ALTER TABLE employees ADD COLUMN exit_interview_date DATE;
ALTER TABLE employees ADD COLUMN resignation_letter_date DATE;
ALTER TABLE employees ADD COLUMN severance_amount NUMERIC(15,2);
ALTER TABLE employees ADD COLUMN final_paycheck_date DATE;
ALTER TABLE employees ADD COLUMN company_car_issued BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN company_phone_issued BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN company_laptop_issued BOOLEAN DEFAULT TRUE;
ALTER TABLE employees ADD COLUMN remote_access_enabled BOOLEAN DEFAULT TRUE;
ALTER TABLE employees ADD COLUMN vpn_account_created BOOLEAN DEFAULT TRUE;
ALTER TABLE employees ADD COLUMN email_account_created BOOLEAN DEFAULT TRUE;
ALTER TABLE employees ADD COLUMN training_completed_date DATE;
ALTER TABLE employees ADD COLUMN newsletter_subscription BOOLEAN DEFAULT TRUE;
ALTER TABLE employees ADD COLUMN social_media_opt_in BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN project_access_level VARCHAR(20);