DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS data_analyst;

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER data_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE employees (
    employee_id INTEGER PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    hire_date DATE DEFAULT CURRENT_DATE,
    salary NUMERIC(12, 2),
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE departments (
    department_id INTEGER PRIMARY KEY,
    department_name VARCHAR(100),
    location VARCHAR(100),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(200),
    manager_id INTEGER,
    start_date DATE,
    end_date DATE,
    status VARCHAR(50),
    budget_allocated NUMERIC(15, 2),
    CONSTRAINT fk_manager FOREIGN KEY(manager_id) REFERENCES employees(employee_id)
);

CREATE TABLE project_members (
    member_id INTEGER PRIMARY KEY,
    project_id INTEGER,
    employee_id INTEGER,
    role VARCHAR(50),
    assigned_date DATE,
    CONSTRAINT fk_project FOREIGN KEY(project_id) REFERENCES projects(project_id),
    CONSTRAINT fk_employee FOREIGN KEY(employee_id) REFERENCES employees(employee_id)
);

CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER,
    task_name VARCHAR(255),
    priority INTEGER,
    deadline TIMESTAMP,
    is_completed BOOLEAN DEFAULT FALSE,
    estimated_hours INTEGER,
    CONSTRAINT fk_task_project FOREIGN KEY(project_id) REFERENCES projects(project_id)
);

INSERT INTO employees (employee_id, first_name, last_name, email, salary) VALUES (1, 'John', 'Doe', 'john.doe@corp.com', 75000);
INSERT INTO employees (employee_id, first_name, last_name, email, salary) VALUES (2, 'Jane', 'Smith', 'jane.smith@corp.com', 82000);
INSERT INTO departments (department_id, department_name, location, budget) VALUES (10, 'Engineering', 'New York', 500000);
INSERT INTO projects (project_id, project_name, manager_id, start_date, status, budget_allocated) VALUES (101, 'Alpha Migration', 1, '2023-01-01', 'Active', 100000);
INSERT INTO project_tasks (task_id, project_id, task_name, priority, estimated_hours) VALUES (1, 101, 'Setup DB', 1, 40);
INSERT INTO project_tasks (task_id, project_id, task_name, priority, estimated_hours) VALUES (2, 101, 'Write Schema', 2, 80);

GRANT SELECT, INSERT, UPDATE ON employees TO project_manager;
GRANT SELECT, INSERT, UPDATE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO project_manager;
GRANT SELECT ON employees TO data_analyst;
GRANT SELECT ON projects TO data_analyst;
GRANT SELECT ON project_tasks TO data_analyst;

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(100);
ALTER TABLE employees ADD COLUMN office_floor INTEGER;
ALTER TABLE employees ADD COLUMN access_level INTEGER DEFAULT 1;
ALTER TABLE projects ADD COLUMN progress_percentage INTEGER DEFAULT 0;
ALTER TABLE projects ADD COLUMN priority_level VARCHAR(20);
ALTER TABLE projects ADD COLUMN tags TEXT;
ALTER TABLE projects ADD COLUMN is_confidential BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN notes TEXT;
ALTER TABLE project_tasks ADD COLUMN assigned_to INTEGER;
ALTER TABLE project_tasks ADD COLUMN dependency_task_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN recurrence_interval VARCHAR(50);
ALTER TABLE departments ADD COLUMN regional_code VARCHAR(10);
ALTER TABLE departments ADD COLUMN department_head_id INTEGER;
ALTER TABLE departments ADD COLUMN has_remote_workers BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN core_focus VARCHAR(200);

-- Extending metadata
ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN suffix VARCHAR(10);
ALTER TABLE employees ADD COLUMN preferred_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN blood_type VARCHAR(5);
ALTER TABLE projects ADD COLUMN sponsor_name VARCHAR(200);
ALTER TABLE projects ADD COLUMN internal_code VARCHAR(50);
ALTER TABLE projects ADD COLUMN last_audit_date DATE;
ALTER TABLE projects ADD COLUMN compliance_standard VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN difficulty_score INTEGER;
ALTER TABLE project_tasks ADD COLUMN verification_required BOOLEAN DEFAULT TRUE;
ALTER TABLE project_tasks ADD COLUMN external_reference_id VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN quality_control_status VARCHAR(50);
ALTER TABLE departments ADD COLUMN floor_capacity INTEGER;
ALTER TABLE departments ADD COLUMN operating_hours VARCHAR(100);
ALTER TABLE departments ADD COLUMN sub_department_count INTEGER DEFAULT 0;
ALTER TABLE departments ADD COLUMN security_clearance_level INTEGER DEFAULT 0;

-- Additional Column Padding for complexity
ALTER TABLE employees ADD COLUMN visa_status VARCHAR(50);
ALTER TABLE employees ADD COLUMN is_contractor BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN termination_date DATE;
ALTER TABLE employees ADD COLUMN previous_employer VARCHAR(255);
ALTER TABLE projects ADD COLUMN phase_name VARCHAR(50);
ALTER TABLE projects ADD COLUMN risk_assessment_score INTEGER;
ALTER TABLE projects ADD COLUMN client_id INTEGER;
ALTER TABLE projects ADD COLUMN billing_cycle VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN retry_count INTEGER DEFAULT 0;
ALTER TABLE project_tasks ADD COLUMN error_log TEXT;
ALTER TABLE project_tasks ADD COLUMN automation_script_path TEXT;
ALTER TABLE project_tasks ADD COLUMN sprint_id INTEGER;
ALTER TABLE departments ADD COLUMN time_zone VARCHAR(50);
ALTER TABLE departments ADD COLUMN facility_manager_name VARCHAR(100);
ALTER TABLE departments ADD COLUMN is_international BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN language_primary VARCHAR(50)