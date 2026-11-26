DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS employee_performance;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS work_logs;
DROP TABLE IF EXISTS audit_logs;
DROP USER IF EXISTS hr_admin;
DROP USER IF EXISTS dev_manager;

CREATE USER hr_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER dev_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    budget NUMERIC(15, 2),
    location VARCHAR(255),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    emp_id INTEGER PRIMARY KEY,
    first_name VARCHAR(50),
    last_name VARCHAR(50),
    email VARCHAR(100) UNIQUE,
    dept_id INTEGER REFERENCES departments(dept_id),
    hire_date DATE,
    salary INTEGER,
    status VARCHAR(20)
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    title VARCHAR(200),
    priority SMALLINT,
    start_date DATE,
    deadline DATE,
    manager_id INTEGER
);

CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    emp_id INTEGER REFERENCES employees(emp_id),
    project_id INTEGER REFERENCES projects(project_id),
    role_name VARCHAR(50),
    allocated_hours INTEGER
);

CREATE TABLE employee_performance (
    review_id INTEGER PRIMARY KEY,
    emp_id INTEGER REFERENCES employees(emp_id),
    review_date DATE,
    score INTEGER,
    comments TEXT
);

CREATE TABLE work_logs (
    log_id SERIAL PRIMARY KEY,
    emp_id INTEGER REFERENCES employees(emp_id),
    project_id INTEGER REFERENCES projects(project_id),
    hours_worked NUMERIC(5, 2),
    log_date DATE
);

CREATE TABLE audit_logs (
    event_id SERIAL PRIMARY KEY,
    user_name VARCHAR(50),
    action_type VARCHAR(20),
    table_name VARCHAR(50),
    timestamp TIMESTAMP
);

INSERT INTO departments VALUES (1, 'Engineering', 500000, 'Building A');
INSERT INTO departments VALUES (2, 'Human Resources', 100000, 'Building B');
INSERT INTO departments VALUES (3, 'Marketing', 250000, 'Building C');

INSERT INTO employees VALUES (101, 'Alice', 'Smith', 'alice@company.com', 1, '2020-01-10', 85000, 'Active');
INSERT INTO employees VALUES (102, 'Bob', 'Johnson', 'bob@company.com', 1, '2021-03-15', 75000, 'Active');
INSERT INTO employees VALUES (103, 'Charlie', 'Brown', 'charlie@company.com', 2, '2019-07-20', 60000, 'Active');
INSERT INTO employees VALUES (104, 'Diana', 'Prince', 'diana@company.com', 3, '2022-05-12', 90000, 'Active');

INSERT INTO projects VALUES (10, 'Cloud Migration', 1, '2023-01-01', '2023-12-31', 101);
INSERT INTO projects VALUES (11, 'App Redesign', 2, '2023-02-01', '2023-08-30', 102);

INSERT INTO project_assignments VALUES (1, 101, 10, 'Lead', 160);
INSERT INTO project_assignments VALUES (2, 102, 11, 'Developer', 120);

INSERT INTO employee_performance VALUES (1, 101, '2023-10-01', 95, 'Excellent');
INSERT INTO employee_performance VALUES (2, 102, '2023-10-01', 88, 'Good');

INSERT INTO work_logs (emp_id, project_id, hours_worked, log_date) VALUES (101, 10, 8.0, '2023-10-05');
INSERT INTO work_logs (emp_id, project_id, hours_worked, log_date) VALUES (102, 11, 7.5, '2023-10-05');

INSERT INTO audit_logs (user_name, action_type, table_name, timestamp) VALUES ('system', 'INSERT', 'employees', CURRENT_TIMESTAMP);
INSERT INTO audit_logs (user_name, action_type, table_name, timestamp) VALUES ('system', 'INSERT', 'projects', CURRENT_TIMESTAMP);

GRANT SELECT, INSERT, UPDATE ON employees TO hr_admin;
GRANT SELECT, INSERT, UPDATE ON departments TO hr_admin;
GRANT SELECT, INSERT ON employee_performance TO hr_admin;
GRANT SELECT, INSERT, UPDATE ON projects TO dev_manager;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO dev_manager;
GRANT SELECT, INSERT ON work_logs TO dev_manager;

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN address VARCHAR(255);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(100);
ALTER TABLE employees ADD COLUMN personal_email VARCHAR(100);
ALTER TABLE employees ADD COLUMN linkedin_profile VARCHAR(255);
ALTER TABLE employees ADD COLUMN github_username VARCHAR(100);
ALTER TABLE employees ADD COLUMN twitter_handle VARCHAR(100);
ALTER TABLE employees ADD COLUMN blog_url VARCHAR(255);
ALTER TABLE employees ADD COLUMN bio TEXT;
ALTER TABLE employees ADD COLUMN is_remote BOOLEAN;
ALTER TABLE employees ADD COLUMN timezone VARCHAR(50);
ALTER TABLE employees ADD COLUMN office_floor INTEGER;
ALTER TABLE employees ADD COLUMN desk_number VARCHAR(10);
ALTER TABLE employees ADD COLUMN emergency_phone VARCHAR(20);
ALTER TABLE employees ADD COLUMN blood_type VARCHAR(5);
ALTER TABLE employees ADD COLUMN dietary_restrictions VARCHAR(255);
ALTER TABLE employees ADD COLUMN preferred_language VARCHAR(50);
ALTER TABLE employees ADD COLUMN nationality VARCHAR(100);
ALTER TABLE employees ADD COLUMN passport_number VARCHAR(50);
ALTER TABLE employees ADD COLUMN visa_status VARCHAR(100);
ALTER TABLE employees ADD COLUMN medical_notes TEXT;
ALTER TABLE employees ADD COLUMN shirt_size VARCHAR(10);
ALTER TABLE employees ADD COLUMN shoe_size VARCHAR(10);
ALTER TABLE employees ADD COLUMN gym_membership_id VARCHAR(50);
ALTER TABLE employees ADD COLUMN parking_spot_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN last_login_ip VARCHAR(50);
ALTER TABLE employees ADD COLUMN badge_number VARCHAR(50);
ALTER TABLE employees ADD COLUMN security_clearance VARCHAR(50);
ALTER TABLE employees ADD COLUMN project_lead_status BOOLEAN;
ALTER TABLE employees ADD COLUMN hourly_rate INTEGER;
ALTER TABLE employees ADD COLUMN commission_rate INTEGER;
ALTER TABLE employees ADD COLUMN tax_id VARCHAR(50);
ALTER TABLE employees ADD COLUMN bank_account_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN bank_routing_number VARCHAR(50);
ALTER TABLE employees ADD COLUMN bank_account_number VARCHAR(50);
ALTER TABLE employees ADD COLUMN pension_plan_id VARCHAR(50);
ALTER TABLE employees ADD COLUMN health_insurance_plan VARCHAR(100);
ALTER TABLE employees ADD COLUMN life_insurance_beneficiary VARCHAR(100);
ALTER TABLE employees ADD COLUMN stock_options_granted INTEGER;
ALTER TABLE employees ADD COLUMN vacation_days_accrued INTEGER;
ALTER TABLE employees ADD COLUMN sick_days_accrued INTEGER;
ALTER TABLE employees ADD COLUMN remote_work_allowance INTEGER;
ALTER TABLE employees ADD COLUMN relocation_package_status VARCHAR(50);
ALTER TABLE employees ADD COLUMN direct_report_count INTEGER;
ALTER TABLE employees ADD COLUMN mentor_id INTEGER;
ALTER TABLE employees ADD COLUMN probation_end_date DATE;
ALTER TABLE employees ADD COLUMN contract_type VARCHAR(50);
ALTER TABLE employees ADD COLUMN performance_rating_last INTEGER;
ALTER TABLE employees ADD COLUMN promotion_eligibility_date DATE;
ALTER TABLE employees ADD COLUMN training_budget_remaining INTEGER;
ALTER TABLE employees ADD COLUMN conference_attendance_count INTEGER;
ALTER TABLE employees ADD COLUMN internal_wiki_contributions INTEGER;
ALTER TABLE employees ADD COLUMN peer_recognition_score INTEGER;
ALTER TABLE employees ADD COLUMN volunteer_hours_recorded INTEGER;
ALTER TABLE employees ADD COLUMN favorite_snack VARCHAR(50);
ALTER TABLE employees ADD COLUMN preferred_coffee_type VARCHAR(50);
ALTER TABLE employees ADD COLUMN pet_name VARCHAR(50);
ALTER TABLE employees ADD COLUMN hobby_category VARCHAR(50);
ALTER TABLE employees ADD COLUMN years_of_experience INTEGER;
ALTER TABLE employees ADD COLUMN university_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN degree_type VARCHAR(50);
ALTER TABLE employees ADD COLUMN certification_level VARCHAR(50);
ALTER TABLE employees ADD COLUMN language_proficiency VARCHAR(100);
ALTER TABLE employees ADD COLUMN software_skills TEXT;
ALTER TABLE employees ADD COLUMN hardware_preferences TEXT;
ALTER TABLE employees ADD COLUMN travel_preferences TEXT;
ALTER TABLE employees ADD COLUMN preferred_meeting_time VARCHAR(50);
ALTER TABLE employees ADD COLUMN feedback_frequency VARCHAR(50);
ALTER TABLE employees ADD COLUMN career_goals TEXT;
ALTER TABLE employees ADD COLUMN current_project_count INTEGER;
ALTER TABLE employees ADD COLUMN total_hours_billed INTEGER;
ALTER TABLE employees ADD COLUMN client_facing_role BOOLEAN;
ALTER TABLE employees ADD COLUMN management_level INTEGER;
ALTER TABLE employees ADD COLUMN security_training_completed BOOLEAN;
ALTER TABLE employees ADD COLUMN ethics_policy_signed BOOLEAN;
ALTER TABLE employees ADD COLUMN equipment_assigned_list TEXT;
ALTER TABLE employees ADD COLUMN software_licenses_active TEXT;
ALTER TABLE employees ADD COLUMN cloud_access_level VARCHAR(50);
ALTER TABLE employees ADD COLUMN vpn_access_granted BOOLEAN;
ALTER TABLE employees ADD COLUMN mobile_device_enrolled BOOLEAN;
ALTER TABLE employees ADD COLUMN laptop_serial_number VARCHAR(100);
ALTER TABLE employees ADD COLUMN monitor_count INTEGER;
ALTER TABLE employees ADD COLUMN chair_model VARCHAR(100);
ALTER TABLE employees ADD COLUMN desk_height_adjustable BOOLEAN;
ALTER TABLE employees ADD COLUMN office_access_card_id VARCHAR(50);
ALTER TABLE employees ADD COLUMN key_fob_id VARCHAR(50);
ALTER TABLE employees ADD COLUMN locker_id VARCHAR(20);
ALTER TABLE employees ADD COLUMN bicycle_registration_id VARCHAR(50);
ALTER TABLE employees ADD COLUMN car_plate_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN car_make_model VARCHAR(100);
ALTER TABLE employees ADD COLUMN parking_permit_expiry DATE;
ALTER TABLE employees ADD COLUMN library_card_number VARCHAR(50);
ALTER TABLE employees ADD COLUMN company_newsletter_subscribed BOOLEAN;
ALTER TABLE employees ADD COLUMN cafeteria_meal_plan_active BOOLEAN;
ALTER TABLE employees ADD COLUMN primary_team_lead_id INTEGER;
ALTER TABLE employees ADD COLUMN back_up_lead_id INTEGER;
ALTER TABLE employees ADD COLUMN emergency_contact_relationship VARCHAR(50);
ALTER TABLE employees ADD COLUMN preferred_pronouns VARCHAR(20);
ALTER TABLE employees ADD COLUMN avatar_url VARCHAR(255);
ALTER TABLE employees ADD COLUMN signature_file_path VARCHAR(255)