DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS data_analyst;

CREATE TABLE employees (
    employee_id INT PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    hire_date DATE,
    salary NUMERIC(15, 2),
    is_active BOOLEAN DEFAULT TRUE,
    job_title VARCHAR(100),
    department_code VARCHAR(10)
);

CREATE TABLE departments (
    dept_id INT PRIMARY KEY,
    dept_name VARCHAR(100),
    location VARCHAR(100),
    manager_id INT,
    budget NUMERIC(20, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE projects (
    project_id INT PRIMARY KEY,
    project_name VARCHAR(255),
    start_date DATE,
    end_date DATE,
    budget_allocated NUMERIC(20, 2),
    status VARCHAR(50),
    lead_employee_id INT
);

CREATE TABLE project_members (
    assignment_id INT PRIMARY KEY,
    project_id INT,
    employee_id INT,
    role_description VARCHAR(255),
    hours_allocated INT
);

CREATE TABLE project_tasks (
    task_id INT PRIMARY KEY,
    project_id INT,
    task_name VARCHAR(255),
    priority_level INT,
    is_completed BOOLEAN,
    due_date TIMESTAMP,
    assigned_to INT
);

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER data_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON employees TO project_manager;
GRANT SELECT, INSERT, UPDATE ON departments TO project_manager;
GRANT SELECT, INSERT, UPDATE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_members TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO project_manager;

GRANT SELECT ON employees TO data_analyst;
GRANT SELECT ON departments TO data_analyst;
GRANT SELECT ON projects TO data_analyst;
GRANT SELECT ON project_members TO data_analyst;
GRANT SELECT ON project_tasks TO data_analyst;

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE employees ADD COLUMN social_security_number VARCHAR(11);
ALTER TABLE employees ADD COLUMN remote_work_status BOOLEAN;
ALTER TABLE employees ADD COLUMN preferred_language VARCHAR(20);
ALTER TABLE employees ADD COLUMN office_building VARCHAR(50);
ALTER TABLE employees ADD COLUMN workstation_id VARCHAR(50);
ALTER TABLE employees ADD COLUMN internal_rank INT;
ALTER TABLE employees ADD COLUMN vacation_days_accrued INT;
ALTER TABLE employees ADD COLUMN manager_id INT;
ALTER TABLE employees ADD COLUMN performance_rating FLOAT;
ALTER TABLE employees ADD COLUMN skill_set TEXT;
ALTER TABLE employees ADD COLUMN certifications TEXT;
ALTER TABLE employees ADD COLUMN birth_date DATE;
ALTER TABLE employees ADD COLUMN marital_status VARCHAR(20);
ALTER TABLE employees ADD COLUMN blood_type VARCHAR(5);
ALTER TABLE employees ADD COLUMN home_address TEXT;
ALTER TABLE employees ADD COLUMN postal_code VARCHAR(20);
ALTER TABLE employees ADD COLUMN passport_number VARCHAR(50);

ALTER TABLE departments ADD COLUMN regional_head_id INT;
ALTER TABLE departments ADD COLUMN secondary_location VARCHAR(100);
ALTER TABLE departments ADD COLUMN cost_center_id VARCHAR(50);
ALTER TABLE departments ADD COLUMN is_remote_friendly BOOLEAN;
ALTER TABLE departments ADD COLUMN external_audit_date DATE;
ALTER TABLE departments ADD COLUMN compliance_officer_name VARCHAR(100);
ALTER TABLE departments ADD COLUMN max_headcount INT;
ALTER TABLE departments ADD COLUMN operating_hours VARCHAR(100);
ALTER TABLE departments ADD COLUMN building_access_code VARCHAR(20);
ALTER TABLE departments ADD COLUMN support_email VARCHAR(255);

ALTER TABLE projects ADD COLUMN client_name VARCHAR(255);
ALTER TABLE projects ADD COLUMN contract_reference VARCHAR(100);
ALTER TABLE projects ADD COLUMN risk_score INT;
ALTER TABLE projects ADD COLUMN quality_assurance_passed BOOLEAN;
ALTER TABLE projects ADD COLUMN phase_identifier VARCHAR(50);
ALTER TABLE projects ADD COLUMN technology_stack TEXT;
ALTER TABLE projects ADD COLUMN documentation_url TEXT;
ALTER TABLE projects ADD COLUMN client_contact_name VARCHAR(100);
ALTER TABLE projects ADD COLUMN milestone_count INT;
ALTER TABLE projects ADD COLUMN priority_weight FLOAT;

ALTER TABLE project_tasks ADD COLUMN description TEXT;
ALTER TABLE project_tasks ADD COLUMN estimated_hours INT;
ALTER TABLE project_tasks ADD COLUMN actual_hours INT;
ALTER TABLE project_tasks ADD COLUMN dependency_task_id INT;
ALTER TABLE project_tasks ADD COLUMN blocker_status BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN last_updated_by INT;
ALTER TABLE project_tasks ADD COLUMN approval_needed BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN external_link TEXT;
ALTER TABLE project_tasks ADD COLUMN comment_thread TEXT;
ALTER TABLE project_tasks ADD COLUMN category_tag VARCHAR(50);

ALTER TABLE project_members ADD COLUMN joined_date DATE;
ALTER TABLE project_members ADD COLUMN departure_date DATE;
ALTER TABLE project_members ADD COLUMN project_access_level VARCHAR(20);
ALTER TABLE project_members ADD COLUMN is_primary_contact BOOLEAN;
ALTER TABLE project_members ADD COLUMN security_clearance_level INT;
ALTER TABLE project_members ADD COLUMN equipment_issued_ids TEXT;
ALTER TABLE project_members ADD COLUMN workspace_location VARCHAR(50);
ALTER TABLE project_members ADD COLUMN supervisor_id INT;
ALTER TABLE project_members ADD COLUMN internal_notes TEXT;
ALTER TABLE project_members ADD COLUMN key_card_number VARCHAR(50);