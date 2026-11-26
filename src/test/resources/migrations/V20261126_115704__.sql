DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS employee_performance;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS office_locations;
DROP USER IF EXISTS analyst_user;
DROP USER IF EXISTS manager_user;
CREATE TABLE office_locations (
    location_id INT PRIMARY KEY,
    location_name VARCHAR(255) NOT NULL,
    floor_number INT,
    building_code VARCHAR(10),
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    manager_name VARCHAR(100),
    capacity INT
);
CREATE TABLE departments (
    dept_id INT PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    dept_head VARCHAR(100),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE employees (
    emp_id INT PRIMARY KEY,
    first_name VARCHAR(50),
    last_name VARCHAR(50),
    email VARCHAR(100) UNIQUE,
    hire_date DATE,
    salary NUMERIC(12, 2),
    dept_id INT REFERENCES departments(dept_id),
    office_id INT REFERENCES office_locations(location_id),
    status VARCHAR(20),
    job_title VARCHAR(50)
);
CREATE TABLE employee_performance (
    perf_id INT PRIMARY KEY,
    emp_id INT REFERENCES employees(emp_id),
    review_date DATE,
    rating INT,
    comments TEXT,
    reviewer_name VARCHAR(100),
    bonus_eligible BOOLEAN
);
CREATE TABLE project_assignments (
    assignment_id INT PRIMARY KEY,
    emp_id INT REFERENCES employees(emp_id),
    project_name VARCHAR(100),
    start_date DATE,
    end_date DATE,
    hours_allocated INT,
    priority_level INT
);
CREATE USER analyst_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER manager_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT ON office_locations TO analyst_user;
GRANT SELECT ON departments TO analyst_user;
GRANT SELECT ON employees TO analyst_user;
GRANT SELECT ON employee_performance TO analyst_user;
GRANT SELECT ON project_assignments TO analyst_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON office_locations TO manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON departments TO manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON employee_performance TO manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_assignments TO manager_user;
INSERT INTO office_locations (location_id, location_name, floor_number, building_code, is_active, manager_name, capacity) VALUES (1, 'North Wing', 1, 'NW-01', TRUE, 'Alice Smith', 50);
INSERT INTO office_locations (location_id, location_name, floor_number, building_code, is_active, manager_name, capacity) VALUES (2, 'South Wing', 2, 'SW-02', TRUE, 'Bob Jones', 75);
INSERT INTO departments (dept_id, dept_name, dept_head, budget) VALUES (10, 'Engineering', 'Charlie Brown', 500000.00);
INSERT INTO departments (dept_id, dept_name, dept_head, budget) VALUES (20, 'Human Resources', 'Diana Prince', 250000.00);
INSERT INTO employees (emp_id, first_name, last_name, email, hire_date, salary, dept_id, office_id, status, job_title) VALUES (101, 'John', 'Doe', 'john.doe@corp.com', '2020-01-15', 85000.00, 10, 1, 'Active', 'Senior Dev');
INSERT INTO employees (emp_id, first_name, last_name, email, hire_date, salary, dept_id, office_id, status, job_title) VALUES (102, 'Jane', 'Smith', 'jane.smith@corp.com', '2021-03-22', 92000.00, 10, 1, 'Active', 'Lead Dev');
INSERT INTO employees (emp_id, first_name, last_name, email, hire_date, salary, dept_id, office_id, status, job_title) VALUES (201, 'Robert', 'Brown', 'robert.brown@corp.com', '2019-11-01', 65000.00, 20, 2, 'Active', 'HR Specialist');
INSERT INTO employee_performance (perf_id, emp_id, review_date, rating, comments, reviewer_name, bonus_eligible) VALUES (1, 101, '2023-12-01', 5, 'Excellent performance', 'Manager A', TRUE);
INSERT INTO employee_performance (perf_id, emp_id, review_date, rating, comments, reviewer_name, bonus_eligible) VALUES (2, 102, '2023-12-01', 4, 'Very strong', 'Manager A', TRUE);
INSERT INTO project_assignments (assignment_id, emp_id, project_name, start_date, end_date, hours_allocated, priority_level) VALUES (1001, 101, 'Cloud Migration', '2024-01-01', '2024-06-01', 500, 1);
INSERT INTO project_assignments (assignment_id, emp_id, project_name, start_date, end_date, hours_allocated, priority_level) VALUES (1002, 102, 'Database Upgrade', '2024-02-01', '2024-08-01', 800, 2);
ALTER TABLE employees ADD COLUMN middle_name VARCHAR(50);
ALTER TABLE employees ADD COLUMN emergency_contact_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN emergency_contact_phone VARCHAR(20);
ALTER TABLE employees ADD COLUMN social_security_number VARCHAR(11);
ALTER TABLE employees ADD COLUMN personal_email VARCHAR(100);
ALTER TABLE employees ADD COLUMN home_address VARCHAR(255);
ALTER TABLE employees ADD COLUMN city VARCHAR(100);
ALTER TABLE employees ADD COLUMN state VARCHAR(50);
ALTER TABLE employees ADD COLUMN zip_code VARCHAR(20);
ALTER TABLE employees ADD COLUMN country VARCHAR(50);
ALTER TABLE employees ADD COLUMN birth_date DATE;
ALTER TABLE employees ADD COLUMN gender VARCHAR(10);
ALTER TABLE employees ADD COLUMN passport_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN visa_status VARCHAR(50);
ALTER TABLE employees ADD COLUMN education_level VARCHAR(50);
ALTER TABLE employees ADD COLUMN university VARCHAR(100);
ALTER TABLE employees ADD COLUMN graduation_year INT;
ALTER TABLE employees ADD COLUMN previous_employer VARCHAR(100);
ALTER TABLE employees ADD COLUMN years_of_experience INT;
ALTER TABLE employees ADD COLUMN skills TEXT;
ALTER TABLE employees ADD COLUMN certifications TEXT;
ALTER TABLE employees ADD COLUMN language_skills TEXT;
ALTER TABLE employees ADD COLUMN hobbies TEXT;
ALTER TABLE employees ADD COLUMN blood_type VARCHAR(5);
ALTER TABLE employees ADD COLUMN dietary_restrictions TEXT;
ALTER TABLE employees ADD COLUMN shirt_size VARCHAR(10);
ALTER TABLE employees ADD COLUMN is_remote BOOLEAN;
ALTER TABLE employees ADD COLUMN preferred_workspace VARCHAR(100);
ALTER TABLE employees ADD COLUMN manager_id INT;
ALTER TABLE employees ADD COLUMN last_login TIMESTAMP;
ALTER TABLE employees ADD COLUMN account_locked BOOLEAN;
ALTER TABLE employees ADD COLUMN password_reset_required BOOLEAN;
ALTER TABLE employees ADD COLUMN security_question VARCHAR(255);
ALTER TABLE employees ADD COLUMN security_answer VARCHAR(255);
ALTER TABLE employees ADD COLUMN signature_image_path VARCHAR(255);
ALTER TABLE employees ADD COLUMN office_key_id VARCHAR(50);
ALTER TABLE employees ADD COLUMN building_access_level INT;
ALTER TABLE employees ADD COLUMN parking_spot_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN cafeteria_allowance NUMERIC(10, 2);
ALTER TABLE employees ADD COLUMN health_insurance_plan VARCHAR(100);
ALTER TABLE employees ADD COLUMN dental_insurance_plan VARCHAR(100);
ALTER TABLE employees ADD COLUMN life_insurance_amount NUMERIC(15, 2);
ALTER TABLE employees ADD COLUMN retirement_plan_contribution NUMERIC(5, 2);
ALTER TABLE employees ADD COLUMN stock_options_granted INT;
ALTER TABLE employees ADD COLUMN base_salary_currency VARCHAR(3);
ALTER TABLE employees ADD COLUMN tax_filing_status VARCHAR(50);
ALTER TABLE employees ADD COLUMN marital_status VARCHAR(20);
ALTER TABLE employees ADD COLUMN number_of_dependents INT;
ALTER TABLE employees ADD COLUMN veteran_status BOOLEAN;
ALTER TABLE employees ADD COLUMN disability_status BOOLEAN;
ALTER TABLE employees ADD COLUMN ethnicity VARCHAR(50);
ALTER TABLE employees ADD COLUMN religion VARCHAR(50);
ALTER TABLE employees ADD COLUMN political_affiliation VARCHAR(50);
ALTER TABLE employees ADD COLUMN union_membership_status BOOLEAN;
ALTER TABLE employees ADD COLUMN tenure_status VARCHAR(50);
ALTER TABLE employees ADD COLUMN notice_period_days INT;
ALTER TABLE employees ADD COLUMN contract_end_date DATE;
ALTER TABLE employees ADD COLUMN termination_reason TEXT;
ALTER TABLE employees ADD COLUMN exit_interview_notes TEXT;
ALTER TABLE employees ADD COLUMN rehire_eligibility BOOLEAN;
ALTER TABLE employees ADD COLUMN internal_notes TEXT;
ALTER TABLE employees ADD COLUMN hr_representative_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN last_promoted_date DATE;
ALTER TABLE employees ADD COLUMN performance_cycle_start_month VARCHAR(20);
ALTER TABLE employees ADD COLUMN preferred_name VARCHAR(50);
ALTER TABLE employees ADD COLUMN profile_picture_url VARCHAR(255);
ALTER TABLE employees ADD COLUMN time_zone VARCHAR(50);
ALTER TABLE employees ADD COLUMN work_phone VARCHAR(20);
ALTER TABLE employees ADD COLUMN work_mobile VARCHAR(20);
ALTER TABLE employees ADD COLUMN pager_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN slack_id VARCHAR(50);
ALTER TABLE employees ADD COLUMN jira_id VARCHAR(50);
ALTER TABLE employees ADD COLUMN github_username VARCHAR(50);
ALTER TABLE employees ADD COLUMN is_manager BOOLEAN;
ALTER TABLE employees ADD COLUMN team_id INT;
ALTER TABLE employees ADD COLUMN division VARCHAR(100);
ALTER TABLE employees ADD COLUMN region VARCHAR(100);
ALTER TABLE employees ADD COLUMN cost_center_code VARCHAR(20);
ALTER TABLE employees ADD COLUMN project_allocation_percentage INT;
ALTER TABLE employees ADD COLUMN billing_rate_per_hour NUMERIC(10, 2);
ALTER TABLE employees ADD COLUMN utilization_target_percentage INT;
ALTER TABLE employees ADD COLUMN primary_skill_category VARCHAR(50);
ALTER TABLE employees ADD COLUMN secondary_skill_category VARCHAR(50);
ALTER TABLE employees ADD COLUMN mentor_id INT;
ALTER TABLE employees ADD COLUMN mentee_id INT;
ALTER TABLE employees ADD COLUMN emergency_contact_relation VARCHAR(50);
ALTER TABLE employees ADD COLUMN secondary_emergency_contact_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN secondary_emergency_contact_phone VARCHAR(20)