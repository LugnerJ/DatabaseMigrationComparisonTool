DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS employee_performance;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS hr_manager;
DROP USER IF EXISTS dev_team_lead;

CREATE USER hr_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER dev_team_lead WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    office_location VARCHAR(200),
    budget NUMERIC(15, 2),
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

CREATE TABLE employee_performance (
    perf_id SERIAL PRIMARY KEY,
    emp_id INTEGER REFERENCES employees(emp_id),
    review_date DATE,
    rating INTEGER,
    comments TEXT,
    reviewer_name VARCHAR(100)
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    emp_id INTEGER REFERENCES employees(emp_id),
    project_name VARCHAR(100),
    start_date DATE,
    end_date DATE,
    allocation_percentage INTEGER
);

INSERT INTO departments VALUES (1, 'Engineering', 'Building A', 500000.00, NOW());
INSERT INTO departments VALUES (2, 'Human Resources', 'Building B', 150000.00, NOW());
INSERT INTO departments VALUES (3, 'Sales', 'Building C', 300000.00, NOW());
INSERT INTO departments VALUES (4, 'Marketing', 'Building D', 200000.00, NOW());
INSERT INTO departments VALUES (5, 'Support', 'Building E', 100000.00, NOW());

INSERT INTO employees VALUES (101, 'John', 'Doe', 'john.doe@example.com', 1, '2020-01-15', 95000, 'ACTIVE');
INSERT INTO employees VALUES (102, 'Jane', 'Smith', 'jane.smith@example.com', 1, '2021-03-22', 98000, 'ACTIVE');
INSERT INTO employees VALUES (103, 'Alice', 'Brown', 'alice.brown@example.com', 2, '2019-11-02', 75000, 'ACTIVE');
INSERT INTO employees VALUES (104, 'Bob', 'White', 'bob.white@example.com', 3, '2022-05-10', 82000, 'ACTIVE');
INSERT INTO employees VALUES (105, 'Charlie', 'Green', 'charlie.green@example.com', 1, '2023-01-20', 89000, 'ACTIVE');

INSERT INTO employee_performance (emp_id, review_date, rating, comments, reviewer_name) VALUES (101, '2023-12-01', 5, 'Excellent performance', 'Manager A');
INSERT INTO employee_performance (emp_id, review_date, rating, comments, reviewer_name) VALUES (102, '2023-12-01', 4, 'Very good work', 'Manager A');
INSERT INTO employee_performance (emp_id, review_date, rating, comments, reviewer_name) VALUES (103, '2023-12-01', 5, 'Exceptional support', 'Manager B');

INSERT INTO project_assignments (emp_id, project_name, start_date, end_date, allocation_percentage) VALUES (101, 'Cloud Migration', '2024-01-01', '2024-12-31', 100);
INSERT INTO project_assignments (emp_id, project_name, start_date, end_date, allocation_percentage) VALUES (102, 'Security Audit', '2024-02-01', '2024-08-31', 50);
INSERT INTO project_assignments (emp_id, project_name, start_date, end_date, allocation_percentage) VALUES (105, 'API Development', '2024-03-01', '2024-09-30', 80);

GRANT SELECT, INSERT, UPDATE ON departments TO hr_manager;
GRANT SELECT, INSERT, UPDATE ON employees TO hr_manager;
GRANT SELECT ON employee_performance TO hr_manager;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO dev_team_lead;
GRANT SELECT ON employees TO dev_team_lead;

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(50);
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN office_ext VARCHAR(10);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(100);
ALTER TABLE employees ADD COLUMN work_email VARCHAR(100);
ALTER TABLE employees ADD COLUMN home_address VARCHAR(255);
ALTER TABLE employees ADD COLUMN city VARCHAR(100);
ALTER TABLE employees ADD COLUMN postal_code VARCHAR(20);
ALTER TABLE employees ADD COLUMN country VARCHAR(100);
ALTER TABLE employees ADD COLUMN birth_date DATE;
ALTER TABLE employees ADD COLUMN gender VARCHAR(10);
ALTER TABLE employees ADD COLUMN marital_status VARCHAR(20);
ALTER TABLE employees ADD COLUMN blood_type VARCHAR(5);
ALTER TABLE employees ADD COLUMN disability_status BOOLEAN;
ALTER TABLE employees ADD COLUMN veteran_status BOOLEAN;
ALTER TABLE employees ADD COLUMN skype_id VARCHAR(100);
ALTER TABLE employees ADD COLUMN slack_username VARCHAR(100);
ALTER TABLE employees ADD COLUMN git_username VARCHAR(100);
ALTER TABLE employees ADD COLUMN linkedin_profile VARCHAR(255);
ALTER TABLE employees ADD COLUMN certification_level VARCHAR(50);
ALTER TABLE employees ADD COLUMN primary_skill VARCHAR(100);
ALTER TABLE employees ADD COLUMN secondary_skill VARCHAR(100);
ALTER TABLE employees ADD COLUMN education_degree VARCHAR(100);
ALTER TABLE employees ADD COLUMN graduation_year INTEGER;
ALTER TABLE employees ADD COLUMN university_name VARCHAR(200);
ALTER TABLE employees ADD COLUMN manager_id INTEGER;
ALTER TABLE employees ADD COLUMN job_title VARCHAR(100);
ALTER TABLE employees ADD COLUMN remote_work_eligibility BOOLEAN;
ALTER TABLE employees ADD COLUMN time_zone VARCHAR(50);
ALTER TABLE employees ADD COLUMN preferred_language VARCHAR(50);
ALTER TABLE employees ADD COLUMN tax_id VARCHAR(50);
ALTER TABLE employees ADD COLUMN bank_account_number VARCHAR(50);
ALTER TABLE employees ADD COLUMN bank_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN passport_number VARCHAR(50);
ALTER TABLE employees ADD COLUMN visa_type VARCHAR(50);
ALTER TABLE employees ADD COLUMN visa_expiry_date DATE;
ALTER TABLE employees ADD COLUMN driving_license_number VARCHAR(50);
ALTER TABLE employees ADD COLUMN allergies TEXT;
ALTER TABLE employees ADD COLUMN medical_notes TEXT;
ALTER TABLE employees ADD COLUMN emergency_phone VARCHAR(20);
ALTER TABLE employees ADD COLUMN employment_type VARCHAR(50);
ALTER TABLE employees ADD COLUMN probation_end_date DATE;
ALTER TABLE employees ADD COLUMN notice_period_days INTEGER;
ALTER TABLE employees ADD COLUMN last_promotion_date DATE;
ALTER TABLE employees ADD COLUMN internal_rank INTEGER;
ALTER TABLE employees ADD COLUMN office_desk_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN building_code VARCHAR(10);
ALTER TABLE employees ADD COLUMN cost_center_code VARCHAR(20);
ALTER TABLE employees ADD COLUMN team_id INTEGER;
ALTER TABLE employees ADD COLUMN project_lead_status BOOLEAN;
ALTER TABLE employees ADD COLUMN is_mentor BOOLEAN;
ALTER TABLE employees ADD COLUMN profile_summary TEXT;
ALTER TABLE employees ADD COLUMN hobby_info TEXT;
ALTER TABLE employees ADD COLUMN internal_notes TEXT;
ALTER TABLE employees ADD COLUMN preferred_office_days VARCHAR(50);
ALTER TABLE employees ADD COLUMN hardware_laptop_serial VARCHAR(100);
ALTER TABLE employees ADD COLUMN hardware_monitor_count INTEGER;
ALTER TABLE employees ADD COLUMN software_access_levels TEXT;
ALTER TABLE employees ADD COLUMN security_clearance_level VARCHAR(50);
ALTER TABLE employees ADD COLUMN active_directory_user VARCHAR(100);
ALTER TABLE employees ADD COLUMN vpn_access_granted BOOLEAN;
ALTER TABLE employees ADD COLUMN last_training_date DATE;
ALTER TABLE employees ADD COLUMN annual_leave_days_allocated INTEGER;
ALTER TABLE employees ADD COLUMN annual_leave_days_used INTEGER;
ALTER TABLE employees ADD COLUMN union_member BOOLEAN;
ALTER TABLE employees ADD COLUMN shift_pattern VARCHAR(50);
ALTER TABLE employees ADD COLUMN meal_allowance_eligible BOOLEAN;
ALTER TABLE employees ADD COLUMN travel_allowance_eligible BOOLEAN;
ALTER TABLE employees ADD COLUMN parking_spot_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN locker_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN company_car_provided BOOLEAN;
ALTER TABLE employees ADD COLUMN uniform_size VARCHAR(10);
ALTER TABLE employees ADD COLUMN shoes_size VARCHAR(10);
ALTER TABLE employees ADD COLUMN favorite_snack VARCHAR(50);
ALTER TABLE employees ADD COLUMN preferred_meeting_time VARCHAR(50);
ALTER TABLE employees ADD COLUMN commute_method VARCHAR(50);
ALTER TABLE employees ADD COLUMN distance_from_office_km INTEGER;
ALTER TABLE employees ADD COLUMN performance_goals_status VARCHAR(50);
ALTER TABLE employees ADD COLUMN training_budget_allocated INTEGER;
ALTER TABLE employees ADD COLUMN public_profile_enabled BOOLEAN;
ALTER TABLE employees ADD COLUMN slack_notify_enabled BOOLEAN;
ALTER TABLE employees ADD COLUMN email_notifications_enabled BOOLEAN;
ALTER TABLE employees ADD COLUMN internal_wiki_contributor BOOLEAN;
ALTER TABLE employees ADD COLUMN office_key_card_id VARCHAR(50);
ALTER TABLE employees ADD COLUMN employee_handbook_signed_date DATE;
ALTER TABLE employees ADD COLUMN non_compete_signed_date DATE;
ALTER TABLE employees ADD COLUMN ip_agreement_signed_date DATE;
ALTER TABLE employees ADD COLUMN privacy_consent_date DATE;
ALTER TABLE employees ADD COLUMN audit_trail_last_updated TIMESTAMP;
ALTER TABLE employees ADD COLUMN record_version INTEGER;
ALTER TABLE employees ADD COLUMN created_by VARCHAR(50);
ALTER TABLE employees ADD COLUMN last_modified_by VARCHAR(50)