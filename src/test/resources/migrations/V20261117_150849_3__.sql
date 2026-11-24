DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS company_departments;
DROP TABLE IF EXISTS employee_records;
DROP TABLE IF EXISTS company_branches;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS analyst_role;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS data_analyst;

CREATE TABLE company_branches (
    branch_id INT PRIMARY KEY,
    branch_name VARCHAR(100) NOT NULL,
    region_code VARCHAR(10) NOT NULL,
    office_capacity INT NOT NULL,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE employee_records (
    employee_id INT PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    hire_date DATE NOT NULL,
    salary_level INT NOT NULL,
    branch_id INT REFERENCES company_branches(branch_id)
);

CREATE TABLE company_departments (
    dept_id INT PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    head_employee_id INT REFERENCES employee_records(employee_id),
    budget_limit NUMERIC(15, 2)
);

CREATE TABLE projects (
    project_id INT PRIMARY KEY,
    project_name VARCHAR(200) NOT NULL,
    start_date DATE NOT NULL,
    end_date DATE,
    dept_id INT REFERENCES company_departments(dept_id),
    priority_level INT NOT NULL
);

CREATE TABLE project_members (
    member_id INT PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    employee_id INT REFERENCES employee_records(employee_id),
    role_description TEXT
);

CREATE TABLE project_tasks (
    task_id INT PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    task_name VARCHAR(255) NOT NULL,
    assigned_to INT REFERENCES employee_records(employee_id),
    due_date DATE,
    estimated_hours INT,
    status_code VARCHAR(20)
);

CREATE ROLE manager_role;
CREATE ROLE analyst_role;

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER data_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT manager_role TO project_manager;
GRANT analyst_role TO data_analyst;

GRANT SELECT, INSERT, UPDATE ON company_branches TO manager_role;
GRANT SELECT, INSERT, UPDATE ON employee_records TO manager_role;
GRANT SELECT, INSERT, UPDATE ON company_departments TO manager_role;
GRANT SELECT, INSERT, UPDATE ON projects TO manager_role;
GRANT SELECT, INSERT, UPDATE ON project_members TO manager_role;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO manager_role;

GRANT SELECT ON company_branches TO analyst_role;
GRANT SELECT ON employee_records TO analyst_role;
GRANT SELECT ON company_departments TO analyst_role;
GRANT SELECT ON projects TO analyst_role;
GRANT SELECT ON project_tasks TO analyst_role;

INSERT INTO company_branches (branch_id, branch_name, region_code, office_capacity) VALUES (1, 'North HQ', 'N01', 500);
INSERT INTO company_branches (branch_id, branch_name, region_code, office_capacity) VALUES (2, 'South HQ', 'S01', 300);
INSERT INTO employee_records (employee_id, first_name, last_name, hire_date, salary_level, branch_id) VALUES (101, 'Alice', 'Smith', '2020-01-15', 5, 1);
INSERT INTO employee_records (employee_id, first_name, last_name, hire_date, salary_level, branch_id) VALUES (102, 'Bob', 'Jones', '2021-03-22', 3, 2);
INSERT INTO company_departments (dept_id, dept_name, head_employee_id, budget_limit) VALUES (10, 'Development', 101, 500000.00);
INSERT INTO company_departments (dept_id, dept_name, head_employee_id, budget_limit) VALUES (20, 'Analytics', 102, 250000.00);
INSERT INTO projects (project_id, project_name, start_date, dept_id, priority_level) VALUES (1001, 'Cloud Migration', '2023-01-01', 10, 1);
INSERT INTO projects (project_id, project_name, start_date, dept_id, priority_level) VALUES (1002, 'Data Warehouse', '2023-02-01', 20, 2);
INSERT INTO project_members (member_id, project_id, employee_id, role_description) VALUES (501, 1001, 101, 'Lead Architect');
INSERT INTO project_members (member_id, project_id, employee_id, role_description) VALUES (502, 1002, 102, 'Data Scientist');
INSERT INTO project_tasks (task_id, project_id, task_name, assigned_to, due_date, estimated_hours, status_code) VALUES (9001, 1001, 'Setup Servers', 101, '2023-06-01', 40, 'OPEN');
INSERT INTO project_tasks (task_id, project_id, task_name, assigned_to, due_date, estimated_hours, status_code) VALUES (9002, 1002, 'Model Training', 102, '2023-07-01', 80, 'OPEN');

ALTER TABLE company_branches ADD COLUMN contact_email VARCHAR(150);
ALTER TABLE employee_records ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE company_departments ADD COLUMN floor_number INT;
ALTER TABLE projects ADD COLUMN project_lead INT REFERENCES employee_records(employee_id);
ALTER TABLE project_members ADD COLUMN join_date DATE;
ALTER TABLE project_tasks ADD COLUMN priority_value INT;

UPDATE company_branches SET contact_email = 'north@company.com' WHERE branch_id = 1;
UPDATE company_branches SET contact_email = 'south@company.com' WHERE branch_id = 2;
UPDATE employee_records SET phone_number = '555-0101' WHERE employee_id = 101;
UPDATE employee_records SET phone_number = '555-0102' WHERE employee_id = 102;
UPDATE company_departments SET floor_number = 1 WHERE dept_id = 10;
UPDATE company_departments SET floor_number = 2 WHERE dept_id = 20;
UPDATE projects SET project_lead = 101 WHERE project_id = 1001;
UPDATE projects SET project_lead = 102 WHERE project_id = 1002;
UPDATE project_members SET join_date = '2023-01-05' WHERE member_id = 501;
UPDATE project_members SET join_date = '2023-02-10' WHERE member_id = 502;
UPDATE project_tasks SET priority_value = 10 WHERE task_id = 9001;
UPDATE project_tasks SET priority_value = 5 WHERE task_id = 9002;

ALTER TABLE company_branches ALTER COLUMN branch_name SET NOT NULL;
ALTER TABLE employee_records ALTER COLUMN first_name SET NOT NULL;
ALTER TABLE company_departments ALTER COLUMN dept_name SET NOT NULL;
ALTER TABLE projects ALTER COLUMN project_name SET NOT NULL;
ALTER TABLE project_members ALTER COLUMN project_id SET NOT NULL;
ALTER TABLE project_tasks ALTER COLUMN task_name SET NOT NULL;

ALTER TABLE employee_records ADD COLUMN office_key_card_id VARCHAR(50);
ALTER TABLE company_departments ADD COLUMN is_remote_friendly BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN is_internal BOOLEAN DEFAULT TRUE;
ALTER TABLE project_tasks ADD COLUMN dependency_task_id INT;

UPDATE company_departments SET is_remote_friendly = TRUE WHERE dept_id = 20;
UPDATE projects SET is_internal = FALSE WHERE project_id = 1002;

ALTER TABLE company_branches ADD COLUMN site_manager_name VARCHAR(100);
ALTER TABLE employee_records ADD COLUMN date_of_birth DATE;
ALTER TABLE company_departments ADD COLUMN building_code VARCHAR(10);
ALTER TABLE projects ADD COLUMN target_market VARCHAR(100);
ALTER TABLE project_members ADD COLUMN daily_allocation_percent INT;
ALTER TABLE project_tasks ADD COLUMN archived BOOLEAN DEFAULT FALSE;

UPDATE company_branches SET site_manager_name = 'Manager Alpha' WHERE branch_id = 1;
UPDATE company_branches SET site_manager_name = 'Manager Beta' WHERE branch_id = 2;
UPDATE employee_records SET date_of_birth = '1985-05-20' WHERE employee_id = 101;
UPDATE employee_records SET date_of_birth = '1990-08-15' WHERE employee_id = 102;
UPDATE company_departments SET building_code = 'BLDG-A' WHERE dept_id = 10;
UPDATE company_departments SET building_code = 'BLDG-B' WHERE dept_id = 20;
UPDATE projects SET target_market = 'Global' WHERE project_id = 1001;
UPDATE projects SET target_market = 'Internal' WHERE project_id = 1002;
UPDATE project_members SET daily_allocation_percent = 100 WHERE member_id = 501;
UPDATE project_members SET daily_allocation_percent = 50 WHERE member_id = 502;

ALTER TABLE employee_records ADD COLUMN emergency_contact_name VARCHAR(100);
ALTER TABLE company_departments ADD COLUMN active_flag BOOLEAN DEFAULT TRUE;
ALTER TABLE projects ADD COLUMN budget_currency VARCHAR(5);
ALTER TABLE project_tasks ADD COLUMN completed_date DATE;

UPDATE employee_records SET emergency_contact_name = 'Jane Doe' WHERE employee_id = 101;
UPDATE employee_records SET emergency_contact_name = 'John Doe' WHERE employee_id = 102;
UPDATE projects SET budget_currency = 'USD' WHERE project_id = 1001;
UPDATE projects SET budget_currency = 'EUR' WHERE project_id = 1002;

ALTER TABLE project_tasks ADD COLUMN task_description TEXT;

UPDATE project_tasks SET task_description = 'Initial setup of infrastructure' WHERE task_id = 9001;
UPDATE project_tasks SET task_description = 'Clean and refine data sets' WHERE task_id = 9002;

ALTER TABLE company_branches ADD COLUMN established_year INT;

UPDATE company_branches SET established_year = 2010 WHERE branch_id = 1;
UPDATE company_branches SET established_year = 2015 WHERE branch_id = 2;

ALTER TABLE project_members ADD COLUMN hourly_rate INT;

UPDATE project_members SET hourly_rate = 150 WHERE member_id = 501;
UPDATE project_members SET hourly_rate = 120 WHERE member_id = 502;

ALTER TABLE employee_records ADD COLUMN internal_rank INT;

UPDATE employee_records SET internal_rank = 1 WHERE employee_id = 101;
UPDATE employee_records SET internal_rank = 2 WHERE employee_id = 102;

ALTER TABLE projects ADD COLUMN complexity_score INT;

UPDATE projects SET complexity_score = 8 WHERE project_id = 1001;
UPDATE projects SET complexity_score = 6 WHERE project_id = 1002;

ALTER TABLE company_departments ADD COLUMN meeting_room_capacity INT;

UPDATE company_departments SET meeting_room_capacity = 20 WHERE dept_id = 10;
UPDATE company_departments SET meeting_room_capacity = 10 WHERE dept_id = 20;

ALTER TABLE project_tasks ADD COLUMN verification_status VARCHAR(20);

UPDATE project_tasks SET verification_status = 'PENDING' WHERE task_id = 9001;
UPDATE project_tasks SET verification_status = 'APPROVED' WHERE task_id = 9002;

ALTER TABLE company_branches ADD COLUMN wifi_ssid VARCHAR(50);

UPDATE company_branches SET wifi_ssid = 'HQ_SECURE' WHERE branch_id = 1;
UPDATE company_branches SET wifi_ssid = 'BRANCH_GUEST' WHERE branch_id = 2;

ALTER TABLE employee_records ADD COLUMN shift_pattern VARCHAR(20);

UPDATE employee_records SET shift_pattern = 'DAY' WHERE employee_id = 101;
UPDATE employee_records SET shift_pattern = 'FLEX' WHERE employee_id = 102;

ALTER TABLE company_departments ADD COLUMN internal_code VARCHAR(10);

UPDATE company_departments SET internal_code = 'DEP-A' WHERE dept_id = 10;
UPDATE company_departments SET internal_code = 'DEP-B' WHERE dept_id = 20;

ALTER TABLE projects ADD COLUMN status VARCHAR(20);

UPDATE projects SET status = 'ACTIVE' WHERE project_id = 1001;
UPDATE projects SET status = 'PLANNING' WHERE project_id = 1002;

ALTER TABLE project_members ADD COLUMN supervisor_id INT REFERENCES employee_records(employee_id);

UPDATE project_members SET supervisor_id = 101 WHERE member_id = 501;
UPDATE project_members SET supervisor_id = 102 WHERE member_id = 502;

ALTER TABLE project_tasks ADD COLUMN complexity_level INT;

UPDATE project_tasks SET complexity_level = 3 WHERE task_id = 9001;
UPDATE project_tasks SET complexity_level = 2 WHERE task_id = 9002;

ALTER TABLE company_branches ADD COLUMN has_parking BOOLEAN DEFAULT TRUE;

UPDATE company_branches SET has_parking = TRUE WHERE branch_id = 1;
UPDATE company_branches SET has_parking = FALSE WHERE branch_id = 2;

ALTER TABLE employee_records ADD COLUMN skill_set TEXT;

UPDATE employee_records SET skill_set = 'Java, SQL, Docker' WHERE employee_id = 101;
UPDATE employee_records SET skill_set = 'Python, R, Tableau' WHERE employee_id = 102;

ALTER TABLE company_departments ADD COLUMN primary_software VARCHAR(50);

UPDATE company_departments SET primary_software = 'Jira' WHERE dept_id = 10;
UPDATE company_departments SET primary_software = 'Tableau' WHERE dept_id = 20;

ALTER TABLE projects ADD COLUMN estimated_cost INT;

UPDATE projects SET estimated_cost = 100000 WHERE project_id = 1001;
UPDATE projects SET estimated_cost = 50000 WHERE project_id = 1002;

ALTER TABLE project_members ADD COLUMN access_level INT;

UPDATE project_members SET access_level = 1 WHERE member_id = 501;
UPDATE project_members SET access_level = 2 WHERE member_id = 502;

ALTER TABLE project_tasks ADD COLUMN is_recurring BOOLEAN DEFAULT FALSE;

UPDATE project_tasks SET is_recurring = TRUE WHERE task_id = 9001;
UPDATE project_tasks SET is_recurring = FALSE WHERE task_id = 9002;

ALTER TABLE company_branches ADD COLUMN manager_email VARCHAR(100);

UPDATE company_branches SET manager_email = 'm1@company.com' WHERE branch_id = 1;
UPDATE company_branches SET manager_email = 'm2@company.com' WHERE branch_id = 2;

ALTER TABLE employee_records ADD COLUMN performance_rating FLOAT;

UPDATE employee_records SET performance_rating = 4.5 WHERE employee_id = 101;
UPDATE employee_records SET performance_rating = 4.8 WHERE employee_id = 102;

ALTER TABLE company_departments ADD COLUMN creation_date DATE;

UPDATE company_departments SET creation_date = '2010-01-01' WHERE dept_id = 10;
UPDATE company_departments SET creation_date = '2015-06-01' WHERE dept_id = 20;

ALTER TABLE projects ADD COLUMN project_owner VARCHAR(100);

UPDATE projects SET project_owner = 'Corporate' WHERE project_id = 1001;
UPDATE projects SET project_owner = 'Regional' WHERE project_id = 1002;

ALTER TABLE project_members ADD COLUMN is_active BOOLEAN DEFAULT TRUE;

UPDATE project_members SET is_active = TRUE WHERE member_id = 501;
UPDATE project_members SET is_active = TRUE WHERE member_id = 502;

ALTER TABLE project_tasks ADD COLUMN tag_category VARCHAR(50);

UPDATE project_tasks SET tag_category = 'Technical' WHERE task_id = 9001;
UPDATE project_tasks SET tag_category = 'Research' WHERE task_id = 9002;

ALTER TABLE company_branches ADD COLUMN security_level INT;

UPDATE company_branches SET security_level = 3 WHERE branch_id = 1;
UPDATE company_branches SET security_level = 2 WHERE branch_id = 2;

ALTER TABLE employee_records ADD COLUMN job_title VARCHAR(100);

UPDATE employee_records SET job_title = 'Lead Developer' WHERE employee_id = 101;
UPDATE employee_records SET job_title = 'Data Analyst' WHERE employee_id = 102;

ALTER TABLE company_departments ADD COLUMN focus_area VARCHAR(100);

UPDATE company_departments SET focus_area = 'Software' WHERE dept_id = 10;
UPDATE company_departments SET focus_area = 'Business Intelligence' WHERE dept_id = 20;

ALTER TABLE projects ADD COLUMN deadline_date DATE;

UPDATE projects SET deadline_date = '2024-12-31' WHERE project_id = 1001;
UPDATE projects SET deadline_date = '2024-06-30' WHERE project_id = 1002;

ALTER TABLE project_members ADD COLUMN notes TEXT;

UPDATE project_members SET notes = 'Senior member' WHERE member_id = 501;
UPDATE project_members SET notes = 'Temporary assignment' WHERE member_id = 502;

ALTER TABLE project_tasks ADD COLUMN reviewer_id INT REFERENCES employee_records(employee_id);

UPDATE project_tasks SET reviewer_id = 101 WHERE task_id = 9001;
UPDATE project_tasks SET reviewer_id = 102 WHERE task_id = 9002;

ALTER TABLE company_branches ADD COLUMN emergency_number VARCHAR(20);

UPDATE company_branches SET emergency_number = '911' WHERE branch_id = 1;
UPDATE company_branches SET emergency_number = '112' WHERE branch_id = 2;

ALTER TABLE employee_records ADD COLUMN is_contractor BOOLEAN DEFAULT FALSE;

UPDATE employee_records SET is_contractor = FALSE WHERE employee_id = 101;
UPDATE employee_records SET is_contractor = TRUE WHERE employee_id = 102;

ALTER TABLE company_departments ADD COLUMN budget_currency VARCHAR(5);

UPDATE company_departments SET budget_currency = 'USD' WHERE dept_id = 10;
UPDATE company_departments SET budget_currency = 'EUR' WHERE dept_id = 20;

ALTER TABLE projects ADD COLUMN priority_score INT;

UPDATE projects SET priority_score = 100 WHERE project_id = 1001;
UPDATE projects SET priority_score = 75 WHERE project_id = 1002;

ALTER TABLE project_members ADD COLUMN project_role_id INT;

UPDATE project_members SET project_role_id = 1 WHERE member_id = 501;
UPDATE project_members SET project_role_id = 2 WHERE member_id = 502;

ALTER TABLE project_tasks ADD COLUMN estimated_cost_usd INT;

UPDATE project_tasks SET estimated_cost_usd = 5000 WHERE task_id = 9001;
UPDATE project_tasks SET estimated_cost_usd = 2000 WHERE task_id = 9002;

ALTER TABLE company_branches ADD COLUMN city_location VARCHAR(100);

UPDATE company_branches SET city_location = 'New York' WHERE branch_id = 1;
UPDATE company_branches SET city_location = 'London' WHERE branch_id = 2;

ALTER TABLE employee_records ADD COLUMN graduation_year INT;

UPDATE employee_records SET graduation_year = 2012 WHERE employee_id = 101;
UPDATE employee_records SET graduation_year = 2018 WHERE employee_id = 102;

ALTER TABLE company_departments ADD COLUMN primary_manager VARCHAR(100);

UPDATE company_departments SET primary_manager = 'Ms. Manager' WHERE dept_id = 10;
UPDATE company_departments SET primary_manager = 'Mr. Manager' WHERE dept_id = 20;

ALTER TABLE projects ADD COLUMN tags VARCHAR(200);

UPDATE projects SET tags = 'tech, cloud' WHERE project_id = 1001;
UPDATE projects SET tags = 'data, insights' WHERE project_id = 1002;

ALTER TABLE project_members ADD COLUMN access_start_date DATE;

UPDATE project_members SET access_start_date = '2023-01-01' WHERE member_id = 501;
UPDATE project_members SET access_start_date = '2023-02-01' WHERE member_id = 502;

ALTER TABLE project_tasks ADD COLUMN progress_percent INT;

UPDATE project_tasks SET progress_percent = 50 WHERE task_id = 9001;
UPDATE project_tasks SET progress_percent = 25 WHERE task_id = 9002;

ALTER TABLE company_branches ADD COLUMN site_map_url VARCHAR(255);

UPDATE company_branches SET site_map_url = 'http://map1.company.com' WHERE branch_id = 1;
UPDATE company_branches SET site_map_url = 'http://map2.company.com' WHERE branch_id = 2;

ALTER TABLE employee_records ADD COLUMN home_address TEXT;

UPDATE employee_records SET home_address = '123 Main St' WHERE employee_id = 101;
UPDATE employee_records SET home_address = '456 Oak St' WHERE employee_id = 102;

ALTER TABLE company_departments ADD COLUMN is_open_plan BOOLEAN DEFAULT TRUE;

UPDATE company_departments SET is_open_plan = TRUE WHERE dept_id = 10;
UPDATE company_departments SET is_open_plan = FALSE WHERE dept_id = 20;

ALTER TABLE projects ADD COLUMN project_type VARCHAR(50);

UPDATE projects SET project_type = 'Software' WHERE project_id = 1001;
UPDATE projects SET project_type = 'Data' WHERE project_id = 1002;

ALTER TABLE project_members ADD COLUMN vacation_days_remaining INT;

UPDATE project_members SET vacation_days_remaining = 20 WHERE member_id = 501;
UPDATE project_members SET vacation_days_remaining = 15 WHERE member_id = 502;

ALTER TABLE project_tasks ADD COLUMN is_urgent BOOLEAN DEFAULT FALSE;

UPDATE project_tasks SET is_urgent = TRUE WHERE task_id = 9001;
UPDATE project_tasks SET is_urgent = FALSE WHERE task_id = 9002;

ALTER TABLE company_branches ADD COLUMN region_manager_id INT;

UPDATE company_branches SET region_manager_id = 101 WHERE branch_id = 1;
UPDATE company_branches SET region_manager_id = 102 WHERE branch_id = 2;

ALTER TABLE employee_records ADD COLUMN language_skills VARCHAR(100);

UPDATE employee_records SET language_skills = 'English, German' WHERE employee_id = 101;
UPDATE employee_records SET language_skills = 'English, French' WHERE employee_id = 102;

ALTER TABLE company_departments ADD COLUMN cost_center_code VARCHAR(20);

UPDATE company_departments SET cost_center_code = 'CC10' WHERE dept_id = 10;
UPDATE company_departments SET cost_center_code = 'CC20' WHERE dept_id = 20;

ALTER TABLE projects ADD COLUMN sustainability_rating INT;

UPDATE projects SET sustainability_rating = 5 WHERE project_id = 1001;
UPDATE projects SET sustainability_rating = 4 WHERE project_id = 1002;

ALTER TABLE project_members ADD COLUMN bio_text TEXT;

UPDATE project_members SET bio_text = 'Senior Dev' WHERE member_id = 501;
UPDATE project_members SET bio_text = 'Data Analyst' WHERE member_id = 502;

ALTER TABLE project_tasks ADD COLUMN reminder_date DATE;

UPDATE project_tasks SET reminder_date = '2023-05-30' WHERE task_id = 9001;
UPDATE project_tasks SET reminder_date = '2023-06-30' WHERE task_id = 9002;