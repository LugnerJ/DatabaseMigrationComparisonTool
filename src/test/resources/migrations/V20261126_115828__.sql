DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS analyst_user;
DROP ROLE IF EXISTS manager_user;

CREATE ROLE analyst_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE manager_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE departments (
    dept_id INT PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    location VARCHAR(100),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    emp_id INT PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    hire_date DATE,
    dept_id INT REFERENCES departments(dept_id),
    salary INT,
    status VARCHAR(20)
);

CREATE TABLE tasks (
    task_id INT PRIMARY KEY,
    title VARCHAR(200) NOT NULL,
    description TEXT,
    priority INT,
    due_date TIMESTAMP,
    emp_id INT REFERENCES employees(emp_id)
);

CREATE TABLE project_assignments (
    assignment_id INT PRIMARY KEY,
    project_name VARCHAR(100),
    task_id INT REFERENCES tasks(task_id),
    start_date DATE,
    end_date DATE,
    is_active BOOLEAN DEFAULT TRUE
);

INSERT INTO departments VALUES (1, 'Engineering', 'Building A', 500000.00, CURRENT_TIMESTAMP);
INSERT INTO departments VALUES (2, 'Marketing', 'Building B', 200000.00, CURRENT_TIMESTAMP);
INSERT INTO departments VALUES (3, 'Sales', 'Building C', 150000.00, CURRENT_TIMESTAMP);

INSERT INTO employees VALUES (101, 'John', 'Doe', 'john.doe@corp.com', '2020-01-01', 1, 90000, 'Active');
INSERT INTO employees VALUES (102, 'Jane', 'Smith', 'jane.smith@corp.com', '2021-05-15', 1, 95000, 'Active');
INSERT INTO employees VALUES (103, 'Alice', 'Brown', 'alice.b@corp.com', '2019-11-20', 2, 80000, 'Active');

INSERT INTO tasks VALUES (501, 'Database Migration', 'Migrate old records', 1, '2023-12-31', 101);
INSERT INTO tasks VALUES (502, 'API Documentation', 'Write swagger specs', 2, '2023-11-15', 102);
INSERT INTO tasks VALUES (503, 'Market Research', 'Analyze trends', 1, '2023-12-01', 103);

INSERT INTO project_assignments VALUES (1001, 'Alpha Project', 501, '2023-01-01', '2023-12-31', TRUE);
INSERT INTO project_assignments VALUES (1002, 'Beta Project', 502, '2023-02-01', '2023-11-01', TRUE);
INSERT INTO project_assignments VALUES (1003, 'Gamma Project', 503, '2023-03-01', '2023-10-01', FALSE);

GRANT SELECT ON departments TO analyst_user;
GRANT SELECT ON employees TO analyst_user;
GRANT SELECT ON tasks TO analyst_user;
GRANT SELECT ON project_assignments TO analyst_user;

GRANT SELECT, INSERT, UPDATE, DELETE ON departments TO manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON tasks TO manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_assignments TO manager_user;

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN performance_rating FLOAT;
ALTER TABLE employees ADD COLUMN last_login TIMESTAMP;
ALTER TABLE employees ADD COLUMN notes TEXT;
ALTER TABLE employees ADD COLUMN office_room VARCHAR(10);
ALTER TABLE employees ADD COLUMN remote_enabled BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN emergency_contact_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN emergency_contact_phone VARCHAR(20);
ALTER TABLE employees ADD COLUMN preferred_language VARCHAR(10);
ALTER TABLE employees ADD COLUMN time_zone VARCHAR(50);
ALTER TABLE employees ADD COLUMN profile_picture_url TEXT;
ALTER TABLE employees ADD COLUMN twitter_handle VARCHAR(50);
ALTER TABLE employees ADD COLUMN linkedin_url TEXT;
ALTER TABLE employees ADD COLUMN github_url TEXT;
ALTER TABLE employees ADD COLUMN skill_tags TEXT;
ALTER TABLE employees ADD COLUMN certifications TEXT;
ALTER TABLE employees ADD COLUMN education_level VARCHAR(50);
ALTER TABLE employees ADD COLUMN is_contractor BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN contract_expiry_date DATE;
ALTER TABLE employees ADD COLUMN tax_id VARCHAR(20);
ALTER TABLE employees ADD COLUMN marital_status VARCHAR(20);
ALTER TABLE employees ADD COLUMN home_address TEXT;
ALTER TABLE employees ADD COLUMN city VARCHAR(50);
ALTER TABLE employees ADD COLUMN state VARCHAR(50);
ALTER TABLE employees ADD COLUMN zip_code VARCHAR(10);
ALTER TABLE employees ADD COLUMN country VARCHAR(50);
ALTER TABLE employees ADD COLUMN nationality VARCHAR(50);
ALTER TABLE employees ADD COLUMN gender VARCHAR(10);
ALTER TABLE employees ADD COLUMN date_of_birth DATE;
ALTER TABLE employees ADD COLUMN military_status VARCHAR(20);
ALTER TABLE employees ADD COLUMN has_disability BOOLEAN;
ALTER TABLE employees ADD COLUMN salary_currency VARCHAR(5);
ALTER TABLE employees ADD COLUMN bank_account_number VARCHAR(30);
ALTER TABLE employees ADD COLUMN routing_number VARCHAR(30);
ALTER TABLE employees ADD COLUMN pension_fund_id VARCHAR(50);
ALTER TABLE employees ADD COLUMN insurance_provider VARCHAR(50);
ALTER TABLE employees ADD COLUMN employee_type VARCHAR(20);
ALTER TABLE employees ADD COLUMN manager_id INT;
ALTER TABLE employees ADD COLUMN team_lead_id INT;
ALTER TABLE employees ADD COLUMN project_id INT;
ALTER TABLE employees ADD COLUMN cost_center VARCHAR(20);
ALTER TABLE employees ADD COLUMN business_unit VARCHAR(50);
ALTER TABLE employees ADD COLUMN access_level INT;
ALTER TABLE employees ADD COLUMN password_hash TEXT;
ALTER TABLE employees ADD COLUMN account_locked BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN failed_login_attempts INT DEFAULT 0;
ALTER TABLE employees ADD COLUMN last_password_change TIMESTAMP;
ALTER TABLE employees ADD COLUMN security_question TEXT;
ALTER TABLE employees ADD COLUMN security_answer_hash TEXT;
ALTER TABLE employees ADD COLUMN mfa_enabled BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN mfa_secret VARCHAR(50);
ALTER TABLE employees ADD COLUMN internal_rank INT;
ALTER TABLE employees ADD COLUMN probation_end_date DATE;
ALTER TABLE employees ADD COLUMN termination_date DATE;
ALTER TABLE employees ADD COLUMN reason_for_termination TEXT;
ALTER TABLE employees ADD COLUMN exit_interview_notes TEXT;
ALTER TABLE employees ADD COLUMN rehirable BOOLEAN DEFAULT TRUE;
ALTER TABLE employees ADD COLUMN previous_employer VARCHAR(100);
ALTER TABLE employees ADD COLUMN years_of_experience INT;
ALTER TABLE employees ADD COLUMN background_check_status VARCHAR(20);
ALTER TABLE employees ADD COLUMN background_check_date DATE;
ALTER TABLE employees ADD COLUMN reference_check_status VARCHAR(20);
ALTER TABLE employees ADD COLUMN medical_clearance_status VARCHAR(20);
ALTER TABLE employees ADD COLUMN drug_test_status VARCHAR(20);
ALTER TABLE employees ADD COLUMN security_clearance_level VARCHAR(20);
ALTER TABLE employees ADD COLUMN workspace_id INT;
ALTER TABLE employees ADD COLUMN laptop_serial_number VARCHAR(50);
ALTER TABLE employees ADD COLUMN monitor_serial_number VARCHAR(50);
ALTER TABLE employees ADD COLUMN mobile_device_id VARCHAR(50);
ALTER TABLE employees ADD COLUMN security_badge_id VARCHAR(50);
ALTER TABLE employees ADD COLUMN parking_spot_id VARCHAR(20);
ALTER TABLE employees ADD COLUMN meal_plan_id VARCHAR(20);
ALTER TABLE employees ADD COLUMN fitness_membership_status VARCHAR(20);
ALTER TABLE employees ADD COLUMN transit_card_id VARCHAR(30);
ALTER TABLE employees ADD COLUMN library_card_id VARCHAR(30);
ALTER TABLE employees ADD COLUMN locker_id VARCHAR(20);
ALTER TABLE employees ADD COLUMN safe_id VARCHAR(20);
ALTER TABLE employees ADD COLUMN company_car_id VARCHAR(20);
ALTER TABLE employees ADD COLUMN fuel_card_id VARCHAR(20);
ALTER TABLE employees ADD COLUMN corporate_credit_card_id VARCHAR(20);
ALTER TABLE employees ADD COLUMN spending_limit NUMERIC(10, 2);
ALTER TABLE employees ADD COLUMN travel_budget NUMERIC(10, 2);
ALTER TABLE employees ADD COLUMN training_budget NUMERIC(10, 2);
ALTER TABLE employees ADD COLUMN bonus_percentage NUMERIC(5, 2);
ALTER TABLE employees ADD COLUMN stock_options_granted INT;
ALTER TABLE employees ADD COLUMN vesting_start_date DATE;
ALTER TABLE employees ADD COLUMN cliff_date DATE;
ALTER TABLE employees ADD COLUMN union_member BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN union_id VARCHAR(20);
ALTER TABLE employees ADD COLUMN emergency_evacuation_zone VARCHAR(10);
ALTER TABLE employees ADD COLUMN preferred_pronouns VARCHAR(20)