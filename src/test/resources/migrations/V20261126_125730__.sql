DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employee_details;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_user;
DROP ROLE IF EXISTS analyst_user;

CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    dept_name VARCHAR(255) NOT NULL,
    location_code VARCHAR(10),
    budget_limit NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employee_details (
    emp_id INTEGER PRIMARY KEY,
    full_name VARCHAR(255) NOT NULL,
    dept_id INTEGER REFERENCES departments(dept_id),
    email VARCHAR(255) UNIQUE,
    hire_date DATE,
    salary_grade INTEGER,
    is_active BOOLEAN DEFAULT TRUE,
    last_login TIMESTAMP
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    manager_id INTEGER REFERENCES employee_details(emp_id),
    priority_level INTEGER
);

CREATE TABLE project_members (
    assignment_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    emp_id INTEGER REFERENCES employee_details(emp_id),
    role_name VARCHAR(100),
    allocation_percentage INTEGER
);

CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_description TEXT,
    assigned_to INTEGER REFERENCES employee_details(emp_id),
    status VARCHAR(50),
    due_date TIMESTAMP,
    estimated_hours INTEGER
);

CREATE ROLE manager_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE analyst_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO manager_user;
GRANT SELECT, INSERT, UPDATE ON employee_details TO manager_user;
GRANT SELECT, INSERT, UPDATE ON projects TO manager_user;
GRANT SELECT, INSERT, UPDATE ON project_members TO manager_user;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO manager_user;

GRANT SELECT ON departments TO analyst_user;
GRANT SELECT ON employee_details TO analyst_user;
GRANT SELECT ON projects TO analyst_user;
GRANT SELECT ON project_members TO analyst_user;
GRANT SELECT ON project_tasks TO analyst_user;

INSERT INTO departments (dept_id, dept_name, location_code, budget_limit) VALUES (1, 'Engineering', 'NYC', 500000.00);
INSERT INTO departments (dept_id, dept_name, location_code, budget_limit) VALUES (2, 'Marketing', 'LON', 250000.00);
INSERT INTO departments (dept_id, dept_name, location_code, budget_limit) VALUES (3, 'Human Resources', 'SFO', 100000.00);
INSERT INTO departments (dept_id, dept_name, location_code, budget_limit) VALUES (4, 'Sales', 'BER', 300000.00);
INSERT INTO departments (dept_id, dept_name, location_code, budget_limit) VALUES (5, 'Legal', 'PAR', 150000.00);

INSERT INTO employee_details (emp_id, full_name, dept_id, email, hire_date) VALUES (101, 'Alice Smith', 1, 'alice@company.com', '2020-01-15');
INSERT INTO employee_details (emp_id, full_name, dept_id, email, hire_date) VALUES (102, 'Bob Jones', 1, 'bob@company.com', '2021-03-22');
INSERT INTO employee_details (emp_id, full_name, dept_id, email, hire_date) VALUES (103, 'Charlie Brown', 2, 'charlie@company.com', '2019-11-05');
INSERT INTO employee_details (emp_id, full_name, dept_id, email, hire_date) VALUES (104, 'Diana Prince', 3, 'diana@company.com', '2022-07-19');
INSERT INTO employee_details (emp_id, full_name, dept_id, email, hire_date) VALUES (105, 'Edward Norton', 4, 'edward@company.com', '2023-02-10');

INSERT INTO projects (project_id, project_name, start_date, manager_id, priority_level) VALUES (501, 'Cloud Migration', '2024-01-01', 101, 1);
INSERT INTO projects (project_id, project_name, start_date, manager_id, priority_level) VALUES (502, 'Brand Revamp', '2024-02-15', 103, 2);
INSERT INTO projects (project_id, project_name, start_date, manager_id, priority_level) VALUES (503, 'Global Payroll', '2024-03-01', 104, 1);

INSERT INTO project_members (assignment_id, project_id, emp_id, role_name, allocation_percentage) VALUES (1, 501, 101, 'Lead Architect', 100);
INSERT INTO project_members (assignment_id, project_id, emp_id, role_name, allocation_percentage) VALUES (2, 501, 102, 'Developer', 50);
INSERT INTO project_members (assignment_id, project_id, emp_id, role_name, allocation_percentage) VALUES (3, 502, 103, 'Marketing Lead', 100);
INSERT INTO project_members (assignment_id, project_id, emp_id, role_name, allocation_percentage) VALUES (4, 503, 104, 'HR Coordinator', 80);

INSERT INTO project_tasks (task_id, project_id, task_description, assigned_to, status, estimated_hours) VALUES (901, 501, 'Setup AWS VPC', 101, 'IN_PROGRESS', 20);
INSERT INTO project_tasks (task_id, project_id, task_description, assigned_to, status, estimated_hours) VALUES (902, 501, 'Database Schema Design', 102, 'PENDING', 40);
INSERT INTO project_tasks (task_id, project_id, task_description, assigned_to, status, estimated_hours) VALUES (903, 502, 'Logo Design', 103, 'COMPLETED', 15);
INSERT INTO project_tasks (task_id, project_id, task_description, assigned_to, status, estimated_hours) VALUES (904, 503, 'Payroll Policy Review', 104, 'IN_PROGRESS', 30);

ALTER TABLE departments ADD COLUMN internal_code TEXT;
ALTER TABLE departments ADD COLUMN region_id INTEGER;
ALTER TABLE projects ADD COLUMN progress_pct INTEGER;
ALTER TABLE projects ADD COLUMN budget_total NUMERIC(15, 2);
ALTER TABLE employee_details ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employee_details ADD COLUMN office_building VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN priority_value INTEGER;
ALTER TABLE project_tasks ADD COLUMN created_by_user VARCHAR(100);

UPDATE departments SET internal_code = 'DEPT_001' WHERE dept_id = 1;
UPDATE departments SET internal_code = 'DEPT_002' WHERE dept_id = 2;
UPDATE departments SET internal_code = 'DEPT_003' WHERE dept_id = 3;
UPDATE departments SET internal_code = 'DEPT_004' WHERE dept_id = 4;
UPDATE departments SET internal_code = 'DEPT_005' WHERE dept_id = 5;

UPDATE projects SET progress_pct = 25 WHERE project_id = 501;
UPDATE projects SET progress_pct = 10 WHERE project_id = 502;
UPDATE projects SET progress_pct = 50 WHERE project_id = 503;

UPDATE employee_details SET phone_number = '555-0101' WHERE emp_id = 101;
UPDATE employee_details SET phone_number = '555-0102' WHERE emp_id = 102;
UPDATE employee_details SET phone_number = '555-0103' WHERE emp_id = 103;
UPDATE employee_details SET phone_number = '555-0104' WHERE emp_id = 104;
UPDATE employee_details SET phone_number = '555-0105' WHERE emp_id = 105;

UPDATE project_tasks SET priority_value = 1 WHERE task_id = 901;
UPDATE project_tasks SET priority_value = 2 WHERE task_id = 902;
UPDATE project_tasks SET priority_value = 3 WHERE task_id = 903;
UPDATE project_tasks SET priority_value = 1 WHERE task_id = 904;

UPDATE project_tasks SET created_by_user = 'admin_sys' WHERE task_id < 1000;

ALTER TABLE departments ADD COLUMN meta_data_link TEXT;
ALTER TABLE departments ADD COLUMN contact_email TEXT;
ALTER TABLE projects ADD COLUMN client_ref VARCHAR(100);
ALTER TABLE projects ADD COLUMN phase_name VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN blocker_task_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN is_flagged BOOLEAN;

UPDATE departments SET contact_email = 'info@company.com';
UPDATE projects SET phase_name = 'PLANNING';
UPDATE project_tasks SET is_flagged = FALSE;

ALTER TABLE employee_details ADD COLUMN certification_level TEXT;
ALTER TABLE employee_details ADD COLUMN emergency_contact_name TEXT;
ALTER TABLE project_members ADD COLUMN hours_logged INTEGER;
ALTER TABLE project_members ADD COLUMN start_assignment DATE;

UPDATE project_members SET hours_logged = 0;
UPDATE project_members SET start_assignment = CURRENT_DATE;

ALTER TABLE projects ADD COLUMN security_classification VARCHAR(20);
ALTER TABLE projects ADD COLUMN governance_board_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN category_type VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN quality_score INTEGER;

UPDATE projects SET security_classification = 'INTERNAL';
UPDATE project_tasks SET category_type = 'GENERAL';
UPDATE project_tasks SET quality_score = 100;

ALTER TABLE departments ADD COLUMN active_flag BOOLEAN DEFAULT TRUE;
ALTER TABLE employee_details ADD COLUMN preferred_name VARCHAR(100);
ALTER TABLE projects ADD COLUMN owner_group VARCHAR(100);
ALTER TABLE project_members ADD COLUMN approval_date DATE;

UPDATE departments SET active_flag = TRUE;
UPDATE employee_details SET preferred_name = full_name;
UPDATE projects SET owner_group = 'GLOBAL_HQ';

ALTER TABLE employee_details ADD COLUMN employment_type VARCHAR(30);
ALTER TABLE project_tasks ADD COLUMN dependency_graph_id INTEGER;
ALTER TABLE projects ADD COLUMN launch_date DATE;
ALTER TABLE departments ADD COLUMN cost_center_code VARCHAR(20);

UPDATE employee_details SET employment_type = 'FULL_TIME';
UPDATE departments SET cost_center_code = 'CC_000';

ALTER TABLE project_tasks ADD COLUMN automated_test_run_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN code_review_required BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN environment_target VARCHAR(20);
ALTER TABLE departments ADD COLUMN hierarchy_level INTEGER;

UPDATE projects SET environment_target = 'PRODUCTION';
UPDATE departments SET hierarchy_level = 1;

ALTER TABLE employee_details ADD COLUMN office_desk_id VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN sprint_id INTEGER;
ALTER TABLE projects ADD COLUMN repository_url TEXT;
ALTER TABLE project_members ADD COLUMN is_lead BOOLEAN DEFAULT FALSE;

UPDATE project_members SET is_lead = FALSE;

ALTER TABLE departments ADD COLUMN management_system_id INTEGER;
ALTER TABLE employee_details ADD COLUMN badge_number INTEGER;
ALTER TABLE project_tasks ADD COLUMN documentation_link TEXT;
ALTER TABLE projects ADD COLUMN external_contract_id VARCHAR(50);

UPDATE employee_details SET badge_number = 999;

ALTER TABLE departments ADD COLUMN operational_hours VARCHAR(50);
ALTER TABLE employee_details ADD COLUMN blood_type VARCHAR(5);
ALTER TABLE project_tasks ADD COLUMN tag_list TEXT;
ALTER TABLE projects ADD COLUMN stakeholder_list TEXT;

UPDATE departments SET operational_hours = '09:00-17:00';
UPDATE employee_details SET blood_type = 'O+';

ALTER TABLE departments ADD COLUMN facility_manager_id INTEGER;
ALTER TABLE employee_details ADD COLUMN parking_spot_id VARCHAR(10);
ALTER TABLE project_tasks ADD COLUMN estimated_complexity INTEGER;
ALTER TABLE projects ADD COLUMN board_view_configuration TEXT;

UPDATE project_tasks SET estimated_complexity = 5;

ALTER TABLE departments ADD COLUMN audit_trail_log TEXT;
ALTER TABLE employee_details ADD COLUMN access_card_id VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN feedback_notes TEXT;
ALTER TABLE projects ADD COLUMN workflow_template_id INTEGER;

UPDATE projects SET workflow_template_id = 1;

ALTER TABLE departments ADD COLUMN site_id INTEGER;
ALTER TABLE employee_details ADD COLUMN secondary_email VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN owner_id INTEGER;
ALTER TABLE projects ADD COLUMN archived_status BOOLEAN DEFAULT FALSE;

UPDATE projects SET archived_status = FALSE;

ALTER TABLE departments ADD COLUMN capacity_limit INTEGER;
ALTER TABLE employee_details ADD COLUMN clearance_level INTEGER;
ALTER TABLE project_tasks ADD COLUMN resolution_time_estimate INTERVAL;
ALTER TABLE projects ADD COLUMN visibility_setting VARCHAR(20);

UPDATE departments SET capacity_limit = 100;
UPDATE employee_details SET clearance_level = 1;
UPDATE projects SET visibility_setting = 'PUBLIC';

ALTER TABLE departments ADD COLUMN timezone VARCHAR(50);
ALTER TABLE employee_details ADD COLUMN time_off_days INTEGER;
ALTER TABLE project_tasks ADD COLUMN retest_count INTEGER;
ALTER TABLE projects ADD COLUMN deployment_frequency_target VARCHAR(20);

UPDATE departments SET timezone = 'UTC';
UPDATE employee_details SET time_off_days = 20;
UPDATE project_tasks SET retest_count = 0;
UPDATE projects SET deployment_frequency_target = 'WEEKLY'