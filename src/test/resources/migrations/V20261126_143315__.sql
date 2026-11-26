DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS office_locations;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS data_analyst;

CREATE TABLE office_locations (
    location_id INT PRIMARY KEY,
    office_name VARCHAR(100) NOT NULL,
    floor_number INT,
    building_code CHAR(5),
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE departments (
    dept_id INT PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    location_id INT REFERENCES office_locations(location_id),
    budget_code VARCHAR(50),
    manager_name VARCHAR(100),
    established_date DATE,
    department_category VARCHAR(50)
);

CREATE TABLE employees (
    emp_id INT PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(150) UNIQUE,
    hire_date DATE,
    salary NUMERIC(12, 2),
    dept_id INT REFERENCES departments(dept_id),
    job_title VARCHAR(100),
    status_code VARCHAR(10),
    security_clearance_level INT,
    emergency_contact_name VARCHAR(100),
    emergency_contact_phone VARCHAR(20)
);

CREATE TABLE tasks (
    task_id INT PRIMARY KEY,
    task_description TEXT,
    priority_level INT,
    due_date TIMESTAMP,
    assigned_by VARCHAR(100),
    completion_percentage INT,
    task_type VARCHAR(50),
    is_urgent BOOLEAN,
    estimated_hours INT,
    actual_hours INT,
    parent_task_id INT,
    review_cycle_count INT
);

CREATE TABLE project_assignments (
    assignment_id INT PRIMARY KEY,
    emp_id INT REFERENCES employees(emp_id),
    task_id INT REFERENCES tasks(task_id),
    assigned_date DATE,
    role_description TEXT,
    allocation_percentage NUMERIC(5, 2),
    is_primary BOOLEAN,
    project_phase VARCHAR(50),
    notes TEXT,
    last_modified TIMESTAMP
);

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER data_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON employees TO project_manager;
GRANT SELECT, INSERT, UPDATE ON departments TO project_manager;
GRANT SELECT, INSERT, UPDATE ON tasks TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO project_manager;
GRANT SELECT ON employees TO data_analyst;
GRANT SELECT ON tasks TO data_analyst;
GRANT SELECT ON project_assignments TO data_analyst;

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(50);
ALTER TABLE employees ADD COLUMN date_of_birth DATE;
ALTER TABLE employees ADD COLUMN home_address TEXT;
ALTER TABLE employees ADD COLUMN personal_email VARCHAR(150);
ALTER TABLE employees ADD COLUMN linkedin_profile VARCHAR(255);
ALTER TABLE employees ADD COLUMN skype_id VARCHAR(100);
ALTER TABLE employees ADD COLUMN alternate_phone VARCHAR(20);
ALTER TABLE employees ADD COLUMN blood_type VARCHAR(5);
ALTER TABLE employees ADD COLUMN uniform_size VARCHAR(10);
ALTER TABLE employees ADD COLUMN preferred_language VARCHAR(20);
ALTER TABLE departments ADD COLUMN internal_mail_code VARCHAR(20);
ALTER TABLE departments ADD COLUMN max_headcount INT;
ALTER TABLE departments ADD COLUMN cost_center_id VARCHAR(20);
ALTER TABLE departments ADD COLUMN is_remote_friendly BOOLEAN;
ALTER TABLE departments ADD COLUMN primary_software_stack TEXT;
ALTER TABLE departments ADD COLUMN quarterly_goal TEXT;
ALTER TABLE tasks ADD COLUMN severity_rating INT;
ALTER TABLE tasks ADD COLUMN resource_dependency_list TEXT;
ALTER TABLE tasks ADD COLUMN compliance_flag BOOLEAN;
ALTER TABLE tasks ADD COLUMN audit_trail_id VARCHAR(50);
ALTER TABLE tasks ADD COLUMN quality_score NUMERIC(4, 2);
ALTER TABLE tasks ADD COLUMN documentation_link VARCHAR(500);
ALTER TABLE tasks ADD COLUMN feedback_summary TEXT;
ALTER TABLE tasks ADD COLUMN risk_assessment_score INT;
ALTER TABLE project_assignments ADD COLUMN skill_tag_list TEXT;
ALTER TABLE project_assignments ADD COLUMN client_visibility_status VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN overtime_authorized BOOLEAN;
ALTER TABLE project_assignments ADD COLUMN resource_utility_index NUMERIC(6, 4);
ALTER TABLE project_assignments ADD COLUMN team_lead_id INT;
ALTER TABLE project_assignments ADD COLUMN target_milestone_id VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN weekly_reporting_day VARCHAR(20);
ALTER TABLE project_assignments ADD COLUMN peer_review_required BOOLEAN;
ALTER TABLE project_assignments ADD COLUMN shadow_user_id INT;
ALTER TABLE project_assignments ADD COLUMN remote_access_granted BOOLEAN;
ALTER TABLE office_locations ADD COLUMN latitude NUMERIC(10, 8);
ALTER TABLE office_locations ADD COLUMN longitude NUMERIC(11, 8);
ALTER TABLE office_locations ADD COLUMN timezone_offset VARCHAR(10);
ALTER TABLE office_locations ADD COLUMN internet_provider VARCHAR(100);
ALTER TABLE office_locations ADD COLUMN parking_capacity INT;
ALTER TABLE office_locations ADD COLUMN has_cafeteria BOOLEAN;
ALTER TABLE office_locations ADD COLUMN has_gym BOOLEAN;
ALTER TABLE office_locations ADD COLUMN security_level_label VARCHAR(50);
ALTER TABLE office_locations ADD COLUMN building_owner_name VARCHAR(150);
ALTER TABLE office_locations ADD COLUMN lease_expiration_date DATE;