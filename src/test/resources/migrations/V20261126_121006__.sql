DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS employee_performance;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS report_user;
DROP USER IF EXISTS data_analyst;

CREATE USER report_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER data_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    budget NUMERIC(15, 2),
    location VARCHAR(100),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE,
    hire_date DATE,
    department_id INTEGER,
    salary INTEGER,
    active BOOLEAN DEFAULT TRUE
);

CREATE TABLE employee_performance (
    performance_id SERIAL PRIMARY KEY,
    employee_id INTEGER REFERENCES employees(employee_id),
    review_date DATE,
    score INTEGER,
    comments TEXT,
    reviewer_name VARCHAR(100)
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    employee_id INTEGER REFERENCES employees(employee_id),
    project_name VARCHAR(200),
    start_date DATE,
    end_date DATE,
    status VARCHAR(50)
);

GRANT SELECT ON ALL TABLES IN SCHEMA public TO report_user;
GRANT SELECT, INSERT, UPDATE ON employees TO data_analyst;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO data_analyst;

INSERT INTO departments (name, budget, location) VALUES ('Engineering', 500000, 'New York');
INSERT INTO departments (name, budget, location) VALUES ('Marketing', 250000, 'San Francisco');
INSERT INTO departments (name, budget, location) VALUES ('Sales', 300000, 'Chicago');

INSERT INTO employees (first_name, last_name, email, hire_date, department_id, salary) VALUES ('Alice', 'Smith', 'alice@company.com', '2020-01-15', 1, 95000);
INSERT INTO employees (first_name, last_name, email, hire_date, department_id, salary) VALUES ('Bob', 'Jones', 'bob@company.com', '2021-03-22', 1, 85000);
INSERT INTO employees (first_name, last_name, email, hire_date, department_id, salary) VALUES ('Charlie', 'Brown', 'charlie@company.com', '2019-07-10', 2, 70000);
INSERT INTO employees (first_name, last_name, email, hire_date, department_id, salary) VALUES ('David', 'Wilson', 'david@company.com', '2022-11-05', 3, 65000);
INSERT INTO employees (first_name, last_name, email, hire_date, department_id, salary) VALUES ('Eve', 'Davis', 'eve@company.com', '2018-05-20', 2, 75000);

INSERT INTO employee_performance (employee_id, review_date, score, comments, reviewer_name) VALUES (1, '2023-01-10', 5, 'Exceptional work', 'Manager A');
INSERT INTO employee_performance (employee_id, review_date, score, comments, reviewer_name) VALUES (2, '2023-01-10', 4, 'Good performance', 'Manager A');
INSERT INTO employee_performance (employee_id, review_date, score, comments, reviewer_name) VALUES (3, '2023-02-15', 3, 'Meets expectations', 'Manager B');
INSERT INTO employee_performance (employee_id, review_date, score, comments, reviewer_name) VALUES (4, '2023-03-01', 4, 'Solid progress', 'Manager C');
INSERT INTO employee_performance (employee_id, review_date, score, comments, reviewer_name) VALUES (5, '2023-03-01', 5, 'Highly skilled', 'Manager B');

INSERT INTO project_assignments (employee_id, project_name, start_date, status) VALUES (1, 'Alpha', '2023-01-01', 'Active');
INSERT INTO project_assignments (employee_id, project_name, start_date, status) VALUES (2, 'Beta', '2023-02-01', 'Active');
INSERT INTO project_assignments (employee_id, project_name, start_date, status) VALUES (3, 'Gamma', '2023-03-01', 'Completed');
INSERT INTO project_assignments (employee_id, project_name, start_date, status) VALUES (4, 'Delta', '2023-04-01', 'Active');
INSERT INTO project_assignments (employee_id, project_name, start_date, status) VALUES (5, 'Epsilon', '2023-05-01', 'Active');

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN address VARCHAR(255);
ALTER TABLE employees ADD COLUMN middle_name VARCHAR(50);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(100);
ALTER TABLE employees ADD COLUMN blood_type VARCHAR(5);
ALTER TABLE employees ADD COLUMN citizenship VARCHAR(50);
ALTER TABLE employees ADD COLUMN gender VARCHAR(10);
ALTER TABLE employees ADD COLUMN personal_email VARCHAR(100);
ALTER TABLE employees ADD COLUMN linked_in_profile VARCHAR(255);
ALTER TABLE employees ADD COLUMN git_hub_profile VARCHAR(255);
ALTER TABLE employees ADD COLUMN remote_work BOOLEAN;
ALTER TABLE employees ADD COLUMN office_desk_id VARCHAR(10);
ALTER TABLE employees ADD COLUMN security_clearance_level INTEGER;
ALTER TABLE employees ADD COLUMN dietary_restrictions TEXT;
ALTER TABLE employees ADD COLUMN emergency_phone VARCHAR(20);
ALTER TABLE employees ADD COLUMN tax_id VARCHAR(50);
ALTER TABLE employees ADD COLUMN bank_account_number VARCHAR(50);
ALTER TABLE employees ADD COLUMN pension_fund_id VARCHAR(50);
ALTER TABLE employees ADD COLUMN health_insurance_plan VARCHAR(100);
ALTER TABLE employees ADD COLUMN spouse_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN number_of_children INTEGER;
ALTER TABLE employees ADD COLUMN preferred_language VARCHAR(20);
ALTER TABLE employees ADD COLUMN internal_wiki_url VARCHAR(255);
ALTER TABLE employees ADD COLUMN certification_level VARCHAR(50);
ALTER TABLE employees ADD COLUMN years_of_experience INTEGER;
ALTER TABLE employees ADD COLUMN primary_skill VARCHAR(50);
ALTER TABLE employees ADD COLUMN secondary_skill VARCHAR(50);
ALTER TABLE employees ADD COLUMN tertiary_skill VARCHAR(50);
ALTER TABLE employees ADD COLUMN is_mentor BOOLEAN;
ALTER TABLE employees ADD COLUMN mentor_id INTEGER;
ALTER TABLE employees ADD COLUMN project_lead_status BOOLEAN;
ALTER TABLE employees ADD COLUMN office_location_id INTEGER;
ALTER TABLE employees ADD COLUMN access_key_id VARCHAR(50);
ALTER TABLE employees ADD COLUMN company_car_id VARCHAR(50);
ALTER TABLE employees ADD COLUMN preferred_shift VARCHAR(20);
ALTER TABLE employees ADD COLUMN overtime_eligible BOOLEAN;
ALTER TABLE employees ADD COLUMN vacation_days_accrued INTEGER;
ALTER TABLE employees ADD COLUMN sick_days_accrued INTEGER;
ALTER TABLE employees ADD COLUMN last_login_date TIMESTAMP;
ALTER TABLE employees ADD COLUMN account_locked BOOLEAN;
ALTER TABLE employees ADD COLUMN failed_login_attempts INTEGER;
ALTER TABLE employees ADD COLUMN mfa_enabled BOOLEAN;
ALTER TABLE employees ADD COLUMN password_reset_required BOOLEAN;
ALTER TABLE employees ADD COLUMN current_manager_id INTEGER;
ALTER TABLE employees ADD COLUMN home_office_ip VARCHAR(50);
ALTER TABLE employees ADD COLUMN preferred_work_hours VARCHAR(50);
ALTER TABLE employees ADD COLUMN secondary_emergency_contact VARCHAR(100);
ALTER TABLE employees ADD COLUMN secondary_emergency_phone VARCHAR(20);
ALTER TABLE employees ADD COLUMN training_status VARCHAR(50);
ALTER TABLE employees ADD COLUMN orientation_date DATE;
ALTER TABLE employees ADD COLUMN clearance_expiration_date DATE;
ALTER TABLE employees ADD COLUMN contract_type VARCHAR(50);
ALTER TABLE employees ADD COLUMN performance_rating_history TEXT;
ALTER TABLE employees ADD COLUMN travel_authorization_level INTEGER;
ALTER TABLE employees ADD COLUMN parking_spot_number VARCHAR(10);
ALTER TABLE employees ADD COLUMN building_access_badge_id VARCHAR(50);
ALTER TABLE employees ADD COLUMN hardware_laptop_serial VARCHAR(50);
ALTER TABLE employees ADD COLUMN hardware_phone_serial VARCHAR(50);
ALTER TABLE employees ADD COLUMN hardware_monitor_count INTEGER;
ALTER TABLE employees ADD COLUMN software_access_levels TEXT;
ALTER TABLE employees ADD COLUMN corporate_credit_card_limit INTEGER;
ALTER TABLE employees ADD COLUMN preferred_currency VARCHAR(5);
ALTER TABLE employees ADD COLUMN time_zone VARCHAR(50);
ALTER TABLE employees ADD COLUMN social_security_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN visa_status VARCHAR(50);
ALTER TABLE employees ADD COLUMN work_permit_expiration DATE;
ALTER TABLE employees ADD COLUMN marital_status VARCHAR(20);
ALTER TABLE employees ADD COLUMN highest_degree VARCHAR(50);
ALTER TABLE employees ADD COLUMN university_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN graduation_year INTEGER;
ALTER TABLE employees ADD COLUMN military_service_years INTEGER;
ALTER TABLE employees ADD COLUMN professional_memberships TEXT;
ALTER TABLE employees ADD COLUMN language_fluency_levels TEXT;
ALTER TABLE employees ADD COLUMN disability_status BOOLEAN;
ALTER TABLE employees ADD COLUMN veteran_status BOOLEAN;
ALTER TABLE employees ADD COLUMN diversity_category VARCHAR(50);
ALTER TABLE employees ADD COLUMN previous_employer VARCHAR(100);
ALTER TABLE employees ADD COLUMN previous_salary INTEGER;
ALTER TABLE employees ADD COLUMN reason_for_leaving TEXT;
ALTER TABLE employees ADD COLUMN reference_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN reference_contact VARCHAR(100);
ALTER TABLE employees ADD COLUMN internal_notes TEXT;
ALTER TABLE employees ADD COLUMN evaluation_cycle_months INTEGER;
ALTER TABLE employees ADD COLUMN next_review_date DATE;
ALTER TABLE employees ADD COLUMN bonus_percentage NUMERIC(5, 2);
ALTER TABLE employees ADD COLUMN equity_shares_count INTEGER;
ALTER TABLE employees ADD COLUMN stock_vesting_schedule TEXT;
ALTER TABLE employees ADD COLUMN sabbatical_eligibility_date DATE;
ALTER TABLE employees ADD COLUMN union_member BOOLEAN;
ALTER TABLE employees ADD COLUMN union_id VARCHAR(50);
ALTER TABLE employees ADD COLUMN uniform_size VARCHAR(10);
ALTER TABLE employees ADD COLUMN shoe_size VARCHAR(10);
ALTER TABLE employees ADD COLUMN blood_donor BOOLEAN;
ALTER TABLE employees ADD COLUMN allergic_reactions TEXT;
ALTER TABLE employees ADD COLUMN dietary_needs TEXT;
ALTER TABLE employees ADD COLUMN primary_care_physician VARCHAR(100);
ALTER TABLE employees ADD COLUMN emergency_medical_instructions TEXT;
ALTER TABLE employees ADD COLUMN is_contractor BOOLEAN;
ALTER TABLE employees ADD COLUMN contractor_end_date DATE;
ALTER TABLE employees ADD COLUMN billing_rate_per_hour INTEGER;
ALTER TABLE employees ADD COLUMN agency_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN agency_contact VARCHAR(100);
ALTER TABLE employees ADD COLUMN security_training_complete BOOLEAN;
ALTER TABLE employees ADD COLUMN ethics_training_complete BOOLEAN;
ALTER TABLE employees ADD COLUMN privacy_training_complete BOOLEAN;
ALTER TABLE employees ADD COLUMN last_performance_feedback_text TEXT