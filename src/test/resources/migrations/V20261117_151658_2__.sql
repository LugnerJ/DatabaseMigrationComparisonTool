DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS project_metadata;
DROP TABLE IF EXISTS logs_archive;
DROP ROLE IF EXISTS analyst_user;
DROP ROLE IF EXISTS manager_user;

CREATE ROLE analyst_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE manager_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    dept_name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    location VARCHAR(100),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE employees (
    emp_id INTEGER PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    dept_id INTEGER REFERENCES departments(dept_id),
    email VARCHAR(255) UNIQUE,
    salary NUMERIC(15, 2),
    hire_date DATE,
    performance_rating INTEGER,
    job_title VARCHAR(100)
);

CREATE TABLE project_metadata (
    project_id INTEGER PRIMARY KEY,
    project_code VARCHAR(50),
    phase_level INTEGER,
    priority_score INTEGER,
    estimated_days INTEGER,
    start_date DATE
);

CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    emp_id INTEGER REFERENCES employees(emp_id),
    project_id INTEGER REFERENCES project_metadata(project_id),
    role_description TEXT,
    allocated_percentage INTEGER,
    assigned_date DATE DEFAULT CURRENT_DATE
);

CREATE TABLE logs_archive (
    log_id SERIAL PRIMARY KEY,
    entity_type VARCHAR(50),
    entity_id INTEGER,
    action_type VARCHAR(50),
    recorded_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    details TEXT
);

INSERT INTO departments VALUES (1, 'Engineering', 500000.00, 'North Wing', CURRENT_TIMESTAMP, TRUE);
INSERT INTO departments VALUES (2, 'Marketing', 250000.00, 'South Wing', CURRENT_TIMESTAMP, TRUE);
INSERT INTO departments VALUES (3, 'HR', 150000.00, 'West Wing', CURRENT_TIMESTAMP, TRUE);

INSERT INTO employees VALUES (101, 'Alice', 'Smith', 1, 'alice.s@corp.com', 85000.00, '2020-01-15', 5, 'Senior Engineer');
INSERT INTO employees VALUES (102, 'Bob', 'Jones', 1, 'bob.j@corp.com', 95000.00, '2019-05-20', 4, 'Lead Architect');
INSERT INTO employees VALUES (103, 'Charlie', 'Brown', 2, 'charlie.b@corp.com', 60000.00, '2021-03-10', 3, 'Specialist');

INSERT INTO project_metadata VALUES (5001, 'PRJ-ALPHA', 1, 10, 30, '2023-01-01');
INSERT INTO project_metadata VALUES (5002, 'PRJ-BETA', 2, 8, 45, '2023-02-15');

INSERT INTO project_assignments VALUES (1, 101, 5001, 'Backend Dev', 100, '2023-01-05');
INSERT INTO project_assignments VALUES (2, 102, 5001, 'Lead Dev', 100, '2023-01-05');
INSERT INTO project_assignments VALUES (3, 103, 5002, 'Researcher', 50, '2023-02-20');

GRANT SELECT ON ALL TABLES IN SCHEMA public TO analyst_user;
GRANT SELECT, INSERT, UPDATE ON employees TO manager_user;
GRANT SELECT, INSERT, UPDATE ON departments TO manager_user;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO manager_user;

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN office_building VARCHAR(50);
ALTER TABLE employees ADD COLUMN emergency_contact_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN emergency_contact_phone VARCHAR(20);
ALTER TABLE employees ADD COLUMN clearance_level INTEGER;
ALTER TABLE employees ADD COLUMN remote_work_status BOOLEAN;
ALTER TABLE employees ADD COLUMN language_preference VARCHAR(20);
ALTER TABLE employees ADD COLUMN blood_type VARCHAR(5);
ALTER TABLE employees ADD COLUMN marital_status VARCHAR(20);
ALTER TABLE employees ADD COLUMN social_security_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN personal_email VARCHAR(255);
ALTER TABLE employees ADD COLUMN github_username VARCHAR(100);
ALTER TABLE employees ADD COLUMN slack_username VARCHAR(100);
ALTER TABLE employees ADD COLUMN visa_status VARCHAR(50);
ALTER TABLE employees ADD COLUMN passport_number VARCHAR(50);
ALTER TABLE employees ADD COLUMN uniform_size VARCHAR(10);
ALTER TABLE employees ADD COLUMN shoe_size NUMERIC(4,1);
ALTER TABLE employees ADD COLUMN dietary_restrictions TEXT;
ALTER TABLE employees ADD COLUMN years_of_experience INTEGER;
ALTER TABLE employees ADD COLUMN primary_skill VARCHAR(100);
ALTER TABLE employees ADD COLUMN secondary_skill VARCHAR(100);
ALTER TABLE employees ADD COLUMN tertiary_skill VARCHAR(100);
ALTER TABLE employees ADD COLUMN certification_count INTEGER;
ALTER TABLE employees ADD COLUMN current_project_count INTEGER;
ALTER TABLE employees ADD COLUMN previous_company VARCHAR(100);
ALTER TABLE employees ADD COLUMN educational_degree VARCHAR(100);
ALTER TABLE employees ADD COLUMN alma_mater VARCHAR(100);
ALTER TABLE employees ADD COLUMN graduation_year INTEGER;
ALTER TABLE employees ADD COLUMN home_address TEXT;
ALTER TABLE employees ADD COLUMN city VARCHAR(100);
ALTER TABLE employees ADD COLUMN state VARCHAR(100);
ALTER TABLE employees ADD COLUMN postal_code VARCHAR(20);
ALTER TABLE employees ADD COLUMN country VARCHAR(100);
ALTER TABLE employees ADD COLUMN emergency_address TEXT;
ALTER TABLE employees ADD COLUMN medical_notes TEXT;
ALTER TABLE employees ADD COLUMN background_check_status VARCHAR(50);
ALTER TABLE employees ADD COLUMN last_review_date DATE;
ALTER TABLE employees ADD COLUMN next_review_date DATE;
ALTER TABLE employees ADD COLUMN manager_id INTEGER;
ALTER TABLE employees ADD COLUMN team_id INTEGER;
ALTER TABLE employees ADD COLUMN access_card_id VARCHAR(50);
ALTER TABLE employees ADD COLUMN parking_spot_id VARCHAR(50);
ALTER TABLE employees ADD COLUMN locker_id VARCHAR(50);
ALTER TABLE employees ADD COLUMN cubicle_id VARCHAR(50);
ALTER TABLE employees ADD COLUMN laptop_serial_number VARCHAR(100);
ALTER TABLE employees ADD COLUMN phone_serial_number VARCHAR(100);
ALTER TABLE employees ADD COLUMN tablet_serial_number VARCHAR(100);
ALTER TABLE employees ADD COLUMN monitor_count INTEGER;
ALTER TABLE employees ADD COLUMN workstation_type VARCHAR(50);
ALTER TABLE employees ADD COLUMN vpn_enabled BOOLEAN;
ALTER TABLE employees ADD COLUMN mfa_enabled BOOLEAN;
ALTER TABLE employees ADD COLUMN access_level_id INTEGER;
ALTER TABLE employees ADD COLUMN security_clearance_code VARCHAR(50);
ALTER TABLE employees ADD COLUMN training_status VARCHAR(50);
ALTER TABLE employees ADD COLUMN compliance_flag BOOLEAN;
ALTER TABLE employees ADD COLUMN audit_date DATE;
ALTER TABLE employees ADD COLUMN signature_on_file BOOLEAN;
ALTER TABLE employees ADD COLUMN contract_type VARCHAR(50);
ALTER TABLE employees ADD COLUMN salary_grade VARCHAR(10);
ALTER TABLE employees ADD COLUMN bonus_percentage NUMERIC(5,2);
ALTER TABLE employees ADD COLUMN stock_options INTEGER;
ALTER TABLE employees ADD COLUMN vacation_days_accrued NUMERIC(5,1);
ALTER TABLE employees ADD COLUMN sick_days_accrued NUMERIC(5,1);
ALTER TABLE employees ADD COLUMN personal_days_accrued NUMERIC(5,1);
ALTER TABLE employees ADD COLUMN insurance_provider VARCHAR(100);
ALTER TABLE employees ADD COLUMN retirement_plan_id VARCHAR(50);
ALTER TABLE employees ADD COLUMN life_insurance_amount NUMERIC(15,2);
ALTER TABLE employees ADD COLUMN tax_withholding_rate NUMERIC(5,2);
ALTER TABLE employees ADD COLUMN direct_deposit_routing VARCHAR(20);
ALTER TABLE employees ADD COLUMN direct_deposit_account VARCHAR(20);
ALTER TABLE employees ADD COLUMN bank_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN emergency_consent BOOLEAN;
ALTER TABLE employees ADD COLUMN data_privacy_consent BOOLEAN;
ALTER TABLE employees ADD COLUMN handbook_acknowledged BOOLEAN;
ALTER TABLE employees ADD COLUMN ethics_training_date DATE;
ALTER TABLE employees ADD COLUMN cybersecurity_training_date DATE;
ALTER TABLE employees ADD COLUMN sexual_harassment_training_date DATE;
ALTER TABLE employees ADD COLUMN diversity_training_date DATE;
ALTER TABLE employees ADD COLUMN leadership_training_date DATE;
ALTER TABLE employees ADD COLUMN project_management_training_date DATE;
ALTER TABLE employees ADD COLUMN active_directory_user VARCHAR(100);
ALTER TABLE employees ADD COLUMN internal_wiki_page VARCHAR(255);
ALTER TABLE employees ADD COLUMN personal_website VARCHAR(255);
ALTER TABLE employees ADD COLUMN twitter_handle VARCHAR(100);
ALTER TABLE employees ADD COLUMN linkedin_profile VARCHAR(255);
ALTER TABLE employees ADD COLUMN timezone VARCHAR(50);
ALTER TABLE employees ADD COLUMN working_hours_start TIME;
ALTER TABLE employees ADD COLUMN working_hours_end TIME;
ALTER TABLE employees ADD COLUMN lunch_break_start TIME;
ALTER TABLE employees ADD COLUMN lunch_break_end TIME;
ALTER TABLE employees ADD COLUMN office_phone_extension VARCHAR(10);
ALTER TABLE employees ADD COLUMN office_fax VARCHAR(20);
ALTER TABLE employees ADD COLUMN printer_access_id VARCHAR(50);
ALTER TABLE employees ADD COLUMN parking_permit_number VARCHAR(50);
ALTER TABLE employees ADD COLUMN security_badge_number VARCHAR(50);
ALTER TABLE employees ADD COLUMN key_card_number VARCHAR(50);
ALTER TABLE employees ADD COLUMN uniform_type VARCHAR(50);
ALTER TABLE employees ADD COLUMN work_tools_assigned TEXT;
ALTER TABLE employees ADD COLUMN company_vehicle_id VARCHAR(50);
ALTER TABLE employees ADD COLUMN fuel_card_number VARCHAR(50);
ALTER TABLE employees ADD COLUMN corporate_credit_card_id VARCHAR(50);
ALTER TABLE employees ADD COLUMN travel_policy_accepted BOOLEAN;
ALTER TABLE employees ADD COLUMN remote_work_agreement_date DATE;
ALTER TABLE employees ADD COLUMN equipment_return_date DATE;
ALTER TABLE employees ADD COLUMN exit_interview_completed BOOLEAN;
ALTER TABLE employees ADD COLUMN termination_date DATE;
ALTER TABLE employees ADD COLUMN rehire_eligible BOOLEAN;
ALTER TABLE employees ADD COLUMN reason_for_leaving TEXT