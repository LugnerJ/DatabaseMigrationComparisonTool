DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS employee_performance;
DROP TABLE IF EXISTS employee_skills;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS office_locations;
DROP USER IF EXISTS hr_manager;
DROP USER IF EXISTS project_lead;
CREATE TABLE office_locations (
    location_id INTEGER PRIMARY KEY,
    location_name VARCHAR(255) NOT NULL,
    city VARCHAR(255),
    state VARCHAR(100),
    zip_code VARCHAR(20),
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    dept_name VARCHAR(255) NOT NULL,
    manager_name VARCHAR(255),
    location_id INTEGER REFERENCES office_locations(location_id),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE employees (
    emp_id INTEGER PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    hire_date DATE,
    dept_id INTEGER REFERENCES departments(dept_id),
    job_title VARCHAR(150),
    salary INTEGER,
    status VARCHAR(50) DEFAULT 'active'
);
CREATE TABLE employee_skills (
    skill_id INTEGER PRIMARY KEY,
    emp_id INTEGER REFERENCES employees(emp_id),
    skill_name VARCHAR(100),
    proficiency_level INTEGER,
    last_updated DATE
);
CREATE TABLE employee_performance (
    perf_id INTEGER PRIMARY KEY,
    emp_id INTEGER REFERENCES employees(emp_id),
    review_date DATE,
    score INTEGER,
    comments TEXT,
    reviewer_name VARCHAR(255)
);
CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    emp_id INTEGER REFERENCES employees(emp_id),
    project_name VARCHAR(255),
    start_date DATE,
    end_date DATE,
    allocation_percentage INTEGER
);
CREATE USER hr_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER project_lead WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE ON employees TO hr_manager;
GRANT SELECT, INSERT, UPDATE ON departments TO hr_manager;
GRANT SELECT ON office_locations TO hr_manager;
GRANT SELECT, INSERT ON project_assignments TO project_lead;
GRANT SELECT ON employees TO project_lead;
INSERT INTO office_locations (location_id, location_name, city, state, zip_code) VALUES (1, 'HQ', 'New York', 'NY', '10001');
INSERT INTO office_locations (location_id, location_name, city, state, zip_code) VALUES (2, 'Branch', 'Austin', 'TX', '78701');
INSERT INTO departments (dept_id, dept_name, manager_name, location_id, budget) VALUES (10, 'Engineering', 'Alice Smith', 1, 500000.00);
INSERT INTO departments (dept_id, dept_name, manager_name, location_id, budget) VALUES (20, 'Human Resources', 'Bob Jones', 2, 250000.00);
INSERT INTO employees (emp_id, first_name, last_name, email, hire_date, dept_id, job_title, salary) VALUES (1001, 'John', 'Doe', 'john.doe@corp.com', '2020-01-15', 10, 'Developer', 95000);
INSERT INTO employees (emp_id, first_name, last_name, email, hire_date, dept_id, job_title, salary) VALUES (1002, 'Jane', 'Smith', 'jane.smith@corp.com', '2021-03-22', 10, 'Lead Engineer', 120000);
INSERT INTO employee_skills (skill_id, emp_id, skill_name, proficiency_level, last_updated) VALUES (1, 1001, 'PostgreSQL', 5, '2023-01-01');
INSERT INTO employee_skills (skill_id, emp_id, skill_name, proficiency_level, last_updated) VALUES (2, 1001, 'Python', 4, '2023-01-01');
INSERT INTO employee_performance (perf_id, emp_id, review_date, score, comments, reviewer_name) VALUES (1, 1001, '2023-12-01', 9, 'Exceeds expectations', 'Jane Smith');
INSERT INTO project_assignments (assignment_id, emp_id, project_name, start_date, end_date, allocation_percentage) VALUES (1, 1001, 'Cloud Migration', '2024-01-01', '2024-06-30', 100);
ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE employees ADD COLUMN emergency_phone VARCHAR(20);
ALTER TABLE employees ADD COLUMN personal_email VARCHAR(255);
ALTER TABLE employees ADD COLUMN street_address VARCHAR(255);
ALTER TABLE employees ADD COLUMN country VARCHAR(100);
ALTER TABLE employees ADD COLUMN termination_date DATE;
ALTER TABLE employees ADD COLUMN is_remote BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN preferred_language VARCHAR(50);
ALTER TABLE employees ADD COLUMN tax_id VARCHAR(50);
ALTER TABLE employees ADD COLUMN bank_account_number VARCHAR(50);
ALTER TABLE employees ADD COLUMN retirement_plan_enrollment BOOLEAN;
ALTER TABLE employees ADD COLUMN health_insurance_plan VARCHAR(100);
ALTER TABLE employees ADD COLUMN vision_plan_enrollment BOOLEAN;
ALTER TABLE employees ADD COLUMN dental_plan_enrollment BOOLEAN;
ALTER TABLE employees ADD COLUMN secondary_emergency_name VARCHAR(255);
ALTER TABLE employees ADD COLUMN secondary_emergency_phone VARCHAR(20);
ALTER TABLE employees ADD COLUMN office_building_code VARCHAR(20);
ALTER TABLE employees ADD COLUMN desk_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN parking_spot_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN security_clearance_level INTEGER;
ALTER TABLE employees ADD COLUMN blood_type VARCHAR(5);
ALTER TABLE employees ADD COLUMN allergies TEXT;
ALTER TABLE employees ADD COLUMN has_disability BOOLEAN;
ALTER TABLE employees ADD COLUMN military_status VARCHAR(50);
ALTER TABLE employees ADD COLUMN highest_education_level VARCHAR(100);
ALTER TABLE employees ADD COLUMN university_name VARCHAR(255);
ALTER TABLE employees ADD COLUMN graduation_year INTEGER;
ALTER TABLE employees ADD COLUMN professional_certification VARCHAR(255);
ALTER TABLE employees ADD COLUMN membership_id VARCHAR(100);
ALTER TABLE employees ADD COLUMN linkedin_url VARCHAR(500);
ALTER TABLE employees ADD COLUMN github_url VARCHAR(500);
ALTER TABLE employees ADD COLUMN internal_wiki_page VARCHAR(500);
ALTER TABLE employees ADD COLUMN is_manager BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN reports_to_id INTEGER;
ALTER TABLE employees ADD COLUMN probation_end_date DATE;
ALTER TABLE employees ADD COLUMN contract_type VARCHAR(50);
ALTER TABLE employees ADD COLUMN notice_period_days INTEGER;
ALTER TABLE employees ADD COLUMN annual_leave_entitlement INTEGER;
ALTER TABLE employees ADD COLUMN bonus_percentage NUMERIC(5, 2);
ALTER TABLE employees ADD COLUMN stock_options_granted INTEGER;
ALTER TABLE employees ADD COLUMN vest_date DATE;
ALTER TABLE employees ADD COLUMN equipment_issued_laptop BOOLEAN;
ALTER TABLE employees ADD COLUMN equipment_issued_monitor BOOLEAN;
ALTER TABLE employees ADD COLUMN equipment_issued_phone BOOLEAN;
ALTER TABLE employees ADD COLUMN access_card_id VARCHAR(50);
ALTER TABLE employees ADD COLUMN has_company_car BOOLEAN;
ALTER TABLE employees ADD COLUMN fuel_card_number VARCHAR(50);
ALTER TABLE employees ADD COLUMN gym_membership_id VARCHAR(50);
ALTER TABLE employees ADD COLUMN dietary_requirements TEXT;
ALTER TABLE employees ADD COLUMN shirt_size VARCHAR(10);
ALTER TABLE employees ADD COLUMN shoe_size VARCHAR(10);
ALTER TABLE employees ADD COLUMN emergency_medical_note TEXT;
ALTER TABLE employees ADD COLUMN emergency_contact_relationship VARCHAR(100);
ALTER TABLE employees ADD COLUMN last_promotion_date DATE;
ALTER TABLE employees ADD COLUMN current_project_code VARCHAR(50);
ALTER TABLE employees ADD COLUMN total_experience_years INTEGER;
ALTER TABLE employees ADD COLUMN previous_employer_name VARCHAR(255);
ALTER TABLE employees ADD COLUMN reference_check_passed BOOLEAN;
ALTER TABLE employees ADD COLUMN background_check_status VARCHAR(50);
ALTER TABLE employees ADD COLUMN date_of_birth DATE;
ALTER TABLE employees ADD COLUMN gender VARCHAR(20);
ALTER TABLE employees ADD COLUMN nationality VARCHAR(100);
ALTER TABLE employees ADD COLUMN visa_status VARCHAR(100);
ALTER TABLE employees ADD COLUMN visa_expiry_date DATE;
ALTER TABLE employees ADD COLUMN passport_number VARCHAR(100);
ALTER TABLE employees ADD COLUMN passport_expiry_date DATE;
ALTER TABLE employees ADD COLUMN marital_status VARCHAR(50);
ALTER TABLE employees ADD COLUMN number_of_dependents INTEGER;
ALTER TABLE employees ADD COLUMN spouse_name VARCHAR(255);
ALTER TABLE employees ADD COLUMN home_phone VARCHAR(20);
ALTER TABLE employees ADD COLUMN alternative_contact_email VARCHAR(255);
ALTER TABLE employees ADD COLUMN facebook_url VARCHAR(500);
ALTER TABLE employees ADD COLUMN twitter_url VARCHAR(500);
ALTER TABLE employees ADD COLUMN personal_website VARCHAR(500);
ALTER TABLE employees ADD COLUMN biography TEXT;
ALTER TABLE employees ADD COLUMN interests TEXT;
ALTER TABLE employees ADD COLUMN volunteer_activity TEXT;
ALTER TABLE employees ADD COLUMN preferred_working_hours VARCHAR(100);
ALTER TABLE employees ADD COLUMN work_from_home_days_allowed INTEGER;
ALTER TABLE employees ADD COLUMN travel_percentage_expected INTEGER;
ALTER TABLE employees ADD COLUMN has_signed_nda BOOLEAN;
ALTER TABLE employees ADD COLUMN nda_signing_date DATE;
ALTER TABLE employees ADD COLUMN has_signed_code_of_conduct BOOLEAN;
ALTER TABLE employees ADD COLUMN code_of_conduct_date DATE;
ALTER TABLE employees ADD COLUMN training_completed_count INTEGER;
ALTER TABLE employees ADD COLUMN safety_certification_expiry DATE;
ALTER TABLE employees ADD COLUMN performance_rating_average NUMERIC(3, 2)