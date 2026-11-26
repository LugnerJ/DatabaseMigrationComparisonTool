DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS analyst_user;
DROP ROLE IF EXISTS manager_user;

CREATE ROLE analyst_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE manager_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    location VARCHAR(100),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE employees (
    emp_id INTEGER PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    hire_date DATE NOT NULL,
    salary INTEGER,
    dept_id INTEGER REFERENCES departments(dept_id),
    job_title VARCHAR(50),
    is_manager BOOLEAN DEFAULT FALSE,
    phone_number VARCHAR(20)
);

CREATE TABLE tasks (
    task_id INTEGER PRIMARY KEY,
    title VARCHAR(200) NOT NULL,
    description TEXT,
    priority INTEGER DEFAULT 1,
    status VARCHAR(20) DEFAULT 'OPEN',
    due_date TIMESTAMP,
    assigned_to INTEGER REFERENCES employees(emp_id),
    estimated_hours NUMERIC(5, 1)
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    emp_id INTEGER NOT NULL REFERENCES employees(emp_id),
    task_id INTEGER NOT NULL REFERENCES tasks(task_id),
    role_description VARCHAR(100),
    assigned_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

INSERT INTO departments (dept_id, dept_name, location, budget) VALUES (1, 'Engineering', 'Building A', 500000.00);
INSERT INTO departments (dept_id, dept_name, location, budget) VALUES (2, 'Marketing', 'Building B', 250000.00);
INSERT INTO employees (emp_id, first_name, last_name, email, hire_date, salary, dept_id, job_title) VALUES (101, 'John', 'Doe', 'john.doe@corp.com', '2020-01-15', 85000, 1, 'Senior Dev');
INSERT INTO employees (emp_id, first_name, last_name, email, hire_date, salary, dept_id, job_title) VALUES (102, 'Jane', 'Smith', 'jane.smith@corp.com', '2021-03-22', 92000, 1, 'Lead Dev');
INSERT INTO tasks (task_id, title, description, priority, status, assigned_to) VALUES (500, 'Fix Bugs', 'Resolve critical production issues', 1, 'IN_PROGRESS', 101);
INSERT INTO tasks (task_id, title, description, priority, status, assigned_to) VALUES (501, 'Code Review', 'Review PRs', 2, 'OPEN', 102);
INSERT INTO project_assignments (emp_id, task_id, role_description) VALUES (101, 500, 'Lead Fixer');
INSERT INTO project_assignments (emp_id, task_id, role_description) VALUES (102, 501, 'Reviewer');

GRANT SELECT ON departments TO analyst_user;
GRANT SELECT ON employees TO analyst_user;
GRANT SELECT ON tasks TO analyst_user;
GRANT SELECT, INSERT, UPDATE ON tasks TO manager_user;
GRANT SELECT, INSERT, UPDATE ON employees TO manager_user;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO manager_user;

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(50);
ALTER TABLE employees ADD COLUMN office_number VARCHAR(10);
ALTER TABLE employees ADD COLUMN emergency_contact_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN emergency_contact_phone VARCHAR(20);
ALTER TABLE employees ADD COLUMN remote_work_eligibility BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN security_clearance_level INTEGER DEFAULT 0;
ALTER TABLE employees ADD COLUMN preferred_language VARCHAR(10);
ALTER TABLE employees ADD COLUMN contract_type VARCHAR(20);
ALTER TABLE employees ADD COLUMN termination_date DATE;
ALTER TABLE employees ADD COLUMN home_address TEXT;
ALTER TABLE employees ADD COLUMN marital_status VARCHAR(20);
ALTER TABLE employees ADD COLUMN birth_date DATE;
ALTER TABLE employees ADD COLUMN personal_email VARCHAR(100);
ALTER TABLE employees ADD COLUMN passport_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN blood_type VARCHAR(5);
ALTER TABLE employees ADD COLUMN has_allergies BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN dietary_restrictions TEXT;
ALTER TABLE employees ADD COLUMN bank_account_number VARCHAR(30);
ALTER TABLE employees ADD COLUMN tax_id VARCHAR(20);
ALTER TABLE employees ADD COLUMN pension_fund_id VARCHAR(20);
ALTER TABLE employees ADD COLUMN vacation_days_accrued NUMERIC(5, 2);
ALTER TABLE employees ADD COLUMN sick_days_accrued NUMERIC(5, 2);
ALTER TABLE employees ADD COLUMN performance_rating INTEGER;
ALTER TABLE employees ADD COLUMN last_promotion_date DATE;
ALTER TABLE employees ADD COLUMN linkedin_url VARCHAR(255);
ALTER TABLE employees ADD COLUMN github_url VARCHAR(255);
ALTER TABLE employees ADD COLUMN certifications TEXT;
ALTER TABLE employees ADD COLUMN former_company VARCHAR(100);
ALTER TABLE employees ADD COLUMN years_of_experience INTEGER;
ALTER TABLE employees ADD COLUMN education_level VARCHAR(50);
ALTER TABLE employees ADD COLUMN university_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN major VARCHAR(100);
ALTER TABLE employees ADD COLUMN graduation_year INTEGER;
ALTER TABLE employees ADD COLUMN driving_license_number VARCHAR(30);
ALTER TABLE employees ADD COLUMN has_vehicle BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN vehicle_plate_number VARCHAR(15);
ALTER TABLE employees ADD COLUMN work_station_id VARCHAR(20);
ALTER TABLE employees ADD COLUMN laptop_serial_number VARCHAR(50);
ALTER TABLE employees ADD COLUMN software_access_levels TEXT;
ALTER TABLE employees ADD COLUMN hardware_assets TEXT;
ALTER TABLE employees ADD COLUMN office_key_id VARCHAR(20);
ALTER TABLE employees ADD COLUMN locker_id VARCHAR(20);
ALTER TABLE employees ADD COLUMN parking_spot_id VARCHAR(20);
ALTER TABLE employees ADD COLUMN cafeteria_card_id VARCHAR(20);
ALTER TABLE employees ADD COLUMN library_card_id VARCHAR(20);
ALTER TABLE employees ADD COLUMN gym_membership_id VARCHAR(20);
ALTER TABLE employees ADD COLUMN wellness_program_enrolled BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN training_hours_completed NUMERIC(6, 2);
ALTER TABLE employees ADD COLUMN internal_wiki_page VARCHAR(255);
ALTER TABLE employees ADD COLUMN signature_path VARCHAR(255);
ALTER TABLE employees ADD COLUMN badge_photo_path VARCHAR(255);
ALTER TABLE employees ADD COLUMN blood_donor BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN organ_donor BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN military_service_years INTEGER;
ALTER TABLE employees ADD COLUMN volunteer_hours NUMERIC(6, 2);
ALTER TABLE employees ADD COLUMN community_service_org VARCHAR(100);
ALTER TABLE employees ADD COLUMN languages_spoken TEXT;
ALTER TABLE employees ADD COLUMN hobbies TEXT;
ALTER TABLE employees ADD COLUMN is_union_member BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN union_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN retirement_date DATE;
ALTER TABLE employees ADD COLUMN severance_package_eligible BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN exit_interview_notes TEXT;
ALTER TABLE employees ADD COLUMN exit_reason VARCHAR(100);
ALTER TABLE employees ADD COLUMN rehirable BOOLEAN DEFAULT TRUE;
ALTER TABLE employees ADD COLUMN blacklist_flag BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN background_check_date DATE;
ALTER TABLE employees ADD COLUMN security_badge_issued_date DATE;
ALTER TABLE employees ADD COLUMN security_badge_expiry_date DATE;
ALTER TABLE employees ADD COLUMN access_logs_path VARCHAR(255);
ALTER TABLE employees ADD COLUMN training_certifications_path VARCHAR(255);
ALTER TABLE employees ADD COLUMN employment_agreement_path VARCHAR(255);
ALTER TABLE employees ADD COLUMN nda_signed_date DATE;
ALTER TABLE employees ADD COLUMN ip_agreement_signed_date DATE;
ALTER TABLE employees ADD COLUMN non_compete_signed_date DATE;
ALTER TABLE employees ADD COLUMN health_insurance_plan VARCHAR(50);
ALTER TABLE employees ADD COLUMN life_insurance_beneficiary VARCHAR(100);
ALTER TABLE employees ADD COLUMN retirement_plan_contribution_rate NUMERIC(5, 2);
ALTER TABLE employees ADD COLUMN last_performance_review_date DATE;
ALTER TABLE employees ADD COLUMN next_performance_review_date DATE;
ALTER TABLE employees ADD COLUMN manager_emp_id INTEGER;
ALTER TABLE employees ADD COLUMN office_floor INTEGER;
ALTER TABLE employees ADD COLUMN cubicle_number VARCHAR(10);
ALTER TABLE employees ADD COLUMN desk_phone_extension VARCHAR(10);
ALTER TABLE employees ADD COLUMN internal_chat_username VARCHAR(50);
ALTER TABLE employees ADD COLUMN email_alias VARCHAR(100);
ALTER TABLE employees ADD COLUMN vpn_access_granted BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN cloud_access_granted BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN physical_access_level INTEGER;
ALTER TABLE employees ADD COLUMN time_zone VARCHAR(50);
ALTER TABLE employees ADD COLUMN working_hours_start TIME;
ALTER TABLE employees ADD COLUMN working_hours_end TIME;
ALTER TABLE employees ADD COLUMN contract_expiry_date DATE;
ALTER TABLE employees ADD COLUMN probation_period_end_date DATE;
ALTER TABLE employees ADD COLUMN notice_period_days INTEGER;
ALTER TABLE employees ADD COLUMN overtime_eligible BOOLEAN DEFAULT TRUE;
ALTER TABLE employees ADD COLUMN remote_work_city VARCHAR(100);
ALTER TABLE employees ADD COLUMN remote_work_country VARCHAR(100);
ALTER TABLE employees ADD COLUMN relocation_package_used BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN visa_status VARCHAR(50)