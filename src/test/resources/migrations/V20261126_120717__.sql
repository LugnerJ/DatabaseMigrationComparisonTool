DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_user;
DROP ROLE IF EXISTS analyst_user;

CREATE TABLE departments (
    department_id INTEGER PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    location VARCHAR(255),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    manager_name VARCHAR(255),
    is_active BOOLEAN DEFAULT TRUE,
    office_code INTEGER,
    floor_level INTEGER
);

CREATE TABLE employees (
    employee_id INTEGER PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    department_id INTEGER REFERENCES departments(department_id),
    hire_date DATE,
    salary NUMERIC(12, 2),
    is_full_time BOOLEAN DEFAULT TRUE,
    job_title VARCHAR(100),
    reports_to_id INTEGER,
    phone_number VARCHAR(50),
    address_line1 VARCHAR(255),
    city VARCHAR(100),
    postal_code VARCHAR(20)
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    budget_allocated NUMERIC(15, 2),
    department_id INTEGER REFERENCES departments(department_id),
    status VARCHAR(50),
    priority_level INTEGER,
    manager_id INTEGER REFERENCES employees(employee_id),
    description TEXT,
    milestone_count INTEGER,
    client_name VARCHAR(255),
    is_internal BOOLEAN DEFAULT FALSE
);

CREATE TABLE tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_name VARCHAR(255) NOT NULL,
    assigned_to INTEGER REFERENCES employees(employee_id),
    due_date TIMESTAMP,
    priority VARCHAR(20),
    complexity_score INTEGER,
    is_completed BOOLEAN DEFAULT FALSE,
    estimated_hours NUMERIC(5, 2),
    actual_hours NUMERIC(5, 2),
    task_notes TEXT,
    created_by VARCHAR(100),
    dependency_task_id INTEGER
);

CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    role_description VARCHAR(255),
    allocation_percentage NUMERIC(5, 2),
    start_date DATE,
    end_date DATE,
    is_primary BOOLEAN DEFAULT TRUE,
    supervisor_id INTEGER,
    assignment_type VARCHAR(50),
    comments TEXT
);

CREATE USER manager_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER analyst_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON departments TO manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON tasks TO manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_assignments TO manager_user;

GRANT SELECT ON departments TO analyst_user;
GRANT SELECT ON employees TO analyst_user;
GRANT SELECT ON projects TO analyst_user;
GRANT SELECT ON tasks TO analyst_user;
GRANT SELECT ON project_assignments TO analyst_user;

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE employees ADD COLUMN profile_picture_url VARCHAR(500);
ALTER TABLE employees ADD COLUMN employee_status VARCHAR(50);
ALTER TABLE employees ADD COLUMN last_login_time TIMESTAMP;
ALTER TABLE employees ADD COLUMN password_hash VARCHAR(512);
ALTER TABLE employees ADD COLUMN tax_id VARCHAR(50);
ALTER TABLE employees ADD COLUMN preferred_language VARCHAR(20);
ALTER TABLE employees ADD COLUMN seniority_level INTEGER;
ALTER TABLE employees ADD COLUMN remote_work_eligible BOOLEAN;

ALTER TABLE projects ADD COLUMN region_code VARCHAR(10);
ALTER TABLE projects ADD COLUMN risk_rating INTEGER;
ALTER TABLE projects ADD COLUMN compliance_flag BOOLEAN;
ALTER TABLE projects ADD COLUMN contract_number VARCHAR(100);
ALTER TABLE projects ADD COLUMN vendor_contact VARCHAR(255);
ALTER TABLE projects ADD COLUMN hardware_requirements TEXT;
ALTER TABLE projects ADD COLUMN software_requirements TEXT;
ALTER TABLE projects ADD COLUMN testing_phase_duration INTEGER;
ALTER TABLE projects ADD COLUMN maintenance_cycle_months INTEGER;
ALTER TABLE projects ADD COLUMN launch_date DATE;

ALTER TABLE tasks ADD COLUMN feedback_score INTEGER;
ALTER TABLE tasks ADD COLUMN reviewer_id INTEGER;
ALTER TABLE tasks ADD COLUMN sub_task_count INTEGER;
ALTER TABLE tasks ADD COLUMN blocked_reason TEXT;
ALTER TABLE tasks ADD COLUMN is_high_priority BOOLEAN;
ALTER TABLE tasks ADD COLUMN reference_link VARCHAR(500);
ALTER TABLE tasks ADD COLUMN tag_category VARCHAR(100);
ALTER TABLE tasks ADD COLUMN documentation_url VARCHAR(500);
ALTER TABLE tasks ADD COLUMN audit_timestamp TIMESTAMP;
ALTER TABLE tasks ADD COLUMN internal_review_required BOOLEAN;

ALTER TABLE departments ADD COLUMN department_head_id INTEGER;
ALTER TABLE departments ADD COLUMN division_name VARCHAR(255);
ALTER TABLE departments ADD COLUMN facility_id INTEGER;
ALTER TABLE departments ADD COLUMN access_level_required INTEGER;
ALTER TABLE departments ADD COLUMN budget_currency VARCHAR(10);
ALTER TABLE departments ADD COLUMN cost_center_code VARCHAR(50);
ALTER TABLE departments ADD COLUMN report_grouping VARCHAR(100);
ALTER TABLE departments ADD COLUMN performance_target_score INTEGER;
ALTER TABLE departments ADD COLUMN region_office_name VARCHAR(255);
ALTER TABLE departments ADD COLUMN safety_rating_level INTEGER;

ALTER TABLE project_assignments ADD COLUMN billable_rate NUMERIC(12, 2);
ALTER TABLE project_assignments ADD COLUMN overtime_eligible BOOLEAN;
ALTER TABLE project_assignments ADD COLUMN skill_set_utilized TEXT;
ALTER TABLE project_assignments ADD COLUMN performance_rating INTEGER;
ALTER TABLE project_assignments ADD COLUMN certification_required VARCHAR(255);
ALTER TABLE project_assignments ADD COLUMN training_status VARCHAR(100);
ALTER TABLE project_assignments ADD COLUMN manager_feedback TEXT;
ALTER TABLE project_assignments ADD COLUMN peer_review_score INTEGER;
ALTER TABLE project_assignments ADD COLUMN project_clearance_level INTEGER;
ALTER TABLE project_assignments ADD COLUMN remote_access_granted BOOLEAN;