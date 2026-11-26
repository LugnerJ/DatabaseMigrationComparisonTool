DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS data_analyst;

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER data_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE employees (
    employee_id INT PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    hire_date DATE,
    salary NUMERIC(12, 2),
    is_active BOOLEAN DEFAULT TRUE,
    department_code VARCHAR(10)
);

CREATE TABLE departments (
    dept_id INT PRIMARY KEY,
    dept_name VARCHAR(100),
    location VARCHAR(100),
    budget NUMERIC(15, 2)
);

CREATE TABLE projects (
    project_id INT PRIMARY KEY,
    project_name VARCHAR(200),
    start_date DATE,
    end_date DATE,
    owner_id INT REFERENCES employees(employee_id),
    status VARCHAR(50)
);

CREATE TABLE project_members (
    assignment_id INT PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    employee_id INT REFERENCES employees(employee_id),
    role VARCHAR(50)
);

CREATE TABLE project_tasks (
    task_id INT PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    task_description TEXT,
    priority INT,
    assigned_to INT REFERENCES employees(employee_id),
    due_date DATE
);

INSERT INTO departments VALUES (1, 'Engineering', 'Building A', 500000.00);
INSERT INTO departments VALUES (2, 'Design', 'Building B', 250000.00);
INSERT INTO employees VALUES (101, 'Alice', 'Smith', 'alice@company.com', '2020-01-15', 85000.00, TRUE, 'D01');
INSERT INTO employees VALUES (102, 'Bob', 'Jones', 'bob@company.com', '2021-03-22', 72000.00, TRUE, 'D02');
INSERT INTO projects VALUES (1, 'Cloud Migration', '2023-06-01', '2023-12-31', 101, 'In Progress');
INSERT INTO project_tasks VALUES (5001, 1, 'Analyze legacy database schema', 1, 101, '2023-07-01');
INSERT INTO project_tasks VALUES (5002, 1, 'Implement API endpoints', 2, 102, '2023-08-15');
INSERT INTO project_members VALUES (9001, 1, 101, 'Lead');
INSERT INTO project_members VALUES (9002, 1, 102, 'Developer');

GRANT SELECT ON employees TO project_manager;
GRANT SELECT, INSERT, UPDATE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO project_manager;
GRANT SELECT ON employees TO data_analyst;
GRANT SELECT ON projects TO data_analyst;
GRANT SELECT ON project_tasks TO data_analyst;
GRANT SELECT ON departments TO data_analyst;

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(200);
ALTER TABLE employees ADD COLUMN office_building VARCHAR(50);
ALTER TABLE employees ADD COLUMN remote_work_eligible BOOLEAN;
ALTER TABLE employees ADD COLUMN annual_leave_days INT;
ALTER TABLE employees ADD COLUMN sick_leave_days INT;
ALTER TABLE employees ADD COLUMN job_title VARCHAR(100);
ALTER TABLE employees ADD COLUMN direct_manager_id INT;
ALTER TABLE employees ADD COLUMN personal_email VARCHAR(255);
ALTER TABLE employees ADD COLUMN social_security_number VARCHAR(11);
ALTER TABLE employees ADD COLUMN date_of_birth DATE;
ALTER TABLE employees ADD COLUMN gender VARCHAR(10);
ALTER TABLE employees ADD COLUMN citizenship VARCHAR(50);
ALTER TABLE employees ADD COLUMN blood_type VARCHAR(5);
ALTER TABLE employees ADD COLUMN allergies TEXT;
ALTER TABLE employees ADD COLUMN education_level VARCHAR(50);
ALTER TABLE employees ADD COLUMN university_name VARCHAR(150);
ALTER TABLE employees ADD COLUMN graduation_year INT;
ALTER TABLE employees ADD COLUMN skill_set TEXT;
ALTER TABLE employees ADD COLUMN performance_rating INT;
ALTER TABLE employees ADD COLUMN last_review_date DATE;
ALTER TABLE employees ADD COLUMN security_clearance_level INT;
ALTER TABLE employees ADD COLUMN parking_spot_number INT;
ALTER TABLE employees ADD COLUMN access_card_id VARCHAR(50);
ALTER TABLE employees ADD COLUMN language_spoken_primary VARCHAR(50);
ALTER TABLE employees ADD COLUMN language_spoken_secondary VARCHAR(50);
ALTER TABLE employees ADD COLUMN marital_status VARCHAR(20);
ALTER TABLE employees ADD COLUMN visa_status VARCHAR(50);
ALTER TABLE employees ADD COLUMN tax_code VARCHAR(20);
ALTER TABLE employees ADD COLUMN current_address_street VARCHAR(255);
ALTER TABLE employees ADD COLUMN current_address_city VARCHAR(100);
ALTER TABLE employees ADD COLUMN current_address_state VARCHAR(50);
ALTER TABLE employees ADD COLUMN current_address_zip VARCHAR(20);
ALTER TABLE employees ADD COLUMN emergency_phone VARCHAR(20);
ALTER TABLE employees ADD COLUMN pension_plan_id INT;
ALTER TABLE employees ADD COLUMN health_insurance_provider VARCHAR(100);
ALTER TABLE employees ADD COLUMN life_insurance_amount NUMERIC(15, 2);
ALTER TABLE employees ADD COLUMN probation_end_date DATE;
ALTER TABLE employees ADD COLUMN contract_type VARCHAR(50);
ALTER TABLE employees ADD COLUMN union_member BOOLEAN;
ALTER TABLE employees ADD COLUMN internal_messenger_handle VARCHAR(100);
ALTER TABLE employees ADD COLUMN time_zone_preference VARCHAR(50);
ALTER TABLE employees ADD COLUMN preferred_work_hours VARCHAR(50);
ALTER TABLE employees ADD COLUMN lunch_break_preference VARCHAR(50);
ALTER TABLE employees ADD COLUMN equipment_laptop_model VARCHAR(100);
ALTER TABLE employees ADD COLUMN equipment_monitor_count INT;
ALTER TABLE employees ADD COLUMN desk_location_grid VARCHAR(10);
ALTER TABLE employees ADD COLUMN primary_project_id INT;
ALTER TABLE employees ADD COLUMN secondary_project_id INT;
ALTER TABLE employees ADD COLUMN overtime_eligible BOOLEAN;
ALTER TABLE employees ADD COLUMN training_budget_allocated NUMERIC(10, 2);
ALTER TABLE employees ADD COLUMN corporate_credit_card_limit NUMERIC(10, 2);
ALTER TABLE employees ADD COLUMN travel_preference_seat VARCHAR(20);
ALTER TABLE employees ADD COLUMN dietary_restriction TEXT;
ALTER TABLE employees ADD COLUMN favorite_team_color VARCHAR(20);
ALTER TABLE employees ADD COLUMN office_key_id INT;
ALTER TABLE employees ADD COLUMN vehicle_plate_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN library_card_id VARCHAR(50);
ALTER TABLE employees ADD COLUMN professional_certification_list TEXT;
ALTER TABLE employees ADD COLUMN hobby_description TEXT;
ALTER TABLE employees ADD COLUMN community_service_hours INT;
ALTER TABLE employees ADD COLUMN patent_count INT;
ALTER TABLE employees ADD COLUMN publication_count INT;
ALTER TABLE employees ADD COLUMN mentor_id INT;
ALTER TABLE employees ADD COLUMN mentee_id INT;
ALTER TABLE employees ADD COLUMN weekly_meeting_hours INT;
ALTER TABLE employees ADD COLUMN standup_group_id INT;
ALTER TABLE employees ADD COLUMN coffee_preference VARCHAR(50);
ALTER TABLE employees ADD COLUMN desk_plant_name VARCHAR(50);
ALTER TABLE employees ADD COLUMN preferred_ide VARCHAR(50);
ALTER TABLE employees ADD COLUMN keyboard_type VARCHAR(50);
ALTER TABLE employees ADD COLUMN standing_desk_installed BOOLEAN;
ALTER TABLE employees ADD COLUMN ergonomic_chair_id VARCHAR(50);
ALTER TABLE employees ADD COLUMN dual_monitor_stand_status BOOLEAN;
ALTER TABLE employees ADD COLUMN noise_cancelling_headset_id VARCHAR(50);
ALTER TABLE employees ADD COLUMN software_license_id VARCHAR(50);
ALTER TABLE employees ADD COLUMN slack_channel_primary VARCHAR(100);
ALTER TABLE employees ADD COLUMN jira_username VARCHAR(100);
ALTER TABLE employees ADD COLUMN confluence_username VARCHAR(100);
ALTER TABLE employees ADD COLUMN github_username VARCHAR(100);
ALTER TABLE employees ADD COLUMN gitlab_username VARCHAR(100);
ALTER TABLE employees ADD COLUMN bitbucket_username VARCHAR(100);
ALTER TABLE employees ADD COLUMN stackoverflow_reputation INT;
ALTER TABLE employees ADD COLUMN twitter_handle VARCHAR(100);
ALTER TABLE employees ADD COLUMN linkedin_url VARCHAR(255);
ALTER TABLE employees ADD COLUMN personal_website_url VARCHAR(255);
ALTER TABLE employees ADD COLUMN bio_text TEXT;
ALTER TABLE employees ADD COLUMN resume_file_path VARCHAR(255);
ALTER TABLE employees ADD COLUMN profile_picture_path VARCHAR(255);
ALTER TABLE employees ADD COLUMN employment_status_history TEXT;
ALTER TABLE employees ADD COLUMN emergency_contact_relationship VARCHAR(50)