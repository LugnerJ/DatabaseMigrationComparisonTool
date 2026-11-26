DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS projects;
DROP USER IF EXISTS hr_manager;
DROP USER IF EXISTS junior_analyst;

CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    location VARCHAR(200),
    budget_limit NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    emp_id SERIAL PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    salary INTEGER,
    dept_id INTEGER REFERENCES departments(dept_id),
    hire_date DATE,
    is_active BOOLEAN DEFAULT TRUE,
    performance_score FLOAT
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(150),
    start_date DATE,
    end_date DATE,
    status VARCHAR(20)
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    emp_id INTEGER REFERENCES employees(emp_id),
    project_id INTEGER REFERENCES projects(project_id),
    role_description TEXT,
    hours_allocated INTEGER
);

CREATE USER hr_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER junior_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON departments TO hr_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO hr_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO hr_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_assignments TO hr_manager;

GRANT SELECT ON departments TO junior_analyst;
GRANT SELECT ON employees TO junior_analyst;
GRANT SELECT ON projects TO junior_analyst;
GRANT SELECT ON project_assignments TO junior_analyst;

INSERT INTO departments (dept_id, dept_name, location, budget_limit) VALUES (1, 'Engineering', 'New York', 500000.00);
INSERT INTO departments (dept_id, dept_name, location, budget_limit) VALUES (2, 'Human Resources', 'London', 200000.00);
INSERT INTO departments (dept_id, dept_name, location, budget_limit) VALUES (3, 'Marketing', 'Berlin', 300000.00);
INSERT INTO departments (dept_id, dept_name, location, budget_limit) VALUES (4, 'Sales', 'Tokyo', 400000.00);
INSERT INTO departments (dept_id, dept_name, location, budget_limit) VALUES (5, 'Support', 'Paris', 150000.00);

INSERT INTO employees (first_name, last_name, email, salary, dept_id, hire_date, performance_score) VALUES ('John', 'Doe', 'john.doe@corp.com', 85000, 1, '2020-01-15', 4.5);
INSERT INTO employees (first_name, last_name, email, salary, dept_id, hire_date, performance_score) VALUES ('Jane', 'Smith', 'jane.smith@corp.com', 92000, 1, '2019-03-22', 4.8);
INSERT INTO employees (first_name, last_name, email, salary, dept_id, hire_date, performance_score) VALUES ('Bob', 'Johnson', 'bob.j@corp.com', 65000, 2, '2021-06-01', 3.9);
INSERT INTO employees (first_name, last_name, email, salary, dept_id, hire_date, performance_score) VALUES ('Alice', 'Brown', 'alice.b@corp.com', 75000, 3, '2022-02-10', 4.1);
INSERT INTO employees (first_name, last_name, email, salary, dept_id, hire_date, performance_score) VALUES ('Charlie', 'Davis', 'charlie.d@corp.com', 55000, 4, '2023-01-05', 3.5);

INSERT INTO projects (project_name, start_date, end_date, status) VALUES ('Cloud Migration', '2023-01-01', '2023-12-31', 'In Progress');
INSERT INTO projects (project_name, start_date, end_date, status) VALUES ('Internal Portal', '2023-05-01', '2024-05-01', 'Planning');
INSERT INTO projects (project_name, start_date, end_date, status) VALUES ('Marketing Campaign', '2023-06-01', '2023-09-01', 'In Progress');

INSERT INTO project_assignments (emp_id, project_id, role_description, hours_allocated) VALUES (1, 1, 'Lead Architect', 40);
INSERT INTO project_assignments (emp_id, project_id, role_description, hours_allocated) VALUES (2, 1, 'Developer', 35);
INSERT INTO project_assignments (emp_id, project_id, role_description, hours_allocated) VALUES (4, 3, 'Campaign Manager', 20);
INSERT INTO project_assignments (emp_id, project_id, role_description, hours_allocated) VALUES (1, 2, 'Consultant', 10);
INSERT INTO project_assignments (emp_id, project_id, role_description, hours_allocated) VALUES (3, 2, 'HR Liaison', 5);

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN address TEXT;
ALTER TABLE employees ADD COLUMN emergency_contact_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN emergency_contact_phone VARCHAR(20);
ALTER TABLE employees ADD COLUMN office_building_code VARCHAR(10);
ALTER TABLE employees ADD COLUMN secondary_email VARCHAR(100);
ALTER TABLE employees ADD COLUMN preferred_language VARCHAR(5);
ALTER TABLE employees ADD COLUMN linkedin_profile_url TEXT;
ALTER TABLE employees ADD COLUMN github_profile_url TEXT;
ALTER TABLE employees ADD COLUMN skype_id VARCHAR(50);
ALTER TABLE employees ADD COLUMN emergency_contact_relation VARCHAR(50);
ALTER TABLE employees ADD COLUMN current_manager_id INTEGER;
ALTER TABLE employees ADD COLUMN probation_end_date DATE;
ALTER TABLE employees ADD COLUMN passport_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN national_id_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN home_country VARCHAR(50);
ALTER TABLE employees ADD COLUMN gender VARCHAR(10);
ALTER TABLE employees ADD COLUMN marital_status VARCHAR(20);
ALTER TABLE employees ADD COLUMN blood_type VARCHAR(5);
ALTER TABLE employees ADD COLUMN dietary_restrictions TEXT;
ALTER TABLE employees ADD COLUMN primary_skill_set TEXT;
ALTER TABLE employees ADD COLUMN secondary_skill_set TEXT;
ALTER TABLE employees ADD COLUMN years_of_experience INTEGER;
ALTER TABLE employees ADD COLUMN education_degree VARCHAR(100);
ALTER TABLE employees ADD COLUMN university_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN graduation_year INTEGER;
ALTER TABLE employees ADD COLUMN current_certifications TEXT;
ALTER TABLE employees ADD COLUMN work_permit_status VARCHAR(50);
ALTER TABLE employees ADD COLUMN visa_type VARCHAR(50);
ALTER TABLE employees ADD COLUMN visa_expiry_date DATE;
ALTER TABLE employees ADD COLUMN bank_account_number VARCHAR(50);
ALTER TABLE employees ADD COLUMN bank_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN bank_routing_number VARCHAR(50);
ALTER TABLE employees ADD COLUMN tax_id_number VARCHAR(50);
ALTER TABLE employees ADD COLUMN pension_plan_id VARCHAR(50);
ALTER TABLE employees ADD COLUMN union_membership_number VARCHAR(50);
ALTER TABLE employees ADD COLUMN fitness_membership_id VARCHAR(50);
ALTER TABLE employees ADD COLUMN parking_spot_number VARCHAR(10);
ALTER TABLE employees ADD COLUMN employee_badge_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN security_clearance_level VARCHAR(20);
ALTER TABLE employees ADD COLUMN access_card_id VARCHAR(50);
ALTER TABLE employees ADD COLUMN company_car_plate VARCHAR(20);
ALTER TABLE employees ADD COLUMN laptop_serial_number VARCHAR(50);
ALTER TABLE employees ADD COLUMN monitor_count INTEGER;
ALTER TABLE employees ADD COLUMN ergonomic_chair_id VARCHAR(50);
ALTER TABLE employees ADD COLUMN desk_location_id VARCHAR(50);
ALTER TABLE employees ADD COLUMN last_review_date DATE;
ALTER TABLE employees ADD COLUMN last_promotion_date DATE;
ALTER TABLE employees ADD COLUMN next_review_date DATE;
ALTER TABLE employees ADD COLUMN remote_work_status BOOLEAN;
ALTER TABLE employees ADD COLUMN travel_allowance_limit NUMERIC(10, 2);
ALTER TABLE employees ADD COLUMN total_vacation_days_accrued INTEGER;
ALTER TABLE employees ADD COLUMN total_sick_days_accrued INTEGER;
ALTER TABLE employees ADD COLUMN last_annual_bonus NUMERIC(15, 2);
ALTER TABLE employees ADD COLUMN commission_rate_percentage NUMERIC(5, 2);
ALTER TABLE employees ADD COLUMN stock_options_granted INTEGER;
ALTER TABLE employees ADD COLUMN restricted_stock_units INTEGER;
ALTER TABLE employees ADD COLUMN current_base_salary_currency VARCHAR(3);
ALTER TABLE employees ADD COLUMN hourly_rate_if_contractor NUMERIC(10, 2);
ALTER TABLE employees ADD COLUMN notice_period_months INTEGER;
ALTER TABLE employees ADD COLUMN signing_bonus NUMERIC(15, 2);
ALTER TABLE employees ADD COLUMN relocation_package_value NUMERIC(15, 2);
ALTER TABLE employees ADD COLUMN manager_feedback_summary TEXT;
ALTER TABLE employees ADD COLUMN peer_review_summary TEXT;
ALTER TABLE employees ADD COLUMN self_assessment_notes TEXT;
ALTER TABLE employees ADD COLUMN training_budget_annual NUMERIC(10, 2);
ALTER TABLE employees ADD COLUMN project_lead_indicator BOOLEAN;
ALTER TABLE employees ADD COLUMN team_lead_indicator BOOLEAN;
ALTER TABLE employees ADD COLUMN department_head_indicator BOOLEAN;
ALTER TABLE employees ADD COLUMN board_member_indicator BOOLEAN;
ALTER TABLE employees ADD COLUMN full_time_equivalent_ratio NUMERIC(3, 2);
ALTER TABLE employees ADD COLUMN shift_pattern_description TEXT;
ALTER TABLE employees ADD COLUMN internal_wiki_page_url TEXT;
ALTER TABLE employees ADD COLUMN slack_user_id VARCHAR(50);
ALTER TABLE employees ADD COLUMN jira_user_id VARCHAR(50);
ALTER TABLE employees ADD COLUMN confluence_user_id VARCHAR(50);
ALTER TABLE employees ADD COLUMN github_username VARCHAR(100);
ALTER TABLE employees ADD COLUMN docker_hub_username VARCHAR(100);
ALTER TABLE employees ADD COLUMN aws_iam_username VARCHAR(100);
ALTER TABLE employees ADD COLUMN azure_ad_object_id VARCHAR(100);
ALTER TABLE employees ADD COLUMN google_workspace_email VARCHAR(100);
ALTER TABLE employees ADD COLUMN personal_emergency_contact_email VARCHAR(100);
ALTER TABLE employees ADD COLUMN blood_donor_status BOOLEAN;
ALTER TABLE employees ADD COLUMN allergic_reactions_info TEXT;
ALTER TABLE employees ADD COLUMN medical_notes_confidential TEXT;
ALTER TABLE employees ADD COLUMN uniform_size VARCHAR(10);
ALTER TABLE employees ADD COLUMN shoe_size VARCHAR(10);
ALTER TABLE employees ADD COLUMN preferred_office_snacks TEXT;
ALTER TABLE employees ADD COLUMN office_anniversary_date DATE;
ALTER TABLE employees ADD COLUMN favorite_team_member_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN extracurricular_hobbies TEXT;
ALTER TABLE employees ADD COLUMN volunteer_hours_per_year INTEGER;
ALTER TABLE employees ADD COLUMN patent_applications_count INTEGER;
ALTER TABLE employees ADD COLUMN academic_publications_count INTEGER;
ALTER TABLE employees ADD COLUMN award_recognition_notes TEXT;
ALTER TABLE employees ADD COLUMN previous_employer_reference_status VARCHAR(50);
ALTER TABLE employees ADD COLUMN background_check_completion_date DATE;
ALTER TABLE employees ADD COLUMN nondisclosure_agreement_signed BOOLEAN;
ALTER TABLE employees ADD COLUMN intellectual_property_agreement_signed BOOLEAN;
ALTER TABLE employees ADD COLUMN ethics_training_completion_date DATE;
ALTER TABLE employees ADD COLUMN data_privacy_training_completion_date DATE;
ALTER TABLE employees ADD COLUMN internal_directory_visibility BOOLEAN;
ALTER TABLE employees ADD COLUMN emergency_evacuation_assembly_point VARCHAR(50)