DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS work_logs;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS report_user;
DROP USER IF EXISTS manager_user;
CREATE TABLE departments (
    department_id INTEGER PRIMARY KEY,
    department_name VARCHAR(255) NOT NULL,
    location VARCHAR(255),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    description TEXT,
    head_of_department VARCHAR(100),
    is_active BOOLEAN DEFAULT TRUE,
    floor_number SMALLINT,
    internal_code VARCHAR(50) UNIQUE
);
CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    status VARCHAR(50),
    department_id INTEGER REFERENCES departments(department_id),
    priority INTEGER,
    manager_name VARCHAR(100),
    budget_allocated NUMERIC(15, 2),
    is_external BOOLEAN DEFAULT FALSE,
    project_category VARCHAR(100),
    notes TEXT
);
CREATE TABLE employees (
    employee_id INTEGER PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE,
    hire_date DATE,
    job_title VARCHAR(100),
    salary NUMERIC(12, 2),
    department_id INTEGER REFERENCES departments(department_id),
    manager_id INTEGER REFERENCES employees(employee_id),
    is_remote BOOLEAN DEFAULT FALSE,
    office_phone VARCHAR(20),
    emergency_contact VARCHAR(100),
    date_of_birth DATE
);
CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    role_in_project VARCHAR(100),
    assigned_date DATE,
    hours_allocated INTEGER,
    is_lead BOOLEAN DEFAULT FALSE,
    skills_required TEXT,
    performance_score INTEGER,
    commentary TEXT,
    review_date DATE,
    internal_tracking_id VARCHAR(50)
);
CREATE TABLE work_logs (
    log_id INTEGER PRIMARY KEY,
    employee_id INTEGER REFERENCES employees(employee_id),
    project_id INTEGER REFERENCES projects(project_id),
    work_date DATE,
    hours_worked NUMERIC(5, 2),
    task_description TEXT,
    submission_status VARCHAR(50),
    approved_by VARCHAR(100),
    is_overtime BOOLEAN DEFAULT FALSE,
    location_recorded VARCHAR(100),
    device_id VARCHAR(50),
    sync_time TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE USER report_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER manager_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT ON departments TO report_user;
GRANT SELECT ON projects TO report_user;
GRANT SELECT ON employees TO report_user;
GRANT SELECT ON project_assignments TO report_user;
GRANT SELECT ON work_logs TO report_user;
GRANT SELECT, INSERT, UPDATE ON departments TO manager_user;
GRANT SELECT, INSERT, UPDATE ON projects TO manager_user;
GRANT SELECT, INSERT, UPDATE ON employees TO manager_user;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO manager_user;
GRANT SELECT, INSERT, UPDATE ON work_logs TO manager_user;
ALTER TABLE departments ADD COLUMN IF NOT EXISTS audit_user VARCHAR(100);
ALTER TABLE departments ADD COLUMN IF NOT EXISTS audit_timestamp TIMESTAMP;
ALTER TABLE projects ADD COLUMN IF NOT EXISTS audit_user VARCHAR(100);
ALTER TABLE projects ADD COLUMN IF NOT EXISTS audit_timestamp TIMESTAMP;
ALTER TABLE employees ADD COLUMN IF NOT EXISTS audit_user VARCHAR(100);
ALTER TABLE employees ADD COLUMN IF NOT EXISTS audit_timestamp TIMESTAMP;
ALTER TABLE project_assignments ADD COLUMN IF NOT EXISTS audit_user VARCHAR(100);
ALTER TABLE project_assignments ADD COLUMN IF NOT EXISTS audit_timestamp TIMESTAMP;
ALTER TABLE work_logs ADD COLUMN IF NOT EXISTS audit_user VARCHAR(100);
ALTER TABLE work_logs ADD COLUMN IF NOT EXISTS audit_timestamp TIMESTAMP;
ALTER TABLE departments ADD COLUMN IF NOT EXISTS region VARCHAR(50);
ALTER TABLE departments ADD COLUMN IF NOT EXISTS division VARCHAR(50);
ALTER TABLE projects ADD COLUMN IF NOT EXISTS security_level INTEGER;
ALTER TABLE projects ADD COLUMN IF NOT EXISTS billing_code VARCHAR(20);
ALTER TABLE employees ADD COLUMN IF NOT EXISTS primary_language VARCHAR(50);
ALTER TABLE employees ADD COLUMN IF NOT EXISTS time_zone VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN IF NOT EXISTS complexity_level INTEGER;
ALTER TABLE project_assignments ADD COLUMN IF NOT EXISTS phase_name VARCHAR(50);
ALTER TABLE work_logs ADD COLUMN IF NOT EXISTS client_name VARCHAR(100);
ALTER TABLE work_logs ADD COLUMN IF NOT EXISTS work_type VARCHAR(50);
ALTER TABLE departments ALTER COLUMN department_name SET NOT NULL;
ALTER TABLE projects ALTER COLUMN project_name SET NOT NULL;
ALTER TABLE employees ALTER COLUMN first_name SET NOT NULL;
ALTER TABLE employees ALTER COLUMN last_name SET NOT NULL;
ALTER TABLE work_logs ALTER COLUMN work_date SET NOT NULL;
ALTER TABLE work_logs ALTER COLUMN hours_worked SET NOT NULL;
ALTER TABLE project_assignments ALTER COLUMN assigned_date SET NOT NULL;
ALTER TABLE departments ALTER COLUMN is_active SET DEFAULT TRUE;
ALTER TABLE projects ALTER COLUMN is_external SET DEFAULT FALSE;
ALTER TABLE employees ALTER COLUMN is_remote SET DEFAULT FALSE;
ALTER TABLE project_assignments ALTER COLUMN is_lead SET DEFAULT FALSE;
ALTER TABLE work_logs ALTER COLUMN is_overtime SET DEFAULT FALSE;
ALTER TABLE departments RENAME COLUMN department_name TO name;
ALTER TABLE projects RENAME COLUMN project_name TO name;
ALTER TABLE employees RENAME COLUMN first_name TO fname;
ALTER TABLE employees RENAME COLUMN last_name TO lname;
ALTER TABLE work_logs RENAME COLUMN task_description TO description;