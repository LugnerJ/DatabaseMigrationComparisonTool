DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS developer_role;
DROP ROLE IF EXISTS intern_user;
CREATE ROLE manager_role;
CREATE ROLE developer_role;
CREATE ROLE intern_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    office_location VARCHAR(100),
    budget NUMERIC(15, 2),
    established_date DATE,
    department_head VARCHAR(100),
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE employees (
    emp_id INTEGER PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE,
    salary INTEGER,
    hire_date DATE,
    dept_id INTEGER REFERENCES departments(dept_id),
    job_title VARCHAR(50),
    phone_number VARCHAR(20),
    emergency_contact VARCHAR(100),
    is_remote BOOLEAN DEFAULT FALSE,
    years_of_service INTEGER,
    performance_rating INTEGER,
    last_review_date DATE,
    notes TEXT
);
CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(100) NOT NULL,
    client_name VARCHAR(100),
    start_date DATE,
    end_date DATE,
    status VARCHAR(20),
    budget_allocated NUMERIC(15, 2),
    priority_level VARCHAR(10),
    project_manager_id INTEGER REFERENCES employees(emp_id),
    description TEXT,
    milestone_count INTEGER,
    is_confidential BOOLEAN DEFAULT FALSE,
    project_category VARCHAR(50),
    version_number VARCHAR(10),
    repo_url VARCHAR(255)
);
CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_description TEXT,
    due_date DATE,
    assigned_to INTEGER REFERENCES employees(emp_id),
    status VARCHAR(20),
    estimated_hours INTEGER,
    actual_hours INTEGER,
    is_urgent BOOLEAN DEFAULT FALSE,
    created_by VARCHAR(50),
    tag_label VARCHAR(50),
    completion_percentage INTEGER,
    dependency_task_id INTEGER,
    last_modified TIMESTAMP,
    resolution_details TEXT
);
CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    emp_id INTEGER REFERENCES employees(emp_id),
    role_assigned VARCHAR(50),
    assignment_start_date DATE,
    assignment_end_date DATE,
    allocation_percentage INTEGER,
    is_lead BOOLEAN DEFAULT FALSE,
    comments TEXT,
    contract_type VARCHAR(20),
    security_clearance_level VARCHAR(20),
    access_granted TIMESTAMP,
    primary_contact_email VARCHAR(100),
    reporting_line VARCHAR(100),
    data_classification VARCHAR(20)
);
GRANT SELECT, INSERT, UPDATE ON departments TO manager_role;
GRANT SELECT, INSERT, UPDATE ON employees TO manager_role;
GRANT SELECT, INSERT, UPDATE ON projects TO manager_role;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO manager_role;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO manager_role;
GRANT SELECT ON departments TO developer_role;
GRANT SELECT ON employees TO developer_role;
GRANT SELECT, INSERT, UPDATE ON projects TO developer_role;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO developer_role;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO developer_role;
GRANT SELECT ON departments TO intern_user;
GRANT SELECT ON employees TO intern_user;
GRANT SELECT ON projects TO intern_user;
GRANT SELECT ON project_tasks TO intern_user;
GRANT SELECT ON project_assignments TO intern_user;
INSERT INTO departments VALUES (1, 'Engineering', 'Building A', 500000.00, '2020-01-01', 'Alice Smith', TRUE, CURRENT_TIMESTAMP);
INSERT INTO departments VALUES (2, 'Design', 'Building B', 200000.00, '2020-06-01', 'Bob Jones', TRUE, CURRENT_TIMESTAMP);
INSERT INTO employees VALUES (1, 'John', 'Doe', 'john.doe@corp.com', 85000, '2021-02-15', 1, 'Senior Dev', '555-0101', 'Jane Doe', FALSE, 3, 5, '2023-01-10', 'None');
INSERT INTO projects VALUES (101, 'Alpha Migration', 'Client X', '2023-01-01', '2023-12-31', 'Active', 100000.00, 'High', 1, 'Migration to cloud', 5, FALSE, 'Infrastructure', '1.0.0', 'https://git.corp/alpha');
INSERT INTO project_tasks VALUES (1001, 101, 'Setup environment', '2023-02-01', 1, 'Completed', 40, 35, FALSE, 'Manager', 'infra', 100, NULL, CURRENT_TIMESTAMP, 'Done');
INSERT INTO project_assignments VALUES (5001, 101, 1, 'Lead', '2023-01-01', '2023-12-31', 100, TRUE, 'Project Lead', 'FullTime', 'Secret', CURRENT_TIMESTAMP, 'john.doe@corp.com', 'Director', 'Internal');
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(20);
ALTER TABLE employees ADD COLUMN middle_name VARCHAR(50);
ALTER TABLE projects ADD COLUMN target_environment VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN estimated_cost NUMERIC(12, 2);
ALTER TABLE project_assignments ADD COLUMN vacation_approval_id INTEGER;
ALTER TABLE departments ADD COLUMN region_id INTEGER;
ALTER TABLE employees ADD COLUMN tax_id VARCHAR(20);
ALTER TABLE projects ADD COLUMN audit_trail_log TEXT;
ALTER TABLE project_tasks ADD COLUMN priority_score INTEGER;
ALTER TABLE project_assignments ADD COLUMN workspace_id INTEGER;
ALTER TABLE departments ADD COLUMN head_office_address VARCHAR(200);
ALTER TABLE employees ADD COLUMN home_address VARCHAR(200);
ALTER TABLE projects ADD COLUMN risk_assessment_score INTEGER;
ALTER TABLE project_tasks ADD COLUMN error_tracking_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN office_seat_number VARCHAR(10);
ALTER TABLE departments ADD COLUMN department_website VARCHAR(255);
ALTER TABLE employees ADD COLUMN emergency_phone VARCHAR(20);
ALTER TABLE projects ADD COLUMN compliance_standard VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN verification_status VARCHAR(20);
ALTER TABLE project_assignments ADD COLUMN shift_pattern VARCHAR(20);
ALTER TABLE departments ADD COLUMN sub_department_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN date_of_birth DATE;
ALTER TABLE projects ADD COLUMN deployment_date DATE;
ALTER TABLE project_tasks ADD COLUMN feedback_note TEXT;
ALTER TABLE project_assignments ADD COLUMN supervisor_emp_id INTEGER;
ALTER TABLE departments ADD COLUMN is_remote_friendly BOOLEAN;
ALTER TABLE employees ADD COLUMN passport_number VARCHAR(50);
ALTER TABLE projects ADD COLUMN primary_technology_stack VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN verification_user_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN key_access_card_id VARCHAR(20);
ALTER TABLE departments ADD COLUMN fiscal_year_start_month INTEGER;
ALTER TABLE employees ADD COLUMN banking_account_number VARCHAR(50);
ALTER TABLE projects ADD COLUMN maintenance_mode BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN task_complexity_index INTEGER;
ALTER TABLE project_assignments ADD COLUMN remote_connection_type VARCHAR(20);
ALTER TABLE departments ADD COLUMN management_level_count INTEGER;
ALTER TABLE employees ADD COLUMN preferred_language VARCHAR(20);
ALTER TABLE projects ADD COLUMN documentation_link VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN sub_task_count INTEGER;
ALTER TABLE project_assignments ADD COLUMN security_incident_report_id INTEGER;
ALTER TABLE departments ADD COLUMN operational_hours_start TIME;
ALTER TABLE employees ADD COLUMN dietary_restrictions VARCHAR(100);
ALTER TABLE projects ADD COLUMN budget_currency VARCHAR(5);
ALTER TABLE project_tasks ADD COLUMN severity_level VARCHAR(20);
ALTER TABLE project_assignments ADD COLUMN hardware_provision_id INTEGER;
ALTER TABLE departments ADD COLUMN security_policy_id INTEGER;
ALTER TABLE employees ADD COLUMN internal_rating_code VARCHAR(10);
ALTER TABLE projects ADD COLUMN lifecycle_phase VARCHAR(30);
ALTER TABLE project_tasks ADD COLUMN retry_count INTEGER;
ALTER TABLE project_assignments ADD COLUMN software_license_id INTEGER;
ALTER TABLE departments ADD COLUMN secondary_location_id INTEGER;
ALTER TABLE employees ADD COLUMN clearance_status VARCHAR(30);
ALTER TABLE projects ADD COLUMN stakeholders_list TEXT;
ALTER TABLE project_tasks ADD COLUMN automated_test_suite_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN remote_hardware_id INTEGER;
ALTER TABLE departments ADD COLUMN primary_contact_emp_id INTEGER;
ALTER TABLE employees ADD COLUMN office_phone_extension VARCHAR(10);
ALTER TABLE projects ADD COLUMN is_open_source BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN rollback_procedure_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN project_lead_email VARCHAR(100);
ALTER TABLE departments ADD COLUMN archive_status VARCHAR(10);
ALTER TABLE employees ADD COLUMN termination_date DATE;
ALTER TABLE projects ADD COLUMN launch_checklist_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN time_log_audit_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN building_access_level INTEGER;
ALTER TABLE departments ADD COLUMN cost_center_id VARCHAR(20);
ALTER TABLE employees ADD COLUMN union_membership_id VARCHAR(20);
ALTER TABLE projects ADD COLUMN client_support_contract_id VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN quality_assurance_passed BOOLEAN;
ALTER TABLE project_assignments ADD COLUMN training_module_id INTEGER;
ALTER TABLE departments ADD COLUMN energy_efficiency_score INTEGER;
ALTER TABLE employees ADD COLUMN parking_spot_number VARCHAR(10);
ALTER TABLE projects ADD COLUMN sustainability_impact_score INTEGER;
ALTER TABLE project_tasks ADD COLUMN deployment_env_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN daily_standup_time TIME;
ALTER TABLE departments ADD COLUMN ventilation_rating INTEGER;
ALTER TABLE employees ADD COLUMN gym_membership_id VARCHAR(20);
ALTER TABLE projects ADD COLUMN project_charter_url VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN bug_report_url VARCHAR(255);
ALTER TABLE project_assignments ADD COLUMN equipment_tag_id VARCHAR(20);
ALTER TABLE departments ADD COLUMN building_manager_email VARCHAR(100);
ALTER TABLE employees ADD COLUMN shoe_size VARCHAR(5);
ALTER TABLE projects ADD COLUMN data_privacy_level VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN incident_response_plan_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN collaboration_tool_group_id INTEGER;
ALTER TABLE departments ADD COLUMN floor_plan_url VARCHAR(255);
ALTER TABLE employees ADD COLUMN blood_type VARCHAR(5);
ALTER TABLE projects ADD COLUMN contingency_fund_amount NUMERIC(15, 2);
ALTER TABLE project_tasks ADD COLUMN resource_allocation_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN workspace_zone_id INTEGER;
ALTER TABLE departments ADD COLUMN noise_level_limit INTEGER;
ALTER TABLE employees ADD COLUMN social_security_number_mask VARCHAR(20);
ALTER TABLE projects ADD COLUMN post_mortem_report_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN technical_debt_interest_rate INTEGER;
ALTER TABLE project_assignments ADD COLUMN access_key_id VARCHAR(20);
ALTER TABLE departments ADD COLUMN green_certificate_type VARCHAR(50);
ALTER TABLE employees ADD COLUMN employee_handbook_version_id INTEGER;
ALTER TABLE projects ADD COLUMN market_segment_code VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN peer_review_required BOOLEAN;
ALTER TABLE project_assignments ADD COLUMN remote_work_stipend_amount NUMERIC(10, 2)