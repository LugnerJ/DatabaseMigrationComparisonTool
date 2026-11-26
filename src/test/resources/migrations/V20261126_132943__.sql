DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS data_analyst;

CREATE TABLE departments (
    department_id INTEGER PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    location VARCHAR(255),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    manager_name VARCHAR(255),
    is_active BOOLEAN DEFAULT TRUE,
    office_code VARCHAR(50),
    headcount INTEGER DEFAULT 0
);

CREATE TABLE employees (
    employee_id INTEGER PRIMARY KEY,
    department_id INTEGER,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    hire_date DATE,
    salary NUMERIC(12, 2),
    job_title VARCHAR(100),
    phone_number VARCHAR(20),
    address_line1 VARCHAR(255),
    city VARCHAR(100),
    zip_code VARCHAR(20),
    date_of_birth DATE,
    is_remote BOOLEAN DEFAULT FALSE,
    years_of_experience INTEGER
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    department_id INTEGER,
    title VARCHAR(255),
    description TEXT,
    start_date DATE,
    end_date DATE,
    status VARCHAR(50),
    priority INTEGER,
    budget_allocated NUMERIC(15, 2),
    actual_cost NUMERIC(15, 2),
    progress_percentage INTEGER,
    is_confidential BOOLEAN DEFAULT FALSE,
    project_type VARCHAR(100),
    compliance_required BOOLEAN DEFAULT FALSE,
    notes TEXT
);

CREATE TABLE project_members (
    membership_id INTEGER PRIMARY KEY,
    project_id INTEGER,
    employee_id INTEGER,
    role_description VARCHAR(255),
    joined_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_lead BOOLEAN DEFAULT FALSE,
    access_level INTEGER,
    hours_allocated INTEGER,
    shift_pattern VARCHAR(50),
    performance_rating INTEGER
);

CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER,
    assigned_to INTEGER,
    task_name VARCHAR(255),
    description TEXT,
    due_date DATE,
    completed_at TIMESTAMP,
    is_blocking BOOLEAN DEFAULT FALSE,
    priority_level VARCHAR(50),
    category VARCHAR(100),
    milestone_id INTEGER,
    dependency_task_id INTEGER,
    estimated_hours INTEGER,
    actual_hours INTEGER,
    approval_status VARCHAR(50)
);

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER data_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON departments TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_members TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO project_manager;

GRANT SELECT ON departments TO data_analyst;
GRANT SELECT ON employees TO data_analyst;
GRANT SELECT ON projects TO data_analyst;
GRANT SELECT ON project_members TO data_analyst;
GRANT SELECT ON project_tasks TO data_analyst;

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE employees ADD COLUMN skills TEXT;
ALTER TABLE employees ADD COLUMN office_floor INTEGER;
ALTER TABLE employees ADD COLUMN parking_spot VARCHAR(20);
ALTER TABLE employees ADD COLUMN secondary_email VARCHAR(255);
ALTER TABLE employees ADD COLUMN nationality VARCHAR(100);
ALTER TABLE employees ADD COLUMN marital_status VARCHAR(50);
ALTER TABLE employees ADD COLUMN linkedin_url TEXT;
ALTER TABLE employees ADD COLUMN git_username VARCHAR(100);

ALTER TABLE projects ADD COLUMN sponsor VARCHAR(255);
ALTER TABLE projects ADD COLUMN risk_level VARCHAR(50);
ALTER TABLE projects ADD COLUMN primary_technology VARCHAR(100);
ALTER TABLE projects ADD COLUMN secondary_technology VARCHAR(100);
ALTER TABLE projects ADD COLUMN framework_used VARCHAR(100);
ALTER TABLE projects ADD COLUMN cloud_provider VARCHAR(100);
ALTER TABLE projects ADD COLUMN deployment_region VARCHAR(100);
ALTER TABLE projects ADD COLUMN dev_ops_pipeline_link TEXT;
ALTER TABLE projects ADD COLUMN architecture_diagram_url TEXT;
ALTER TABLE projects ADD COLUMN stakeholder_email VARCHAR(255);

ALTER TABLE project_tasks ADD COLUMN sub_task_count INTEGER;
ALTER TABLE project_tasks ADD COLUMN error_log TEXT;
ALTER TABLE project_tasks ADD COLUMN review_comments TEXT;
ALTER TABLE project_tasks ADD COLUMN reviewer_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN attachment_url TEXT;
ALTER TABLE project_tasks ADD COLUMN urgency_score INTEGER;
ALTER TABLE project_tasks ADD COLUMN version_number VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN verification_code VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN internal_reference_id VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN tags TEXT;

ALTER TABLE departments ADD COLUMN internal_code VARCHAR(20);
ALTER TABLE departments ADD COLUMN parent_department_id INTEGER;
ALTER TABLE departments ADD COLUMN operating_hours VARCHAR(255);
ALTER TABLE departments ADD COLUMN policy_document_link TEXT;
ALTER TABLE departments ADD COLUMN quality_standard_id VARCHAR(50);
ALTER TABLE departments ADD COLUMN facility_manager VARCHAR(255);
ALTER TABLE departments ADD COLUMN security_clearance_level INTEGER;
ALTER TABLE departments ADD COLUMN access_code VARCHAR(50);
ALTER TABLE departments ADD COLUMN meeting_room_capacity INTEGER;
ALTER TABLE departments ADD COLUMN inventory_count INTEGER;

ALTER TABLE project_members ADD COLUMN security_badge_id VARCHAR(50);
ALTER TABLE project_members ADD COLUMN vacation_balance INTEGER;
ALTER TABLE project_members ADD COLUMN last_login TIMESTAMP;
ALTER TABLE project_members ADD COLUMN authentication_method VARCHAR(50);
ALTER TABLE project_members ADD COLUMN language_preference VARCHAR(20);
ALTER TABLE project_members ADD COLUMN notification_preference VARCHAR(50);
ALTER TABLE project_members ADD COLUMN time_zone VARCHAR(100);
ALTER TABLE project_members ADD COLUMN emergency_access_granted BOOLEAN;
ALTER TABLE project_members ADD COLUMN contract_expiry_date DATE;
ALTER TABLE project_members ADD COLUMN termination_notice_period INTEGER;