DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS employee_assignments;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS analyst_user;
CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER analyst_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    location VARCHAR(100),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    dept_id INTEGER REFERENCES departments(dept_id),
    title VARCHAR(255) NOT NULL,
    status VARCHAR(50),
    start_date DATE,
    deadline DATE,
    priority INTEGER
);
CREATE TABLE employees (
    emp_id INTEGER PRIMARY KEY,
    dept_id INTEGER REFERENCES departments(dept_id),
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    hire_date DATE,
    salary NUMERIC(15, 2)
);
CREATE TABLE employee_assignments (
    assignment_id INTEGER PRIMARY KEY,
    emp_id INTEGER REFERENCES employees(emp_id),
    project_id INTEGER REFERENCES projects(project_id),
    role VARCHAR(100),
    hours_allocated INTEGER
);
CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_name VARCHAR(255),
    description TEXT,
    completed BOOLEAN DEFAULT FALSE,
    assigned_to INTEGER REFERENCES employees(emp_id)
);
INSERT INTO departments (dept_id, name, budget, location) VALUES (1, 'Engineering', 5000000.00, 'San Francisco');
INSERT INTO departments (dept_id, name, budget, location) VALUES (2, 'Marketing', 2000000.00, 'New York');
INSERT INTO projects (project_id, dept_id, title, status, start_date, priority) VALUES (101, 1, 'Cloud Migration', 'Active', '2023-01-01', 1);
INSERT INTO projects (project_id, dept_id, title, status, start_date, priority) VALUES (102, 2, 'Global Branding', 'Pending', '2023-06-01', 2);
INSERT INTO employees (emp_id, dept_id, first_name, last_name, email, salary) VALUES (1, 1, 'Alice', 'Smith', 'alice@company.com', 120000.00);
INSERT INTO employees (emp_id, dept_id, first_name, last_name, email, salary) VALUES (2, 1, 'Bob', 'Jones', 'bob@company.com', 115000.00);
INSERT INTO employee_assignments (assignment_id, emp_id, project_id, role, hours_allocated) VALUES (1, 1, 101, 'Lead Architect', 40);
INSERT INTO employee_assignments (assignment_id, emp_id, project_id, role, hours_allocated) VALUES (2, 2, 101, 'Developer', 30);
INSERT INTO project_tasks (task_id, project_id, task_name, description, assigned_to) VALUES (501, 101, 'Setup DB', 'Initialize PostgreSQL clusters', 1);
INSERT INTO project_tasks (task_id, project_id, task_name, description, assigned_to) VALUES (502, 101, 'Auth Module', 'Implement user management', 2);
GRANT SELECT ON departments TO analyst_user;
GRANT SELECT ON projects TO analyst_user;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO project_manager;
GRANT SELECT, INSERT, UPDATE ON employees TO project_manager;
ALTER TABLE projects ADD COLUMN progress_pct INTEGER DEFAULT 0;
ALTER TABLE projects ADD COLUMN manager_id INTEGER;
ALTER TABLE employees ADD COLUMN active BOOLEAN DEFAULT TRUE;
ALTER TABLE departments ADD COLUMN contact_email VARCHAR(255);
ALTER TABLE employee_assignments ADD COLUMN start_assignment DATE;
ALTER TABLE project_tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE project_tasks ADD COLUMN actual_hours INTEGER;
ALTER TABLE projects ADD COLUMN last_updated_by VARCHAR(50);
ALTER TABLE employees ADD COLUMN performance_rating INTEGER;
ALTER TABLE departments ADD COLUMN region VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN priority_level VARCHAR(20);
ALTER TABLE projects ADD COLUMN documentation_url TEXT;
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employee_assignments ADD COLUMN end_assignment DATE;
ALTER TABLE projects ADD COLUMN budget_override NUMERIC(15, 2);
ALTER TABLE departments ADD COLUMN sector VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN complexity_score INTEGER;
ALTER TABLE employees ADD COLUMN office_building VARCHAR(50);
ALTER TABLE projects ADD COLUMN owner_group VARCHAR(100);
ALTER TABLE departments ADD COLUMN corporate_entity VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN dependencies VARCHAR(255);
ALTER TABLE employees ADD COLUMN primary_skill VARCHAR(100);
ALTER TABLE projects ADD COLUMN security_level INTEGER;
ALTER TABLE departments ADD COLUMN tax_id VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN tags VARCHAR(255);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE projects ADD COLUMN archive_status BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN website VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN audit_notes TEXT;
ALTER TABLE employees ADD COLUMN certifications TEXT;
ALTER TABLE projects ADD COLUMN client_facing BOOLEAN;
ALTER TABLE departments ADD COLUMN foundation_year INTEGER;
ALTER TABLE project_tasks ADD COLUMN review_date DATE;
ALTER TABLE employees ADD COLUMN secondary_email VARCHAR(255);
ALTER TABLE projects ADD COLUMN launch_date DATE;
ALTER TABLE departments ADD COLUMN parent_dept_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN blocker BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN work_hours_per_week INTEGER;
ALTER TABLE projects ADD COLUMN visibility_setting VARCHAR(50);
ALTER TABLE departments ADD COLUMN head_office_location VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN resolution_summary TEXT;
ALTER TABLE employees ADD COLUMN clearance_level INTEGER;
ALTER TABLE projects ADD COLUMN git_repository VARCHAR(255);
ALTER TABLE departments ADD COLUMN description TEXT;
ALTER TABLE project_tasks ADD COLUMN sub_task_count INTEGER;
ALTER TABLE employees ADD COLUMN job_title VARCHAR(100);
ALTER TABLE projects ADD COLUMN agile_sprint_cycle INTEGER;
ALTER TABLE departments ADD COLUMN compliance_standard VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN internal_reference_id VARCHAR(50);
ALTER TABLE employees ADD COLUMN team_name VARCHAR(100);
ALTER TABLE projects ADD COLUMN project_manager_email VARCHAR(255);
ALTER TABLE departments ADD COLUMN regional_manager_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN testing_required BOOLEAN;
ALTER TABLE employees ADD COLUMN social_security_hash VARCHAR(255);
ALTER TABLE projects ADD COLUMN internal_code_name VARCHAR(100);
ALTER TABLE departments ADD COLUMN total_employees_count INTEGER;
ALTER TABLE project_tasks ADD COLUMN completion_verification_user VARCHAR(100);
ALTER TABLE employees ADD COLUMN health_insurance_id VARCHAR(100);
ALTER TABLE projects ADD COLUMN jira_ticket_link VARCHAR(255);
ALTER TABLE departments ADD COLUMN operational_flag BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN severity_rating INTEGER;
ALTER TABLE employees ADD COLUMN visa_status VARCHAR(50);
ALTER TABLE projects ADD COLUMN risk_assessment_score INTEGER;
ALTER TABLE departments ADD COLUMN quarterly_review_month INTEGER;
ALTER TABLE project_tasks ADD COLUMN milestone_marker BOOLEAN;
ALTER TABLE employees ADD COLUMN salary_currency VARCHAR(10);
ALTER TABLE projects ADD COLUMN stakeholder_list TEXT;
ALTER TABLE departments ADD COLUMN budget_currency VARCHAR(10);
ALTER TABLE project_tasks ADD COLUMN escalation_path VARCHAR(255);
ALTER TABLE employees ADD COLUMN retirement_eligibility_date DATE;
ALTER TABLE projects ADD COLUMN infrastructure_requirements TEXT;
ALTER TABLE departments ADD COLUMN access_control_group VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN recurrence_pattern VARCHAR(50);
ALTER TABLE employees ADD COLUMN bonus_percentage NUMERIC(5, 2);
ALTER TABLE projects ADD COLUMN deployment_environment VARCHAR(50);
ALTER TABLE departments ADD COLUMN legal_registration_date DATE;
ALTER TABLE project_tasks ADD COLUMN legacy_system_migration_id VARCHAR(50);
ALTER TABLE employees ADD COLUMN preferred_language VARCHAR(50);
ALTER TABLE projects ADD COLUMN tech_stack_list TEXT;
ALTER TABLE departments ADD COLUMN reporting_line_lead VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN archived_on TIMESTAMP;
ALTER TABLE employees ADD COLUMN remote_work_status BOOLEAN;
ALTER TABLE projects ADD COLUMN automated_testing_enabled BOOLEAN;
ALTER TABLE departments ADD COLUMN cost_center_code VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN feature_flag_key VARCHAR(100);
ALTER TABLE employees ADD COLUMN employment_contract_type VARCHAR(50);
ALTER TABLE projects ADD COLUMN quality_assurance_lead_id INTEGER;
ALTER TABLE departments ADD COLUMN internal_audit_required BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN sprint_id INTEGER;
ALTER TABLE employees ADD COLUMN training_status VARCHAR(50);
ALTER TABLE projects ADD COLUMN regulatory_filing_required BOOLEAN;
ALTER TABLE departments ADD COLUMN time_zone_offset VARCHAR(10);
ALTER TABLE project_tasks ADD COLUMN quality_score NUMERIC(4, 2);
ALTER TABLE employees ADD COLUMN bank_account_token VARCHAR(255);
ALTER TABLE projects ADD COLUMN maintenance_mode_enabled BOOLEAN;
ALTER TABLE departments ADD COLUMN board_member_contact VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN workflow_stage VARCHAR(50);
ALTER TABLE employees ADD COLUMN management_tier INTEGER;
ALTER TABLE projects ADD COLUMN estimated_roi_percentage NUMERIC(5, 2);
ALTER TABLE departments ADD COLUMN fiscal_year_end_month INTEGER;
ALTER TABLE project_tasks ADD COLUMN sync_status VARCHAR(20);
ALTER TABLE employees ADD COLUMN next_review_date DATE;
ALTER TABLE projects ADD COLUMN data_classification VARCHAR(50);
ALTER TABLE departments ADD COLUMN office_capacity INTEGER;
ALTER TABLE project_tasks ADD COLUMN effort_estimate_units VARCHAR(20);
ALTER TABLE employees ADD COLUMN disability_status_declared BOOLEAN;
ALTER TABLE projects ADD COLUMN regulatory_compliance_notes TEXT;
ALTER TABLE departments ADD COLUMN facility_management_assigned_user VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN technical_debt_note TEXT;
ALTER TABLE employees ADD COLUMN veteran_status BOOLEAN;
ALTER TABLE projects ADD COLUMN cloud_provider_code VARCHAR(20);
ALTER TABLE departments ADD COLUMN emergency_exit_protocol_reference VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN automated_notification_triggered BOOLEAN;
ALTER TABLE employees ADD COLUMN dietary_restrictions TEXT;
ALTER TABLE projects ADD COLUMN version_major INTEGER;
ALTER TABLE departments ADD COLUMN vendor_portal_access_enabled BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN deployment_dependency_list TEXT;
ALTER TABLE employees ADD COLUMN emergency_evacuation_assembly_point VARCHAR(100);
ALTER TABLE projects ADD COLUMN version_minor INTEGER;
ALTER TABLE departments ADD COLUMN sustainability_initiative_active BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN priority_weighting_factor NUMERIC(3, 1);
ALTER TABLE employees ADD COLUMN work_station_id VARCHAR(50);
ALTER TABLE projects ADD COLUMN version_patch INTEGER;
ALTER TABLE departments ADD COLUMN energy_rating_score INTEGER;
ALTER TABLE project_tasks ADD COLUMN validation_checksum VARCHAR(128);
ALTER TABLE employees ADD COLUMN laptop_inventory_tag VARCHAR(50);
ALTER TABLE projects ADD COLUMN encryption_at_rest_enabled BOOLEAN;
ALTER TABLE departments ADD COLUMN waste_disposal_policy_ref VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN retry_count_max INTEGER;
ALTER TABLE employees ADD COLUMN building_access_badge_id VARCHAR(50);
ALTER TABLE projects ADD COLUMN ssl_certificate_expiry_date DATE;
ALTER TABLE departments ADD COLUMN local_holiday_calendar_id VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN final_verification_timestamp TIMESTAMP;
ALTER TABLE employees ADD COLUMN badge_activation_date DATE;
ALTER TABLE projects ADD COLUMN server_cluster_id VARCHAR(50);
ALTER TABLE departments ADD COLUMN parking_lot_access_granted BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN task_category_id INTEGER;
ALTER TABLE employees ADD COLUMN key_fob_serial_number VARCHAR(50);
ALTER TABLE projects ADD COLUMN data_retention_policy_id VARCHAR(50);
ALTER TABLE departments ADD COLUMN public_relations_contact_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN automated_rollback_allowed BOOLEAN;
ALTER TABLE employees ADD COLUMN locker_assignment_id VARCHAR(50)