DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_user;
DROP ROLE IF EXISTS developer_user;

CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    dept_name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    location VARCHAR(255),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    manager_name VARCHAR(255),
    cost_center_code VARCHAR(50),
    description TEXT
);

CREATE TABLE employees (
    emp_id INTEGER PRIMARY KEY,
    dept_id INTEGER,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    hire_date DATE,
    salary NUMERIC(12, 2),
    job_title VARCHAR(100),
    phone_number VARCHAR(20),
    status VARCHAR(50),
    address VARCHAR(255),
    city VARCHAR(100),
    zip_code VARCHAR(20),
    country VARCHAR(100),
    emergency_contact VARCHAR(255)
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(255),
    start_date DATE,
    end_date DATE,
    budget_allocated NUMERIC(15, 2),
    status VARCHAR(50),
    priority INTEGER,
    department_id INTEGER,
    project_manager_id INTEGER,
    completion_percentage INTEGER,
    is_billable BOOLEAN,
    client_name VARCHAR(255),
    contract_value NUMERIC(15, 2),
    technology_stack TEXT,
    notes TEXT
);

CREATE TABLE tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER,
    task_name VARCHAR(255),
    assigned_to INTEGER,
    due_date DATE,
    status VARCHAR(50),
    complexity_level INTEGER,
    hours_estimated INTEGER,
    hours_actual INTEGER,
    description TEXT,
    created_by VARCHAR(100),
    last_modified_by VARCHAR(100),
    priority_label VARCHAR(50),
    is_blocked BOOLEAN,
    dependency_task_id INTEGER
);

CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    project_id INTEGER,
    emp_id INTEGER,
    role VARCHAR(100),
    assigned_date DATE,
    allocation_percentage INTEGER,
    is_active BOOLEAN,
    comments TEXT,
    last_updated TIMESTAMP
);

CREATE ROLE manager_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE developer_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON departments TO manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON tasks TO manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_assignments TO manager_user;

GRANT SELECT, UPDATE ON tasks TO developer_user;
GRANT SELECT ON projects TO developer_user;
GRANT SELECT ON employees TO developer_user;

ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE departments ADD COLUMN region VARCHAR(50);
ALTER TABLE departments ADD COLUMN tier_level INTEGER;
ALTER TABLE departments ADD COLUMN security_clearance VARCHAR(50);
ALTER TABLE departments ADD COLUMN archive_flag BOOLEAN;
ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN suffix VARCHAR(10);
ALTER TABLE employees ADD COLUMN office_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN manager_id INTEGER;
ALTER TABLE employees ADD COLUMN termination_date DATE;
ALTER TABLE projects ADD COLUMN version_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN framework_used VARCHAR(100);
ALTER TABLE projects ADD COLUMN deployment_server VARCHAR(100);
ALTER TABLE projects ADD COLUMN git_repository_url VARCHAR(255);
ALTER TABLE projects ADD COLUMN ticketing_system_id VARCHAR(50);
ALTER TABLE tasks ADD COLUMN bug_report_link VARCHAR(255);
ALTER TABLE tasks ADD COLUMN qa_owner VARCHAR(100);
ALTER TABLE tasks ADD COLUMN resolution_code VARCHAR(20);
ALTER TABLE tasks ADD COLUMN retest_required BOOLEAN;
ALTER TABLE tasks ADD COLUMN deployment_environment VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN skill_set_utilized VARCHAR(255);
ALTER TABLE project_assignments ADD COLUMN billing_rate_multiplier NUMERIC(5, 2);
ALTER TABLE project_assignments ADD COLUMN manager_approval_status BOOLEAN;
ALTER TABLE project_assignments ADD COLUMN vacation_overlap_days INTEGER;
ALTER TABLE project_assignments ADD COLUMN performance_rating INTEGER;