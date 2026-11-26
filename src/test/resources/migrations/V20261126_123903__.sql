DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS employee_performance_logs;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS company_resources;
DROP ROLE IF EXISTS analyst_user;
DROP ROLE IF EXISTS manager_user;

CREATE ROLE analyst_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE manager_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    office_location VARCHAR(255),
    budget_allocation DECIMAL(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    department_id INT REFERENCES departments(department_id),
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    hire_date DATE,
    salary_grade INT,
    status VARCHAR(50)
);

CREATE TABLE employee_performance_logs (
    log_id SERIAL PRIMARY KEY,
    employee_id INT REFERENCES employees(employee_id),
    review_date DATE,
    score INT,
    comments TEXT,
    reviewer_name VARCHAR(255),
    verification_code VARCHAR(100)
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    employee_id INT REFERENCES employees(employee_id),
    project_name VARCHAR(255),
    start_date DATE,
    end_date DATE,
    allocation_percentage INT,
    priority_level VARCHAR(20)
);

CREATE TABLE company_resources (
    resource_id SERIAL PRIMARY KEY,
    resource_name VARCHAR(255),
    purchase_year INT,
    depreciated_value DECIMAL(15, 2),
    maintenance_status VARCHAR(50),
    assigned_to_dept_id INT REFERENCES departments(department_id)
);

GRANT SELECT ON departments TO analyst_user;
GRANT SELECT ON employees TO analyst_user;
GRANT SELECT ON employee_performance_logs TO analyst_user;
GRANT SELECT ON project_assignments TO analyst_user;
GRANT SELECT ON company_resources TO analyst_user;

GRANT SELECT, INSERT, UPDATE ON departments TO manager_user;
GRANT SELECT, INSERT, UPDATE ON employees TO manager_user;
GRANT SELECT, INSERT, UPDATE ON employee_performance_logs TO manager_user;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO manager_user;
GRANT SELECT, INSERT, UPDATE ON company_resources TO manager_user;

INSERT INTO departments (name, office_location, budget_allocation, is_active) VALUES ('Engineering', 'Building A', 500000.00, TRUE);
INSERT INTO departments (name, office_location, budget_allocation, is_active) VALUES ('Human Resources', 'Building B', 100000.00, TRUE);
INSERT INTO departments (name, office_location, budget_allocation, is_active) VALUES ('Marketing', 'Building C', 250000.00, TRUE);

INSERT INTO employees (department_id, first_name, last_name, email, hire_date, salary_grade, status) VALUES (1, 'John', 'Doe', 'j.doe@company.com', '2020-01-15', 5, 'Active');
INSERT INTO employees (department_id, first_name, last_name, email, hire_date, salary_grade, status) VALUES (1, 'Jane', 'Smith', 'j.smith@company.com', '2021-03-22', 6, 'Active');
INSERT INTO employees (department_id, first_name, last_name, email, hire_date, salary_grade, status) VALUES (2, 'Alice', 'Brown', 'a.brown@company.com', '2019-11-10', 4, 'Active');
INSERT INTO employees (department_id, first_name, last_name, email, hire_date, salary_grade, status) VALUES (3, 'Bob', 'White', 'b.white@company.com', '2022-07-01', 3, 'Active');

INSERT INTO employee_performance_logs (employee_id, review_date, score, comments, reviewer_name, verification_code) VALUES (1, '2023-01-10', 95, 'Excellent technical skills.', 'Manager Alpha', 'V100');
INSERT INTO employee_performance_logs (employee_id, review_date, score, comments, reviewer_name, verification_code) VALUES (2, '2023-01-12', 92, 'Strong leadership qualities.', 'Manager Alpha', 'V101');
INSERT INTO employee_performance_logs (employee_id, review_date, score, comments, reviewer_name, verification_code) VALUES (3, '2023-02-15', 88, 'Good organizational support.', 'Manager Beta', 'V102');

INSERT INTO project_assignments (employee_id, project_name, start_date, end_date, allocation_percentage, priority_level) VALUES (1, 'Cloud Migration', '2023-01-01', '2023-12-31', 100, 'High');
INSERT INTO project_assignments (employee_id, project_name, start_date, end_date, allocation_percentage, priority_level) VALUES (2, 'AI Integration', '2023-06-01', '2024-06-01', 80, 'Critical');
INSERT INTO project_assignments (employee_id, project_name, start_date, end_date, allocation_percentage, priority_level) VALUES (3, 'HR Portal Update', '2023-03-01', '2023-09-01', 50, 'Medium');

INSERT INTO company_resources (resource_name, purchase_year, depreciated_value, maintenance_status, assigned_to_dept_id) VALUES ('Server Rack 1', 2021, 5000.00, 'Good', 1);
INSERT INTO company_resources (resource_name, purchase_year, depreciated_value, maintenance_status, assigned_to_dept_id) VALUES ('Laptop Pool', 2022, 12000.00, 'Excellent', 1);
INSERT INTO company_resources (resource_name, purchase_year, depreciated_value, maintenance_status, assigned_to_dept_id) VALUES ('Office Printer', 2020, 500.00, 'Fair', 2);

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(100);
ALTER TABLE departments ADD COLUMN manager_name VARCHAR(100);
ALTER TABLE project_assignments ADD COLUMN milestone_count INT;
ALTER TABLE employee_performance_logs ADD COLUMN improvement_areas TEXT;

UPDATE employees SET phone_number = '555-0101' WHERE employee_id = 1;
UPDATE employees SET phone_number = '555-0102' WHERE employee_id = 2;
UPDATE employees SET phone_number = '555-0103' WHERE employee_id = 3;
UPDATE departments SET manager_name = 'Sarah Manager' WHERE department_id = 1;
UPDATE departments SET manager_name = 'Mark Leader' WHERE department_id = 2;
UPDATE departments SET manager_name = 'Lucy Director' WHERE department_id = 3;

ALTER TABLE company_resources ADD COLUMN serial_number VARCHAR(100);
ALTER TABLE employees ADD COLUMN passport_info VARCHAR(100);
ALTER TABLE project_assignments ADD COLUMN external_client_id INT;
ALTER TABLE departments ADD COLUMN office_capacity INT;
ALTER TABLE employee_performance_logs ADD COLUMN peer_review_score INT;

UPDATE departments SET office_capacity = 50 WHERE department_id = 1;
UPDATE departments SET office_capacity = 20 WHERE department_id = 2;
UPDATE departments SET office_capacity = 30 WHERE department_id = 3;

ALTER TABLE employees ALTER COLUMN status SET DEFAULT 'Active';
ALTER TABLE company_resources ALTER COLUMN maintenance_status SET DEFAULT 'New';
ALTER TABLE project_assignments ALTER COLUMN priority_level SET DEFAULT 'Normal';
ALTER TABLE departments ALTER COLUMN is_active SET DEFAULT TRUE;
ALTER TABLE employee_performance_logs ALTER COLUMN score SET DEFAULT 0;

ALTER TABLE employees ADD COLUMN termination_date DATE;
ALTER TABLE departments ADD COLUMN building_code CHAR(5);
ALTER TABLE project_assignments ADD COLUMN budget_estimate DECIMAL(15, 2);
ALTER TABLE company_resources ADD COLUMN last_audit_date DATE;
ALTER TABLE employee_performance_logs ADD COLUMN training_required BOOLEAN;

UPDATE departments SET building_code = 'A100' WHERE department_id = 1;
UPDATE departments SET building_code = 'B200' WHERE department_id = 2;
UPDATE departments SET building_code = 'C300' WHERE department_id = 3;

ALTER TABLE employees ADD COLUMN salary_review_date DATE;
ALTER TABLE project_assignments ADD COLUMN risk_rating VARCHAR(20);
ALTER TABLE company_resources ADD COLUMN insurance_provider VARCHAR(100);
ALTER TABLE departments ADD COLUMN cost_center_id VARCHAR(50);
ALTER TABLE employee_performance_logs ADD COLUMN feedback_summary TEXT;

UPDATE departments SET cost_center_id = 'ENG-001' WHERE department_id = 1;
UPDATE departments SET cost_center_id = 'HR-001' WHERE department_id = 2;
UPDATE departments SET cost_center_id = 'MKT-001' WHERE department_id = 3;

ALTER TABLE employees ADD COLUMN address_street VARCHAR(255);
ALTER TABLE employees ADD COLUMN address_city VARCHAR(100);
ALTER TABLE employees ADD COLUMN address_zip VARCHAR(20);
ALTER TABLE project_assignments ADD COLUMN internal_lead_id INT;
ALTER TABLE company_resources ADD COLUMN procurement_method VARCHAR(50);

ALTER TABLE employees RENAME COLUMN salary_grade TO grade_level;
ALTER TABLE departments RENAME COLUMN name TO dept_name;
ALTER TABLE project_assignments RENAME COLUMN project_name TO task_name;
ALTER TABLE company_resources RENAME COLUMN resource_name TO asset_name;
ALTER TABLE employee_performance_logs RENAME COLUMN comments TO internal_notes;

ALTER TABLE employees ALTER COLUMN email SET NOT NULL;
ALTER TABLE departments ALTER COLUMN dept_name SET NOT NULL;
ALTER TABLE project_assignments ALTER COLUMN task_name SET NOT NULL;
ALTER TABLE company_resources ALTER COLUMN asset_name SET NOT NULL;
ALTER TABLE employee_performance_logs ALTER COLUMN score SET NOT NULL;

ALTER TABLE employees ADD COLUMN blood_type VARCHAR(5);
ALTER TABLE project_assignments ADD COLUMN is_confidential BOOLEAN DEFAULT FALSE;
ALTER TABLE company_resources ADD COLUMN is_shared BOOLEAN DEFAULT TRUE;
ALTER TABLE departments ADD COLUMN parent_dept_id INT;
ALTER TABLE employee_performance_logs ADD COLUMN reviewer_id INT;

UPDATE employees SET blood_type = 'O+' WHERE employee_id = 1;
UPDATE employees SET blood_type = 'A-' WHERE employee_id = 2;
UPDATE employees SET blood_type = 'B+' WHERE employee_id = 3;

ALTER TABLE employees ADD COLUMN work_from_home_eligible BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN working_hours_start TIME;
ALTER TABLE departments ADD COLUMN working_hours_end TIME;
ALTER TABLE project_assignments ADD COLUMN penalty_clause_active BOOLEAN;
ALTER TABLE company_resources ADD COLUMN lease_expiry_date DATE;

UPDATE departments SET working_hours_start = '09:00:00', working_hours_end = '17:00:00';

ALTER TABLE employees ADD COLUMN certifications_list TEXT;
ALTER TABLE project_assignments ADD COLUMN stakeholders_list TEXT;
ALTER TABLE company_resources ADD COLUMN supplier_contact VARCHAR(100);
ALTER TABLE employee_performance_logs ADD COLUMN final_approval_status BOOLEAN;
ALTER TABLE departments ADD COLUMN mission_statement TEXT;

ALTER TABLE employees ALTER COLUMN hire_date SET DEFAULT CURRENT_DATE;
ALTER TABLE project_assignments ALTER COLUMN start_date SET DEFAULT CURRENT_DATE;
ALTER TABLE company_resources ALTER COLUMN purchase_year SET DEFAULT EXTRACT(YEAR FROM CURRENT_DATE);
ALTER TABLE employee_performance_logs ALTER COLUMN review_date SET DEFAULT CURRENT_DATE;
ALTER TABLE departments ALTER COLUMN created_at SET DEFAULT CURRENT_TIMESTAMP;

UPDATE employees SET work_from_home_eligible = TRUE WHERE department_id = 1;
UPDATE project_assignments SET is_confidential = FALSE;
UPDATE company_resources SET is_shared = TRUE;

ALTER TABLE employees ADD COLUMN secondary_email VARCHAR(255);
ALTER TABLE project_assignments ADD COLUMN project_manager_id INT;
ALTER TABLE departments ADD COLUMN regional_code VARCHAR(10);
ALTER TABLE company_resources ADD COLUMN manufacturer VARCHAR(100);
ALTER TABLE employee_performance_logs ADD COLUMN session_duration_minutes INT;

UPDATE departments SET regional_code = 'US-EAST';
UPDATE company_resources SET manufacturer = 'Generic';

ALTER TABLE employees ALTER COLUMN phone_number TYPE VARCHAR(30);
ALTER TABLE departments ALTER COLUMN dept_name TYPE VARCHAR(500);
ALTER TABLE project_assignments ALTER COLUMN task_name TYPE VARCHAR(500);
ALTER TABLE company_resources ALTER COLUMN asset_name TYPE VARCHAR(500);
ALTER TABLE employee_performance_logs ALTER COLUMN reviewer_name TYPE VARCHAR(500);

ALTER TABLE employees ADD COLUMN primary_language VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN software_stack_used VARCHAR(255);
ALTER TABLE company_resources ADD COLUMN energy_rating VARCHAR(10);
ALTER TABLE departments ADD COLUMN accessibility_compliant BOOLEAN;
ALTER TABLE employee_performance_logs ADD COLUMN training_hours INT;

UPDATE employees SET primary_language = 'English';
UPDATE departments SET accessibility_compliant = TRUE;

ALTER TABLE employees ADD COLUMN dietary_requirements VARCHAR(255);
ALTER TABLE project_assignments ADD COLUMN budget_currency CHAR(3);
ALTER TABLE company_resources ADD COLUMN disposal_method VARCHAR(100);
ALTER TABLE departments ADD COLUMN virtual_meeting_link TEXT;
ALTER TABLE employee_performance_logs ADD COLUMN peer_feedback_required BOOLEAN DEFAULT FALSE;

UPDATE project_assignments SET budget_currency = 'USD';

ALTER TABLE employees ADD COLUMN linkedin_url TEXT;
ALTER TABLE project_assignments ADD COLUMN jira_ticket_id VARCHAR(50);
ALTER TABLE company_resources ADD COLUMN warranty_months INT;
ALTER TABLE departments ADD COLUMN internal_wiki_url TEXT;
ALTER TABLE employee_performance_logs ADD COLUMN manager_id INT;

ALTER TABLE employees ADD COLUMN emergency_contact_number VARCHAR(30);
ALTER TABLE project_assignments ADD COLUMN sprint_cycle_weeks INT;
ALTER TABLE company_resources ADD COLUMN hardware_version VARCHAR(50);
ALTER TABLE departments ADD COLUMN floor_number INT;
ALTER TABLE employee_performance_logs ADD COLUMN follow_up_required BOOLEAN;

UPDATE departments SET floor_number = 1;

ALTER TABLE employees ADD COLUMN preferred_name VARCHAR(100);
ALTER TABLE project_assignments ADD COLUMN documentation_url TEXT;
ALTER TABLE company_resources ADD COLUMN firmware_version VARCHAR(50);
ALTER TABLE departments ADD COLUMN has_kitchen BOOLEAN;
ALTER TABLE employee_performance_logs ADD COLUMN salary_impact_amount DECIMAL(15, 2);

UPDATE departments SET has_kitchen = TRUE;

ALTER TABLE employees ADD COLUMN skype_id VARCHAR(100);
ALTER TABLE project_assignments ADD COLUMN dependency_list TEXT;
ALTER TABLE company_resources ADD COLUMN storage_location VARCHAR(255);
ALTER TABLE departments ADD COLUMN smoking_allowed BOOLEAN;
ALTER TABLE employee_performance_logs ADD COLUMN bonus_tier VARCHAR(50);

UPDATE departments SET smoking_allowed = FALSE;

ALTER TABLE employees ADD COLUMN home_office_allowance DECIMAL(10, 2);
ALTER TABLE project_assignments ADD COLUMN completion_percentage INT;
ALTER TABLE company_resources ADD COLUMN usage_log_ref VARCHAR(100);
ALTER TABLE departments ADD COLUMN public_facing BOOLEAN;
ALTER TABLE employee_performance_logs ADD COLUMN appraisal_cycle_year INT;

UPDATE departments SET public_facing = FALSE;
UPDATE employees SET home_office_allowance = 500.00;

ALTER TABLE employees ADD COLUMN pension_fund_id VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN time_zone_offset VARCHAR(10);
ALTER TABLE company_resources ADD COLUMN repair_history TEXT;
ALTER TABLE departments ADD COLUMN security_level INT;
ALTER TABLE employee_performance_logs ADD COLUMN performance_category VARCHAR(50);

UPDATE departments SET security_level = 1;

ALTER TABLE employees ADD COLUMN travel_eligibility BOOLEAN;
ALTER TABLE project_assignments ADD COLUMN client_feedback_score INT;
ALTER TABLE company_resources ADD COLUMN power_consumption_kwh DECIMAL(10, 2);
ALTER TABLE departments ADD COLUMN has_parking BOOLEAN;
ALTER TABLE employee_performance_logs ADD COLUMN mentoring_hours INT;

UPDATE departments SET has_parking = TRUE;
UPDATE employees SET travel_eligibility = TRUE;

ALTER TABLE employees ADD COLUMN badge_id_number VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN task_complexity_index INT;
ALTER TABLE company_resources ADD COLUMN installation_date DATE;
ALTER TABLE departments ADD COLUMN has_shuttle_service BOOLEAN;
ALTER TABLE employee_performance_logs ADD COLUMN promotion_eligibility BOOLEAN;

UPDATE departments SET has_shuttle_service = FALSE;

ALTER TABLE employees ADD COLUMN union_member BOOLEAN;
ALTER TABLE project_assignments ADD COLUMN archive_flag BOOLEAN;
ALTER TABLE company_resources ADD COLUMN depreciation_rate DECIMAL(5, 2);
ALTER TABLE departments ADD COLUMN waste_management_type VARCHAR(50);
ALTER TABLE employee_performance_logs ADD COLUMN performance_summary_text TEXT;

UPDATE employees SET union_member = FALSE;
UPDATE project_assignments SET archive_flag = FALSE;
UPDATE departments SET waste_management_type = 'Recycle';

ALTER TABLE employees ADD COLUMN emergency_medication_info TEXT;
ALTER TABLE project_assignments ADD COLUMN project_type VARCHAR(50);
ALTER TABLE company_resources ADD COLUMN insurance_policy_number VARCHAR(100);
ALTER TABLE departments ADD COLUMN janitorial_service_schedule TEXT;
ALTER TABLE employee_performance_logs ADD COLUMN hr_approval_date DATE;

UPDATE departments SET janitorial_service_schedule = 'Daily';
UPDATE project_assignments SET project_type = 'Internal';

ALTER TABLE employees ADD COLUMN marital_status VARCHAR(20);
ALTER TABLE project_assignments ADD COLUMN resource_requirements TEXT;
ALTER TABLE company_resources ADD COLUMN decommissioning_plan TEXT;
ALTER TABLE departments ADD COLUMN heating_system_type VARCHAR(50);
ALTER TABLE employee_performance_logs ADD COLUMN audit_trail_id INT;

UPDATE departments SET heating_system_type = 'HVAC';

ALTER TABLE employees ADD COLUMN driving_license_number VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN security_clearance_level INT;
ALTER TABLE company_resources ADD COLUMN cleaning_frequency VARCHAR(50);
ALTER TABLE departments ADD COLUMN lighting_type VARCHAR(50);
ALTER TABLE employee_performance_logs ADD COLUMN previous_review_id INT;

UPDATE departments SET lighting_type = 'LED';
UPDATE company_resources SET cleaning_frequency = 'Weekly';

ALTER TABLE employees ADD COLUMN tax_id_number VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN task_category VARCHAR(50);
ALTER TABLE company_resources ADD COLUMN power_backup_status VARCHAR(50);
ALTER TABLE departments ADD COLUMN air_quality_standard VARCHAR(50);
ALTER TABLE employee_performance_logs ADD COLUMN review_format_code VARCHAR(10);

UPDATE departments SET air_quality_standard = 'HEPA';
UPDATE company_resources SET power_backup_status = 'UPS';
UPDATE project_assignments SET task_category = 'General';

ALTER TABLE employees ADD COLUMN spouse_name VARCHAR(255);
ALTER TABLE project_assignments ADD COLUMN priority_score INT;
ALTER TABLE company_resources ADD COLUMN physical_access_restriction BOOLEAN;
ALTER TABLE departments ADD COLUMN network_bandwidth_limit VARCHAR(50);
ALTER TABLE employee_performance_logs ADD COLUMN manager_feedback_flag BOOLEAN;

UPDATE company_resources SET physical_access_restriction = TRUE;
UPDATE departments SET network_bandwidth_limit = '1Gbps';

ALTER TABLE employees ADD COLUMN secondary_phone VARCHAR(30);
ALTER TABLE project_assignments ADD COLUMN deadline_extension_count INT;
ALTER TABLE company_resources ADD COLUMN emergency_shutdown_procedure TEXT;
ALTER TABLE departments ADD COLUMN water_usage_category VARCHAR(50);
ALTER TABLE employee_performance_logs ADD COLUMN employee_self_review_submitted BOOLEAN;

UPDATE departments SET water_usage_category = 'Standard';
UPDATE project_assignments SET deadline_extension_count = 0;

ALTER TABLE employees ADD COLUMN tax_filing_status VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN testing_phase_duration_days INT;
ALTER TABLE company_resources ADD COLUMN ventilation_system_type VARCHAR(50);
ALTER TABLE departments ADD COLUMN noise_cancellation_active BOOLEAN;
ALTER TABLE employee_performance_logs ADD COLUMN final_score_adjustment DECIMAL(5, 2);

UPDATE departments SET noise_cancellation_active = TRUE;
UPDATE company_resources SET ventilation_system_type = 'Central';

ALTER TABLE employees ADD COLUMN emergency_contact_relation VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN cross_departmental_coop BOOLEAN;
ALTER TABLE company_resources ADD COLUMN audit_compliance_flag BOOLEAN;
ALTER TABLE departments ADD COLUMN security_guard_staffing_count INT;
ALTER TABLE employee_performance_logs ADD COLUMN reviewer_comments_archived BOOLEAN;

UPDATE departments SET security_guard_staffing_count = 2;
UPDATE project_assignments SET cross_departmental_coop = TRUE;
UPDATE company_resources SET audit_compliance_flag = TRUE;

ALTER TABLE employees ADD COLUMN work_station_id VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN automated_testing_percent INT;
ALTER TABLE company_resources ADD COLUMN tracking_tag_id VARCHAR(50);
ALTER TABLE departments ADD COLUMN event_planning_capacity INT;
ALTER TABLE employee_performance_logs ADD COLUMN peer_review_submission_date DATE;

UPDATE departments SET event_planning_capacity = 20;
UPDATE project_assignments SET automated_testing_percent = 50;

ALTER TABLE employees ADD COLUMN remote_access_vpn_profile VARCHAR(100);
ALTER TABLE project_assignments ADD COLUMN client_representative_email VARCHAR(255);
ALTER TABLE company_resources ADD COLUMN last_maintenance_performed DATE;
ALTER TABLE departments ADD COLUMN waste_sorting_required BOOLEAN;
ALTER TABLE employee_performance_logs ADD COLUMN training_credits_earned INT;

UPDATE departments SET waste_sorting_required = TRUE;
UPDATE employee_performance_logs SET training_credits_earned = 0;

ALTER TABLE employees ADD COLUMN job_description_link TEXT;
ALTER TABLE project_assignments ADD COLUMN milestone_progress_tracking_url TEXT;
ALTER TABLE company_resources ADD COLUMN resource_category VARCHAR(50);
ALTER TABLE departments ADD COLUMN emergency_exit_locations TEXT;
ALTER TABLE employee_performance_logs ADD COLUMN goal_setting_alignment_score INT;

UPDATE company_resources SET resource_category = 'Hardware';
UPDATE departments SET emergency_exit_locations = 'North and South wings';

ALTER TABLE employees ADD COLUMN hardware_assigned_list TEXT;
ALTER TABLE project_assignments ADD COLUMN task_assignee_role VARCHAR(100);
ALTER TABLE company_resources ADD COLUMN asset_lifecycle_stage VARCHAR(50);
ALTER TABLE departments ADD COLUMN energy_saving_mode_enabled BOOLEAN;
ALTER TABLE employee_performance_logs ADD COLUMN mentoring_program_participation BOOLEAN;

UPDATE departments SET energy_saving_mode_enabled = TRUE;
UPDATE company_resources SET asset_lifecycle_stage = 'Active';

ALTER TABLE employees ADD COLUMN social_security_number_masked VARCHAR(20);
ALTER TABLE project_assignments ADD COLUMN meeting_frequency_code VARCHAR(10);
ALTER TABLE company_resources ADD COLUMN maintenance_interval_days INT;
ALTER TABLE departments ADD COLUMN fire_safety_training_required BOOLEAN;
ALTER TABLE employee_performance_logs ADD COLUMN appraisal_notes_visibility_level VARCHAR(50);

UPDATE departments SET fire_safety_training_required = TRUE;
UPDATE company_resources SET maintenance_interval_days = 90;

ALTER TABLE employees ADD COLUMN profile_picture_blob_ref VARCHAR(255);
ALTER TABLE project_assignments ADD COLUMN client_satisfaction_survey_url TEXT;
ALTER TABLE company_resources ADD COLUMN data_security_certification_flag BOOLEAN;
ALTER TABLE departments ADD COLUMN remote_team_collaboration_tools VARCHAR(255);
ALTER TABLE employee_performance_logs ADD COLUMN goal_attainment_rate_percent DECIMAL(5, 2);

UPDATE company_resources SET data_security_certification_flag = TRUE;
UPDATE departments SET remote_team_collaboration_tools = 'Slack, Teams';

ALTER TABLE employees ADD COLUMN preferred_work_hours_start TIME;
ALTER TABLE employees ADD COLUMN preferred_work_hours_end TIME;
ALTER TABLE project_assignments ADD COLUMN task_priority_category VARCHAR(50);
ALTER TABLE company_resources ADD COLUMN purchase_order_number VARCHAR(100);
ALTER TABLE departments ADD COLUMN floor_plan_url TEXT;
ALTER TABLE employee_performance_logs ADD COLUMN performance_improvement_plan_active BOOLEAN;

UPDATE project_assignments SET task_priority_category = 'Urgent';
UPDATE employee_performance_logs SET performance_improvement_plan_active = FALSE;