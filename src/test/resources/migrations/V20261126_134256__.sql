DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS developer_role;
DROP ROLE IF EXISTS app_user;

CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    location VARCHAR(100),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    description TEXT,
    manager_name VARCHAR(100),
    is_active BOOLEAN DEFAULT TRUE,
    floor_number INTEGER
);

CREATE TABLE employees (
    emp_id INTEGER PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    hire_date DATE NOT NULL,
    salary INTEGER,
    dept_id INTEGER REFERENCES departments(dept_id),
    job_title VARCHAR(100),
    phone_number VARCHAR(20),
    birth_date DATE,
    address TEXT,
    emergency_contact VARCHAR(100),
    is_full_time BOOLEAN DEFAULT TRUE,
    performance_rating INTEGER,
    last_review_date DATE
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    name VARCHAR(150) NOT NULL,
    start_date DATE,
    end_date DATE,
    status VARCHAR(20),
    budget NUMERIC(15, 2),
    priority INTEGER,
    manager_id INTEGER REFERENCES employees(emp_id),
    category VARCHAR(50),
    client_name VARCHAR(100),
    is_internal BOOLEAN DEFAULT FALSE,
    project_code VARCHAR(20),
    description TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    total_hours_estimated INTEGER
);

CREATE TABLE project_members (
    member_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    emp_id INTEGER REFERENCES employees(emp_id),
    role VARCHAR(50),
    joined_date DATE,
    is_lead BOOLEAN DEFAULT FALSE,
    allocation_percentage INTEGER,
    notes TEXT,
    access_level VARCHAR(20)
);

CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title VARCHAR(200) NOT NULL,
    assigned_to INTEGER REFERENCES employees(emp_id),
    due_date DATE,
    status VARCHAR(20),
    priority VARCHAR(10),
    estimated_hours INTEGER,
    actual_hours INTEGER,
    description TEXT,
    is_billable BOOLEAN DEFAULT TRUE,
    dependency_id INTEGER,
    created_by VARCHAR(50),
    completed_at TIMESTAMP,
    complexity_score INTEGER
);

CREATE ROLE manager_role;
CREATE ROLE developer_role;
CREATE ROLE app_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO manager_role;
GRANT SELECT, INSERT, UPDATE ON employees TO manager_role;
GRANT SELECT, INSERT, UPDATE ON projects TO manager_role;
GRANT SELECT, INSERT, UPDATE ON project_members TO manager_role;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO manager_role;
GRANT SELECT ON departments TO developer_role;
GRANT SELECT ON employees TO developer_role;
GRANT SELECT, UPDATE ON project_tasks TO developer_role;
GRANT developer_role TO app_user;

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(50);
ALTER TABLE employees ADD COLUMN blood_type VARCHAR(5);
ALTER TABLE employees ADD COLUMN years_of_experience INTEGER;
ALTER TABLE employees ADD COLUMN certifications TEXT;
ALTER TABLE employees ADD COLUMN github_handle VARCHAR(100);
ALTER TABLE projects ADD COLUMN version_number VARCHAR(10);
ALTER TABLE projects ADD COLUMN deployment_environment VARCHAR(50);
ALTER TABLE projects ADD COLUMN repository_url VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN sprint_number INTEGER;
ALTER TABLE project_tasks ADD COLUMN error_log TEXT;
ALTER TABLE project_tasks ADD COLUMN reviewer_id INTEGER REFERENCES employees(emp_id);
ALTER TABLE departments ADD COLUMN tax_id VARCHAR(50);
ALTER TABLE departments ADD COLUMN division_code VARCHAR(10);
ALTER TABLE departments ADD COLUMN facility_manager VARCHAR(100);
ALTER TABLE departments ADD COLUMN regional_office VARCHAR(50);
ALTER TABLE departments ADD COLUMN annual_audit_date DATE;
ALTER TABLE project_members ADD COLUMN security_clearance VARCHAR(50);
ALTER TABLE project_members ADD COLUMN vacation_balance INTEGER;
ALTER TABLE project_members ADD COLUMN emergency_access_granted BOOLEAN DEFAULT FALSE;
ALTER TABLE project_members ADD COLUMN last_login_time TIMESTAMP;
ALTER TABLE project_members ADD COLUMN ip_address VARCHAR(45);