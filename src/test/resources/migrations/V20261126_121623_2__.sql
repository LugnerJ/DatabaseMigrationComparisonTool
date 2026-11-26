DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employee_details;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_user;
DROP ROLE IF EXISTS analyst_user;

CREATE TABLE departments (
    department_id INTEGER PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    budget NUMERIC(15, 2),
    location VARCHAR(200),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employee_details (
    employee_id INTEGER PRIMARY KEY,
    first_name VARCHAR(50),
    last_name VARCHAR(50),
    email VARCHAR(100) UNIQUE,
    department_id INTEGER REFERENCES departments(department_id),
    hire_date DATE,
    base_salary INTEGER,
    is_active BOOLEAN DEFAULT TRUE,
    contract_type VARCHAR(20)
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(200) NOT NULL,
    start_date DATE,
    end_date DATE,
    priority_level INTEGER,
    lead_employee_id INTEGER REFERENCES employee_details(employee_id),
    status VARCHAR(50)
);

CREATE TABLE project_members (
    member_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employee_details(employee_id),
    role_description TEXT,
    assigned_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title VARCHAR(255),
    assigned_to INTEGER REFERENCES employee_details(employee_id),
    due_date DATE,
    is_completed BOOLEAN DEFAULT FALSE,
    priority_score INTEGER,
    estimated_hours INTEGER,
    actual_hours INTEGER,
    description TEXT,
    created_by VARCHAR(50)
);

CREATE ROLE manager_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE analyst_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON departments TO manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON employee_details TO manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_members TO manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO manager_user;

GRANT SELECT ON departments TO analyst_user;
GRANT SELECT ON employee_details TO analyst_user;
GRANT SELECT ON projects TO analyst_user;
GRANT SELECT ON project_members TO analyst_user;
GRANT SELECT ON project_tasks TO analyst_user;

INSERT INTO departments (department_id, name, budget, location) VALUES (1, 'Engineering', 5000000, 'Building A');
INSERT INTO departments (department_id, name, budget, location) VALUES (2, 'Marketing', 2000000, 'Building B');
INSERT INTO departments (department_id, name, budget, location) VALUES (3, 'HR', 1000000, 'Building C');

INSERT INTO employee_details (employee_id, first_name, last_name, email, department_id, hire_date, base_salary, is_active, contract_type) VALUES (101, 'Alice', 'Smith', 'alice@company.com', 1, '2020-01-15', 95000, TRUE, 'Full-Time');
INSERT INTO employee_details (employee_id, first_name, last_name, email, department_id, hire_date, base_salary, is_active, contract_type) VALUES (102, 'Bob', 'Jones', 'bob@company.com', 1, '2021-03-22', 85000, TRUE, 'Full-Time');
INSERT INTO employee_details (employee_id, first_name, last_name, email, department_id, hire_date, base_salary, is_active, contract_type) VALUES (103, 'Charlie', 'Brown', 'charlie@company.com', 2, '2019-11-10', 75000, TRUE, 'Full-Time');

INSERT INTO projects (project_id, project_name, start_date, end_date, priority_level, lead_employee_id, status) VALUES (5001, 'Cloud Migration', '2023-06-01', '2024-01-01', 1, 101, 'In-Progress');
INSERT INTO projects (project_id, project_name, start_date, end_date, priority_level, lead_employee_id, status) VALUES (5002, 'Brand Refresh', '2023-08-15', '2023-12-01', 2, 103, 'Planning');

INSERT INTO project_tasks (task_id, project_id, title, assigned_to, due_date, is_completed, priority_score, estimated_hours, actual_hours, description, created_by) VALUES (9001, 5001, 'Server Setup', 102, '2023-07-01', TRUE, 10, 40, 35, 'Configure cloud instances', 'Admin');
INSERT INTO project_tasks (task_id, project_id, title, assigned_to, due_date, is_completed, priority_score, estimated_hours, actual_hours, description, created_by) VALUES (9002, 5001, 'Database Migration', 101, '2023-09-01', FALSE, 9, 120, 0, 'Move records to Postgres', 'Admin');
INSERT INTO project_tasks (task_id, project_id, title, assigned_to, due_date, is_completed, priority_score, estimated_hours, actual_hours, description, created_by) VALUES (9003, 5002, 'Logo Design', 103, '2023-09-30', FALSE, 5, 60, 10, 'Create new vector assets', 'Admin');

ALTER TABLE employee_details ADD COLUMN middle_name VARCHAR(50);
ALTER TABLE employee_details ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employee_details ADD COLUMN emergency_contact_name VARCHAR(100);
ALTER TABLE employee_details ADD COLUMN emergency_contact_phone VARCHAR(20);
ALTER TABLE employee_details ADD COLUMN bank_account_number VARCHAR(50);
ALTER TABLE employee_details ADD COLUMN tax_id VARCHAR(50);
ALTER TABLE employee_details ADD COLUMN office_number VARCHAR(10);
ALTER TABLE employee_details ADD COLUMN parking_spot_number VARCHAR(10);
ALTER TABLE employee_details ADD COLUMN remote_work_eligibility BOOLEAN DEFAULT FALSE;
ALTER TABLE employee_details ADD COLUMN preferred_language VARCHAR(20);
ALTER TABLE employee_details ADD COLUMN termination_date DATE;
ALTER TABLE employee_details ADD COLUMN bonus_percentage NUMERIC(5,2);
ALTER TABLE employee_details ADD COLUMN certification_level VARCHAR(50);
ALTER TABLE employee_details ADD COLUMN blood_type VARCHAR(5);
ALTER TABLE employee_details ADD COLUMN security_clearance_level INTEGER;
ALTER TABLE employee_details ADD COLUMN assigned_manager_id INTEGER;
ALTER TABLE employee_details ADD COLUMN last_login_ip VARCHAR(45);
ALTER TABLE employee_details ADD COLUMN internal_wiki_url TEXT;
ALTER TABLE employee_details ADD COLUMN hardware_id VARCHAR(50);
ALTER TABLE employee_details ADD COLUMN desk_location_id INTEGER;
ALTER TABLE employee_details ADD COLUMN primary_skillset VARCHAR(255);
ALTER TABLE employee_details ADD COLUMN secondary_skillset VARCHAR(255);
ALTER TABLE employee_details ADD COLUMN years_of_experience INTEGER;
ALTER TABLE employee_details ADD COLUMN linkedin_profile_url TEXT;
ALTER TABLE employee_details ADD COLUMN github_username VARCHAR(100);
ALTER TABLE employee_details ADD COLUMN slack_username VARCHAR(100);
ALTER TABLE employee_details ADD COLUMN zoom_id VARCHAR(50);
ALTER TABLE employee_details ADD COLUMN training_completion_date DATE;
ALTER TABLE employee_details ADD COLUMN feedback_score NUMERIC(3,2);
ALTER TABLE employee_details ADD COLUMN last_promotion_date DATE;
ALTER TABLE employee_details ADD COLUMN employee_status_code VARCHAR(10);
ALTER TABLE employee_details ADD COLUMN building_access_code VARCHAR(50);
ALTER TABLE employee_details ADD COLUMN locker_id VARCHAR(20);
ALTER TABLE employee_details ADD COLUMN company_car_id VARCHAR(50);
ALTER TABLE employee_details ADD COLUMN travel_allowance_daily NUMERIC(10,2);
ALTER TABLE employee_details ADD COLUMN current_project_count INTEGER;
ALTER TABLE employee_details ADD COLUMN shift_pattern VARCHAR(50);
ALTER TABLE employee_details ADD COLUMN emergency_info_url TEXT;
ALTER TABLE employee_details ADD COLUMN blood_donor_status BOOLEAN;
ALTER TABLE employee_details ADD COLUMN allergy_notes TEXT;
ALTER TABLE employee_details ADD COLUMN dietary_restriction VARCHAR(100);
ALTER TABLE employee_details ADD COLUMN eyecolor VARCHAR(20);
ALTER TABLE employee_details ADD COLUMN height_cm INTEGER;
ALTER TABLE employee_details ADD COLUMN weight_kg NUMERIC(5,2);
ALTER TABLE employee_details ADD COLUMN signature_image_path TEXT;
ALTER TABLE employee_details ADD COLUMN internal_notes TEXT;
ALTER TABLE employee_details ADD COLUMN previous_employer_name VARCHAR(100);
ALTER TABLE employee_details ADD COLUMN education_degree VARCHAR(100);
ALTER TABLE employee_details ADD COLUMN university_name VARCHAR(100);
ALTER TABLE employee_details ADD COLUMN graduation_year INTEGER;
ALTER TABLE employee_details ADD COLUMN home_address TEXT;
ALTER TABLE employee_details ADD COLUMN personal_email VARCHAR(100);
ALTER TABLE employee_details ADD COLUMN spouse_name VARCHAR(100);
ALTER TABLE employee_details ADD COLUMN number_of_children INTEGER;
ALTER TABLE employee_details ADD COLUMN favorite_color VARCHAR(20);
ALTER TABLE employee_details ADD COLUMN shoe_size NUMERIC(4,1);
ALTER TABLE employee_details ADD COLUMN uniform_size VARCHAR(10);
ALTER TABLE employee_details ADD COLUMN favorite_snack VARCHAR(50);
ALTER TABLE employee_details ADD COLUMN hobby_description TEXT;
ALTER TABLE employee_details ADD COLUMN weekly_working_hours INTEGER;
ALTER TABLE employee_details ADD COLUMN max_vacation_days INTEGER;
ALTER TABLE employee_details ADD COLUMN used_vacation_days INTEGER;
ALTER TABLE employee_details ADD COLUMN sick_days_taken INTEGER;
ALTER TABLE employee_details ADD COLUMN last_review_summary TEXT;
ALTER TABLE employee_details ADD COLUMN performance_rating INTEGER;
ALTER TABLE employee_details ADD COLUMN potential_rating INTEGER;
ALTER TABLE employee_details ADD COLUMN team_player_score NUMERIC(3,2);
ALTER TABLE employee_details ADD COLUMN leadership_potential BOOLEAN;
ALTER TABLE employee_details ADD COLUMN mobility_willingness BOOLEAN;
ALTER TABLE employee_details ADD COLUMN relocation_package_value NUMERIC(12,2);
ALTER TABLE employee_details ADD COLUMN sabbatical_start_date DATE;
ALTER TABLE employee_details ADD COLUMN sabbatical_end_date DATE;
ALTER TABLE employee_details ADD COLUMN union_member BOOLEAN;
ALTER TABLE employee_details ADD COLUMN union_number VARCHAR(50);
ALTER TABLE employee_details ADD COLUMN pension_fund_id VARCHAR(50);
ALTER TABLE employee_details ADD COLUMN insurance_plan_id VARCHAR(50);
ALTER TABLE employee_details ADD COLUMN life_insurance_beneficiary VARCHAR(100);
ALTER TABLE employee_details ADD COLUMN retirement_age_target INTEGER;
ALTER TABLE employee_details ADD COLUMN expected_retirement_year INTEGER;
ALTER TABLE employee_details ADD COLUMN work_visa_status VARCHAR(50);
ALTER TABLE employee_details ADD COLUMN passport_number VARCHAR(50);
ALTER TABLE employee_details ADD COLUMN passport_expiry_date DATE;
ALTER TABLE employee_details ADD COLUMN home_country VARCHAR(50);
ALTER TABLE employee_details ADD COLUMN native_language VARCHAR(50);
ALTER TABLE employee_details ADD COLUMN secondary_language VARCHAR(50);
ALTER TABLE employee_details ADD COLUMN software_certs_list TEXT;
ALTER TABLE employee_details ADD COLUMN hardware_inventory_list TEXT;
ALTER TABLE employee_details ADD COLUMN security_badge_id VARCHAR(50);
ALTER TABLE employee_details ADD COLUMN security_access_zone_id INTEGER;
ALTER TABLE employee_details ADD COLUMN last_security_training_date DATE;
ALTER TABLE employee_details ADD COLUMN next_security_training_date DATE;
ALTER TABLE employee_details ADD COLUMN emergency_contact_relationship VARCHAR(50)