DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS data_analyst;

CREATE TABLE departments (
    department_id INTEGER PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    location VARCHAR(100),
    budget NUMERIC(15, 2),
    head_of_department VARCHAR(100),
    established_date DATE,
    internal_code CHAR(5),
    is_active BOOLEAN DEFAULT TRUE,
    office_floor INTEGER,
    description TEXT
);

CREATE TABLE employees (
    employee_id INTEGER PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE,
    hire_date DATE,
    salary NUMERIC(12, 2),
    job_title VARCHAR(50),
    department_id INTEGER REFERENCES departments(department_id),
    is_full_time BOOLEAN,
    phone_number VARCHAR(20),
    address VARCHAR(200),
    birth_date DATE,
    emergency_contact VARCHAR(100)
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(150) NOT NULL,
    start_date DATE,
    end_date DATE,
    status VARCHAR(20),
    priority_level INTEGER,
    assigned_manager_id INTEGER REFERENCES employees(employee_id),
    total_estimated_hours INTEGER,
    client_name VARCHAR(100),
    project_type VARCHAR(50),
    completion_percentage NUMERIC(5, 2),
    budget_allocated NUMERIC(15, 2),
    is_confidential BOOLEAN
);

CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_name VARCHAR(150),
    assigned_employee_id INTEGER REFERENCES employees(employee_id),
    due_date DATE,
    estimated_duration_hours INTEGER,
    is_completed BOOLEAN DEFAULT FALSE,
    notes TEXT,
    severity_level VARCHAR(10),
    creation_timestamp TIMESTAMP,
    updated_timestamp TIMESTAMP,
    milestone_name VARCHAR(50),
    dependency_task_id INTEGER
);

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER data_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON departments TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO project_manager;

GRANT SELECT ON departments TO data_analyst;
GRANT SELECT ON employees TO data_analyst;
GRANT SELECT ON projects TO data_analyst;
GRANT SELECT ON project_tasks TO data_analyst;

INSERT INTO departments VALUES (1, 'Engineering', 'Building A', 500000.00, 'Alice Smith', '2020-01-01', 'ENG01', TRUE, 1, 'Core product development');
INSERT INTO departments VALUES (2, 'Marketing', 'Building B', 250000.00, 'Bob Jones', '2020-02-01', 'MKT01', TRUE, 2, 'Brand awareness');
INSERT INTO departments VALUES (3, 'HR', 'Building C', 100000.00, 'Charlie Day', '2020-03-01', 'HR001', TRUE, 1, 'Personnel management');

INSERT INTO employees VALUES (101, 'John', 'Doe', 'jdoe@corp.com', '2021-01-15', 75000.00, 'Developer', 1, TRUE, '555-0101', '123 Main St', '1990-05-20', 'Jane Doe');
INSERT INTO employees VALUES (102, 'Jane', 'Smith', 'jsmith@corp.com', '2021-02-20', 80000.00, 'Lead Dev', 1, TRUE, '555-0102', '456 Oak St', '1988-10-10', 'John Doe');

INSERT INTO projects VALUES (501, 'Alpha', '2023-01-01', '2023-12-31', 'Active', 1, 102, 1000, 'Global Inc', 'Software', 50.50, 100000.00, FALSE);

INSERT INTO project_tasks VALUES (1001, 501, 'Database Design', 101, '2023-06-01', 40, FALSE, 'Design schema', 'High', '2023-01-01 10:00:00', '2023-01-01 10:00:00', 'Phase 1', NULL);
INSERT INTO project_tasks VALUES (1002, 501, 'API Implementation', 102, '2023-07-01', 80, FALSE, 'Develop REST APIs', 'High', '2023-01-02 10:00:00', '2023-01-02 10:00:00', 'Phase 1', 1001);

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(50);
ALTER TABLE employees ADD COLUMN suffix VARCHAR(10);
ALTER TABLE employees ADD COLUMN remote_work_status BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN project_manager_email VARCHAR(100);
ALTER TABLE projects ADD COLUMN target_market VARCHAR(50);
ALTER TABLE departments ADD COLUMN regional_code VARCHAR(10);
ALTER TABLE project_tasks ADD COLUMN priority_rank INTEGER;
ALTER TABLE project_tasks ADD COLUMN is_billable BOOLEAN DEFAULT TRUE;
ALTER TABLE employees ADD COLUMN preferred_language VARCHAR(20);
ALTER TABLE departments ADD COLUMN budget_currency VARCHAR(3);
ALTER TABLE projects ADD COLUMN secondary_client VARCHAR(100);
ALTER TABLE projects ADD COLUMN cloud_provider VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN complexity_score INTEGER;
ALTER TABLE project_tasks ADD COLUMN test_coverage_percentage NUMERIC(5, 2);
ALTER TABLE employees ADD COLUMN emergency_contact_phone VARCHAR(20);
ALTER TABLE projects ADD COLUMN risk_assessment_score INTEGER;
ALTER TABLE projects ADD COLUMN deployment_frequency VARCHAR(20);
ALTER TABLE departments ADD COLUMN hr_contact_email VARCHAR(100);
ALTER TABLE departments ADD COLUMN is_remote_eligible BOOLEAN DEFAULT TRUE;
ALTER TABLE project_tasks ADD COLUMN git_branch_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN tax_id VARCHAR(20);
ALTER TABLE employees ADD COLUMN years_of_experience INTEGER;
ALTER TABLE projects ADD COLUMN roadmap_url VARCHAR(255);
ALTER TABLE departments ADD COLUMN total_headcount INTEGER;
ALTER TABLE project_tasks ADD COLUMN acceptance_criteria TEXT;
ALTER TABLE projects ADD COLUMN repository_link VARCHAR(255);
ALTER TABLE employees ADD COLUMN certification_status VARCHAR(50);
ALTER TABLE departments ADD COLUMN primary_technology_stack VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN code_review_required BOOLEAN DEFAULT TRUE;
ALTER TABLE projects ADD COLUMN stakeholder_list TEXT;
ALTER TABLE employees ADD COLUMN previous_employer VARCHAR(100);
ALTER TABLE departments ADD COLUMN annual_audit_date DATE;
ALTER TABLE project_tasks ADD COLUMN estimated_cost NUMERIC(12, 2);
ALTER TABLE projects ADD COLUMN last_review_date DATE;
ALTER TABLE employees ADD COLUMN security_clearance_level VARCHAR(20);
ALTER TABLE departments ADD COLUMN conference_room_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN documentation_link VARCHAR(255);
ALTER TABLE projects ADD COLUMN project_phase VARCHAR(50);
ALTER TABLE employees ADD COLUMN travel_eligibility BOOLEAN;
ALTER TABLE departments ADD COLUMN internal_wiki_url VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN blocker_notes TEXT;
ALTER TABLE projects ADD COLUMN budget_owner_id INTEGER;
ALTER TABLE employees ADD COLUMN office_location_code VARCHAR(10);
ALTER TABLE departments ADD COLUMN cost_center_id VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN resource_allocation_percentage INTEGER;
ALTER TABLE projects ADD COLUMN security_protocol_version VARCHAR(10);
ALTER TABLE employees ADD COLUMN work_from_home_percentage INTEGER;
ALTER TABLE departments ADD COLUMN is_outsourced BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN task_category VARCHAR(50);
ALTER TABLE projects ADD COLUMN quality_assurance_lead_id INTEGER;
ALTER TABLE employees ADD COLUMN bonus_tier VARCHAR(10);
ALTER TABLE departments ADD COLUMN reporting_manager_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN is_automation_compatible BOOLEAN;
ALTER TABLE projects ADD COLUMN migration_status VARCHAR(20);
ALTER TABLE employees ADD COLUMN pension_fund_enrollment_date DATE;
ALTER TABLE departments ADD COLUMN access_key_id VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN verification_status VARCHAR(20);
ALTER TABLE projects ADD COLUMN legacy_system_id VARCHAR(50);
ALTER TABLE employees ADD COLUMN training_hours_completed INTEGER;
ALTER TABLE departments ADD COLUMN security_zone VARCHAR(10);
ALTER TABLE project_tasks ADD COLUMN sprint_number INTEGER;
ALTER TABLE projects ADD COLUMN primary_cloud_region VARCHAR(20);
ALTER TABLE employees ADD COLUMN last_performance_review_score NUMERIC(4, 2);
ALTER TABLE departments ADD COLUMN business_unit_group VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN peer_reviewer_id INTEGER;
ALTER TABLE projects ADD COLUMN active_subscribers_count INTEGER;
ALTER TABLE employees ADD COLUMN health_insurance_id VARCHAR(50);
ALTER TABLE departments ADD COLUMN floor_access_level INTEGER;
ALTER TABLE project_tasks ADD COLUMN release_version VARCHAR(20);
ALTER TABLE projects ADD COLUMN project_logo_path VARCHAR(255);
ALTER TABLE employees ADD COLUMN internal_chat_username VARCHAR(50);
ALTER TABLE departments ADD COLUMN facility_manager_name VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN is_confidential_task BOOLEAN;
ALTER TABLE projects ADD COLUMN downtime_tolerance_minutes INTEGER;
ALTER TABLE employees ADD COLUMN badge_number VARCHAR(20);
ALTER TABLE departments ADD COLUMN maintenance_window_day VARCHAR(15);
ALTER TABLE project_tasks ADD COLUMN deployment_environment VARCHAR(20);
ALTER TABLE projects ADD COLUMN compliance_standard VARCHAR(50);
ALTER TABLE employees ADD COLUMN talent_pool_rank INTEGER;
ALTER TABLE departments ADD COLUMN office_temperature_setting INTEGER;
ALTER TABLE project_tasks ADD COLUMN is_rework_required BOOLEAN;
ALTER TABLE projects ADD COLUMN disaster_recovery_plan_id VARCHAR(50);
ALTER TABLE employees ADD COLUMN visa_expiry_date DATE;
ALTER TABLE departments ADD COLUMN desk_sharing_policy BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN ticket_system_id VARCHAR(50);
ALTER TABLE projects ADD COLUMN feedback_score NUMERIC(3, 2);
ALTER TABLE employees ADD COLUMN blood_type VARCHAR(5);
ALTER TABLE departments ADD COLUMN is_public_facing BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN estimated_risk_value INTEGER;
ALTER TABLE projects ADD COLUMN billing_cycle VARCHAR(20);
ALTER TABLE employees ADD COLUMN parking_spot_number INTEGER;
ALTER TABLE departments ADD COLUMN printer_access_code VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN sequence_order INTEGER;
ALTER TABLE projects ADD COLUMN primary_tech_lead_id INTEGER;
ALTER TABLE employees ADD COLUMN fitness_allowance_enrolled BOOLEAN;
ALTER TABLE departments ADD COLUMN waste_disposal_type VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN last_accessed_user_id INTEGER;
ALTER TABLE projects ADD COLUMN infrastructure_cost_estimate NUMERIC(15, 2);
ALTER TABLE employees ADD COLUMN home_office_equipment_stipend NUMERIC(10, 2);
ALTER TABLE departments ADD COLUMN recycling_bin_count INTEGER;
ALTER TABLE project_tasks ADD COLUMN archived_date DATE;
ALTER TABLE projects ADD COLUMN documentation_completion_status BOOLEAN