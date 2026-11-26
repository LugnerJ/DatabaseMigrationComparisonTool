DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS task_assignments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS project_manager_user;
DROP USER IF EXISTS dev_user;

CREATE TABLE employees (
    employee_id INT PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    hire_date DATE,
    salary NUMERIC(15, 2),
    active BOOLEAN DEFAULT TRUE,
    job_title VARCHAR(100),
    office_location VARCHAR(100),
    emergency_contact VARCHAR(200),
    security_clearance_level INT,
    work_phone VARCHAR(50),
    personal_email VARCHAR(255),
    address_line_1 VARCHAR(255),
    city VARCHAR(100),
    postal_code VARCHAR(20)
);

CREATE TABLE departments (
    department_id INT PRIMARY KEY,
    department_name VARCHAR(100),
    budget NUMERIC(15, 2),
    manager_id INT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    location_code VARCHAR(10),
    cost_center_code VARCHAR(20),
    is_active BOOLEAN,
    region VARCHAR(50),
    headcount_limit INT,
    operational_hours VARCHAR(50),
    meeting_room_capacity INT,
    parent_department_id INT,
    internal_email_alias VARCHAR(100),
    notes TEXT
);

CREATE TABLE projects (
    project_id INT PRIMARY KEY,
    project_name VARCHAR(200),
    start_date DATE,
    end_date DATE,
    budget_allocated NUMERIC(15, 2),
    status VARCHAR(50),
    priority_level INT,
    department_id INT,
    owner_id INT,
    client_name VARCHAR(200),
    is_confidential BOOLEAN,
    project_phase VARCHAR(50),
    external_reference_id VARCHAR(50),
    tech_stack_summary TEXT,
    milestone_count INT
);

CREATE TABLE tasks (
    task_id INT PRIMARY KEY,
    project_id INT,
    task_description TEXT,
    due_date DATE,
    status VARCHAR(50),
    effort_hours INT,
    assigned_to INT,
    priority VARCHAR(20),
    complexity_score INT,
    is_recurrent BOOLEAN,
    category VARCHAR(50),
    dependency_task_id INT,
    created_by INT,
    last_modified_timestamp TIMESTAMP,
    resolution_details TEXT
);

CREATE TABLE project_members (
    membership_id INT PRIMARY KEY,
    project_id INT,
    employee_id INT,
    role_description VARCHAR(100),
    joined_date DATE,
    allocation_percentage INT,
    reporting_manager_id INT,
    access_level VARCHAR(50),
    is_primary_contact BOOLEAN,
    contract_start_date DATE,
    contract_end_date DATE,
    equipment_issued BOOLEAN,
    project_specific_clearance INT,
    notes TEXT,
    last_audit_date TIMESTAMP
);

CREATE TABLE task_assignments (
    assignment_id INT PRIMARY KEY,
    task_id INT,
    employee_id INT,
    assignment_date DATE,
    hours_logged NUMERIC(10, 2),
    approval_status VARCHAR(50),
    reviewer_id INT,
    comments TEXT,
    overtime_authorized BOOLEAN,
    task_complexity_rating INT,
    completion_percentage INT,
    is_urgent BOOLEAN,
    billing_rate_modifier NUMERIC(5, 2),
    resource_type VARCHAR(50),
    submission_timestamp TIMESTAMP
);

CREATE USER project_manager_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER dev_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON employees TO project_manager_user;
GRANT SELECT, INSERT, UPDATE ON departments TO project_manager_user;
GRANT SELECT, INSERT, UPDATE ON projects TO project_manager_user;
GRANT SELECT, INSERT, UPDATE ON tasks TO project_manager_user;
GRANT SELECT, INSERT, UPDATE ON project_members TO project_manager_user;
GRANT SELECT, INSERT, UPDATE ON task_assignments TO project_manager_user;

GRANT SELECT ON employees TO dev_user;
GRANT SELECT ON departments TO dev_user;
GRANT SELECT, UPDATE ON tasks TO dev_user;
GRANT SELECT ON projects TO dev_user;
GRANT SELECT ON task_assignments TO dev_user;

ALTER TABLE employees ADD COLUMN last_updated_by VARCHAR(50);
ALTER TABLE departments ADD COLUMN department_head VARCHAR(100);
ALTER TABLE projects ADD COLUMN target_market VARCHAR(100);
ALTER TABLE tasks ADD COLUMN bug_severity_level INT;
ALTER TABLE project_members ADD COLUMN security_badge_number VARCHAR(50);
ALTER TABLE task_assignments ADD COLUMN validation_code VARCHAR(100);

ALTER TABLE employees ADD COLUMN active_status_code INT;
ALTER TABLE departments ADD COLUMN facility_code VARCHAR(20);
ALTER TABLE projects ADD COLUMN risk_rating VARCHAR(10);
ALTER TABLE tasks ADD COLUMN peer_review_required BOOLEAN;
ALTER TABLE project_members ADD COLUMN skills_assessment_score INT;
ALTER TABLE task_assignments ADD COLUMN time_zone_offset VARCHAR(10);

ALTER TABLE employees ADD COLUMN training_completion_date DATE;
ALTER TABLE departments ADD COLUMN regional_manager_id INT;
ALTER TABLE projects ADD COLUMN sustainability_index NUMERIC(5, 2);
ALTER TABLE tasks ADD COLUMN sub_task_count INT;
ALTER TABLE project_members ADD COLUMN vacation_balance INT;
ALTER TABLE task_assignments ADD COLUMN work_remote_flag BOOLEAN;

ALTER TABLE employees ADD COLUMN social_security_fragment VARCHAR(10);
ALTER TABLE departments ADD COLUMN floor_number INT;
ALTER TABLE projects ADD COLUMN revenue_projection NUMERIC(15, 2);
ALTER TABLE tasks ADD COLUMN automated_testing_enabled BOOLEAN;
ALTER TABLE project_members ADD COLUMN badge_expiration_date DATE;
ALTER TABLE task_assignments ADD COLUMN sprint_id INT;

ALTER TABLE employees ADD COLUMN marital_status VARCHAR(20);
ALTER TABLE departments ADD COLUMN cleaning_frequency VARCHAR(50);
ALTER TABLE projects ADD COLUMN compliance_standard VARCHAR(50);
ALTER TABLE tasks ADD COLUMN internal_ticket_id VARCHAR(50);
ALTER TABLE project_members ADD COLUMN parking_spot_id VARCHAR(20);
ALTER TABLE task_assignments ADD COLUMN task_category_id INT;