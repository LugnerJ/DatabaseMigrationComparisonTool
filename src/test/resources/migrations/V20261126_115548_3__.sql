DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS office_locations;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS developer_user;

CREATE TABLE office_locations (
    location_id INTEGER PRIMARY KEY,
    location_name VARCHAR(255) NOT NULL,
    city VARCHAR(100),
    country VARCHAR(100),
    floor_count INTEGER,
    has_parking BOOLEAN DEFAULT TRUE,
    operational_status VARCHAR(50),
    security_clearance_level INTEGER DEFAULT 1,
    maintenance_contact VARCHAR(255),
    last_inspection_date DATE
);

CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    dept_name VARCHAR(150) NOT NULL,
    location_id INTEGER,
    budget NUMERIC(15, 2),
    head_of_department VARCHAR(200),
    is_active BOOLEAN DEFAULT TRUE,
    established_date DATE,
    internal_phone_extension VARCHAR(20),
    department_code CHAR(5),
    priority_level INTEGER
);

CREATE TABLE employees (
    emp_id INTEGER PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    hire_date DATE,
    dept_id INTEGER,
    salary INTEGER,
    is_manager BOOLEAN DEFAULT FALSE,
    job_title VARCHAR(100),
    years_of_experience INTEGER,
    date_of_birth DATE,
    personal_tax_id VARCHAR(50),
    emergency_contact_name VARCHAR(200),
    emergency_contact_phone VARCHAR(50)
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    budget_allocated INTEGER,
    manager_id INTEGER,
    status VARCHAR(50),
    priority_score INTEGER,
    is_confidential BOOLEAN DEFAULT FALSE,
    deadline_extension_count INTEGER DEFAULT 0
);

CREATE TABLE tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER,
    task_title VARCHAR(255),
    task_description TEXT,
    assigned_to_emp_id INTEGER,
    due_date DATE,
    estimated_hours INTEGER,
    is_completed BOOLEAN DEFAULT FALSE,
    completion_date DATE,
    category VARCHAR(100),
    criticality_rating INTEGER
);

CREATE TABLE task_comments (
    comment_id INTEGER PRIMARY KEY,
    task_id INTEGER,
    emp_id INTEGER,
    comment_text TEXT,
    created_at TIMESTAMP,
    is_internal_note BOOLEAN DEFAULT FALSE,
    sentiment_score FLOAT
);

CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    project_id INTEGER,
    emp_id INTEGER,
    role_in_project VARCHAR(100),
    assignment_date DATE,
    allocation_percentage INTEGER
);

CREATE ROLE manager_role;
CREATE USER developer_user WITH PASSWORD 'iAmAHighlySecure!Password!';

GRANT SELECT, INSERT, UPDATE ON employees TO manager_role;
GRANT SELECT, INSERT, UPDATE ON projects TO manager_role;
GRANT SELECT ON tasks TO manager_role;
GRANT SELECT, INSERT ON task_comments TO developer_user;
GRANT SELECT ON projects TO developer_user;

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN preferred_language VARCHAR(50);
ALTER TABLE employees ADD COLUMN remote_work_eligibility BOOLEAN;
ALTER TABLE employees ADD COLUMN laptop_serial_number VARCHAR(100);
ALTER TABLE employees ADD COLUMN desk_assignment_code VARCHAR(20);
ALTER TABLE employees ADD COLUMN health_insurance_id VARCHAR(50);
ALTER TABLE employees ADD COLUMN vacation_days_accrued INTEGER;
ALTER TABLE employees ADD COLUMN training_hours_completed INTEGER;
ALTER TABLE employees ADD COLUMN performance_rating_last_year FLOAT;
ALTER TABLE employees ADD COLUMN active_project_count INTEGER;
ALTER TABLE projects ADD COLUMN sponsor_department_id INTEGER;
ALTER TABLE projects ADD COLUMN quality_assurance_lead_id INTEGER;
ALTER TABLE projects ADD COLUMN compliance_standard_code VARCHAR(20);
ALTER TABLE projects ADD COLUMN environmental_impact_rating INTEGER;
ALTER TABLE projects ADD COLUMN risk_assessment_level VARCHAR(20);
ALTER TABLE projects ADD COLUMN secondary_contact_person VARCHAR(100);
ALTER TABLE projects ADD COLUMN cloud_infrastructure_id VARCHAR(100);
ALTER TABLE projects ADD COLUMN is_funded_by_external_grant BOOLEAN;
ALTER TABLE projects ADD COLUMN grant_reference_number VARCHAR(100);
ALTER TABLE projects ADD COLUMN primary_technology_stack VARCHAR(255);
ALTER TABLE tasks ADD COLUMN reviewer_emp_id INTEGER;
ALTER TABLE tasks ADD COLUMN blocker_task_id INTEGER;
ALTER TABLE tasks ADD COLUMN ticket_system_reference_id VARCHAR(100);
ALTER TABLE tasks ADD COLUMN attachment_path VARCHAR(500);
ALTER TABLE tasks ADD COLUMN automated_testing_enabled BOOLEAN;
ALTER TABLE tasks ADD COLUMN security_scan_passed BOOLEAN;
ALTER TABLE tasks ADD COLUMN estimated_resource_cost INTEGER;
ALTER TABLE tasks ADD COLUMN actual_resource_cost INTEGER;
ALTER TABLE tasks ADD COLUMN sprint_identifier INTEGER;
ALTER TABLE tasks ADD COLUMN is_part_of_major_release BOOLEAN;