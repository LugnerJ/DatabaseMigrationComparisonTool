DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employee_profiles;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS staff_user;

CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    dept_code CHAR(5) UNIQUE,
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE employees (
    emp_id INTEGER PRIMARY KEY,
    first_name VARCHAR(50),
    last_name VARCHAR(50),
    email VARCHAR(255) UNIQUE,
    hire_date DATE,
    dept_id INTEGER REFERENCES departments(dept_id),
    salary INTEGER,
    job_title VARCHAR(100)
);

CREATE TABLE employee_profiles (
    profile_id INTEGER PRIMARY KEY,
    emp_id INTEGER UNIQUE REFERENCES employees(emp_id),
    bio TEXT,
    skills TEXT[],
    years_experience INTEGER,
    office_location VARCHAR(100),
    emergency_contact_name VARCHAR(100),
    emergency_contact_phone VARCHAR(20)
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(255),
    start_date DATE,
    end_date DATE,
    assigned_dept_id INTEGER REFERENCES departments(dept_id),
    status VARCHAR(50),
    priority_level INTEGER
);

CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    assigned_emp_id INTEGER REFERENCES employees(emp_id),
    task_description TEXT,
    deadline TIMESTAMP,
    is_completed BOOLEAN DEFAULT FALSE,
    hours_estimated INTEGER,
    notes TEXT
);

CREATE ROLE manager_role;
CREATE ROLE staff_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON ALL TABLES IN SCHEMA public TO manager_role;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO staff_user;

INSERT INTO departments (dept_id, dept_name, dept_code, budget) VALUES (1, 'Engineering', 'ENG01', 500000.00);
INSERT INTO departments (dept_id, dept_name, dept_code, budget) VALUES (2, 'Marketing', 'MKT01', 250000.00);

INSERT INTO employees (emp_id, first_name, last_name, email, hire_date, dept_id, salary, job_title) VALUES (101, 'Alice', 'Smith', 'alice@company.com', '2020-01-15', 1, 95000, 'Senior Developer');
INSERT INTO employees (emp_id, first_name, last_name, email, hire_date, dept_id, salary, job_title) VALUES (102, 'Bob', 'Jones', 'bob@company.com', '2021-03-22', 2, 70000, 'Marketing Specialist');

INSERT INTO employee_profiles (profile_id, emp_id, bio, skills, years_experience, office_location) VALUES (1, 101, 'Senior backend expert', ARRAY['Java', 'SQL', 'Python'], 10, 'New York');
INSERT INTO employee_profiles (profile_id, emp_id, bio, skills, years_experience, office_location) VALUES (2, 102, 'Social media guru', ARRAY['SEO', 'Ads'], 5, 'London');

INSERT INTO projects (project_id, project_name, start_date, end_date, assigned_dept_id, status, priority_level) VALUES (500, 'Database Migration', '2023-01-01', '2023-12-31', 1, 'In Progress', 1);
INSERT INTO projects (project_id, project_name, start_date, end_date, assigned_dept_id, status, priority_level) VALUES (501, 'Summer Campaign', '2023-06-01', '2023-09-01', 2, 'Planning', 2);

INSERT INTO project_tasks (task_id, project_id, assigned_emp_id, task_description, deadline, hours_estimated) VALUES (9000, 500, 101, 'Design schema', '2023-02-01 17:00:00', 40);
INSERT INTO project_tasks (task_id, project_id, assigned_emp_id, task_description, deadline, hours_estimated) VALUES (9001, 500, 101, 'Implement migration', '2023-03-01 17:00:00', 80);
INSERT INTO project_tasks (task_id, project_id, assigned_emp_id, task_description, deadline, hours_estimated) VALUES (9002, 501, 102, 'Create ad copy', '2023-06-15 17:00:00', 20);

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(50);
ALTER TABLE employees ADD COLUMN blood_type VARCHAR(5);
ALTER TABLE employees ADD COLUMN passport_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN secondary_email VARCHAR(255);
ALTER TABLE employees ADD COLUMN home_address TEXT;
ALTER TABLE employees ADD COLUMN marital_status VARCHAR(20);
ALTER TABLE employees ADD COLUMN tax_id VARCHAR(20);
ALTER TABLE employees ADD COLUMN emergency_contact_relationship VARCHAR(50);
ALTER TABLE employees ADD COLUMN has_parking_permit BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN desk_number VARCHAR(10);
ALTER TABLE employees ADD COLUMN primary_language VARCHAR(50);
ALTER TABLE employees ADD COLUMN certifications TEXT;
ALTER TABLE employees ADD COLUMN remote_work_eligibility BOOLEAN DEFAULT TRUE;
ALTER TABLE employees ADD COLUMN work_phone VARCHAR(20);
ALTER TABLE employees ADD COLUMN extension_number VARCHAR(10);
ALTER TABLE employees ADD COLUMN cubicle_id VARCHAR(20);
ALTER TABLE employees ADD COLUMN access_badge_id VARCHAR(20);
ALTER TABLE employees ADD COLUMN security_clearance_level INTEGER;
ALTER TABLE employees ADD COLUMN last_login_timestamp TIMESTAMP;
ALTER TABLE employees ADD COLUMN account_status VARCHAR(20);
ALTER TABLE employees ADD COLUMN preferred_name VARCHAR(50);
ALTER TABLE employees ADD COLUMN dietary_restrictions TEXT;
ALTER TABLE employees ADD COLUMN clothing_size VARCHAR(10);
ALTER TABLE employees ADD COLUMN shoe_size VARCHAR(10);
ALTER TABLE employees ADD COLUMN travel_preference VARCHAR(50);
ALTER TABLE employees ADD COLUMN vehicle_make VARCHAR(50);
ALTER TABLE employees ADD COLUMN vehicle_model VARCHAR(50);
ALTER TABLE employees ADD COLUMN vehicle_year INTEGER;
ALTER TABLE employees ADD COLUMN license_plate VARCHAR(20);
ALTER TABLE employees ADD COLUMN membership_status VARCHAR(20);
ALTER TABLE employees ADD COLUMN union_member BOOLEAN;
ALTER TABLE employees ADD COLUMN military_service_years INTEGER;
ALTER TABLE employees ADD COLUMN volunteer_hours INTEGER;
ALTER TABLE employees ADD COLUMN training_status VARCHAR(50);
ALTER TABLE employees ADD COLUMN performance_rating INTEGER;
ALTER TABLE employees ADD COLUMN bonus_percentage NUMERIC(5,2);
ALTER TABLE employees ADD COLUMN last_review_date DATE;
ALTER TABLE employees ADD COLUMN next_review_date DATE;
ALTER TABLE employees ADD COLUMN payroll_cycle VARCHAR(20);
ALTER TABLE employees ADD COLUMN bank_account_last_four VARCHAR(4);
ALTER TABLE employees ADD COLUMN routing_number_last_four VARCHAR(4);
ALTER TABLE employees ADD COLUMN retirement_plan_enrolled BOOLEAN;
ALTER TABLE employees ADD COLUMN health_insurance_plan VARCHAR(50);
ALTER TABLE employees ADD COLUMN dental_insurance_plan VARCHAR(50);
ALTER TABLE employees ADD COLUMN vision_insurance_plan VARCHAR(50);
ALTER TABLE employees ADD COLUMN life_insurance_amount INTEGER;
ALTER TABLE employees ADD COLUMN disability_insurance_plan VARCHAR(50);
ALTER TABLE employees ADD COLUMN vacation_hours_accrued NUMERIC(10,2);
ALTER TABLE employees ADD COLUMN sick_hours_accrued NUMERIC(10,2);
ALTER TABLE employees ADD COLUMN personal_days_remaining INTEGER;
ALTER TABLE employees ADD COLUMN holiday_hours_accrued NUMERIC(10,2);
ALTER TABLE employees ADD COLUMN overtime_eligible BOOLEAN;
ALTER TABLE employees ADD COLUMN union_representative_id INTEGER;
ALTER TABLE employees ADD COLUMN department_head_id INTEGER;
ALTER TABLE employees ADD COLUMN supervisor_id INTEGER;
ALTER TABLE employees ADD COLUMN previous_employer VARCHAR(100);
ALTER TABLE employees ADD COLUMN years_at_previous_employer INTEGER;
ALTER TABLE employees ADD COLUMN degree_earned VARCHAR(100);
ALTER TABLE employees ADD COLUMN university_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN graduation_year INTEGER;
ALTER TABLE employees ADD COLUMN professional_license_number VARCHAR(50);
ALTER TABLE employees ADD COLUMN portfolio_url VARCHAR(255);
ALTER TABLE employees ADD COLUMN git_hub_username VARCHAR(100);
ALTER TABLE employees ADD COLUMN linkedin_url VARCHAR(255);
ALTER TABLE employees ADD COLUMN twitter_handle VARCHAR(100);
ALTER TABLE employees ADD COLUMN blog_url VARCHAR(255);
ALTER TABLE employees ADD COLUMN personal_website_url VARCHAR(255);
ALTER TABLE employees ADD COLUMN skype_username VARCHAR(100);
ALTER TABLE employees ADD COLUMN zoom_id VARCHAR(100);
ALTER TABLE employees ADD COLUMN slack_username VARCHAR(100);
ALTER TABLE employees ADD COLUMN internal_notes TEXT;
ALTER TABLE employees ADD COLUMN active_directory_guid VARCHAR(50);
ALTER TABLE employees ADD COLUMN company_laptop_serial VARCHAR(50);
ALTER TABLE employees ADD COLUMN company_phone_model VARCHAR(50);
ALTER TABLE employees ADD COLUMN monitor_count INTEGER;
ALTER TABLE employees ADD COLUMN ergonomic_chair_requested BOOLEAN;
ALTER TABLE employees ADD COLUMN keyboard_preference VARCHAR(50);
ALTER TABLE employees ADD COLUMN mouse_preference VARCHAR(50);
ALTER TABLE employees ADD COLUMN headset_provided BOOLEAN;
ALTER TABLE employees ADD COLUMN webcam_provided BOOLEAN;
ALTER TABLE employees ADD COLUMN security_token_id VARCHAR(50);
ALTER TABLE employees ADD COLUMN physical_key_id VARCHAR(50);
ALTER TABLE employees ADD COLUMN office_floor INTEGER;
ALTER TABLE employees ADD COLUMN desk_proximity_to_exit INTEGER;
ALTER TABLE employees ADD COLUMN parking_spot_number VARCHAR(10);
ALTER TABLE employees ADD COLUMN locker_number VARCHAR(10);
ALTER TABLE employees ADD COLUMN cafeteria_access_level INTEGER;
ALTER TABLE employees ADD COLUMN gym_access_level INTEGER;
ALTER TABLE employees ADD COLUMN library_access_level INTEGER;
ALTER TABLE employees ADD COLUMN archive_access_level INTEGER;
ALTER TABLE employees ADD COLUMN print_quota_remaining INTEGER;
ALTER TABLE employees ADD COLUMN monthly_expense_limit NUMERIC(10,2);
ALTER TABLE employees ADD COLUMN corporate_card_number_last_four VARCHAR(4);
ALTER TABLE employees ADD COLUMN travel_budget_annual NUMERIC(15,2);
ALTER TABLE employees ADD COLUMN training_budget_annual NUMERIC(15,2);
ALTER TABLE employees ADD COLUMN awards_received TEXT;
ALTER TABLE employees ADD COLUMN disciplinary_actions_count INTEGER;
ALTER TABLE employees ADD COLUMN commendations_count INTEGER;
ALTER TABLE employees ADD COLUMN termination_reason VARCHAR(255);
ALTER TABLE employees ADD COLUMN exit_interview_completed BOOLEAN;
ALTER TABLE employees ADD COLUMN rehire_eligible BOOLEAN;
ALTER TABLE employees ADD COLUMN last_modified_by VARCHAR(50);
ALTER TABLE employees ADD COLUMN last_modified_date TIMESTAMP;