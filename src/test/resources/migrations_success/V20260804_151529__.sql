DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_logs;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS analyst_user;

CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    dept_name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    location_code VARCHAR(10)
);

CREATE TABLE employees (
    emp_id INTEGER PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    dept_id INTEGER REFERENCES departments(dept_id),
    hire_date DATE DEFAULT CURRENT_DATE,
    salary NUMERIC(12, 2)
);

CREATE TABLE projects (
    proj_id INTEGER PRIMARY KEY,
    title VARCHAR(255),
    start_date DATE,
    end_date DATE,
    priority INTEGER,
    status VARCHAR(50)
);

CREATE TABLE tasks (
    task_id INTEGER PRIMARY KEY,
    proj_id INTEGER REFERENCES projects(proj_id),
    title VARCHAR(255),
    description TEXT,
    due_date DATE
);

CREATE TABLE task_logs (
    log_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    log_entry TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    emp_id INTEGER REFERENCES employees(emp_id),
    proj_id INTEGER REFERENCES projects(proj_id),
    role VARCHAR(100),
    PRIMARY KEY (emp_id, proj_id)
);

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER analyst_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO project_manager;
GRANT SELECT, INSERT, UPDATE ON employees TO project_manager;
GRANT SELECT, INSERT, UPDATE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE ON tasks TO project_manager;
GRANT SELECT ON employees TO analyst_user;
GRANT SELECT ON projects TO analyst_user;
GRANT SELECT ON tasks TO analyst_user;

INSERT INTO departments VALUES (1, 'Engineering', 500000.00, 'US-NY');
INSERT INTO departments VALUES (2, 'Marketing', 250000.00, 'US-CA');
INSERT INTO departments VALUES (3, 'Human Resources', 150000.00, 'US-TX');

INSERT INTO employees VALUES (101, 'Alice', 'Smith', 'alice@company.com', 1, '2020-01-15', 95000.00);
INSERT INTO employees VALUES (102, 'Bob', 'Jones', 'bob@company.com', 1, '2021-03-22', 88000.00);
INSERT INTO employees VALUES (103, 'Charlie', 'Brown', 'charlie@company.com', 2, '2019-11-05', 72000.00);

INSERT INTO projects VALUES (1, 'Cloud Migration', '2023-01-01', '2023-12-31', 1, 'Active');
INSERT INTO projects VALUES (2, 'Brand Refresh', '2023-06-01', '2023-09-01', 2, 'Planning');

INSERT INTO tasks VALUES (1, 1, 'Setup VPC', 'Configure network interfaces', '2023-02-01');
INSERT INTO tasks VALUES (2, 1, 'Database Migration', 'Migrate production data', '2023-05-01');
INSERT INTO tasks VALUES (3, 2, 'Design Logo', 'Create vector assets', '2023-07-01');

INSERT INTO project_assignments VALUES (101, 1, 'Lead Architect');
INSERT INTO project_assignments VALUES (102, 1, 'DevOps Engineer');
INSERT INTO project_assignments VALUES (103, 2, 'Creative Director');

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN office_phone VARCHAR(20);
ALTER TABLE employees ADD COLUMN emergency_contact_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN active_status BOOLEAN DEFAULT TRUE;

ALTER TABLE projects ADD COLUMN manager_id INTEGER;
ALTER TABLE projects ADD COLUMN confidential BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN kpi_target NUMERIC(10, 2);

ALTER TABLE departments ADD COLUMN parent_dept_id INTEGER;
ALTER TABLE departments ADD COLUMN head_of_dept_id INTEGER;

INSERT INTO task_logs (task_id, log_entry) VALUES (1, 'Initial setup started');
INSERT INTO task_logs (task_id, log_entry) VALUES (2, 'Data validation step');
INSERT INTO task_logs (task_id, log_entry) VALUES (3, 'Drafting sketches');

UPDATE employees SET middle_name = 'Marie' WHERE emp_id = 101;
UPDATE employees SET middle_name = 'James' WHERE emp_id = 102;

ALTER TABLE task_logs ADD COLUMN severity_level INTEGER;
ALTER TABLE task_logs ADD COLUMN author_id INTEGER;
ALTER TABLE task_logs ADD COLUMN is_archived BOOLEAN DEFAULT FALSE;

ALTER TABLE project_assignments ADD COLUMN allocated_hours INTEGER;
ALTER TABLE project_assignments ADD COLUMN hourly_rate NUMERIC(10, 2);

CREATE TABLE project_milestones (
    milestone_id INTEGER PRIMARY KEY,
    proj_id INTEGER REFERENCES projects(proj_id),
    milestone_name VARCHAR(255),
    target_date DATE
);

INSERT INTO project_milestones VALUES (1, 1, 'Infrastructure Ready', '2023-03-01');
INSERT INTO project_milestones VALUES (2, 1, 'Data Sync Complete', '2023-06-01');
INSERT INTO project_milestones VALUES (3, 2, 'Final Assets Delivery', '2023-08-15');

ALTER TABLE projects ADD COLUMN budget_estimate NUMERIC(15, 2);
ALTER TABLE projects ADD COLUMN project_tags TEXT;

UPDATE projects SET budget_estimate = 100000.00 WHERE proj_id = 1;
UPDATE projects SET budget_estimate = 50000.00 WHERE proj_id = 2;

ALTER TABLE employees ADD COLUMN passport_number VARCHAR(50);
ALTER TABLE employees ADD COLUMN certification_level VARCHAR(50);

ALTER TABLE departments ADD COLUMN region VARCHAR(50);
UPDATE departments SET region = 'North America' WHERE dept_id IN (1, 2, 3);

CREATE TABLE system_config (
    config_key VARCHAR(50) PRIMARY KEY,
    config_value TEXT
);

INSERT INTO system_config VALUES ('VERSION', '1.0.0');
INSERT INTO system_config VALUES ('MAINTENANCE_MODE', 'FALSE');

ALTER TABLE employees RENAME TO staff_directory;
ALTER TABLE staff_directory RENAME COLUMN emp_id TO staff_id;
ALTER TABLE project_assignments RENAME COLUMN emp_id TO staff_id;

ALTER TABLE tasks ADD COLUMN complexity_score INTEGER;
UPDATE tasks SET complexity_score = 5 WHERE task_id = 1;
UPDATE tasks SET complexity_score = 8 WHERE task_id = 2;
UPDATE tasks SET complexity_score = 3 WHERE task_id = 3;

ALTER TABLE tasks ADD COLUMN is_flagged BOOLEAN DEFAULT FALSE;

ALTER TABLE project_assignments ADD COLUMN bonus_percentage NUMERIC(5, 2);

ALTER TABLE task_logs ADD COLUMN machine_id VARCHAR(50);
UPDATE task_logs SET machine_id = 'SRV-001' WHERE log_id = 1;
UPDATE task_logs SET machine_id = 'SRV-002' WHERE log_id = 2;
UPDATE task_logs SET machine_id = 'SRV-001' WHERE log_id = 3;

ALTER TABLE staff_directory ADD COLUMN last_login TIMESTAMP;
ALTER TABLE staff_directory ADD COLUMN login_attempts INTEGER DEFAULT 0;

ALTER TABLE projects ADD COLUMN client_reference VARCHAR(100);
UPDATE projects SET client_reference = 'EXT-001' WHERE proj_id = 1;
UPDATE projects SET client_reference = 'EXT-002' WHERE proj_id = 2;

ALTER TABLE project_milestones ADD COLUMN completion_notes TEXT;
ALTER TABLE project_milestones ADD COLUMN verified_by_id INTEGER;

ALTER TABLE departments ADD COLUMN building_name VARCHAR(100);
UPDATE departments SET building_name = 'Headquarters' WHERE dept_id = 1;

ALTER TABLE system_config ADD COLUMN last_updated TIMESTAMP DEFAULT CURRENT_TIMESTAMP;

ALTER TABLE task_logs ADD COLUMN request_id VARCHAR(100);

ALTER TABLE staff_directory ADD COLUMN social_security_hash VARCHAR(255);

ALTER TABLE projects ADD COLUMN archiver_user_id INTEGER;

ALTER TABLE tasks ADD COLUMN category_code VARCHAR(20);

ALTER TABLE task_logs ADD COLUMN source_ip VARCHAR(45);

ALTER TABLE project_assignments ADD COLUMN start_date DATE;
ALTER TABLE project_assignments ADD COLUMN end_date DATE;

ALTER TABLE project_milestones ADD COLUMN is_optional BOOLEAN DEFAULT FALSE;

ALTER TABLE departments ADD COLUMN floor_number INTEGER;

ALTER TABLE staff_directory ADD COLUMN secondary_email VARCHAR(255);

ALTER TABLE projects ADD COLUMN audit_trail_log BOOLEAN DEFAULT TRUE;

ALTER TABLE tasks ADD COLUMN parent_task_id INTEGER;

ALTER TABLE task_logs ADD COLUMN encryption_type VARCHAR(20);

ALTER TABLE project_assignments ADD COLUMN assignment_type VARCHAR(50);

ALTER TABLE project_milestones ADD COLUMN priority_level INTEGER;

ALTER TABLE departments ADD COLUMN office_access_code VARCHAR(10);

ALTER TABLE staff_directory ADD COLUMN emergency_phone VARCHAR(20);

ALTER TABLE projects ADD COLUMN documentation_url TEXT;

ALTER TABLE tasks ADD COLUMN attachment_path TEXT;

ALTER TABLE task_logs ADD COLUMN event_code INTEGER;

ALTER TABLE project_assignments ADD COLUMN review_status VARCHAR(20);

ALTER TABLE project_milestones ADD COLUMN notification_sent BOOLEAN DEFAULT FALSE;

ALTER TABLE departments ADD COLUMN contact_extension VARCHAR(10);

ALTER TABLE staff_directory ADD COLUMN home_address_line1 VARCHAR(255);

ALTER TABLE projects ADD COLUMN project_lead_id INTEGER;

ALTER TABLE tasks ADD COLUMN effort_estimate_hours INTEGER;

ALTER TABLE task_logs ADD COLUMN error_code VARCHAR(20);

ALTER TABLE project_assignments ADD COLUMN internal_note TEXT;

ALTER TABLE project_milestones ADD COLUMN recurring BOOLEAN DEFAULT FALSE;

ALTER TABLE departments ADD COLUMN printer_ip_address VARCHAR(45);

ALTER TABLE staff_directory ADD COLUMN home_address_line2 VARCHAR(255);

ALTER TABLE projects ADD COLUMN cost_center_id VARCHAR(20);

ALTER TABLE tasks ADD COLUMN is_billable BOOLEAN DEFAULT TRUE;

ALTER TABLE task_logs ADD COLUMN retry_count INTEGER DEFAULT 0;

ALTER TABLE project_assignments ADD COLUMN skill_tags TEXT;

ALTER TABLE project_milestones ADD COLUMN dependency_id INTEGER;

ALTER TABLE departments ADD COLUMN internal_directory_id INTEGER;

ALTER TABLE staff_directory ADD COLUMN home_city VARCHAR(100);

ALTER TABLE projects ADD COLUMN project_wiki_link TEXT;

ALTER TABLE tasks ADD COLUMN is_completed BOOLEAN DEFAULT FALSE;

ALTER TABLE task_logs ADD COLUMN session_id VARCHAR(100);

ALTER TABLE project_assignments ADD COLUMN supervisor_id INTEGER;

ALTER TABLE project_milestones ADD COLUMN phase_name VARCHAR(50);

ALTER TABLE departments ADD COLUMN cleaning_schedule VARCHAR(50);

ALTER TABLE staff_directory ADD COLUMN home_state VARCHAR(50);

ALTER TABLE projects ADD COLUMN project_color_hex VARCHAR(7);

ALTER TABLE tasks ADD COLUMN assigned_staff_id INTEGER;

ALTER TABLE task_logs ADD COLUMN duration_ms BIGINT;

ALTER TABLE project_assignments ADD COLUMN utilization_percentage INTEGER;

ALTER TABLE project_milestones ADD COLUMN created_by_user_id INTEGER;

ALTER TABLE departments ADD COLUMN manager_emergency_contact VARCHAR(100);

ALTER TABLE staff_directory ADD COLUMN home_zip_code VARCHAR(20);

ALTER TABLE projects ADD COLUMN risk_level INTEGER;

ALTER TABLE tasks ADD COLUMN recurrence_pattern VARCHAR(50);

ALTER TABLE task_logs ADD COLUMN log_type VARCHAR(20);

ALTER TABLE project_assignments ADD COLUMN team_name VARCHAR(100);

ALTER TABLE project_milestones ADD COLUMN approval_date DATE;

ALTER TABLE departments ADD COLUMN main_contact_name VARCHAR(100);

ALTER TABLE staff_directory ADD COLUMN parking_spot_id VARCHAR(20);

ALTER TABLE projects ADD COLUMN last_sync_date TIMESTAMP;

ALTER TABLE tasks ADD COLUMN dependency_task_id INTEGER;

ALTER TABLE task_logs ADD COLUMN trace_id VARCHAR(100);

ALTER TABLE project_assignments ADD COLUMN cost_allocation_code VARCHAR(20);

ALTER TABLE project_milestones ADD COLUMN milestone_description TEXT;

ALTER TABLE departments ADD COLUMN max_occupancy INTEGER;

ALTER TABLE staff_directory ADD COLUMN locker_id VARCHAR(20);

ALTER TABLE projects ADD COLUMN is_public BOOLEAN DEFAULT TRUE;

ALTER TABLE tasks ADD COLUMN sprint_id INTEGER;

ALTER TABLE task_logs ADD COLUMN processing_time_ms BIGINT;

ALTER TABLE project_assignments ADD COLUMN project_role_level INTEGER;

ALTER TABLE project_milestones ADD COLUMN is_active BOOLEAN DEFAULT TRUE;

ALTER TABLE departments ADD COLUMN air_conditioning_zone VARCHAR(10);

ALTER TABLE staff_directory ADD COLUMN badge_number VARCHAR(50);

ALTER TABLE projects ADD COLUMN project_template_id INTEGER;

ALTER TABLE tasks ADD COLUMN custom_metadata_json TEXT;

ALTER TABLE task_logs ADD COLUMN environment_info VARCHAR(100);

ALTER TABLE project_assignments ADD COLUMN billing_code_id VARCHAR(20);

ALTER TABLE project_milestones ADD COLUMN target_resource_id INTEGER;

ALTER TABLE departments ADD COLUMN cafeteria_access_level INTEGER;

ALTER TABLE staff_directory ADD COLUMN preferred_language VARCHAR(10);

ALTER TABLE projects ADD COLUMN deployment_environment VARCHAR(20);

ALTER TABLE tasks ADD COLUMN is_automated BOOLEAN DEFAULT FALSE;

ALTER TABLE task_logs ADD COLUMN stack_trace_summary TEXT;

ALTER TABLE project_assignments ADD COLUMN performance_rating INTEGER;

ALTER TABLE project_milestones ADD COLUMN budget_impact_val NUMERIC(12, 2);

ALTER TABLE departments ADD COLUMN floor_map_path TEXT;

ALTER TABLE staff_directory ADD COLUMN blood_type VARCHAR(3);

ALTER TABLE projects ADD COLUMN last_modified_by_id INTEGER;

ALTER TABLE tasks ADD COLUMN quality_assurance_passed BOOLEAN DEFAULT FALSE;

ALTER TABLE task_logs ADD COLUMN validation_status VARCHAR(20);

ALTER TABLE project_assignments ADD COLUMN is_on_leave BOOLEAN DEFAULT FALSE;

ALTER TABLE project_milestones ADD COLUMN verification_status VARCHAR(20);

ALTER TABLE departments ADD COLUMN safety_officer_id INTEGER;

ALTER TABLE staff_directory ADD COLUMN emergency_contact_relation VARCHAR(50);

ALTER TABLE projects ADD COLUMN security_classification VARCHAR(20);

ALTER TABLE tasks ADD COLUMN verification_hash VARCHAR(64);

ALTER TABLE task_logs ADD COLUMN request_path VARCHAR(255);

ALTER TABLE project_assignments ADD COLUMN assignment_priority INTEGER;

ALTER TABLE project_milestones ADD COLUMN status_code INTEGER;

ALTER TABLE departments ADD COLUMN security_zone_id INTEGER;

ALTER TABLE staff_directory ADD COLUMN blood_donor_status BOOLEAN DEFAULT FALSE;

ALTER TABLE projects ADD COLUMN project_owner_email VARCHAR(255);

ALTER TABLE tasks ADD COLUMN task_template_id INTEGER;

ALTER TABLE task_logs ADD COLUMN server_cluster_id VARCHAR(50);

ALTER TABLE project_assignments ADD COLUMN approved_by_id INTEGER;

ALTER TABLE project_milestones ADD COLUMN audit_log_id INTEGER;

ALTER TABLE departments ADD COLUMN janitorial_access_key VARCHAR(20);

ALTER TABLE staff_directory ADD COLUMN visa_status VARCHAR(50);

ALTER TABLE projects ADD COLUMN phase_transition_log TEXT;

ALTER TABLE tasks ADD COLUMN priority_weighting DECIMAL(5,2);

ALTER TABLE task_logs ADD COLUMN log_level_code INTEGER;

ALTER TABLE project_assignments ADD COLUMN overtime_eligible BOOLEAN DEFAULT FALSE;

ALTER TABLE project_milestones ADD COLUMN escalation_threshold_days INTEGER;

ALTER TABLE departments ADD COLUMN building_access_code VARCHAR(20);

ALTER TABLE staff_directory ADD COLUMN payroll_bank_account_num VARCHAR(50);

ALTER TABLE projects ADD COLUMN project_closure_date DATE;

ALTER TABLE tasks ADD COLUMN resolution_date TIMESTAMP;

ALTER TABLE task_logs ADD COLUMN input_payload_summary TEXT;

ALTER TABLE project_assignments ADD COLUMN internal_dept_code VARCHAR(20);

ALTER TABLE project_milestones ADD COLUMN notification_email_list TEXT;

ALTER TABLE departments ADD COLUMN evacuation_assembly_point VARCHAR(50);

ALTER TABLE staff_directory ADD COLUMN tax_residency_status VARCHAR(50);

ALTER TABLE projects ADD COLUMN target_market VARCHAR(50);

ALTER TABLE tasks ADD COLUMN parent_epic_id INTEGER;

ALTER TABLE task_logs ADD COLUMN response_code_int INTEGER;

ALTER TABLE project_assignments ADD COLUMN total_earned_value NUMERIC(12, 2);

ALTER TABLE project_milestones ADD COLUMN milestone_weight DECIMAL(5,2);

ALTER TABLE departments ADD COLUMN hazardous_materials_code VARCHAR(20);

ALTER TABLE staff_directory ADD COLUMN retirement_contribution_pct DECIMAL(5,2);

ALTER TABLE projects ADD COLUMN is_high_priority_flag BOOLEAN DEFAULT FALSE;

ALTER TABLE tasks ADD COLUMN is_backlog_item BOOLEAN DEFAULT TRUE;

ALTER TABLE task_logs ADD COLUMN application_version VARCHAR(20);

ALTER TABLE project_assignments ADD COLUMN last_review_date DATE;

ALTER TABLE project_milestones ADD COLUMN milestone_visibility_level INTEGER;

ALTER TABLE departments ADD COLUMN alarm_test_frequency_days INTEGER;

ALTER TABLE staff_directory ADD COLUMN health_insurance_id VARCHAR(50);

ALTER TABLE projects ADD COLUMN is_deleted BOOLEAN DEFAULT FALSE;

ALTER TABLE tasks ADD COLUMN is_archived BOOLEAN DEFAULT FALSE;

ALTER TABLE task_logs ADD COLUMN thread_id BIGINT;

ALTER TABLE project_assignments ADD COLUMN vacation_entitlement_days INTEGER;

ALTER TABLE project_milestones ADD COLUMN risk_assessment_score INTEGER;

ALTER TABLE departments ADD COLUMN emergency_power_circuit_id VARCHAR(20);

ALTER TABLE staff_directory ADD COLUMN gym_membership_active BOOLEAN DEFAULT FALSE;

ALTER TABLE projects ADD COLUMN parent_portfolio_id INTEGER;

ALTER TABLE tasks ADD COLUMN testing_phase_id INTEGER;

ALTER TABLE task_logs ADD COLUMN log_priority_rank INTEGER;

ALTER TABLE project_assignments ADD COLUMN flex_time_hours DECIMAL(5,2);

ALTER TABLE project_milestones ADD COLUMN target_budget_variance NUMERIC(10, 2);

ALTER TABLE departments ADD COLUMN backup_generator_id VARCHAR(20);

ALTER TABLE staff_directory ADD COLUMN home_office_allowance_amt NUMERIC(10, 2);

ALTER TABLE projects ADD COLUMN is_template BOOLEAN DEFAULT FALSE;

ALTER TABLE tasks ADD COLUMN definition_of_done_status BOOLEAN DEFAULT FALSE;

ALTER TABLE task_logs ADD COLUMN request_origin_geo VARCHAR(50);

ALTER TABLE project_assignments ADD COLUMN workspace_location_code VARCHAR(20);

ALTER TABLE project_milestones ADD COLUMN stakeholder_approval_required BOOLEAN DEFAULT TRUE;

ALTER TABLE departments ADD COLUMN server_rack_id VARCHAR(20);

ALTER TABLE staff_directory ADD COLUMN transit_card_id VARCHAR(50);

ALTER TABLE projects ADD COLUMN business_unit_code VARCHAR(20);

ALTER TABLE tasks ADD COLUMN acceptance_criteria_text TEXT;

ALTER TABLE task_logs ADD COLUMN execution_engine_type VARCHAR(20);

ALTER TABLE project_assignments ADD COLUMN time_tracking_enabled BOOLEAN DEFAULT TRUE;

ALTER TABLE project_milestones ADD COLUMN quality_gate_passed BOOLEAN DEFAULT FALSE;

ALTER TABLE departments ADD COLUMN data_center_id VARCHAR(20);

ALTER TABLE staff_directory ADD COLUMN vehicle_plate_number VARCHAR(20)