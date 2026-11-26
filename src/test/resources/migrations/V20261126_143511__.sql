DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_user;
DROP ROLE IF EXISTS analyst_user;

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
    salary INTEGER,
    dept_id INTEGER REFERENCES departments(dept_id)
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(150) NOT NULL,
    start_date DATE,
    end_date DATE,
    status VARCHAR(20)
);

CREATE TABLE tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    assigned_to INTEGER REFERENCES employees(emp_id),
    task_description TEXT,
    priority INTEGER,
    due_date TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    emp_id INTEGER REFERENCES employees(emp_id),
    role_description VARCHAR(100),
    assignment_date DATE
);

CREATE ROLE manager_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE analyst_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO manager_user;
GRANT SELECT, INSERT, UPDATE ON employees TO manager_user;
GRANT SELECT, INSERT, UPDATE ON projects TO manager_user;
GRANT SELECT, INSERT, UPDATE ON tasks TO manager_user;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO manager_user;

GRANT SELECT ON departments TO analyst_user;
GRANT SELECT ON employees TO analyst_user;
GRANT SELECT ON projects TO analyst_user;
GRANT SELECT ON tasks TO analyst_user;
GRANT SELECT ON project_assignments TO analyst_user;

INSERT INTO departments (dept_id, dept_name, location, budget) VALUES (1, 'Engineering', 'New York', 500000);
INSERT INTO departments (dept_id, dept_name, location, budget) VALUES (2, 'Marketing', 'San Francisco', 250000);
INSERT INTO departments (dept_id, dept_name, location, budget) VALUES (3, 'HR', 'Chicago', 150000);
INSERT INTO departments (dept_id, dept_name, location, budget) VALUES (4, 'Sales', 'London', 300000);
INSERT INTO departments (dept_id, dept_name, location, budget) VALUES (5, 'Support', 'Austin', 200000);

INSERT INTO employees (emp_id, first_name, last_name, email, hire_date, salary, dept_id) VALUES (101, 'Alice', 'Smith', 'alice@company.com', '2020-01-10', 95000, 1);
INSERT INTO employees (emp_id, first_name, last_name, email, hire_date, salary, dept_id) VALUES (102, 'Bob', 'Jones', 'bob@company.com', '2021-02-15', 80000, 1);
INSERT INTO employees (emp_id, first_name, last_name, email, hire_date, salary, dept_id) VALUES (103, 'Charlie', 'Brown', 'charlie@company.com', '2019-05-20', 70000, 2);
INSERT INTO employees (emp_id, first_name, last_name, email, hire_date, salary, dept_id) VALUES (104, 'David', 'Davis', 'david@company.com', '2022-03-01', 65000, 3);
INSERT INTO employees (emp_id, first_name, last_name, email, hire_date, salary, dept_id) VALUES (105, 'Eve', 'Evans', 'eve@company.com', '2023-07-12', 72000, 4);

INSERT INTO projects (project_id, project_name, start_date, end_date, status) VALUES (1, 'Cloud Migration', '2023-01-01', '2024-01-01', 'Active');
INSERT INTO projects (project_id, project_name, start_date, end_date, status) VALUES (2, 'UI Overhaul', '2023-06-01', '2023-12-31', 'Planning');
INSERT INTO projects (project_id, project_name, start_date, end_date, status) VALUES (3, 'Brand Launch', '2023-09-01', '2024-03-01', 'Active');

INSERT INTO tasks (task_id, project_id, assigned_to, task_description, priority, due_date) VALUES (501, 1, 101, 'Set up AWS environment', 1, '2023-05-01');
INSERT INTO tasks (task_id, project_id, assigned_to, task_description, priority, due_date) VALUES (502, 1, 102, 'Data migration script', 2, '2023-06-01');
INSERT INTO tasks (task_id, project_id, assigned_to, task_description, priority, due_date) VALUES (503, 2, 101, 'Design wireframes', 1, '2023-08-01');
INSERT INTO tasks (task_id, project_id, assigned_to, task_description, priority, due_date) VALUES (504, 3, 103, 'Campaign planning', 3, '2023-10-01');

INSERT INTO project_assignments (assignment_id, project_id, emp_id, role_description, assignment_date) VALUES (1, 1, 101, 'Lead Engineer', '2023-01-01');
INSERT INTO project_assignments (assignment_id, project_id, emp_id, role_description, assignment_date) VALUES (2, 1, 102, 'Backend Developer', '2023-01-01');
INSERT INTO project_assignments (assignment_id, project_id, emp_id, role_description, assignment_date) VALUES (3, 2, 101, 'Technical Advisor', '2023-06-01');
INSERT INTO project_assignments (assignment_id, project_id, emp_id, role_description, assignment_date) VALUES (4, 3, 103, 'Marketing Manager', '2023-09-01');

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN address TEXT;
ALTER TABLE projects ADD COLUMN manager_id INTEGER;
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE tasks ADD COLUMN complexity_level INTEGER;

UPDATE employees SET phone_number = '555-0101' WHERE emp_id = 101;
UPDATE employees SET phone_number = '555-0102' WHERE emp_id = 102;
UPDATE employees SET phone_number = '555-0103' WHERE emp_id = 103;
UPDATE employees SET phone_number = '555-0104' WHERE emp_id = 104;
UPDATE employees SET phone_number = '555-0105' WHERE emp_id = 105;

UPDATE projects SET manager_id = 101 WHERE project_id = 1;
UPDATE projects SET manager_id = 101 WHERE project_id = 2;
UPDATE projects SET manager_id = 103 WHERE project_id = 3;

UPDATE departments SET internal_code = 'ENG-01' WHERE dept_id = 1;
UPDATE departments SET internal_code = 'MKT-02' WHERE dept_id = 2;
UPDATE departments SET internal_code = 'HR-03' WHERE dept_id = 3;
UPDATE departments SET internal_code = 'SAL-04' WHERE dept_id = 4;
UPDATE departments SET internal_code = 'SUP-05' WHERE dept_id = 5;

UPDATE tasks SET complexity_level = 5 WHERE task_id = 501;
UPDATE tasks SET complexity_level = 3 WHERE task_id = 502;
UPDATE tasks SET complexity_level = 4 WHERE task_id = 503;
UPDATE tasks SET complexity_level = 2 WHERE task_id = 504;

ALTER TABLE employees RENAME COLUMN email TO contact_email;
ALTER TABLE departments RENAME COLUMN location TO office_location;
ALTER TABLE project_assignments RENAME COLUMN role_description TO job_role;

ALTER TABLE employees ALTER COLUMN phone_number SET DATA TYPE VARCHAR(25);
ALTER TABLE tasks ALTER COLUMN task_description SET DATA TYPE VARCHAR(500);

UPDATE employees SET address = '123 Main St, NY' WHERE emp_id = 101;
UPDATE employees SET address = '456 Oak Ave, NY' WHERE emp_id = 102;
UPDATE employees SET address = '789 Pine Rd, SF' WHERE emp_id = 103;
UPDATE employees SET address = '101 Maple Dr, CHI' WHERE emp_id = 104;
UPDATE employees SET address = '202 Birch Ln, LON' WHERE emp_id = 105;

INSERT INTO departments (dept_id, dept_name, office_location, budget, internal_code) VALUES (6, 'Legal', 'Seattle', 100000, 'LEG-06');
INSERT INTO departments (dept_id, dept_name, office_location, budget, internal_code) VALUES (7, 'R&D', 'Boston', 600000, 'RD-07');

INSERT INTO employees (emp_id, first_name, last_name, contact_email, hire_date, salary, dept_id, phone_number, address) VALUES (106, 'Frank', 'Fischer', 'frank@company.com', '2023-08-01', 90000, 7, '555-0909', '303 Cedar St, BOS');
INSERT INTO employees (emp_id, first_name, last_name, contact_email, hire_date, salary, dept_id, phone_number, address) VALUES (107, 'Grace', 'Green', 'grace@company.com', '2023-09-01', 92000, 6, '555-0808', '404 Elm St, SEA');

UPDATE projects SET status = 'Completed' WHERE status = 'Archived';
UPDATE projects SET end_date = '2024-12-31' WHERE project_id = 1;

ALTER TABLE tasks ADD COLUMN milestone_check BOOLEAN DEFAULT FALSE;
UPDATE tasks SET milestone_check = TRUE WHERE task_id = 501;
UPDATE tasks SET milestone_check = TRUE WHERE task_id = 503;

INSERT INTO project_assignments (assignment_id, project_id, emp_id, job_role, assignment_date) VALUES (5, 3, 107, 'Legal Counsel', '2023-09-15');
INSERT INTO project_assignments (assignment_id, project_id, emp_id, job_role, assignment_date) VALUES (6, 1, 106, 'Research Lead', '2023-08-15');

ALTER TABLE projects ADD COLUMN category VARCHAR(50);
UPDATE projects SET category = 'Infrastructure' WHERE project_id = 1;
UPDATE projects SET category = 'Development' WHERE project_id = 2;
UPDATE projects SET category = 'Marketing' WHERE project_id = 3;

ALTER TABLE employees ADD COLUMN performance_rating NUMERIC(3, 2);
UPDATE employees SET performance_rating = 4.5 WHERE emp_id = 101;
UPDATE employees SET performance_rating = 4.2 WHERE emp_id = 102;
UPDATE employees SET performance_rating = 3.8 WHERE emp_id = 103;
UPDATE employees SET performance_rating = 4.0 WHERE emp_id = 104;
UPDATE employees SET performance_rating = 4.1 WHERE emp_id = 105;
UPDATE employees SET performance_rating = 4.9 WHERE emp_id = 106;
UPDATE employees SET performance_rating = 4.7 WHERE emp_id = 107;

ALTER TABLE departments ALTER COLUMN dept_name SET DATA TYPE VARCHAR(150);
ALTER TABLE employees ALTER COLUMN contact_email SET DATA TYPE VARCHAR(150);

DELETE FROM project_assignments WHERE assignment_id = 6;
DELETE FROM project_assignments WHERE assignment_id = 5;

UPDATE departments SET budget = budget + 50000 WHERE dept_id = 1;
UPDATE departments SET budget = budget + 20000 WHERE dept_id = 2;
UPDATE departments SET budget = budget + 10000 WHERE dept_id = 3;

ALTER TABLE tasks ADD COLUMN category_id INTEGER;
UPDATE tasks SET category_id = 1 WHERE task_id = 501;
UPDATE tasks SET category_id = 1 WHERE task_id = 502;
UPDATE tasks SET category_id = 2 WHERE task_id = 503;
UPDATE tasks SET category_id = 3 WHERE task_id = 504;

ALTER TABLE projects ADD COLUMN priority_level INTEGER;
UPDATE projects SET priority_level = 1 WHERE project_id = 1;
UPDATE projects SET priority_level = 2 WHERE project_id = 2;
UPDATE projects SET priority_level = 1 WHERE project_id = 3;

ALTER TABLE projects ADD COLUMN approved_by VARCHAR(100);
UPDATE projects SET approved_by = 'Executive Board' WHERE project_id = 1;
UPDATE projects SET approved_by = 'Department Head' WHERE project_id = 2;
UPDATE projects SET approved_by = 'CEO' WHERE project_id = 3;

ALTER TABLE departments ADD COLUMN active_status BOOLEAN DEFAULT TRUE;
UPDATE departments SET active_status = TRUE;

ALTER TABLE employees ALTER COLUMN address SET DATA TYPE VARCHAR(255);
ALTER TABLE employees ALTER COLUMN first_name SET DATA TYPE VARCHAR(100);
ALTER TABLE employees ALTER COLUMN last_name SET DATA TYPE VARCHAR(100);

INSERT INTO projects (project_id, project_name, start_date, end_date, status, manager_id, category, priority_level, approved_by) VALUES (4, 'Internal Audit', '2023-11-01', '2024-05-01', 'Planning', 107, 'Governance', 2, 'Board of Directors');

INSERT INTO tasks (task_id, project_id, assigned_to, task_description, priority, due_date, complexity_level, milestone_check, category_id) VALUES (505, 4, 107, 'Audit documentation review', 1, '2024-01-01', 5, FALSE, 4);

ALTER TABLE employees ADD COLUMN termination_date DATE;
UPDATE employees SET termination_date = NULL;

ALTER TABLE project_assignments ADD COLUMN is_active BOOLEAN DEFAULT TRUE;
UPDATE project_assignments SET is_active = TRUE;

ALTER TABLE departments ADD COLUMN parent_dept_id INTEGER;
UPDATE departments SET parent_dept_id = NULL;

ALTER TABLE tasks ADD COLUMN created_by_id INTEGER;
UPDATE tasks SET created_by_id = 101 WHERE task_id <= 505;

ALTER TABLE employees ADD COLUMN secondary_email VARCHAR(150);
UPDATE employees SET secondary_email = 'personal@example.com';

ALTER TABLE projects ADD COLUMN budget_estimate NUMERIC(15, 2);
UPDATE projects SET budget_estimate = 100000 WHERE project_id = 1;
UPDATE projects SET budget_estimate = 50000 WHERE project_id = 2;
UPDATE projects SET budget_estimate = 75000 WHERE project_id = 3;
UPDATE projects SET budget_estimate = 20000 WHERE project_id = 4;

ALTER TABLE departments ADD COLUMN division_name VARCHAR(100);
UPDATE departments SET division_name = 'Corporate' WHERE dept_id IN (1, 2, 3, 4, 5, 6, 7);

ALTER TABLE tasks ADD COLUMN progress_percentage INTEGER;
UPDATE tasks SET progress_percentage = 0 WHERE task_id <= 505;

ALTER TABLE project_assignments ADD COLUMN hours_allocated INTEGER;
UPDATE project_assignments SET hours_allocated = 40;

ALTER TABLE employees ADD COLUMN emergency_contact_name VARCHAR(100);
UPDATE employees SET emergency_contact_name = 'N/A';

ALTER TABLE projects ADD COLUMN project_summary VARCHAR(500);
UPDATE projects SET project_summary = 'Standard operations project summary description placeholder text for migration.';

ALTER TABLE departments ADD COLUMN cost_center_id VARCHAR(20);
UPDATE departments SET cost_center_id = 'CC-' || dept_id;

ALTER TABLE tasks ADD COLUMN tags VARCHAR(200);
UPDATE tasks SET tags = 'priority-task';

ALTER TABLE employees ADD COLUMN employee_type VARCHAR(50);
UPDATE employees SET employee_type = 'Full-Time';

ALTER TABLE projects ADD COLUMN is_confidential BOOLEAN DEFAULT FALSE;
UPDATE projects SET is_confidential = FALSE;

ALTER TABLE project_assignments ADD COLUMN notes TEXT;
UPDATE project_assignments SET notes = 'No additional notes.';

ALTER TABLE departments ADD COLUMN regional_manager_id INTEGER;
UPDATE departments SET regional_manager_id = 101;

ALTER TABLE tasks ADD COLUMN recurrence_rule VARCHAR(100);
UPDATE tasks SET recurrence_rule = 'None';

ALTER TABLE employees ADD COLUMN office_building_code VARCHAR(10);
UPDATE employees SET office_building_code = 'A1';

ALTER TABLE projects ADD COLUMN milestone_date DATE;
UPDATE projects SET milestone_date = '2024-01-01';

ALTER TABLE departments ADD COLUMN website_url VARCHAR(255);
UPDATE departments SET website_url = 'http://company.internal/dept';

ALTER TABLE tasks ADD COLUMN blocking_task_id INTEGER;
UPDATE tasks SET blocking_task_id = NULL;

ALTER TABLE employees ADD COLUMN license_key VARCHAR(50);
UPDATE employees SET license_key = 'NULL';

ALTER TABLE projects ADD COLUMN client_name VARCHAR(100);
UPDATE projects SET client_name = 'Internal';

ALTER TABLE departments ADD COLUMN head_count_limit INTEGER;
UPDATE departments SET head_count_limit = 50;

ALTER TABLE tasks ADD COLUMN updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP;
UPDATE tasks SET updated_at = CURRENT_TIMESTAMP;

ALTER TABLE employees ADD COLUMN preferred_language VARCHAR(20);
UPDATE employees SET preferred_language = 'English';

ALTER TABLE projects ADD COLUMN risk_level VARCHAR(20);
UPDATE projects SET risk_level = 'Low';

ALTER TABLE departments ADD COLUMN fiscal_year_start_month INTEGER;
UPDATE departments SET fiscal_year_start_month = 1;

ALTER TABLE tasks ADD COLUMN dependency_graph TEXT;
UPDATE tasks SET dependency_graph = '{}';

ALTER TABLE employees ADD COLUMN clearance_level INTEGER;
UPDATE employees SET clearance_level = 1;

ALTER TABLE projects ADD COLUMN last_audit_date DATE;
UPDATE projects SET last_audit_date = CURRENT_DATE;

ALTER TABLE departments ADD COLUMN reporting_line VARCHAR(100);
UPDATE departments SET reporting_line = 'CEO';

ALTER TABLE tasks ADD COLUMN estimated_hours INTEGER;
UPDATE tasks SET estimated_hours = 8;

ALTER TABLE employees ADD COLUMN bonus_percentage NUMERIC(5, 2);
UPDATE employees SET bonus_percentage = 0.05;

ALTER TABLE projects ADD COLUMN archive_reason VARCHAR(255);
UPDATE projects SET archive_reason = 'None';

ALTER TABLE departments ADD COLUMN operating_hours VARCHAR(100);
UPDATE departments SET operating_hours = '9-5';

ALTER TABLE tasks ADD COLUMN attachment_path VARCHAR(255);
UPDATE tasks SET attachment_path = '/dev/null';

ALTER TABLE employees ADD COLUMN medical_clearance_status BOOLEAN DEFAULT TRUE;
UPDATE employees SET medical_clearance_status = TRUE;

ALTER TABLE projects ADD COLUMN governance_policy_id INTEGER;
UPDATE projects SET governance_policy_id = 0;

ALTER TABLE departments ADD COLUMN building_access_id INTEGER;
UPDATE departments SET building_access_id = 1;

ALTER TABLE tasks ADD COLUMN quality_control_status VARCHAR(50);
UPDATE tasks SET quality_control_status = 'Pending';

ALTER TABLE employees ADD COLUMN home_office_enabled BOOLEAN DEFAULT FALSE;
UPDATE employees SET home_office_enabled = TRUE;

ALTER TABLE projects ADD COLUMN documentation_url VARCHAR(255);
UPDATE projects SET documentation_url = 'http://docs.internal';

ALTER TABLE departments ADD COLUMN audit_trail_enabled BOOLEAN DEFAULT TRUE;
UPDATE departments SET audit_trail_enabled = TRUE;

ALTER TABLE tasks ADD COLUMN escalation_path VARCHAR(100);
UPDATE tasks SET escalation_path = 'Manager';

ALTER TABLE employees ADD COLUMN travel_authorization_id INTEGER;
UPDATE employees SET travel_authorization_id = 0;

ALTER TABLE projects ADD COLUMN phase_id INTEGER;
UPDATE projects SET phase_id = 1;

ALTER TABLE departments ADD COLUMN storage_allocation_gb INTEGER;
UPDATE departments SET storage_allocation_gb = 100;

ALTER TABLE tasks ADD COLUMN automated_task_flag BOOLEAN DEFAULT FALSE;
UPDATE tasks SET automated_task_flag = FALSE;

ALTER TABLE employees ADD COLUMN network_access_level VARCHAR(20);
UPDATE employees SET network_access_level = 'Standard';

ALTER TABLE projects ADD COLUMN deployment_environment VARCHAR(20);
UPDATE projects SET deployment_environment = 'Production';

ALTER TABLE departments ADD COLUMN security_level_classification VARCHAR(20);
UPDATE departments SET security_level_classification = 'Public';

ALTER TABLE tasks ADD COLUMN external_reference_id VARCHAR(50);
UPDATE tasks SET external_reference_id = 'N/A';

ALTER TABLE employees ADD COLUMN training_completion_date DATE;
UPDATE employees SET training_completion_date = CURRENT_DATE;

ALTER TABLE projects ADD COLUMN data_classification_level VARCHAR(20);
UPDATE projects SET data_classification_level = 'Internal';

ALTER TABLE departments ADD COLUMN infrastructure_type VARCHAR(50);
UPDATE departments SET infrastructure_type = 'Physical';

ALTER TABLE tasks ADD COLUMN validation_code VARCHAR(10);
UPDATE tasks SET validation_code = '0000';

ALTER TABLE employees ADD COLUMN parking_spot_id VARCHAR(10);
UPDATE employees SET parking_spot_id = 'P-001';

ALTER TABLE projects ADD COLUMN feedback_score NUMERIC(3, 2);
UPDATE projects SET feedback_score = 5.0;

ALTER TABLE departments ADD COLUMN power_consumption_w INTEGER;
UPDATE departments SET power_consumption_w = 1000;

ALTER TABLE tasks ADD COLUMN sync_status VARCHAR(20);
UPDATE tasks SET sync_status = 'Synced';

ALTER TABLE employees ADD COLUMN workstation_id VARCHAR(20);
UPDATE employees SET workstation_id = 'WS-101';

ALTER TABLE projects ADD COLUMN visibility_group_id INTEGER;
UPDATE projects SET visibility_group_id = 1;

ALTER TABLE departments ADD COLUMN ventilation_code VARCHAR(20);
UPDATE departments SET ventilation_code = 'V-01';

ALTER TABLE tasks ADD COLUMN archive_flag BOOLEAN DEFAULT FALSE;
UPDATE tasks SET archive_flag = FALSE;

ALTER TABLE employees ADD COLUMN cafeteria_access_level INTEGER;
UPDATE employees SET cafeteria_access_level = 1;

ALTER TABLE projects ADD COLUMN stakeholder_approval_required BOOLEAN DEFAULT TRUE;
UPDATE projects SET stakeholder_approval_required = TRUE;

ALTER TABLE departments ADD COLUMN maintenance_schedule VARCHAR(50);
UPDATE departments SET maintenance_schedule = 'Quarterly';

ALTER TABLE tasks ADD COLUMN sequence_number INTEGER;
UPDATE tasks SET sequence_number = 1;

ALTER TABLE employees ADD COLUMN alarm_access_code VARCHAR(10);
UPDATE employees SET alarm_access_code = '1234';

ALTER TABLE projects ADD COLUMN cost_allocation_model VARCHAR(50);
UPDATE projects SET cost_allocation_model = 'Direct';

ALTER TABLE departments ADD COLUMN fire_safety_rating VARCHAR(10);
UPDATE departments SET fire_safety_rating = 'A';

ALTER TABLE tasks ADD COLUMN verification_user_id INTEGER;
UPDATE tasks SET verification_user_id = 101;

ALTER TABLE employees ADD COLUMN keycard_id VARCHAR(20);
UPDATE employees SET keycard_id = 'K-999';

ALTER TABLE projects ADD COLUMN support_ticket_id VARCHAR(20);
UPDATE projects SET support_ticket_id = 'TIC-001';

ALTER TABLE departments ADD COLUMN waste_disposal_code VARCHAR(20);
UPDATE departments SET waste_disposal_code = 'W-01';

ALTER TABLE tasks ADD COLUMN alert_flag BOOLEAN DEFAULT FALSE;
UPDATE tasks SET alert_flag = FALSE;

ALTER TABLE employees ADD COLUMN payroll_group_id INTEGER;
UPDATE employees SET payroll_group_id = 1;

ALTER TABLE projects ADD COLUMN release_version VARCHAR(10);
UPDATE projects SET release_version = '1.0.0';

ALTER TABLE departments ADD COLUMN noise_level_limit_db INTEGER;
UPDATE departments SET noise_level_limit_db = 60;

ALTER TABLE tasks ADD COLUMN legacy_system_id VARCHAR(20);
UPDATE tasks SET legacy_system_id = 'LS-000';

ALTER TABLE employees ADD COLUMN social_security_number_masked VARCHAR(20);
UPDATE employees SET social_security_number_masked = 'XXX-XX-0000';

ALTER TABLE projects ADD COLUMN deployment_date DATE;
UPDATE projects SET deployment_date = CURRENT_DATE;

ALTER TABLE departments ADD COLUMN cleaning_frequency VARCHAR(20);
UPDATE departments SET cleaning_frequency = 'Daily';

ALTER TABLE tasks ADD COLUMN data_processing_type VARCHAR(20);
UPDATE tasks SET data_processing_type = 'Batch';

ALTER TABLE employees ADD COLUMN wellness_program_participation BOOLEAN DEFAULT TRUE;
UPDATE employees SET wellness_program_participation = TRUE;

ALTER TABLE projects ADD COLUMN review_cycle_months INTEGER;
UPDATE projects SET review_cycle_months = 6;

ALTER TABLE departments ADD COLUMN emergency_exit_id VARCHAR(10);
UPDATE departments SET emergency_exit_id = 'E-01';

ALTER TABLE tasks ADD COLUMN validation_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP;
UPDATE tasks SET validation_date = CURRENT_TIMESTAMP;

ALTER TABLE employees ADD COLUMN locker_id VARCHAR(10);
UPDATE employees SET locker_id = 'L-001';

ALTER TABLE projects ADD COLUMN project_manager_assistant_id INTEGER;
UPDATE projects SET project_manager_assistant_id = 102;

ALTER TABLE departments ADD COLUMN zone_id VARCHAR(10);
UPDATE departments SET zone_id = 'Z-01';

ALTER TABLE tasks ADD COLUMN completion_status_code VARCHAR(10);
UPDATE tasks SET completion_status_code = 'OK';

ALTER TABLE employees ADD COLUMN wellness_score INTEGER;
UPDATE employees SET wellness_score = 100;

ALTER TABLE projects ADD COLUMN integration_id VARCHAR(20);
UPDATE projects SET integration_id = 'INT-001';

ALTER TABLE departments ADD COLUMN climate_control_id VARCHAR(10);
UPDATE departments SET climate_control_id = 'C-01';

ALTER TABLE tasks ADD COLUMN verification_method VARCHAR(20);
UPDATE tasks SET verification_method = 'Manual';

ALTER TABLE employees ADD COLUMN fitness_tracker_id VARCHAR(20);
UPDATE employees SET fitness_tracker_id = 'FT-001';

ALTER TABLE projects ADD COLUMN audit_frequency_months INTEGER;
UPDATE projects SET audit_frequency_months = 12;

ALTER TABLE departments ADD COLUMN occupancy_sensor_id VARCHAR(20);
UPDATE departments SET occupancy_sensor_id = 'OS-001';

ALTER TABLE tasks ADD COLUMN last_processed_by VARCHAR(50);
UPDATE tasks SET last_processed_by = 'System';

ALTER TABLE employees ADD COLUMN time_zone_offset INTEGER;
UPDATE employees SET time_zone_offset = 0;

ALTER TABLE projects ADD COLUMN project_color_code VARCHAR(10);
UPDATE projects SET project_color_code = '#FFFFFF';

ALTER TABLE departments ADD COLUMN asset_tag_prefix VARCHAR(10);
UPDATE departments SET asset_tag_prefix = 'AST-';

ALTER TABLE tasks ADD COLUMN routing_priority INTEGER;
UPDATE tasks SET routing_priority = 1;

ALTER TABLE employees ADD COLUMN cafeteria_meal_plan_id INTEGER;
UPDATE employees SET cafeteria_meal_plan_id = 1;

ALTER TABLE projects ADD COLUMN resource_sharing_enabled BOOLEAN DEFAULT TRUE;
UPDATE projects SET resource_sharing_enabled = TRUE;

ALTER TABLE departments ADD COLUMN energy_rating_id VARCHAR(10);
UPDATE departments SET energy_rating_id = 'ER-01';

ALTER TABLE tasks ADD COLUMN workflow_stage_id INTEGER;
UPDATE tasks SET workflow_stage_id = 1;

ALTER TABLE employees ADD COLUMN bicycle_storage_id VARCHAR(10);
UPDATE employees SET bicycle_storage_id = 'BS-01';

ALTER TABLE projects ADD COLUMN status_update_frequency_days INTEGER;
UPDATE projects SET status_update_frequency_days = 7;

ALTER TABLE departments ADD COLUMN water_usage_id VARCHAR(10);
UPDATE departments SET water_usage_id = 'WU-01';

ALTER TABLE tasks ADD COLUMN data_retention_period_days INTEGER;
UPDATE tasks SET data_retention_period_days = 365;

ALTER TABLE employees ADD COLUMN shuttle_service_eligibility BOOLEAN DEFAULT TRUE;
UPDATE employees SET shuttle_service_eligibility = TRUE;

ALTER TABLE projects ADD COLUMN reporting_currency VARCHAR(10);
UPDATE projects SET reporting_currency = 'USD';

ALTER TABLE departments ADD COLUMN waste_separation_id VARCHAR(10);
UPDATE departments SET waste_separation_id = 'WS-01';

ALTER TABLE tasks ADD COLUMN retry_count INTEGER;
UPDATE tasks SET retry_count = 0;

ALTER TABLE employees ADD COLUMN emergency_notification_preference VARCHAR(20);
UPDATE employees SET emergency_notification_preference = 'SMS';

ALTER TABLE projects ADD COLUMN documentation_retention_days INTEGER;
UPDATE projects SET documentation_retention_days = 730;

ALTER TABLE departments ADD COLUMN green_certification_level VARCHAR(20);
UPDATE departments SET green_certification_level = 'Gold';

ALTER TABLE tasks ADD COLUMN auto_delete_after_days INTEGER;
UPDATE tasks SET auto_delete_after_days = 90;

ALTER TABLE employees ADD COLUMN carpool_id VARCHAR(20);
UPDATE employees SET carpool_id = 'CP-001';

ALTER TABLE projects ADD COLUMN primary_technology_stack VARCHAR(50);
UPDATE projects SET primary_technology_stack = 'PostgreSQL';

ALTER TABLE departments ADD COLUMN carbon_footprint_id VARCHAR(20);
UPDATE departments SET carbon_footprint_id = 'CF-01';

ALTER TABLE tasks ADD COLUMN notification_method VARCHAR(20);
UPDATE tasks SET notification_method = 'Email';

ALTER TABLE employees ADD COLUMN gym_access_card_number VARCHAR(20);
UPDATE employees SET gym_access_card_number = 'GYM-001';

ALTER TABLE projects ADD COLUMN sprint_length_days INTEGER;
UPDATE projects SET sprint_length_days = 14;

ALTER TABLE departments ADD COLUMN recycling_station_id VARCHAR(20);
UPDATE departments SET recycling_station_id = 'RS-01';

ALTER TABLE tasks ADD COLUMN batch_processing_id VARCHAR(20);
UPDATE tasks SET batch_processing_id = 'BATCH-001';

ALTER TABLE employees ADD COLUMN employee_handbook_version VARCHAR(10);
UPDATE employees SET employee_handbook_version = '1.0';

ALTER TABLE projects ADD COLUMN environment_configuration_id INTEGER;
UPDATE projects SET environment_configuration_id = 1;

ALTER TABLE departments ADD COLUMN parking_zone_code VARCHAR(10);
UPDATE departments SET parking_zone_code = 'PZ-01';

ALTER TABLE tasks ADD COLUMN completion_verification_id VARCHAR(20);
UPDATE tasks SET completion_verification_id = 'VER-001';

ALTER TABLE employees ADD COLUMN desk_location_code VARCHAR(10);
UPDATE employees SET desk_location_code = 'D-001';

ALTER TABLE projects ADD COLUMN disaster_recovery_plan_id INTEGER;
UPDATE projects SET disaster_recovery_plan_id = 1;

ALTER TABLE departments ADD COLUMN elevator_access_code VARCHAR(10);
UPDATE departments SET elevator_access_code = 'EL-01';

ALTER TABLE tasks ADD COLUMN processing_status_code VARCHAR(10);
UPDATE tasks SET processing_status_code = 'P';

ALTER TABLE employees ADD COLUMN badge_issue_date DATE;
UPDATE employees SET badge_issue_date = CURRENT_DATE;

ALTER TABLE projects ADD COLUMN security_clearance_required_level INTEGER;
UPDATE projects SET security_clearance_required_level = 1;

ALTER TABLE departments ADD COLUMN reception_desk_id VARCHAR(10);
UPDATE departments SET reception_desk_id = 'RD-01';

ALTER TABLE tasks ADD COLUMN data_source_id VARCHAR(20);
UPDATE tasks SET data_source_id = 'SRC-001';

ALTER TABLE employees ADD COLUMN performance_review_date DATE;
UPDATE employees SET performance_review_date = CURRENT_DATE;

ALTER TABLE projects ADD COLUMN business_unit_id INTEGER;
UPDATE projects SET business_unit_id = 1;

ALTER TABLE departments ADD COLUMN break_room_id VARCHAR(10);
UPDATE departments SET break_room_id = 'BR-01';

ALTER TABLE tasks ADD COLUMN execution_order_index INTEGER;
UPDATE tasks SET execution_order_index = 0;

ALTER TABLE employees ADD COLUMN desk_phone_extension VARCHAR(10);
UPDATE employees SET desk_phone_extension = '1000';

ALTER TABLE projects ADD COLUMN risk_assessment_id INTEGER;
UPDATE projects SET risk_assessment_id = 1;

ALTER TABLE departments ADD COLUMN secure_storage_id VARCHAR(10);
UPDATE departments SET secure_storage_id = 'SS-01';

ALTER TABLE tasks ADD COLUMN validation_status_flag BOOLEAN DEFAULT FALSE;
UPDATE tasks SET validation_status_flag = FALSE;

ALTER TABLE employees ADD COLUMN payroll_bank_code VARCHAR(20);
UPDATE employees SET payroll_bank_code = 'BANK-01';

ALTER TABLE projects ADD COLUMN quality_assurance_id INTEGER;
UPDATE projects SET quality_assurance_id = 1;

ALTER TABLE departments ADD COLUMN utility_meter_id VARCHAR(20);
UPDATE departments SET utility_meter_id = 'UM-01';

ALTER TABLE tasks ADD COLUMN audit_log_id VARCHAR(20);
UPDATE tasks SET audit_log_id = 'AUD-001';

ALTER TABLE employees ADD COLUMN employee_status_code VARCHAR(10);
UPDATE employees SET employee_status_code = 'ACTIVE';

ALTER TABLE projects ADD COLUMN compliance_standard_id INTEGER;
UPDATE projects SET compliance_standard_id = 1;

ALTER TABLE departments ADD COLUMN meeting_room_id_base VARCHAR(10);
UPDATE departments SET meeting_room_id_base = 'MR-01';

ALTER TABLE tasks ADD COLUMN record_version_number INTEGER;
UPDATE tasks SET record_version_number = 1;

ALTER TABLE employees ADD COLUMN career_path_id INTEGER;
UPDATE employees SET career_path_id = 1;

ALTER TABLE projects ADD COLUMN software_license_pool_id INTEGER;
UPDATE projects SET software_license_pool_id = 1;

ALTER TABLE departments ADD COLUMN lobby_access_code VARCHAR(10);
UPDATE departments SET lobby_access_code = 'LC-01';

ALTER TABLE tasks ADD COLUMN processing_node_id VARCHAR(20);
UPDATE tasks SET processing_node_id = 'NODE-01';

ALTER TABLE employees ADD COLUMN health_insurance_plan_id INTEGER;
UPDATE employees SET health_insurance_plan_id = 1;

ALTER TABLE projects ADD COLUMN project_type_id INTEGER;
UPDATE projects SET project_type_id = 1;

ALTER TABLE departments ADD COLUMN fire_suppression_id VARCHAR(10);
UPDATE departments SET fire_suppression_id = 'FS-01';

ALTER TABLE tasks ADD COLUMN error_handling_protocol_id INTEGER;
UPDATE tasks SET error_handling_protocol_id = 1;

ALTER TABLE employees ADD COLUMN tax_residency_code VARCHAR(10);
UPDATE employees SET tax_residency_code = 'US';

ALTER TABLE projects ADD COLUMN backup_frequency_hours INTEGER;
UPDATE projects SET backup_frequency_hours = 24;

ALTER TABLE departments ADD COLUMN janitorial_access_id VARCHAR(10);
UPDATE departments SET janitorial_access_id = 'JA-01';

ALTER TABLE tasks ADD COLUMN logging_level_code VARCHAR(10);
UPDATE tasks SET logging_level_code = 'INFO';

ALTER TABLE employees ADD COLUMN training_cert_id VARCHAR(20);
UPDATE employees SET training_cert_id = 'TC-001';

ALTER TABLE projects ADD COLUMN data_ownership_code VARCHAR(20);
UPDATE projects SET data_ownership_code = 'OWN-01';

ALTER TABLE departments ADD COLUMN building_maintenance_id VARCHAR(10);
UPDATE departments SET building_maintenance_id = 'BM-01';

ALTER TABLE tasks ADD COLUMN retry_policy_id INTEGER;
UPDATE tasks SET retry_policy_id = 1;

ALTER TABLE employees ADD COLUMN leave_balance_days INTEGER;
UPDATE employees SET leave_balance_days = 20;

ALTER TABLE projects ADD COLUMN project_infrastructure_id INTEGER;
UPDATE projects SET project_infrastructure_id = 1;

ALTER TABLE departments ADD COLUMN security_zone_id VARCHAR(10);
UPDATE departments SET security_zone_id = 'SZ-01';

ALTER TABLE tasks ADD COLUMN archive_location_path VARCHAR(255);
UPDATE tasks SET archive_location_path = '/archive/null';

ALTER TABLE employees ADD COLUMN personal_emergency_contact_phone VARCHAR(20);
UPDATE employees SET personal_emergency_contact_phone = '555-9999';

ALTER TABLE projects ADD COLUMN project_phase_count INTEGER;
UPDATE projects SET project_phase_count = 5;

ALTER TABLE departments ADD COLUMN zone_access_level INTEGER;
UPDATE departments SET zone_access_level = 1;

ALTER TABLE tasks ADD COLUMN priority_weighting INTEGER;
UPDATE tasks SET priority_weighting = 10;

ALTER TABLE employees ADD COLUMN employee_grade_level INTEGER;
UPDATE employees SET employee_grade_level = 1;

ALTER TABLE projects ADD COLUMN operational_cost_code VARCHAR(20);
UPDATE projects SET operational_cost_code = 'OP-01';

ALTER TABLE departments ADD COLUMN ventilation_filter_id VARCHAR(20);
UPDATE departments SET ventilation_filter_id = 'VF-01';

ALTER TABLE tasks ADD COLUMN task_origin_source_id VARCHAR(20);
UPDATE tasks SET task_origin_source_id = 'SRC-01';

ALTER TABLE employees ADD COLUMN pension_plan_id INTEGER;
UPDATE employees SET pension_plan_id = 1;

ALTER TABLE projects ADD COLUMN development_maturity_level INTEGER;
UPDATE projects SET development_maturity_level = 1;

ALTER TABLE departments ADD COLUMN occupancy_limit_number INTEGER;
UPDATE departments SET occupancy_limit_number = 100;

ALTER TABLE tasks ADD COLUMN task_completion_callback_url VARCHAR(255);
UPDATE tasks SET task_completion_callback_url = 'http://callback.internal';

ALTER TABLE employees ADD COLUMN uniform_size_code VARCHAR(5);
UPDATE employees SET uniform_size_code = 'L';

ALTER TABLE projects ADD COLUMN workflow_template_id INTEGER;
UPDATE projects SET workflow_template_id = 1;

ALTER TABLE departments ADD COLUMN access_card_prefix VARCHAR(10);
UPDATE departments SET access_card_prefix = 'AC-';

ALTER TABLE tasks ADD COLUMN resource_utilization_id VARCHAR(20);
UPDATE tasks SET resource_utilization_id = 'RU-01';

ALTER TABLE employees ADD COLUMN remote_work_eligibility_status BOOLEAN DEFAULT FALSE;
UPDATE employees SET remote_work_eligibility_status = TRUE;

ALTER TABLE projects ADD COLUMN deployment_gate_status_code VARCHAR(10);
UPDATE projects SET deployment_gate_status_code = 'G-01';

ALTER TABLE departments ADD COLUMN fire_safety_training_id VARCHAR(20);
UPDATE departments SET fire_safety_training_id = 'FST-01';

ALTER TABLE tasks ADD COLUMN validation_trigger_id VARCHAR(20);
UPDATE tasks SET validation_trigger_id = 'VT-01';

ALTER TABLE employees ADD COLUMN wellness_check_last_date DATE;
UPDATE employees SET wellness_check_last_date = CURRENT_DATE;

ALTER TABLE projects ADD COLUMN quality_assurance_gate_id INTEGER;
UPDATE projects SET quality_assurance_gate_id = 1;

ALTER TABLE departments ADD COLUMN floor_plan_reference_id VARCHAR(20);
UPDATE departments SET floor_plan_reference_id = 'FP-01';

ALTER TABLE tasks ADD COLUMN last_updated_by_user_id INTEGER;
UPDATE tasks SET last_updated_by_user_id = 101;

ALTER TABLE employees ADD COLUMN security_training_status_code VARCHAR(10);
UPDATE employees SET security_training_status_code = 'COMP';

ALTER TABLE projects ADD COLUMN project_archival_status_id INTEGER;
UPDATE projects SET project_archival_status_id = 1;

ALTER TABLE departments ADD COLUMN facility_manager_id INTEGER;
UPDATE departments SET facility_manager_id = 101;

ALTER TABLE tasks ADD COLUMN data_ingestion_mode VARCHAR(20);
UPDATE tasks SET data_ingestion_mode = 'STREAM';

ALTER TABLE employees ADD COLUMN equipment_assignment_id VARCHAR(20);
UPDATE employees SET equipment_assignment_id = 'EQ-01';

ALTER TABLE projects ADD COLUMN operational_status_code VARCHAR(10);
UPDATE projects SET operational_status_code = 'LIVE';

ALTER TABLE departments ADD COLUMN emergency_contact_info_id VARCHAR(20);
UPDATE departments SET emergency_contact_info_id = 'EC-01';

ALTER TABLE tasks ADD COLUMN validation_log_id VARCHAR(20);
UPDATE tasks SET validation_log_id = 'VL-01';

ALTER TABLE employees ADD COLUMN payroll_cycle_code VARCHAR(10);
UPDATE employees SET payroll_cycle_code = 'M';

ALTER TABLE projects ADD COLUMN change_management_id INTEGER;
UPDATE projects SET change_management_id = 1;

ALTER TABLE departments ADD COLUMN lighting_control_id VARCHAR(20);
UPDATE departments SET lighting_control_id = 'LC-01';

ALTER TABLE tasks ADD COLUMN task_priority_category_id INTEGER;
UPDATE tasks SET task_priority_category_id = 1;

ALTER TABLE employees ADD COLUMN remote_login_node_id VARCHAR(20);
UPDATE employees SET remote_login_node_id = 'RLN-01';

ALTER TABLE projects ADD COLUMN resource_management_code VARCHAR(20);
UPDATE projects SET resource_management_code = 'RM-01';

ALTER TABLE departments ADD COLUMN heating_system_id VARCHAR(20);
UPDATE departments SET heating_system_id = 'HS-01';

ALTER TABLE tasks ADD COLUMN retry_execution_limit INTEGER;
UPDATE tasks SET retry_execution_limit = 3;

ALTER TABLE employees ADD COLUMN fitness_program_eligibility BOOLEAN DEFAULT TRUE;
UPDATE employees SET fitness_program_eligibility = TRUE;

ALTER TABLE projects ADD COLUMN deployment_strategy_code VARCHAR(20);
UPDATE projects SET deployment_strategy_code = 'BLUE';

ALTER TABLE departments ADD COLUMN cooling_system_id VARCHAR(20);
UPDATE departments SET cooling_system_id = 'CS-01';

ALTER TABLE tasks ADD COLUMN task_completion_confirmation_code VARCHAR(20);
UPDATE tasks SET task_completion_confirmation_code = 'OK-200';

ALTER TABLE employees ADD COLUMN cafeteria_allergy_info VARCHAR(100);
UPDATE employees SET cafeteria_allergy_info = 'NONE';

ALTER TABLE projects ADD COLUMN risk_mitigation_id INTEGER;
UPDATE projects SET risk_mitigation_id = 1;

ALTER TABLE departments ADD COLUMN electrical_panel_id VARCHAR(20);
UPDATE departments SET electrical_panel_id = 'EP-01';

ALTER TABLE tasks ADD COLUMN processing_thread_id INTEGER;
UPDATE tasks SET processing_thread_id = 1;

ALTER TABLE employees ADD COLUMN employee_onboarding_status_id INTEGER;
UPDATE employees SET employee_onboarding_status_id = 1;

ALTER TABLE projects ADD COLUMN deployment_rollback_plan_id INTEGER;
UPDATE projects SET deployment_rollback_plan_id = 1;

ALTER TABLE departments ADD COLUMN server_room_access_id VARCHAR(20);
UPDATE departments SET server_room_access_id = 'SR-01';

ALTER TABLE tasks ADD COLUMN task_dependency_check_status_code VARCHAR(10);
UPDATE tasks SET task_dependency_check_status_code = 'PASS';

ALTER TABLE employees ADD COLUMN professional_development_credit_id INTEGER;
UPDATE employees SET professional_development_credit_id = 1;

ALTER TABLE projects ADD COLUMN project_metadata_json_blob_id VARCHAR(20);
UPDATE projects SET project_metadata_json_blob_id = 'MDB-01';

ALTER TABLE departments ADD COLUMN power_backup_status_id VARCHAR(20);
UPDATE departments SET power_backup_status_id = 'PB-01';

ALTER TABLE tasks ADD COLUMN workflow_execution_id VARCHAR(20);
UPDATE tasks SET workflow_execution_id = 'WF-01';

ALTER TABLE employees ADD COLUMN office_key_issue_status_code VARCHAR(10);
UPDATE employees SET office_key_issue_status_code = 'ISS';

ALTER TABLE projects ADD COLUMN project_summary_id VARCHAR(20);
UPDATE projects SET project_summary_id = 'SUM-01';

ALTER TABLE departments ADD COLUMN security_camera_id VARCHAR(20);
UPDATE departments SET security_camera_id = 'CAM-01';

ALTER TABLE tasks ADD COLUMN processing_status_flag BOOLEAN DEFAULT TRUE;
UPDATE tasks SET processing_status_flag = TRUE;

ALTER TABLE employees ADD COLUMN vacation_carryover_days INTEGER;
UPDATE employees SET vacation_carryover_days = 5;

ALTER TABLE projects ADD COLUMN operational_policy_reference_id VARCHAR(20);
UPDATE projects SET operational_policy_reference_id = 'POL-01';

ALTER TABLE departments ADD COLUMN water_access_id VARCHAR(20);
UPDATE departments SET water_access_id = 'WA-01';

ALTER TABLE tasks ADD COLUMN task_priority_score INTEGER;
UPDATE tasks SET task_priority_score = 100;

ALTER TABLE employees ADD COLUMN employee_exit_interview_id INTEGER;
UPDATE employees SET employee_exit_interview_id = 1;

ALTER TABLE projects ADD COLUMN project_deployment_environment_id VARCHAR(20);
UPDATE projects SET project_deployment_environment_id = 'ENV-01';

ALTER TABLE departments ADD COLUMN gas_access_id VARCHAR(20);
UPDATE departments SET gas_access_id = 'GA-01';

ALTER TABLE tasks ADD COLUMN validation_result_id VARCHAR(20);
UPDATE tasks SET validation_result_id = 'VR-01';

ALTER TABLE employees ADD COLUMN work_from_home_allowance_id INTEGER;
UPDATE employees SET work_from_home_allowance_id = 1;

ALTER TABLE projects ADD COLUMN release_note_id VARCHAR(20);
UPDATE projects SET release_note_id = 'RN-01';

ALTER TABLE departments ADD COLUMN waste_management_id VARCHAR(20);
UPDATE departments SET waste_management_id = 'WM-01';

ALTER TABLE tasks ADD COLUMN task_logging_config_id INTEGER;
UPDATE tasks SET task_logging_config_id = 1;

ALTER TABLE employees ADD COLUMN office_security_gate_id VARCHAR(20);
UPDATE employees SET office_security_gate_id = 'GATE-01';

ALTER TABLE projects ADD COLUMN deployment_pipeline_id VARCHAR(20);
UPDATE projects SET deployment_pipeline_id = 'PIPE-01';

ALTER TABLE departments ADD COLUMN power_grid_connection_id VARCHAR(20);
UPDATE departments SET power_grid_connection_id = 'PGC-01';

ALTER TABLE tasks ADD COLUMN task_monitoring_agent_id VARCHAR(20);
UPDATE tasks SET task_monitoring_agent_id = 'MON-01';

ALTER TABLE employees ADD COLUMN career_level_code VARCHAR(10);
UPDATE employees SET career_level_code = 'L1';

ALTER TABLE projects ADD COLUMN infrastructure_as_code_id VARCHAR(20);
UPDATE projects SET infrastructure_as_code_id = 'IAC-01';

ALTER TABLE departments ADD COLUMN ventilation_maintenance_id VARCHAR(20);
UPDATE departments SET ventilation_maintenance_id = 'VM-01';

ALTER TABLE tasks ADD COLUMN validation_protocol_id INTEGER;
UPDATE tasks SET validation_protocol_id = 1;

ALTER TABLE employees ADD COLUMN ergonomic_assessment_status_code VARCHAR(10);
UPDATE employees SET ergonomic_assessment_status_code = 'DONE';

ALTER TABLE projects ADD COLUMN internal_project_code_id VARCHAR(20);
UPDATE projects SET internal_project_code_id = 'IPC-01';

ALTER TABLE departments ADD COLUMN climate_sensor_id VARCHAR(20);
UPDATE departments SET climate_sensor_id = 'CLIM-01';

ALTER TABLE tasks ADD COLUMN auto_retry_limit_id INTEGER;
UPDATE tasks SET auto_retry_limit_id = 1;

ALTER TABLE employees ADD COLUMN desk_power_access_code VARCHAR(10);
UPDATE employees SET desk_power_access_code = 'DPA-01';

ALTER TABLE projects ADD COLUMN quality_assurance_report_id VARCHAR(20);
UPDATE projects SET quality_assurance_report_id = 'QA-01';

ALTER TABLE departments ADD COLUMN fire_alarm_system_id VARCHAR(20);
UPDATE departments SET fire_alarm_system_id = 'FAS-01';

ALTER TABLE tasks ADD COLUMN execution_environment_id VARCHAR(20);
UPDATE tasks SET execution_environment_id = 'EXEC-01';

ALTER TABLE employees ADD COLUMN social_event_participation_flag BOOLEAN DEFAULT TRUE;
UPDATE employees SET social_event_participation_flag = TRUE;

ALTER TABLE projects ADD COLUMN business_logic_id INTEGER;
UPDATE projects SET business_logic_id = 1;

ALTER TABLE departments ADD COLUMN waste_disposal_frequency_code VARCHAR(10);
UPDATE departments SET waste_disposal_frequency_code = 'WK';

ALTER TABLE tasks ADD COLUMN task_priority_override_id INTEGER;
UPDATE tasks SET task_priority_override_id = 1;

ALTER TABLE employees ADD COLUMN parking_gate_access_id VARCHAR(20);
UPDATE employees SET parking_gate_access_id = 'PGA-01';

ALTER TABLE projects ADD COLUMN software_stack_id VARCHAR(20);
UPDATE projects SET software_stack_id = 'STACK-01';

ALTER TABLE departments ADD COLUMN server_room_climate_id VARCHAR(20);
UPDATE departments SET server_room_climate_id = 'SRC-01';

ALTER TABLE tasks ADD COLUMN execution_history_id VARCHAR(20);
UPDATE tasks SET execution_history_id = 'HIST-01';

ALTER TABLE employees ADD COLUMN locker_assignment_id VARCHAR(20);
UPDATE employees SET locker_assignment_id = 'LOCK-01';

ALTER TABLE projects ADD COLUMN operational_metadata_id VARCHAR(20);
UPDATE projects SET operational_metadata_id = 'OM-01';

ALTER TABLE departments ADD COLUMN utility_access_code VARCHAR(10);
UPDATE departments SET utility_access_code = 'UAC-01';

ALTER TABLE tasks ADD COLUMN task_audit_id VARCHAR(20);
UPDATE tasks SET task_audit_id = 'TA-01';

ALTER TABLE employees ADD COLUMN time_clock_id VARCHAR(20);
UPDATE employees SET time_clock_id = 'TC-001';

ALTER TABLE projects ADD COLUMN integration_gateway_id VARCHAR(20);
UPDATE projects SET integration_gateway_id = 'IG-01';

ALTER TABLE departments ADD COLUMN fire_door_access_id VARCHAR(20);
UPDATE departments SET fire_door_access_id = 'FDA-01';

ALTER TABLE tasks ADD COLUMN process_validation_id VARCHAR(20);
UPDATE tasks SET process_validation_id = 'PV-01';

ALTER TABLE employees ADD COLUMN cafeteria_access_code VARCHAR(10);
UPDATE employees SET cafeteria_access_code = 'CAF-01';

ALTER TABLE projects ADD COLUMN deployment_phase_id INTEGER;
UPDATE projects SET deployment_phase_id = 1;

ALTER TABLE departments ADD COLUMN security_zone_entry_id VARCHAR(20);
UPDATE departments SET security_zone_entry_id = 'SZE-01';

ALTER TABLE tasks ADD COLUMN retry_logic_id INTEGER;
UPDATE tasks SET retry_logic_id = 1;

ALTER TABLE employees ADD COLUMN workstation_security_id VARCHAR(20);
UPDATE employees SET workstation_security_id = 'WS-01';

ALTER TABLE projects ADD COLUMN operational_policy_id INTEGER;
UPDATE projects SET operational_policy_id = 1;

ALTER TABLE departments ADD COLUMN lighting_maintenance_id VARCHAR(20);
UPDATE departments SET lighting_maintenance_id = 'LM-01';

ALTER TABLE tasks ADD COLUMN task_lifecycle_id INTEGER;
UPDATE tasks SET task_lifecycle_id = 1;

ALTER TABLE employees ADD COLUMN social_security_number_status_code VARCHAR(10);
UPDATE employees SET social_security_number_status_code = 'OK';

ALTER TABLE projects ADD COLUMN backup_storage_id VARCHAR(20);
UPDATE projects SET backup_storage_id = 'BS-01';

ALTER TABLE departments ADD COLUMN lobby_security_id VARCHAR(20);
UPDATE departments SET lobby_security_id = 'LS-01';

ALTER TABLE tasks ADD COLUMN validation_status_code VARCHAR(10);
UPDATE tasks SET validation_status_code = 'OK';

ALTER TABLE employees ADD COLUMN employee_photo_id VARCHAR(20);
UPDATE employees SET employee_photo_id = 'PH-01';

ALTER TABLE projects ADD COLUMN project_visibility_id INTEGER;
UPDATE projects SET project_visibility_id = 1;

ALTER TABLE departments ADD COLUMN maintenance_request_id VARCHAR(20);
UPDATE departments SET maintenance_request_id = 'MR-01';

ALTER TABLE tasks ADD COLUMN task_monitoring_id VARCHAR(20);
UPDATE tasks SET task_monitoring_id = 'TM-01';

ALTER TABLE employees ADD COLUMN ergonomic_id VARCHAR(20);
UPDATE employees SET ergonomic_id = 'ERG-01';

ALTER TABLE projects ADD COLUMN deployment_service_id VARCHAR(20);
UPDATE projects SET deployment_service_id = 'DS-01';

ALTER TABLE departments ADD COLUMN ventilation_access_code VARCHAR(10);
UPDATE departments SET ventilation_access_code = 'VAC-01';

ALTER TABLE tasks ADD COLUMN task_completion_id VARCHAR(20);
UPDATE tasks SET task_completion_id = 'TC-01';

ALTER TABLE employees ADD COLUMN keycard_access_level_id INTEGER;
UPDATE employees SET keycard_access_level_id = 1;

ALTER TABLE projects ADD COLUMN business_requirement_id VARCHAR(20);
UPDATE projects SET business_requirement_id = 'BR-01';

ALTER TABLE departments ADD COLUMN lobby_maintenance_id VARCHAR(20);
UPDATE departments SET lobby_maintenance_id = 'LM-01';

ALTER TABLE tasks ADD COLUMN task_workflow_id INTEGER;
UPDATE tasks SET task_workflow_id = 1;

ALTER TABLE employees ADD COLUMN payroll_status_code VARCHAR(10);
UPDATE employees SET payroll_status_code = 'OK';

ALTER TABLE projects ADD COLUMN deployment_status_code VARCHAR(10);
UPDATE projects SET deployment_status_code = 'OK';

ALTER TABLE departments ADD COLUMN power_grid_access_id VARCHAR(20);
UPDATE departments SET power_grid_access_id = 'PGA-01';

ALTER TABLE tasks ADD COLUMN task_sequence_id INTEGER;
UPDATE tasks SET task_sequence_id = 1;

ALTER TABLE employees ADD COLUMN training_completion_id VARCHAR(20);
UPDATE employees SET training_completion_id = 'TC-01';

ALTER TABLE projects ADD COLUMN audit_trail_status_id VARCHAR(20);
UPDATE projects SET audit_trail_status_id = 'ATS-01';

ALTER TABLE departments ADD COLUMN fire_suppression_maintenance_id VARCHAR(20);
UPDATE departments SET fire_suppression_maintenance_id = 'FSM-01';

ALTER TABLE tasks ADD COLUMN validation_rule_id INTEGER;
UPDATE tasks SET validation_rule_id = 1;

ALTER TABLE employees ADD COLUMN remote_access_id VARCHAR(20);
UPDATE employees SET remote_access_id = 'RA-01';

ALTER TABLE projects ADD COLUMN project_phase_id INTEGER;
UPDATE projects SET project_phase_id = 1;

ALTER TABLE departments ADD COLUMN lobby_access_id VARCHAR(20);
UPDATE departments SET lobby_access_id = 'LA-01';

ALTER TABLE tasks ADD COLUMN execution_log_id VARCHAR(20);
UPDATE tasks SET execution_log_id = 'EL-01';

ALTER TABLE employees ADD COLUMN building_access_code VARCHAR(10);
UPDATE employees SET building_access_code = 'BAC-01';

ALTER TABLE projects ADD COLUMN integration_code_id VARCHAR(20);
UPDATE projects SET integration_code_id = 'IC-01';

ALTER TABLE departments ADD COLUMN facility_maintenance_id VARCHAR(20);
UPDATE departments SET facility_maintenance_id = 'FM-01';

ALTER TABLE tasks ADD COLUMN task_completion_status_id INTEGER;
UPDATE tasks SET task_completion_status_id = 1;

ALTER TABLE employees ADD COLUMN office_key_id VARCHAR(20);
UPDATE employees SET office_key_id = 'OK-01';

ALTER TABLE projects ADD COLUMN compliance_id VARCHAR(20);
UPDATE projects SET compliance_id = 'COMP-01';

ALTER TABLE departments ADD COLUMN building_id VARCHAR(20);
UPDATE departments SET building_id = 'B-01';

ALTER TABLE tasks ADD COLUMN task_assignment_id VARCHAR(20);
UPDATE tasks SET task_assignment_id = 'TA-01';

ALTER TABLE employees ADD COLUMN payroll_id VARCHAR(20);
UPDATE employees SET payroll_id = 'PAY-01';

ALTER TABLE projects ADD COLUMN environment_id VARCHAR(20);
UPDATE projects SET environment_id = 'ENV-01';

ALTER TABLE departments ADD COLUMN zone_maintenance_id VARCHAR(20);
UPDATE departments SET zone_maintenance_id = 'ZM-01';

ALTER TABLE tasks ADD COLUMN task_id_final VARCHAR(20);
UPDATE tasks SET task_id_final = 'TF-01'