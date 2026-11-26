DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS task_assignments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS company_departments;
DROP TABLE IF EXISTS employee_records;
DROP USER IF EXISTS application_manager;
DROP USER IF EXISTS report_viewer;
CREATE USER application_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER report_viewer WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE employee_records (
    employee_id INTEGER PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    hire_date DATE,
    salary_grade INTEGER,
    active_status BOOLEAN DEFAULT TRUE,
    internal_rank SMALLINT,
    contract_start_date DATE,
    emergency_contact_phone VARCHAR(50),
    office_location VARCHAR(100),
    last_review_score NUMERIC(5,2),
    remote_eligible BOOLEAN
);
CREATE TABLE company_departments (
    department_id INTEGER PRIMARY KEY,
    dept_name VARCHAR(100) UNIQUE,
    head_of_dept INTEGER,
    budget_allocation NUMERIC(15,2),
    floor_number INTEGER,
    primary_language VARCHAR(50),
    is_operational BOOLEAN,
    created_at TIMESTAMP,
    region_code VARCHAR(10),
    office_square_footage INTEGER,
    needs_remodeling BOOLEAN,
    headquarters_site_id INTEGER
);
CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(200),
    department_id INTEGER REFERENCES company_departments(department_id),
    start_date DATE,
    estimated_end_date DATE,
    project_manager_id INTEGER,
    priority_level INTEGER,
    budget_remaining NUMERIC(15,2),
    client_name VARCHAR(200),
    is_public BOOLEAN,
    technical_stack VARCHAR(255),
    project_status VARCHAR(50)
);
CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_name VARCHAR(255),
    due_date DATE,
    effort_hours INTEGER,
    completion_percentage INTEGER,
    assigned_by_user VARCHAR(100),
    complexity_rating INTEGER,
    is_blocking BOOLEAN,
    tag_category VARCHAR(100),
    milestone_id INTEGER,
    quality_assurance_required BOOLEAN
);
CREATE TABLE task_assignments (
    assignment_id INTEGER PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(task_id),
    employee_id INTEGER REFERENCES employee_records(employee_id),
    hours_allocated INTEGER,
    role_description VARCHAR(255),
    assigned_date TIMESTAMP,
    priority_override BOOLEAN,
    last_update_ts TIMESTAMP,
    is_lead BOOLEAN,
    backup_employee_id INTEGER,
    performance_notes TEXT,
    work_location_id INTEGER
);
CREATE TABLE project_members (
    membership_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employee_records(employee_id),
    joined_date DATE,
    role_type VARCHAR(100),
    is_active BOOLEAN,
    security_clearance_level INTEGER,
    access_token_id VARCHAR(100),
    work_email_alias VARCHAR(255),
    emergency_access_granted BOOLEAN,
    supervisor_id INTEGER,
    department_override_id INTEGER
);
GRANT SELECT ON ALL TABLES IN SCHEMA public TO report_viewer;
GRANT SELECT, INSERT, UPDATE ON ALL TABLES IN SCHEMA public TO application_manager;
ALTER TABLE employee_records ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employee_records ADD COLUMN date_of_birth DATE;
ALTER TABLE employee_records ADD COLUMN tax_id_number VARCHAR(20);
ALTER TABLE employee_records ADD COLUMN bank_account_number VARCHAR(50);
ALTER TABLE employee_records ADD COLUMN dietary_preferences VARCHAR(255);
ALTER TABLE employee_records ADD COLUMN certification_level VARCHAR(50);
ALTER TABLE employee_records ADD COLUMN preferred_name VARCHAR(100);
ALTER TABLE employee_records ADD COLUMN visa_status VARCHAR(50);
ALTER TABLE employee_records ADD COLUMN passport_number VARCHAR(50);
ALTER TABLE employee_records ADD COLUMN secondary_email VARCHAR(255);
ALTER TABLE employee_records ADD COLUMN social_security_fragment VARCHAR(4);
ALTER TABLE employee_records ADD COLUMN home_address TEXT;
ALTER TABLE company_departments ADD COLUMN tax_id VARCHAR(50);
ALTER TABLE company_departments ADD COLUMN parent_dept_id INTEGER;
ALTER TABLE company_departments ADD COLUMN max_headcount INTEGER;
ALTER TABLE company_departments ADD COLUMN requires_security_clearance BOOLEAN;
ALTER TABLE company_departments ADD COLUMN accounting_code VARCHAR(50);
ALTER TABLE company_departments ADD COLUMN facility_manager_email VARCHAR(255);
ALTER TABLE company_departments ADD COLUMN annual_energy_cost NUMERIC(15,2);
ALTER TABLE company_departments ADD COLUMN furniture_type VARCHAR(100);
ALTER TABLE company_departments ADD COLUMN maintenance_schedule_day VARCHAR(20);
ALTER TABLE company_departments ADD COLUMN is_remote_friendly BOOLEAN;
ALTER TABLE company_departments ADD COLUMN access_code_required VARCHAR(50);
ALTER TABLE company_departments ADD COLUMN parking_spaces_allocated INTEGER;
ALTER TABLE projects ADD COLUMN project_sponsor VARCHAR(255);
ALTER TABLE projects ADD COLUMN target_market VARCHAR(100);
ALTER TABLE projects ADD COLUMN launch_phase VARCHAR(50);
ALTER TABLE projects ADD COLUMN risk_assessment_score INTEGER;
ALTER TABLE projects ADD COLUMN legal_contract_ref VARCHAR(100);
ALTER TABLE projects ADD COLUMN hardware_requirements TEXT;
ALTER TABLE projects ADD COLUMN software_license_costs NUMERIC(15,2);
ALTER TABLE projects ADD COLUMN external_consultant_rate NUMERIC(10,2);
ALTER TABLE projects ADD COLUMN feedback_notes TEXT;
ALTER TABLE projects ADD COLUMN quality_standard_id VARCHAR(50);
ALTER TABLE projects ADD COLUMN environmental_impact_rating INTEGER;
ALTER TABLE projects ADD COLUMN training_required_hours INTEGER;
ALTER TABLE project_tasks ADD COLUMN sub_task_count INTEGER;
ALTER TABLE project_tasks ADD COLUMN blocking_task_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN resolution_steps TEXT;
ALTER TABLE project_tasks ADD COLUMN bug_report_link VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN last_automated_test_date DATE;
ALTER TABLE project_tasks ADD COLUMN reviewer_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN ticket_reference_number VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN estimation_accuracy_score NUMERIC(5,2);
ALTER TABLE project_tasks ADD COLUMN is_billable BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN currency_code VARCHAR(3);
ALTER TABLE project_tasks ADD COLUMN customer_feedback_score INTEGER;
ALTER TABLE project_tasks ADD COLUMN deployment_environment VARCHAR(50);
ALTER TABLE task_assignments ADD COLUMN override_reason TEXT;
ALTER TABLE task_assignments ADD COLUMN hourly_billable_rate NUMERIC(10,2);
ALTER TABLE task_assignments ADD COLUMN vacation_overlap BOOLEAN;
ALTER TABLE task_assignments ADD COLUMN equipment_id VARCHAR(50);
ALTER TABLE task_assignments ADD COLUMN software_access_granted BOOLEAN;
ALTER TABLE task_assignments ADD COLUMN key_performance_indicator NUMERIC(5,2);
ALTER TABLE task_assignments ADD COLUMN communication_channel VARCHAR(50);
ALTER TABLE task_assignments ADD COLUMN peer_review_score INTEGER;
ALTER TABLE task_assignments ADD COLUMN overtime_hours_reported INTEGER;
ALTER TABLE task_assignments ADD COLUMN training_module_id INTEGER;
ALTER TABLE task_assignments ADD COLUMN hardware_serial_number VARCHAR(100);
ALTER TABLE task_assignments ADD COLUMN project_phase_id INTEGER;
ALTER TABLE project_members ADD COLUMN security_level_expires DATE;
ALTER TABLE project_members ADD COLUMN office_seat_number VARCHAR(10);
ALTER TABLE project_members ADD COLUMN direct_report_count INTEGER;
ALTER TABLE project_members ADD COLUMN full_time_equivalent_ratio NUMERIC(3,2);
ALTER TABLE project_members ADD COLUMN language_proficiency_level VARCHAR(50);
ALTER TABLE project_members ADD COLUMN remote_connection_type VARCHAR(50);
ALTER TABLE project_members ADD COLUMN hardware_assignment_date DATE;
ALTER TABLE project_members ADD COLUMN training_completion_date DATE;
ALTER TABLE project_members ADD COLUMN performance_rating_history TEXT;
ALTER TABLE project_members ADD COLUMN internal_messenger_id VARCHAR(100);
ALTER TABLE project_members ADD COLUMN emergency_contact_name VARCHAR(100);
ALTER TABLE project_members ADD COLUMN office_access_key_card_id VARCHAR(50)