DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS data_analyst;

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
    dept_id INTEGER REFERENCES departments(dept_id),
    hire_date DATE,
    salary NUMERIC(12, 2),
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(150) NOT NULL,
    start_date DATE,
    end_date DATE,
    manager_id INTEGER REFERENCES employees(emp_id),
    status VARCHAR(20) DEFAULT 'planned'
);

CREATE TABLE project_members (
    member_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    emp_id INTEGER REFERENCES employees(emp_id),
    role VARCHAR(50),
    joined_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    assigned_to INTEGER REFERENCES employees(emp_id),
    task_name TEXT NOT NULL,
    priority INTEGER,
    estimated_hours NUMERIC(5, 1),
    deadline DATE,
    completed BOOLEAN DEFAULT FALSE
);

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER data_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO project_manager;
GRANT SELECT, INSERT, UPDATE ON employees TO project_manager;
GRANT SELECT, INSERT, UPDATE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_members TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO project_manager;

GRANT SELECT ON departments TO data_analyst;
GRANT SELECT ON employees TO data_analyst;
GRANT SELECT ON projects TO data_analyst;
GRANT SELECT ON project_members TO data_analyst;
GRANT SELECT ON project_tasks TO data_analyst;

INSERT INTO departments VALUES (1, 'Engineering', 'Building A', 500000.00, CURRENT_TIMESTAMP);
INSERT INTO departments VALUES (2, 'HR', 'Building B', 100000.00, CURRENT_TIMESTAMP);
INSERT INTO departments VALUES (3, 'Finance', 'Building C', 250000.00, CURRENT_TIMESTAMP);

INSERT INTO employees VALUES (101, 'Alice', 'Smith', 'alice@company.com', 1, '2020-01-15', 85000.00, TRUE);
INSERT INTO employees VALUES (102, 'Bob', 'Jones', 'bob@company.com', 1, '2021-03-22', 75000.00, TRUE);
INSERT INTO employees VALUES (103, 'Charlie', 'Brown', 'charlie@company.com', 2, '2019-11-10', 60000.00, TRUE);

INSERT INTO projects VALUES (1, 'Migration Project', '2023-01-01', '2023-12-31', 101, 'in-progress');
INSERT INTO projects VALUES (2, 'Security Audit', '2023-06-01', '2023-09-01', 102, 'planned');

INSERT INTO project_members VALUES (1, 1, 101, 'Lead', CURRENT_TIMESTAMP);
INSERT INTO project_members VALUES (2, 1, 102, 'Developer', CURRENT_TIMESTAMP);
INSERT INTO project_members VALUES (3, 2, 102, 'Lead', CURRENT_TIMESTAMP);

INSERT INTO project_tasks VALUES (1, 1, 101, 'Schema Design', 1, 40.0, '2023-02-01', TRUE);
INSERT INTO project_tasks VALUES (2, 1, 102, 'Data Cleaning', 2, 80.0, '2023-03-01', FALSE);
INSERT INTO project_tasks VALUES (3, 2, 102, 'Access Review', 1, 20.0, '2023-07-01', FALSE);

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN priority_level INTEGER;
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE project_tasks ADD COLUMN notes TEXT;
ALTER TABLE project_members ADD COLUMN hours_allocated NUMERIC(8, 2);
ALTER TABLE employees ADD COLUMN department_head_id INTEGER;
ALTER TABLE projects ADD COLUMN budget_estimate NUMERIC(15, 2);
ALTER TABLE departments ADD COLUMN parent_dept_id INTEGER;
ALTER TABLE employees ADD COLUMN performance_rating INTEGER;
ALTER TABLE project_tasks ADD COLUMN complexity_score INTEGER;
ALTER TABLE projects ADD COLUMN tags TEXT;
ALTER TABLE project_members ADD COLUMN is_remote BOOLEAN;
ALTER TABLE departments ADD COLUMN is_operational BOOLEAN;
ALTER TABLE employees ADD COLUMN office_floor INTEGER;
ALTER TABLE project_tasks ADD COLUMN verification_status VARCHAR(20);
ALTER TABLE projects ADD COLUMN risk_assessment TEXT;
ALTER TABLE project_members ADD COLUMN last_updated TIMESTAMP;
ALTER TABLE employees ADD COLUMN remote_work_eligibility BOOLEAN;
ALTER TABLE departments ADD COLUMN contact_email VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN milestone_id INTEGER;
ALTER TABLE projects ADD COLUMN steering_committee_lead VARCHAR(100);
ALTER TABLE project_members ADD COLUMN contract_type VARCHAR(50);
ALTER TABLE employees ADD COLUMN secondary_email VARCHAR(100);
ALTER TABLE departments ADD COLUMN building_code VARCHAR(10);
ALTER TABLE project_tasks ADD COLUMN attachment_path TEXT;
ALTER TABLE projects ADD COLUMN methodology VARCHAR(50);
ALTER TABLE project_members ADD COLUMN access_level VARCHAR(20);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(100);
ALTER TABLE departments ADD COLUMN cost_center_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN error_count INTEGER;
ALTER TABLE projects ADD COLUMN phase VARCHAR(50);
ALTER TABLE project_members ADD COLUMN region VARCHAR(50);
ALTER TABLE employees ADD COLUMN previous_dept_id INTEGER;
ALTER TABLE departments ADD COLUMN region_code VARCHAR(10);
ALTER TABLE project_tasks ADD COLUMN retry_count INTEGER;
ALTER TABLE projects ADD COLUMN sponsor VARCHAR(100);
ALTER TABLE project_members ADD COLUMN local_time_zone VARCHAR(50);
ALTER TABLE employees ADD COLUMN nationality VARCHAR(50);
ALTER TABLE departments ADD COLUMN manager_name VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN logs TEXT;
ALTER TABLE projects ADD COLUMN completion_percentage INTEGER;
ALTER TABLE project_members ADD COLUMN language_preference VARCHAR(20);
ALTER TABLE employees ADD COLUMN certifications TEXT;
ALTER TABLE departments ADD COLUMN max_headcount INTEGER;
ALTER TABLE project_tasks ADD COLUMN dependency_task_id INTEGER;
ALTER TABLE projects ADD COLUMN environment VARCHAR(20);
ALTER TABLE project_members ADD COLUMN security_clearance VARCHAR(20);
ALTER TABLE employees ADD COLUMN pension_fund_id INTEGER;
ALTER TABLE departments ADD COLUMN site_manager_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN dependency_type VARCHAR(20);
ALTER TABLE projects ADD COLUMN version VARCHAR(10);
ALTER TABLE project_members ADD COLUMN security_token VARCHAR(64);
ALTER TABLE employees ADD COLUMN job_grade INTEGER;
ALTER TABLE departments ADD COLUMN operational_hours VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN subtask_count INTEGER;
ALTER TABLE projects ADD COLUMN documentation_url TEXT;
ALTER TABLE project_members ADD COLUMN device_id VARCHAR(50);
ALTER TABLE employees ADD COLUMN blood_type VARCHAR(5);
ALTER TABLE departments ADD COLUMN facility_type VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN bug_ticket_ref VARCHAR(20);
ALTER TABLE projects ADD COLUMN governance_board_id INTEGER;
ALTER TABLE project_members ADD COLUMN workspace_id VARCHAR(20);
ALTER TABLE employees ADD COLUMN badge_number VARCHAR(20);
ALTER TABLE departments ADD COLUMN floor_plan_url TEXT;
ALTER TABLE project_tasks ADD COLUMN validation_code VARCHAR(10);
ALTER TABLE projects ADD COLUMN compliance_standard VARCHAR(50);
ALTER TABLE project_members ADD COLUMN authentication_method VARCHAR(20);
ALTER TABLE employees ADD COLUMN health_insurance_id VARCHAR(50);
ALTER TABLE departments ADD COLUMN access_control_policy VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN escalation_path TEXT;
ALTER TABLE projects ADD COLUMN audit_trail_log_id INTEGER;
ALTER TABLE project_members ADD COLUMN biometric_id_status VARCHAR(20);
ALTER TABLE employees ADD COLUMN tax_id VARCHAR(20);
ALTER TABLE departments ADD COLUMN maintenance_schedule VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN review_deadline DATE;
ALTER TABLE projects ADD COLUMN archive_flag BOOLEAN;
ALTER TABLE project_members ADD COLUMN session_id VARCHAR(50);
ALTER TABLE employees ADD COLUMN disability_status BOOLEAN;
ALTER TABLE departments ADD COLUMN service_catalog_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN sequence_number INTEGER;
ALTER TABLE projects ADD COLUMN retention_policy_years INTEGER;
ALTER TABLE project_members ADD COLUMN hardware_provisioned BOOLEAN;
ALTER TABLE employees ADD COLUMN emergency_phone VARCHAR(20);
ALTER TABLE departments ADD COLUMN environmental_rating VARCHAR(10);
ALTER TABLE project_tasks ADD COLUMN sub_project_id INTEGER;
ALTER TABLE projects ADD COLUMN template_id INTEGER;
ALTER TABLE project_members ADD COLUMN access_revocation_date DATE;
ALTER TABLE employees ADD COLUMN years_of_service INTEGER;
ALTER TABLE departments ADD COLUMN energy_provider VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN quality_assurance_pass BOOLEAN;
ALTER TABLE projects ADD COLUMN lifecycle_stage VARCHAR(50);
ALTER TABLE project_members ADD COLUMN clearance_level_id INTEGER;
ALTER TABLE employees ADD COLUMN internal_notes TEXT;
ALTER TABLE departments ADD COLUMN capacity_limit INTEGER;
ALTER TABLE project_tasks ADD COLUMN task_category VARCHAR(50);
ALTER TABLE projects ADD COLUMN data_classification VARCHAR(20);
ALTER TABLE project_members ADD COLUMN encrypted_credentials BOOLEAN;
ALTER TABLE employees ADD COLUMN marital_status VARCHAR(20);
ALTER TABLE departments ADD COLUMN waste_management_vendor VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN auto_close_enabled BOOLEAN;
ALTER TABLE projects ADD COLUMN project_type_id INTEGER;
ALTER TABLE project_members ADD COLUMN primary_device_type VARCHAR(20)