DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS developer_role;
DROP ROLE IF EXISTS intern_user;

CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    location VARCHAR(100),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    emp_id INTEGER PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE,
    hire_date DATE,
    dept_id INTEGER REFERENCES departments(dept_id),
    job_title VARCHAR(50),
    salary INTEGER,
    active BOOLEAN DEFAULT TRUE
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(100) NOT NULL,
    start_date DATE,
    end_date DATE,
    priority VARCHAR(20),
    budget_allocated INTEGER
);

CREATE TABLE project_members (
    member_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    emp_id INTEGER REFERENCES employees(emp_id),
    role VARCHAR(50)
);

CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_name VARCHAR(200),
    assigned_to INTEGER REFERENCES employees(emp_id),
    due_date TIMESTAMP,
    status VARCHAR(20)
);

CREATE TABLE task_comments (
    comment_id INTEGER PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(task_id),
    comment_text TEXT,
    created_by INTEGER REFERENCES employees(emp_id),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(task_id),
    emp_id INTEGER REFERENCES employees(emp_id),
    hours_worked INTEGER,
    assignment_date DATE
);

CREATE ROLE manager_role;
CREATE ROLE developer_role;
CREATE USER intern_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO manager_role;
GRANT SELECT, INSERT, UPDATE ON employees TO manager_role;
GRANT SELECT, INSERT, UPDATE ON projects TO manager_role;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO manager_role;

GRANT SELECT ON departments TO developer_role;
GRANT SELECT ON employees TO developer_role;
GRANT SELECT, UPDATE ON project_tasks TO developer_role;
GRANT SELECT, INSERT ON task_comments TO developer_role;

GRANT SELECT ON projects TO intern_user;
GRANT SELECT ON project_tasks TO intern_user;

INSERT INTO departments VALUES (1, 'Engineering', 'Building A', 500000);
INSERT INTO departments VALUES (2, 'HR', 'Building B', 100000);
INSERT INTO departments VALUES (3, 'Marketing', 'Building C', 250000);

INSERT INTO employees VALUES (101, 'John', 'Doe', 'john@company.com', '2020-01-01', 1, 'Manager', 90000, TRUE);
INSERT INTO employees VALUES (102, 'Jane', 'Smith', 'jane@company.com', '2021-05-15', 1, 'Developer', 80000, TRUE);
INSERT INTO employees VALUES (103, 'Bob', 'Brown', 'bob@company.com', '2022-02-10', 2, 'HR Specialist', 60000, TRUE);

INSERT INTO projects VALUES (501, 'Database Migration', '2023-01-01', '2023-12-31', 'High', 50000);
INSERT INTO projects VALUES (502, 'Cloud Transition', '2023-06-01', '2024-06-01', 'Medium', 75000);

INSERT INTO project_tasks VALUES (1001, 501, 'Setup DB Cluster', 102, '2023-02-01', 'Completed');
INSERT INTO project_tasks VALUES (1002, 501, 'Data Migration Scripts', 102, '2023-03-01', 'In Progress');
INSERT INTO project_tasks VALUES (1003, 502, 'AWS Configuration', 101, '2023-07-01', 'Pending');

INSERT INTO task_comments VALUES (1, 1001, 'Cluster initialized successfully', 101, '2023-02-02 10:00:00');
INSERT INTO task_comments VALUES (2, 1002, 'Starting schema translation', 102, '2023-03-02 11:00:00');

INSERT INTO project_assignments VALUES (1, 1001, 102, 40, '2023-02-01');
INSERT INTO project_assignments VALUES (2, 1002, 102, 20, '2023-03-01');

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(50);
ALTER TABLE employees ADD COLUMN social_security_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN emergency_contact_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN emergency_contact_phone VARCHAR(20);
ALTER TABLE employees ADD COLUMN remote_work_status BOOLEAN;
ALTER TABLE employees ADD COLUMN office_floor INTEGER;
ALTER TABLE employees ADD COLUMN workstation_id VARCHAR(20);
ALTER TABLE employees ADD COLUMN parking_spot_id VARCHAR(20);
ALTER TABLE employees ADD COLUMN last_login TIMESTAMP;
ALTER TABLE employees ADD COLUMN profile_picture_url TEXT;
ALTER TABLE employees ADD COLUMN bio TEXT;
ALTER TABLE employees ADD COLUMN certifications TEXT;
ALTER TABLE employees ADD COLUMN language_proficiency TEXT;
ALTER TABLE employees ADD COLUMN preferred_pronouns VARCHAR(20);
ALTER TABLE employees ADD COLUMN blood_type VARCHAR(5);
ALTER TABLE employees ADD COLUMN allergies TEXT;
ALTER TABLE employees ADD COLUMN anniversary_date DATE;
ALTER TABLE employees ADD COLUMN performance_rating NUMERIC(3,2);
ALTER TABLE employees ADD COLUMN disciplinary_record TEXT;
ALTER TABLE employees ADD COLUMN termination_date DATE;
ALTER TABLE employees ADD COLUMN exit_reason TEXT;
ALTER TABLE employees ADD COLUMN vacation_days_accrued INTEGER;
ALTER TABLE employees ADD COLUMN sick_days_accrued INTEGER;
ALTER TABLE employees ADD COLUMN health_insurance_plan VARCHAR(50);
ALTER TABLE employees ADD COLUMN retirement_plan_contribution NUMERIC(5,2);
ALTER TABLE employees ADD COLUMN salary_review_date DATE;
ALTER TABLE employees ADD COLUMN last_promotion_date DATE;
ALTER TABLE employees ADD COLUMN direct_manager_id INTEGER;
ALTER TABLE employees ADD COLUMN project_lead_status BOOLEAN;
ALTER TABLE employees ADD COLUMN overtime_eligible BOOLEAN;
ALTER TABLE employees ADD COLUMN travel_allowance NUMERIC(10,2);
ALTER TABLE employees ADD COLUMN meal_allowance NUMERIC(10,2);
ALTER TABLE employees ADD COLUMN vehicle_allowance NUMERIC(10,2);
ALTER TABLE employees ADD COLUMN gym_membership_status BOOLEAN;
ALTER TABLE employees ADD COLUMN parking_fee_exempt BOOLEAN;
ALTER TABLE employees ADD COLUMN building_access_level INTEGER;
ALTER TABLE employees ADD COLUMN security_clearance_level INTEGER;
ALTER TABLE employees ADD COLUMN hardware_laptop_assigned BOOLEAN;
ALTER TABLE employees ADD COLUMN hardware_monitor_count INTEGER;
ALTER TABLE employees ADD COLUMN software_licenses_assigned TEXT;
ALTER TABLE employees ADD COLUMN jira_username VARCHAR(50);
ALTER TABLE employees ADD COLUMN slack_username VARCHAR(50);
ALTER TABLE employees ADD COLUMN github_username VARCHAR(50);
ALTER TABLE employees ADD COLUMN zoom_id VARCHAR(50);
ALTER TABLE employees ADD COLUMN office_extension VARCHAR(10);
ALTER TABLE employees ADD COLUMN internal_wiki_contributor BOOLEAN;
ALTER TABLE employees ADD COLUMN mentor_assigned_id INTEGER;
ALTER TABLE employees ADD COLUMN mentee_count INTEGER;
ALTER TABLE employees ADD COLUMN training_hours_completed INTEGER;
ALTER TABLE employees ADD COLUMN volunteer_hours_recorded INTEGER;
ALTER TABLE employees ADD COLUMN stock_options_granted INTEGER;
ALTER TABLE employees ADD COLUMN vesting_completion_date DATE;
ALTER TABLE employees ADD COLUMN spouse_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN number_of_children INTEGER;
ALTER TABLE employees ADD COLUMN home_address TEXT;
ALTER TABLE employees ADD COLUMN secondary_email VARCHAR(100);
ALTER TABLE employees ADD COLUMN alternative_phone VARCHAR(20);
ALTER TABLE employees ADD COLUMN drivers_license_number VARCHAR(50);
ALTER TABLE employees ADD COLUMN visa_status VARCHAR(50);
ALTER TABLE employees ADD COLUMN passport_number VARCHAR(50);
ALTER TABLE employees ADD COLUMN nationality VARCHAR(50);
ALTER TABLE employees ADD COLUMN ethnicity VARCHAR(50);
ALTER TABLE employees ADD COLUMN religious_affiliation VARCHAR(50);
ALTER TABLE employees ADD COLUMN political_affiliation VARCHAR(50);
ALTER TABLE employees ADD COLUMN disability_status BOOLEAN;
ALTER TABLE employees ADD COLUMN military_service_years INTEGER;
ALTER TABLE employees ADD COLUMN previous_employer_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN professional_society_memberships TEXT;
ALTER TABLE employees ADD COLUMN publication_list TEXT;
ALTER TABLE employees ADD COLUMN award_list TEXT;
ALTER TABLE employees ADD COLUMN patent_list TEXT;
ALTER TABLE employees ADD COLUMN education_degree_title VARCHAR(100);
ALTER TABLE employees ADD COLUMN university_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN graduation_year INTEGER;
ALTER TABLE employees ADD COLUMN gpa NUMERIC(3,2);
ALTER TABLE employees ADD COLUMN thesis_title TEXT;
ALTER TABLE employees ADD COLUMN favorite_team VARCHAR(50);
ALTER TABLE employees ADD COLUMN hobby_list TEXT;
ALTER TABLE employees ADD COLUMN dietary_restrictions TEXT;
ALTER TABLE employees ADD COLUMN t_shirt_size VARCHAR(5);
ALTER TABLE employees ADD COLUMN desk_location_coordinates TEXT;
ALTER TABLE employees ADD COLUMN cabinet_key_id VARCHAR(20);
ALTER TABLE employees ADD COLUMN locker_id VARCHAR(20);
ALTER TABLE employees ADD COLUMN badge_issue_date DATE;
ALTER TABLE employees ADD COLUMN badge_expiration_date DATE;
ALTER TABLE employees ADD COLUMN emergency_evacuation_zone VARCHAR(10);
ALTER TABLE employees ADD COLUMN fire_safety_training_completed BOOLEAN;
ALTER TABLE employees ADD COLUMN ergonomic_chair_requested BOOLEAN;
ALTER TABLE employees ADD COLUMN stand_up_desk_requested BOOLEAN;
ALTER TABLE employees ADD COLUMN noise_canceling_headset_requested BOOLEAN;
ALTER TABLE employees ADD COLUMN coffee_preference VARCHAR(50);
ALTER TABLE employees ADD COLUMN snack_preference VARCHAR(50);
ALTER TABLE employees ADD COLUMN preferred_work_hours VARCHAR(50);
ALTER TABLE employees ADD COLUMN commute_method VARCHAR(50);
ALTER TABLE employees ADD COLUMN bike_rack_access_requested BOOLEAN;
ALTER TABLE employees ADD COLUMN personal_webpage_url TEXT;
ALTER TABLE employees ADD COLUMN portfolio_url TEXT;
ALTER TABLE employees ADD COLUMN linkedin_profile_url TEXT;
ALTER TABLE employees ADD COLUMN twitter_handle VARCHAR(50);
ALTER TABLE employees ADD COLUMN skype_username VARCHAR(50);
ALTER TABLE employees ADD COLUMN messenger_id VARCHAR(50);
ALTER TABLE employees ADD COLUMN pager_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN satellite_phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN ham_radio_callsign VARCHAR(20)