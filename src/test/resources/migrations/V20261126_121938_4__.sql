DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS developer_user;

CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    location VARCHAR(100),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    emp_id INTEGER PRIMARY KEY,
    first_name VARCHAR(50),
    last_name VARCHAR(50),
    email VARCHAR(100) UNIQUE,
    dept_id INTEGER REFERENCES departments(dept_id),
    hire_date DATE,
    salary INTEGER,
    status VARCHAR(20)
);

CREATE TABLE projects (
    proj_id INTEGER PRIMARY KEY,
    proj_name VARCHAR(100),
    start_date DATE,
    end_date DATE,
    priority INTEGER,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    proj_id INTEGER REFERENCES projects(proj_id),
    task_description TEXT,
    assigned_to INTEGER REFERENCES employees(emp_id),
    due_date DATE,
    estimated_hours INTEGER
);

CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    proj_id INTEGER REFERENCES projects(proj_id),
    emp_id INTEGER REFERENCES employees(emp_id),
    role_description VARCHAR(100),
    hours_allocated INTEGER
);

CREATE ROLE manager_role;
CREATE ROLE developer_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO manager_role;
GRANT SELECT, INSERT, UPDATE ON employees TO manager_role;
GRANT SELECT ON projects TO developer_user;
GRANT SELECT ON project_tasks TO developer_user;

INSERT INTO departments (dept_id, dept_name, location, budget) VALUES (1, 'Engineering', 'Building A', 500000.00);
INSERT INTO departments (dept_id, dept_name, location, budget) VALUES (2, 'HR', 'Building B', 200000.00);
INSERT INTO departments (dept_id, dept_name, location, budget) VALUES (3, 'Finance', 'Building C', 300000.00);
INSERT INTO departments (dept_id, dept_name, location, budget) VALUES (4, 'Marketing', 'Building D', 150000.00);
INSERT INTO departments (dept_id, dept_name, location, budget) VALUES (5, 'Sales', 'Building E', 250000.00);

INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, hire_date, salary, status) VALUES (101, 'Alice', 'Smith', 'alice@company.com', 1, '2020-01-15', 95000, 'Active');
INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, hire_date, salary, status) VALUES (102, 'Bob', 'Jones', 'bob@company.com', 1, '2021-03-22', 85000, 'Active');
INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, hire_date, salary, status) VALUES (103, 'Charlie', 'Brown', 'charlie@company.com', 2, '2019-11-05', 70000, 'Active');
INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, hire_date, salary, status) VALUES (104, 'David', 'Wilson', 'david@company.com', 3, '2022-06-10', 92000, 'Active');
INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, hire_date, salary, status) VALUES (105, 'Eve', 'Davis', 'eve@company.com', 1, '2023-01-20', 88000, 'Active');

INSERT INTO projects (proj_id, proj_name, start_date, end_date, priority, is_active) VALUES (1001, 'Cloud Migration', '2024-01-01', '2024-12-31', 1, TRUE);
INSERT INTO projects (proj_id, proj_name, start_date, end_date, priority, is_active) VALUES (1002, 'App Overhaul', '2024-02-15', '2024-08-30', 2, TRUE);
INSERT INTO projects (proj_id, proj_name, start_date, end_date, priority, is_active) VALUES (1003, 'Data Audit', '2024-03-01', '2024-05-01', 3, TRUE);
INSERT INTO projects (proj_id, proj_name, start_date, end_date, priority, is_active) VALUES (1004, 'New Website', '2024-04-10', '2024-10-10', 2, TRUE);
INSERT INTO projects (proj_id, proj_name, start_date, end_date, priority, is_active) VALUES (1005, 'Security Patch', '2024-05-05', '2024-06-05', 1, TRUE);

INSERT INTO project_tasks (task_id, proj_id, task_description, assigned_to, due_date, estimated_hours) VALUES (5001, 1001, 'Plan architecture', 101, '2024-02-01', 40);
INSERT INTO project_tasks (task_id, proj_id, task_description, assigned_to, due_date, estimated_hours) VALUES (5002, 1001, 'Data sync', 102, '2024-03-01', 80);
INSERT INTO project_tasks (task_id, proj_id, task_description, assigned_to, due_date, estimated_hours) VALUES (5003, 1002, 'Frontend rework', 105, '2024-04-01', 120);
INSERT INTO project_tasks (task_id, proj_id, task_description, assigned_to, due_date, estimated_hours) VALUES (5004, 1004, 'Design mockup', 101, '2024-05-01', 20);
INSERT INTO project_tasks (task_id, proj_id, task_description, assigned_to, due_date, estimated_hours) VALUES (5005, 1005, 'Patch deploy', 102, '2024-05-20', 10);

INSERT INTO project_assignments (assignment_id, proj_id, emp_id, role_description, hours_allocated) VALUES (9001, 1001, 101, 'Lead', 500);
INSERT INTO project_assignments (assignment_id, proj_id, emp_id, role_description, hours_allocated) VALUES (9002, 1001, 102, 'Dev', 400);
INSERT INTO project_assignments (assignment_id, proj_id, emp_id, role_description, hours_allocated) VALUES (9003, 1002, 105, 'Lead', 300);
INSERT INTO project_assignments (assignment_id, proj_id, emp_id, role_description, hours_allocated) VALUES (9004, 1004, 101, 'Designer', 150);
INSERT INTO project_assignments (assignment_id, proj_id, emp_id, role_description, hours_allocated) VALUES (9005, 1005, 102, 'Security', 50);

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN address TEXT;
ALTER TABLE projects ADD COLUMN manager_id INTEGER;
ALTER TABLE projects ADD COLUMN category VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN priority_level INTEGER;

UPDATE employees SET phone_number = '555-0101', address = '123 Pine St' WHERE emp_id = 101;
UPDATE employees SET phone_number = '555-0102', address = '456 Oak St' WHERE emp_id = 102;
UPDATE employees SET phone_number = '555-0103', address = '789 Maple St' WHERE emp_id = 103;
UPDATE employees SET phone_number = '555-0104', address = '321 Birch St' WHERE emp_id = 104;
UPDATE employees SET phone_number = '555-0105', address = '654 Elm St' WHERE emp_id = 105;

UPDATE projects SET manager_id = 101, category = 'Infrastructure' WHERE proj_id = 1001;
UPDATE projects SET manager_id = 102, category = 'Software' WHERE proj_id = 1002;
UPDATE projects SET manager_id = 104, category = 'Finance' WHERE proj_id = 1003;
UPDATE projects SET manager_id = 101, category = 'Marketing' WHERE proj_id = 1004;
UPDATE projects SET manager_id = 105, category = 'Security' WHERE proj_id = 1005;

UPDATE project_tasks SET priority_level = 1 WHERE task_id = 5001;
UPDATE project_tasks SET priority_level = 2 WHERE task_id = 5002;
UPDATE project_tasks SET priority_level = 1 WHERE task_id = 5003;
UPDATE project_tasks SET priority_level = 3 WHERE task_id = 5004;
UPDATE project_tasks SET priority_level = 1 WHERE task_id = 5005;

ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE departments ADD COLUMN is_active BOOLEAN DEFAULT TRUE;

UPDATE departments SET internal_code = 'ENG01', is_active = TRUE WHERE dept_id = 1;
UPDATE departments SET internal_code = 'HR01', is_active = TRUE WHERE dept_id = 2;
UPDATE departments SET internal_code = 'FIN01', is_active = TRUE WHERE dept_id = 3;
UPDATE departments SET internal_code = 'MKT01', is_active = TRUE WHERE dept_id = 4;
UPDATE departments SET internal_code = 'SLS01', is_active = TRUE WHERE dept_id = 5;

ALTER TABLE project_assignments ADD COLUMN start_date DATE;
ALTER TABLE project_assignments ADD COLUMN end_date DATE;

UPDATE project_assignments SET start_date = '2024-01-01', end_date = '2024-12-31' WHERE assignment_id = 9001;
UPDATE project_assignments SET start_date = '2024-01-01', end_date = '2024-12-31' WHERE assignment_id = 9002;
UPDATE project_assignments SET start_date = '2024-02-15', end_date = '2024-08-30' WHERE assignment_id = 9003;
UPDATE project_assignments SET start_date = '2024-04-10', end_date = '2024-10-10' WHERE assignment_id = 9004;
UPDATE project_assignments SET start_date = '2024-05-05', end_date = '2024-06-05' WHERE assignment_id = 9005;

ALTER TABLE employees ADD COLUMN last_updated TIMESTAMP DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE projects ADD COLUMN last_updated TIMESTAMP DEFAULT CURRENT_TIMESTAMP;

UPDATE employees SET last_updated = CURRENT_TIMESTAMP;
UPDATE projects SET last_updated = CURRENT_TIMESTAMP;

ALTER TABLE project_tasks ADD COLUMN status_code INTEGER;
UPDATE project_tasks SET status_code = 1;

ALTER TABLE projects ADD COLUMN total_budget NUMERIC(18, 2);
UPDATE projects SET total_budget = 100000.00 WHERE proj_id = 1001;
UPDATE projects SET total_budget = 75000.00 WHERE proj_id = 1002;
UPDATE projects SET total_budget = 50000.00 WHERE proj_id = 1003;
UPDATE projects SET total_budget = 25000.00 WHERE proj_id = 1004;
UPDATE projects SET total_budget = 10000.00 WHERE proj_id = 1005;

GRANT SELECT ON employees TO developer_user;
GRANT SELECT ON departments TO developer_user;

ALTER TABLE departments ADD COLUMN manager_emp_id INTEGER;
UPDATE departments SET manager_emp_id = 101 WHERE dept_id = 1;
UPDATE departments SET manager_emp_id = 103 WHERE dept_id = 2;
UPDATE departments SET manager_emp_id = 104 WHERE dept_id = 3;
UPDATE departments SET manager_emp_id = 105 WHERE dept_id = 4;
UPDATE departments SET manager_emp_id = 102 WHERE dept_id = 5;

ALTER TABLE projects ADD COLUMN notes TEXT;
UPDATE projects SET notes = 'Ongoing' WHERE is_active = TRUE;

ALTER TABLE employees ADD COLUMN title VARCHAR(100);
UPDATE employees SET title = 'Senior Developer' WHERE emp_id = 101;
UPDATE employees SET title = 'Developer' WHERE emp_id = 102;
UPDATE employees SET title = 'HR Manager' WHERE emp_id = 103;
UPDATE employees SET title = 'Accountant' WHERE emp_id = 104;
UPDATE employees SET title = 'Junior Developer' WHERE emp_id = 105;

ALTER TABLE projects ADD COLUMN client_name VARCHAR(100);
UPDATE projects SET client_name = 'Internal' WHERE proj_id > 0;

ALTER TABLE project_tasks ADD COLUMN task_category VARCHAR(50);
UPDATE project_tasks SET task_category = 'Technical' WHERE task_id > 5000;

ALTER TABLE departments ADD COLUMN building_code VARCHAR(10);
UPDATE departments SET building_code = 'A1' WHERE dept_id = 1;
UPDATE departments SET building_code = 'B2' WHERE dept_id = 2;
UPDATE departments SET building_code = 'C3' WHERE dept_id = 3;
UPDATE departments SET building_code = 'D4' WHERE dept_id = 4;
UPDATE departments SET building_code = 'E5' WHERE dept_id = 5;

ALTER TABLE project_assignments ADD COLUMN billing_rate NUMERIC(10, 2);
UPDATE project_assignments SET billing_rate = 150.00 WHERE assignment_id > 9000;

ALTER TABLE employees ADD COLUMN work_hours_per_week INTEGER;
UPDATE employees SET work_hours_per_week = 40;

ALTER TABLE projects ADD COLUMN phase VARCHAR(20);
UPDATE projects SET phase = 'Development';

ALTER TABLE project_tasks ADD COLUMN is_completed BOOLEAN DEFAULT FALSE;
UPDATE project_tasks SET is_completed = FALSE;

ALTER TABLE departments ADD COLUMN department_head_email VARCHAR(100);
UPDATE departments SET department_head_email = 'head@company.com';

ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(100);
UPDATE employees SET emergency_contact = 'None';

ALTER TABLE projects ADD COLUMN quality_score INTEGER;
UPDATE projects SET quality_score = 10;

ALTER TABLE project_tasks ADD COLUMN severity_score INTEGER;
UPDATE project_tasks SET severity_score = 1;

ALTER TABLE project_assignments ADD COLUMN contract_type VARCHAR(50);
UPDATE project_assignments SET contract_type = 'Full-time';

ALTER TABLE departments ADD COLUMN fiscal_year_start DATE;
UPDATE departments SET fiscal_year_start = '2024-01-01';

ALTER TABLE employees ADD COLUMN office_id INTEGER;
UPDATE employees SET office_id = 1;

ALTER TABLE projects ADD COLUMN resource_count INTEGER;
UPDATE projects SET resource_count = 2;

ALTER TABLE project_tasks ADD COLUMN dependency_id INTEGER;
UPDATE project_tasks SET dependency_id = NULL;

ALTER TABLE project_assignments ADD COLUMN efficiency_rating NUMERIC(3, 2);
UPDATE project_assignments SET efficiency_rating = 1.00;

ALTER TABLE departments ADD COLUMN reporting_line VARCHAR(100);
UPDATE departments SET reporting_line = 'CEO';

ALTER TABLE employees ADD COLUMN certification_level VARCHAR(50);
UPDATE employees SET certification_level = 'None';

ALTER TABLE projects ADD COLUMN complexity_level VARCHAR(20);
UPDATE projects SET complexity_level = 'Medium';

ALTER TABLE project_tasks ADD COLUMN environment VARCHAR(50);
UPDATE project_tasks SET environment = 'Production';

ALTER TABLE project_assignments ADD COLUMN bonus_amount NUMERIC(10, 2);
UPDATE project_assignments SET bonus_amount = 0.00;

ALTER TABLE departments ADD COLUMN floor_number INTEGER;
UPDATE departments SET floor_number = 1;

ALTER TABLE employees ADD COLUMN active_project_id INTEGER;
UPDATE employees SET active_project_id = 1001;

ALTER TABLE projects ADD COLUMN compliance_flag BOOLEAN DEFAULT FALSE;
UPDATE projects SET compliance_flag = TRUE;

ALTER TABLE project_tasks ADD COLUMN review_required BOOLEAN DEFAULT FALSE;
UPDATE project_tasks SET review_required = TRUE;

ALTER TABLE project_assignments ADD COLUMN feedback_notes TEXT;
UPDATE project_assignments SET feedback_notes = 'N/A';

ALTER TABLE departments ADD COLUMN color_code VARCHAR(7);
UPDATE departments SET color_code = '#FFFFFF';

ALTER TABLE employees ADD COLUMN clearance_level INTEGER;
UPDATE employees SET clearance_level = 1;

ALTER TABLE projects ADD COLUMN target_market VARCHAR(50);
UPDATE projects SET target_market = 'Global';

ALTER TABLE project_tasks ADD COLUMN audit_trail VARCHAR(255);
UPDATE project_tasks SET audit_trail = 'System';

ALTER TABLE project_assignments ADD COLUMN overtime_eligible BOOLEAN DEFAULT FALSE;
UPDATE project_assignments SET overtime_eligible = TRUE;

ALTER TABLE departments ADD COLUMN primary_system_id VARCHAR(20);
UPDATE departments SET primary_system_id = 'SYS001';

ALTER TABLE employees ADD COLUMN remote_enabled BOOLEAN DEFAULT TRUE;
UPDATE employees SET remote_enabled = TRUE;

ALTER TABLE projects ADD COLUMN risk_level VARCHAR(20);
UPDATE projects SET risk_level = 'Low';

ALTER TABLE project_tasks ADD COLUMN documentation_link VARCHAR(255);
UPDATE project_tasks SET documentation_link = 'http://wiki.local';

ALTER TABLE project_assignments ADD COLUMN shift_pattern VARCHAR(50);
UPDATE project_assignments SET shift_pattern = 'Day';

ALTER TABLE departments ADD COLUMN operational_hours VARCHAR(50);
UPDATE departments SET operational_hours = '9-5';

ALTER TABLE employees ADD COLUMN language_preference VARCHAR(50);
UPDATE employees SET language_preference = 'English';

ALTER TABLE projects ADD COLUMN branding_template VARCHAR(50);
UPDATE projects SET branding_template = 'Default';

ALTER TABLE project_tasks ADD COLUMN automated_testing BOOLEAN DEFAULT TRUE;
UPDATE project_tasks SET automated_testing = TRUE;

ALTER TABLE project_assignments ADD COLUMN travel_required BOOLEAN DEFAULT FALSE;
UPDATE project_assignments SET travel_required = FALSE;

ALTER TABLE departments ADD COLUMN site_name VARCHAR(50);
UPDATE departments SET site_name = 'Main Campus';

ALTER TABLE employees ADD COLUMN social_handle VARCHAR(100);
UPDATE employees SET social_handle = '@user';

ALTER TABLE projects ADD COLUMN version_number VARCHAR(10);
UPDATE projects SET version_number = '1.0';

ALTER TABLE project_tasks ADD COLUMN task_owner_id INTEGER;
UPDATE project_tasks SET task_owner_id = 101;

ALTER TABLE project_assignments ADD COLUMN resource_group VARCHAR(50);
UPDATE project_assignments SET resource_group = 'General';

ALTER TABLE departments ADD COLUMN department_tag VARCHAR(50);
UPDATE departments SET department_tag = 'CORP';

ALTER TABLE employees ADD COLUMN personal_email VARCHAR(100);
UPDATE employees SET personal_email = 'none@web.com';

ALTER TABLE projects ADD COLUMN tag_category VARCHAR(50);
UPDATE projects SET tag_category = 'Internal';

ALTER TABLE project_tasks ADD COLUMN milestone_id INTEGER;
UPDATE project_tasks SET milestone_id = 1;

ALTER TABLE project_assignments ADD COLUMN security_clearance VARCHAR(50);
UPDATE project_assignments SET security_clearance = 'Standard';

ALTER TABLE departments ADD COLUMN access_rights VARCHAR(50);
UPDATE departments SET access_rights = 'Restricted';

ALTER TABLE employees ADD COLUMN health_info_confidential BOOLEAN DEFAULT TRUE;
UPDATE employees SET health_info_confidential = TRUE;

ALTER TABLE projects ADD COLUMN project_type VARCHAR(50);
UPDATE projects SET project_type = 'Agile';

ALTER TABLE project_tasks ADD COLUMN sprint_number INTEGER;
UPDATE project_tasks SET sprint_number = 1;

ALTER TABLE project_assignments ADD COLUMN assignment_status VARCHAR(20);
UPDATE project_assignments SET assignment_status = 'Assigned';

ALTER TABLE departments ADD COLUMN region_id INTEGER;
UPDATE departments SET region_id = 1;

ALTER TABLE employees ADD COLUMN biometric_id VARCHAR(50);
UPDATE employees SET biometric_id = '0000';

ALTER TABLE projects ADD COLUMN budget_currency VARCHAR(3);
UPDATE projects SET budget_currency = 'USD';

ALTER TABLE project_tasks ADD COLUMN parent_task_id INTEGER;
UPDATE project_tasks SET parent_task_id = NULL;

ALTER TABLE project_assignments ADD COLUMN user_role_group VARCHAR(50);
UPDATE project_assignments SET user_role_group = 'Engineers';

ALTER TABLE departments ADD COLUMN contact_phone VARCHAR(20);
UPDATE departments SET contact_phone = '555-0000';

ALTER TABLE employees ADD COLUMN payroll_id VARCHAR(20);
UPDATE employees SET payroll_id = 'PR001';

ALTER TABLE projects ADD COLUMN delivery_lead_id INTEGER;
UPDATE projects SET delivery_lead_id = 101;

ALTER TABLE project_tasks ADD COLUMN task_quality_status VARCHAR(20);
UPDATE project_tasks SET task_quality_status = 'Pending';

ALTER TABLE project_assignments ADD COLUMN contract_expiry DATE;
UPDATE project_assignments SET contract_expiry = '2025-01-01';

ALTER TABLE departments ADD COLUMN cost_center VARCHAR(20);
UPDATE departments SET cost_center = 'CC001';

ALTER TABLE employees ADD COLUMN training_completed BOOLEAN DEFAULT TRUE;
UPDATE employees SET training_completed = TRUE;

ALTER TABLE projects ADD COLUMN stakeholder_name VARCHAR(100);
UPDATE projects SET stakeholder_name = 'Director';

ALTER TABLE project_tasks ADD COLUMN error_count INTEGER;
UPDATE project_tasks SET error_count = 0;

ALTER TABLE project_assignments ADD COLUMN review_score INTEGER;
UPDATE project_assignments SET review_score = 5;

ALTER TABLE departments ADD COLUMN service_level_agreement_tier INTEGER;
UPDATE departments SET service_level_agreement_tier = 1;

ALTER TABLE employees ADD COLUMN retirement_date DATE;
UPDATE employees SET retirement_date = '2060-01-01';

ALTER TABLE projects ADD COLUMN status_update_frequency VARCHAR(20);
UPDATE projects SET status_update_frequency = 'Weekly';

ALTER TABLE project_tasks ADD COLUMN completion_percentage INTEGER;
UPDATE project_tasks SET completion_percentage = 0;

ALTER TABLE project_assignments ADD COLUMN work_location_type VARCHAR(20);
UPDATE project_assignments SET work_location_type = 'Remote';

ALTER TABLE departments ADD COLUMN department_vision TEXT;
UPDATE departments SET department_vision = 'Success';

ALTER TABLE employees ADD COLUMN profile_picture_link VARCHAR(255);
UPDATE employees SET profile_picture_link = 'none';

ALTER TABLE projects ADD COLUMN audit_frequency_days INTEGER;
UPDATE projects SET audit_frequency_days = 30;

ALTER TABLE project_tasks ADD COLUMN task_color VARCHAR(10);
UPDATE project_tasks SET task_color = '#000000';

ALTER TABLE project_assignments ADD COLUMN resource_owner_id INTEGER;
UPDATE project_assignments SET resource_owner_id = 101;

ALTER TABLE departments ADD COLUMN legal_entity_name VARCHAR(100);
UPDATE departments SET legal_entity_name = 'Global Inc';

ALTER TABLE employees ADD COLUMN pension_plan_id VARCHAR(20);
UPDATE employees SET pension_plan_id = 'PN001';

ALTER TABLE projects ADD COLUMN priority_rank INTEGER;
UPDATE projects SET priority_rank = 1;

ALTER TABLE project_tasks ADD COLUMN ticket_id VARCHAR(20);
UPDATE project_tasks SET ticket_id = 'T-001';

ALTER TABLE project_assignments ADD COLUMN billing_code_reference VARCHAR(20);
UPDATE project_assignments SET billing_code_reference = 'BC001';

ALTER TABLE departments ADD COLUMN budget_owner_id INTEGER;
UPDATE departments SET budget_owner_id = 101;

ALTER TABLE employees ADD COLUMN last_login_date TIMESTAMP;
UPDATE employees SET last_login_date = CURRENT_TIMESTAMP;

ALTER TABLE projects ADD COLUMN objective_description TEXT;
UPDATE projects SET objective_description = 'Deliver excellence';

ALTER TABLE project_tasks ADD COLUMN task_template_name VARCHAR(50);
UPDATE project_tasks SET task_template_name = 'Standard';

ALTER TABLE project_assignments ADD COLUMN assignment_priority VARCHAR(20);
UPDATE project_assignments SET assignment_priority = 'High';

ALTER TABLE departments ADD COLUMN location_code VARCHAR(10);
UPDATE departments SET location_code = 'LOC001';

ALTER TABLE employees ADD COLUMN internal_rank INTEGER;
UPDATE employees SET internal_rank = 1;

ALTER TABLE projects ADD COLUMN archive_flag BOOLEAN DEFAULT FALSE;
UPDATE projects SET archive_flag = FALSE;

ALTER TABLE project_tasks ADD COLUMN task_security_level INTEGER;
UPDATE project_tasks SET task_security_level = 1;

ALTER TABLE project_assignments ADD COLUMN assignment_owner_dept_id INTEGER;
UPDATE project_assignments SET assignment_owner_dept_id = 1;

ALTER TABLE departments ADD COLUMN access_level_required INTEGER;
UPDATE departments SET access_level_required = 1;

ALTER TABLE employees ADD COLUMN work_station_id VARCHAR(20);
UPDATE employees SET work_station_id = 'WS001';

ALTER TABLE projects ADD COLUMN project_logo_link VARCHAR(255);
UPDATE projects SET project_logo_link = 'N/A';

ALTER TABLE project_tasks ADD COLUMN external_reference_id VARCHAR(50);
UPDATE project_tasks SET external_reference_id = 'EXT001';

ALTER TABLE project_assignments ADD COLUMN hours_logged INTEGER;
UPDATE project_assignments SET hours_logged = 0;

ALTER TABLE departments ADD COLUMN department_prefix VARCHAR(5);
UPDATE departments SET department_prefix = 'DEP';

ALTER TABLE employees ADD COLUMN emergency_contact_phone VARCHAR(20);
UPDATE employees SET emergency_contact_phone = '555-5555';

ALTER TABLE projects ADD COLUMN governance_model VARCHAR(50);
UPDATE projects SET governance_model = 'Standard';

ALTER TABLE project_tasks ADD COLUMN task_type_flag VARCHAR(20);
UPDATE project_tasks SET task_type_flag = 'Dev';

ALTER TABLE project_assignments ADD COLUMN last_assignment_update TIMESTAMP;
UPDATE project_assignments SET last_assignment_update = CURRENT_TIMESTAMP