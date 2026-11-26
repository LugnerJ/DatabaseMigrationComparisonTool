DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS intern_user;

CREATE TABLE departments (
    dept_id SERIAL PRIMARY KEY,
    name TEXT NOT NULL,
    office_location TEXT,
    budget NUMERIC(15, 2),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    emp_id SERIAL PRIMARY KEY,
    first_name TEXT NOT NULL,
    last_name TEXT NOT NULL,
    email TEXT UNIQUE NOT NULL,
    dept_id INTEGER REFERENCES departments(dept_id),
    salary INTEGER,
    hire_date DATE,
    is_active BOOLEAN DEFAULT TRUE,
    performance_score FLOAT
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name TEXT NOT NULL,
    start_date DATE,
    end_date DATE,
    status TEXT,
    manager_id INTEGER REFERENCES employees(emp_id)
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_description TEXT,
    priority INTEGER,
    assigned_to INTEGER REFERENCES employees(emp_id),
    due_date DATE
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    emp_id INTEGER REFERENCES employees(emp_id),
    role_description TEXT,
    hours_allocated INTEGER
);

CREATE ROLE manager_role;
CREATE USER intern_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT ON ALL TABLES IN SCHEMA public TO manager_role;
GRANT INSERT, UPDATE ON projects TO manager_role;
GRANT SELECT ON employees TO intern_user;

INSERT INTO departments (name, office_location, budget) VALUES ('Engineering', 'Building A', 500000.00);
INSERT INTO departments (name, office_location, budget) VALUES ('Marketing', 'Building B', 200000.00);
INSERT INTO departments (name, office_location, budget) VALUES ('Sales', 'Building C', 150000.00);
INSERT INTO departments (name, office_location, budget) VALUES ('HR', 'Building A', 100000.00);
INSERT INTO departments (name, office_location, budget) VALUES ('Legal', 'Building D', 300000.00);

INSERT INTO employees (first_name, last_name, email, dept_id, salary, performance_score) VALUES ('Alice', 'Smith', 'alice@company.com', 1, 95000, 4.8);
INSERT INTO employees (first_name, last_name, email, dept_id, salary, performance_score) VALUES ('Bob', 'Jones', 'bob@company.com', 1, 85000, 4.2);
INSERT INTO employees (first_name, last_name, email, dept_id, salary, performance_score) VALUES ('Charlie', 'Brown', 'charlie@company.com', 2, 70000, 3.9);
INSERT INTO employees (first_name, last_name, email, dept_id, salary, performance_score) VALUES ('David', 'Davis', 'david@company.com', 3, 65000, 4.0);
INSERT INTO employees (first_name, last_name, email, dept_id, salary, performance_score) VALUES ('Eve', 'Evans', 'eve@company.com', 4, 75000, 4.5);

INSERT INTO projects (project_name, start_date, status, manager_id) VALUES ('Alpha', '2023-01-01', 'Active', 1);
INSERT INTO projects (project_name, start_date, status, manager_id) VALUES ('Beta', '2023-02-01', 'Planning', 2);
INSERT INTO projects (project_name, start_date, status, manager_id) VALUES ('Gamma', '2023-03-01', 'Completed', 3);

INSERT INTO project_tasks (project_id, task_description, priority, assigned_to) VALUES (1, 'Design DB Schema', 1, 1);
INSERT INTO project_tasks (project_id, task_description, priority, assigned_to) VALUES (1, 'Setup CI/CD', 2, 2);
INSERT INTO project_tasks (project_id, task_description, priority, assigned_to) VALUES (2, 'Market Analysis', 1, 3);

INSERT INTO project_assignments (project_id, emp_id, role_description, hours_allocated) VALUES (1, 1, 'Lead', 40);
INSERT INTO project_assignments (project_id, emp_id, role_description, hours_allocated) VALUES (1, 2, 'Developer', 30);
INSERT INTO project_assignments (project_id, emp_id, role_description, hours_allocated) VALUES (2, 3, 'Analyst', 20);

ALTER TABLE employees ADD COLUMN phone_number TEXT;
ALTER TABLE employees ADD COLUMN emergency_contact TEXT;
ALTER TABLE projects ADD COLUMN priority_level INTEGER;
ALTER TABLE departments ADD COLUMN internal_code TEXT;
ALTER TABLE project_tasks ADD COLUMN estimated_hours INTEGER;

UPDATE projects SET priority_level = 1 WHERE project_name = 'Alpha';
UPDATE projects SET priority_level = 2 WHERE project_name = 'Beta';
UPDATE projects SET priority_level = 3 WHERE project_name = 'Gamma';

UPDATE departments SET internal_code = 'ENG-01' WHERE name = 'Engineering';
UPDATE departments SET internal_code = 'MKT-02' WHERE name = 'Marketing';
UPDATE departments SET internal_code = 'SLS-03' WHERE name = 'Sales';
UPDATE departments SET internal_code = 'HR-04' WHERE name = 'HR';
UPDATE departments SET internal_code = 'LEG-05' WHERE name = 'Legal';

UPDATE project_tasks SET estimated_hours = 20 WHERE task_description = 'Design DB Schema';
UPDATE project_tasks SET estimated_hours = 15 WHERE task_description = 'Setup CI/CD';
UPDATE project_tasks SET estimated_hours = 40 WHERE task_description = 'Market Analysis';

ALTER TABLE employees RENAME TO staff_members;
ALTER TABLE staff_members RENAME COLUMN emp_id TO staff_id;
ALTER TABLE project_assignments RENAME COLUMN emp_id TO staff_id;
ALTER TABLE project_tasks RENAME COLUMN assigned_to TO staff_id;

CREATE TABLE audit_log (
    log_id SERIAL PRIMARY KEY,
    table_name TEXT,
    action_type TEXT,
    change_time TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

INSERT INTO audit_log (table_name, action_type) VALUES ('staff_members', 'INITIAL_MIGRATION');
INSERT INTO audit_log (table_name, action_type) VALUES ('projects', 'INITIAL_MIGRATION');
INSERT INTO audit_log (table_name, action_type) VALUES ('departments', 'INITIAL_MIGRATION');
INSERT INTO audit_log (table_name, action_type) VALUES ('project_tasks', 'INITIAL_MIGRATION');
INSERT INTO audit_log (table_name, action_type) VALUES ('project_assignments', 'INITIAL_MIGRATION');

ALTER TABLE projects ADD COLUMN budget_approved BOOLEAN DEFAULT FALSE;
ALTER TABLE staff_members ADD COLUMN security_clearance INTEGER DEFAULT 1;
ALTER TABLE departments ADD COLUMN parent_dept_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN sub_task_count INTEGER DEFAULT 0;
ALTER TABLE project_assignments ADD COLUMN is_primary BOOLEAN DEFAULT TRUE;

UPDATE projects SET budget_approved = TRUE WHERE priority_level < 3;
UPDATE staff_members SET security_clearance = 5 WHERE salary > 90000;
UPDATE staff_members SET security_clearance = 2 WHERE salary <= 90000;

ALTER TABLE projects ADD COLUMN category TEXT;
ALTER TABLE departments ADD COLUMN floor_number INTEGER;
ALTER TABLE project_tasks ADD COLUMN complexity_score INTEGER;
ALTER TABLE project_assignments ADD COLUMN start_date DATE;
ALTER TABLE staff_members ADD COLUMN office_desk_id TEXT;

UPDATE projects SET category = 'INTERNAL' WHERE project_name = 'Alpha';
UPDATE projects SET category = 'CLIENT' WHERE project_name = 'Beta';
UPDATE projects SET category = 'MAINTENANCE' WHERE project_name = 'Gamma';

UPDATE departments SET floor_number = 1 WHERE name = 'Engineering';
UPDATE departments SET floor_number = 2 WHERE name = 'Marketing';
UPDATE departments SET floor_number = 3 WHERE name = 'Sales';
UPDATE departments SET floor_number = 1 WHERE name = 'HR';
UPDATE departments SET floor_number = 4 WHERE name = 'Legal';

UPDATE project_tasks SET complexity_score = 5 WHERE task_description = 'Design DB Schema';
UPDATE project_tasks SET complexity_score = 3 WHERE task_description = 'Setup CI/CD';
UPDATE project_tasks SET complexity_score = 4 WHERE task_description = 'Market Analysis';

ALTER TABLE project_assignments ADD COLUMN completion_percentage INTEGER;
UPDATE project_assignments SET completion_percentage = 100 WHERE project_id = 3;
UPDATE project_assignments SET completion_percentage = 50 WHERE project_id = 1;
UPDATE project_assignments SET completion_percentage = 20 WHERE project_id = 2;

ALTER TABLE audit_log ADD COLUMN user_performed TEXT;
UPDATE audit_log SET user_performed = 'ADMIN';

ALTER TABLE staff_members ADD COLUMN contract_type TEXT;
UPDATE staff_members SET contract_type = 'FULL-TIME';

ALTER TABLE departments ADD COLUMN active_flag BOOLEAN DEFAULT TRUE;
UPDATE departments SET active_flag = TRUE;

ALTER TABLE project_tasks ADD COLUMN blockers TEXT;
UPDATE project_tasks SET blockers = 'NONE';

ALTER TABLE projects ADD COLUMN risk_factor INTEGER DEFAULT 0;
UPDATE projects SET risk_factor = 1 WHERE category = 'INTERNAL';
UPDATE projects SET risk_factor = 3 WHERE category = 'CLIENT';

ALTER TABLE staff_members ADD COLUMN language_spoken TEXT;
UPDATE staff_members SET language_spoken = 'English';

ALTER TABLE project_assignments ADD COLUMN notes TEXT;
UPDATE project_assignments SET notes = 'Assigned by Manager';

ALTER TABLE projects ADD COLUMN tags TEXT;
UPDATE projects SET tags = 'Core';

ALTER TABLE departments ADD COLUMN region TEXT;
UPDATE departments SET region = 'North';

ALTER TABLE audit_log ADD COLUMN severity_level INTEGER DEFAULT 1;
UPDATE audit_log SET severity_level = 1;

ALTER TABLE project_tasks ADD COLUMN is_automated BOOLEAN DEFAULT FALSE;
UPDATE project_tasks SET is_automated = TRUE WHERE complexity_score < 3;

ALTER TABLE staff_members ADD COLUMN parking_spot_id TEXT;
UPDATE staff_members SET parking_spot_id = 'A-101';

ALTER TABLE projects ADD COLUMN owner_id INTEGER;
UPDATE projects SET owner_id = manager_id;

ALTER TABLE departments ADD COLUMN manager_id INTEGER;
UPDATE departments SET manager_id = 1;

ALTER TABLE project_tasks ADD COLUMN phase_name TEXT;
UPDATE project_tasks SET phase_name = 'INIT';

ALTER TABLE project_assignments ADD COLUMN review_date DATE;
UPDATE project_assignments SET review_date = '2023-12-31';

ALTER TABLE staff_members ADD COLUMN vacation_days INTEGER DEFAULT 20;
UPDATE staff_members SET vacation_days = 20;

ALTER TABLE projects ADD COLUMN archive_flag BOOLEAN DEFAULT FALSE;
UPDATE projects SET archive_flag = FALSE;

ALTER TABLE departments ADD COLUMN site_name TEXT;
UPDATE departments SET site_name = 'HQ';

ALTER TABLE audit_log ADD COLUMN system_module TEXT;
UPDATE audit_log SET system_module = 'CORE';

ALTER TABLE project_tasks ADD COLUMN dependency_task_id INTEGER;
UPDATE project_tasks SET dependency_task_id = 1 WHERE task_description = 'Setup CI/CD';

ALTER TABLE staff_members ADD COLUMN remote_work_enabled BOOLEAN DEFAULT FALSE;
UPDATE staff_members SET remote_work_enabled = TRUE;

ALTER TABLE project_assignments ADD COLUMN cost_center TEXT;
UPDATE project_assignments SET cost_center = 'CC-100';

ALTER TABLE projects ADD COLUMN visibility_level TEXT;
UPDATE projects SET visibility_level = 'PUBLIC';

ALTER TABLE departments ADD COLUMN capacity INTEGER;
UPDATE departments SET capacity = 50;

ALTER TABLE audit_log ADD COLUMN platform_source TEXT;
UPDATE audit_log SET platform_source = 'PostgreSQL-16';

ALTER TABLE project_tasks ADD COLUMN quality_assurance_passed BOOLEAN DEFAULT FALSE;
UPDATE project_tasks SET quality_assurance_passed = FALSE;

ALTER TABLE staff_members ADD COLUMN retirement_eligibility BOOLEAN DEFAULT FALSE;
UPDATE staff_members SET retirement_eligibility = FALSE;

ALTER TABLE project_assignments ADD COLUMN resource_level INTEGER;
UPDATE project_assignments SET resource_level = 1;

ALTER TABLE projects ADD COLUMN client_reference_id TEXT;
UPDATE projects SET client_reference_id = 'REF-001';

ALTER TABLE departments ADD COLUMN building_code TEXT;
UPDATE departments SET building_code = 'B1';

ALTER TABLE audit_log ADD COLUMN request_id UUID DEFAULT gen_random_uuid();

ALTER TABLE project_tasks ADD COLUMN audit_trail_info TEXT;
UPDATE project_tasks SET audit_trail_info = 'SYSTEM';

ALTER TABLE staff_members ADD COLUMN fitness_allowance BOOLEAN;
UPDATE staff_members SET fitness_allowance = TRUE;

ALTER TABLE project_assignments ADD COLUMN override_flag BOOLEAN;
UPDATE project_assignments SET override_flag = FALSE;

ALTER TABLE projects ADD COLUMN sustainability_score INTEGER;
UPDATE projects SET sustainability_score = 5;

ALTER TABLE departments ADD COLUMN climate_control_zone TEXT;
UPDATE departments SET climate_control_zone = 'ZONE-1';

ALTER TABLE audit_log ADD COLUMN error_code TEXT;
UPDATE audit_log SET error_code = 'OK';

ALTER TABLE project_tasks ADD COLUMN final_approval_required BOOLEAN;
UPDATE project_tasks SET final_approval_required = TRUE;

ALTER TABLE staff_members ADD COLUMN internal_rating INTEGER;
UPDATE staff_members SET internal_rating = 5;

ALTER TABLE project_assignments ADD COLUMN status_history TEXT;
UPDATE project_assignments SET status_history = 'INIT';

ALTER TABLE projects ADD COLUMN security_classification TEXT;
UPDATE projects SET security_classification = 'UNCLASSIFIED';

ALTER TABLE departments ADD COLUMN emergency_evacuation_point TEXT;
UPDATE departments SET emergency_evacuation_point = 'PARKING-LOT';

ALTER TABLE audit_log ADD COLUMN session_id TEXT;
UPDATE audit_log SET session_id = 'S-1';

ALTER TABLE project_tasks ADD COLUMN template_id INTEGER;
UPDATE project_tasks SET template_id = 0;

ALTER TABLE staff_members ADD COLUMN mentor_id INTEGER;
UPDATE staff_members SET mentor_id = 1;

ALTER TABLE project_assignments ADD COLUMN bonus_tier INTEGER;
UPDATE project_assignments SET bonus_tier = 1;

ALTER TABLE projects ADD COLUMN compliance_check BOOLEAN;
UPDATE projects SET compliance_check = TRUE;

ALTER TABLE departments ADD COLUMN cleaning_frequency TEXT;
UPDATE departments SET cleaning_frequency = 'DAILY';

ALTER TABLE audit_log ADD COLUMN ip_address TEXT;
UPDATE audit_log SET ip_address = '127.0.0.1';

ALTER TABLE project_tasks ADD COLUMN validation_code TEXT;
UPDATE project_tasks SET validation_code = 'VALID';

ALTER TABLE staff_members ADD COLUMN disciplinary_record TEXT;
UPDATE staff_members SET disciplinary_record = 'NONE';

ALTER TABLE project_assignments ADD COLUMN extension_approved BOOLEAN;
UPDATE project_assignments SET extension_approved = FALSE;

ALTER TABLE projects ADD COLUMN launch_date DATE;
UPDATE projects SET launch_date = CURRENT_DATE;

ALTER TABLE departments ADD COLUMN painting_color TEXT;
UPDATE departments SET painting_color = 'WHITE';

ALTER TABLE audit_log ADD COLUMN trace_id TEXT;
UPDATE audit_log SET trace_id = 'T-1';

ALTER TABLE project_tasks ADD COLUMN error_log TEXT;
UPDATE project_tasks SET error_log = 'NONE';

ALTER TABLE staff_members ADD COLUMN travel_eligibility BOOLEAN;
UPDATE staff_members SET travel_eligibility = TRUE;

ALTER TABLE project_assignments ADD COLUMN cost_allocation_code TEXT;
UPDATE project_assignments SET cost_allocation_code = 'CAC-1';

ALTER TABLE projects ADD COLUMN data_sovereignty_region TEXT;
UPDATE projects SET data_sovereignty_region = 'US';

ALTER TABLE departments ADD COLUMN safety_officer_id INTEGER;
UPDATE departments SET safety_officer_id = 1;

ALTER TABLE audit_log ADD COLUMN process_name TEXT;
UPDATE audit_log SET process_name = 'MIGRATION';

ALTER TABLE project_tasks ADD COLUMN retry_count INTEGER;
UPDATE project_tasks SET retry_count = 0;

ALTER TABLE staff_members ADD COLUMN login_attempts INTEGER;
UPDATE staff_members SET login_attempts = 0;

ALTER TABLE project_assignments ADD COLUMN team_name TEXT;
UPDATE project_assignments SET team_name = 'BLUE';

ALTER TABLE projects ADD COLUMN cloud_provider TEXT;
UPDATE projects SET cloud_provider = 'AWS';

ALTER TABLE departments ADD COLUMN access_control_group TEXT;
UPDATE departments SET access_control_group = 'SEC-GROUP';

ALTER TABLE audit_log ADD COLUMN execution_time_ms INTEGER;
UPDATE audit_log SET execution_time_ms = 100;

ALTER TABLE project_tasks ADD COLUMN deployment_env TEXT;
UPDATE project_tasks SET deployment_env = 'PROD';

ALTER TABLE staff_members ADD COLUMN bio_data TEXT;
UPDATE staff_members SET bio_data = 'N/A';

ALTER TABLE project_assignments ADD COLUMN assignment_type TEXT;
UPDATE project_assignments SET assignment_type = 'PRIMARY';

ALTER TABLE projects ADD COLUMN uptime_requirement_pct INTEGER;
UPDATE projects SET uptime_requirement_pct = 99;

ALTER TABLE departments ADD COLUMN room_count INTEGER;
UPDATE departments SET room_count = 5;

ALTER TABLE audit_log ADD COLUMN transaction_id TEXT;
UPDATE audit_log SET transaction_id = 'XACT-1';

ALTER TABLE project_tasks ADD COLUMN owner_team TEXT;
UPDATE project_tasks SET owner_team = 'CORE-ENG';

ALTER TABLE staff_members ADD COLUMN preferred_pronouns TEXT;
UPDATE staff_members SET preferred_pronouns = 'THEY/THEM';

ALTER TABLE project_assignments ADD COLUMN shift_pattern TEXT;
UPDATE project_assignments SET shift_pattern = 'DAY';

ALTER TABLE projects ADD COLUMN maintenance_window TEXT;
UPDATE projects SET maintenance_window = 'SUN-MIDNIGHT';

ALTER TABLE departments ADD COLUMN waste_management_id INTEGER;
UPDATE departments SET waste_management_id = 1;

ALTER TABLE audit_log ADD COLUMN data_payload_size INTEGER;
UPDATE audit_log SET data_payload_size = 1024;

ALTER TABLE project_tasks ADD COLUMN external_id TEXT;
UPDATE project_tasks SET external_id = 'EXT-001';

ALTER TABLE staff_members ADD COLUMN local_time_offset TEXT;
UPDATE staff_members SET local_time_offset = 'UTC+0';

ALTER TABLE project_assignments ADD COLUMN allocation_date DATE;
UPDATE project_assignments SET allocation_date = CURRENT_DATE;

ALTER TABLE projects ADD COLUMN service_level_agreement TEXT;
UPDATE projects SET service_level_agreement = 'GOLD';

ALTER TABLE departments ADD COLUMN fire_safety_rating INTEGER;
UPDATE departments SET fire_safety_rating = 5;

ALTER TABLE audit_log ADD COLUMN client_version TEXT;
UPDATE audit_log SET client_version = '1.0';

ALTER TABLE project_tasks ADD COLUMN sprint_id INTEGER;
UPDATE project_tasks SET sprint_id = 1;

ALTER TABLE staff_members ADD COLUMN badge_number TEXT;
UPDATE staff_members SET badge_number = 'B-1000';

ALTER TABLE project_assignments ADD COLUMN notification_preference TEXT;
UPDATE project_assignments SET notification_preference = 'EMAIL';

ALTER TABLE projects ADD COLUMN feature_set_id INTEGER;
UPDATE projects SET feature_set_id = 1;

ALTER TABLE departments ADD COLUMN energy_rating TEXT;
UPDATE departments SET energy_rating = 'A';

ALTER TABLE audit_log ADD COLUMN server_node TEXT;
UPDATE audit_log SET server_node = 'NODE-01'