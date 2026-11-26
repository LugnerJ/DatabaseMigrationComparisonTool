DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_user;
DROP ROLE IF EXISTS developer_user;

CREATE TABLE departments (
    department_id INTEGER PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    location VARCHAR(255),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    description TEXT,
    head_of_department VARCHAR(100),
    established_date DATE
);

CREATE TABLE employees (
    employee_id INTEGER PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    hire_date DATE,
    department_id INTEGER REFERENCES departments(department_id),
    salary INTEGER,
    job_title VARCHAR(100),
    phone_number VARCHAR(20),
    is_remote BOOLEAN DEFAULT FALSE,
    emergency_contact VARCHAR(255),
    date_of_birth DATE,
    last_login TIMESTAMP
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    status VARCHAR(50),
    budget INTEGER,
    priority VARCHAR(20),
    manager_id INTEGER REFERENCES employees(employee_id),
    description TEXT,
    deadline DATE,
    is_billable BOOLEAN DEFAULT TRUE,
    client_name VARCHAR(255),
    tag_list VARCHAR(500)
);

CREATE TABLE tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title VARCHAR(255) NOT NULL,
    assigned_to INTEGER REFERENCES employees(employee_id),
    due_date TIMESTAMP,
    status VARCHAR(50),
    priority INTEGER,
    complexity_level INTEGER,
    estimated_hours INTEGER,
    actual_hours INTEGER,
    notes TEXT,
    created_by VARCHAR(100),
    is_milestone BOOLEAN DEFAULT FALSE,
    dependency_task_id INTEGER
);

CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    role_name VARCHAR(100),
    assigned_date DATE DEFAULT CURRENT_DATE,
    allocation_percentage INTEGER,
    is_lead BOOLEAN DEFAULT FALSE,
    notes TEXT,
    work_capacity_level VARCHAR(50),
    supervisor_review VARCHAR(255),
    skill_level_required INTEGER,
    approval_status VARCHAR(50)
);

CREATE ROLE manager_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE developer_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO manager_user;
GRANT SELECT, INSERT, UPDATE ON employees TO manager_user;
GRANT SELECT, INSERT, UPDATE ON projects TO manager_user;
GRANT SELECT, INSERT, UPDATE ON tasks TO manager_user;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO manager_user;

GRANT SELECT ON departments TO developer_user;
GRANT SELECT ON employees TO developer_user;
GRANT SELECT ON projects TO developer_user;
GRANT SELECT, UPDATE(status, notes, actual_hours) ON tasks TO developer_user;

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN blood_type VARCHAR(5);
ALTER TABLE employees ADD COLUMN office_building_code VARCHAR(10);
ALTER TABLE employees ADD COLUMN access_badge_id VARCHAR(50);
ALTER TABLE employees ADD COLUMN preferred_language VARCHAR(50);
ALTER TABLE projects ADD COLUMN version_number INTEGER DEFAULT 1;
ALTER TABLE projects ADD COLUMN compliance_category VARCHAR(100);
ALTER TABLE projects ADD COLUMN encryption_standard VARCHAR(50);
ALTER TABLE projects ADD COLUMN audit_trail_enabled BOOLEAN DEFAULT TRUE;
ALTER TABLE projects ADD COLUMN regulatory_body_code VARCHAR(50);
ALTER TABLE tasks ADD COLUMN quality_score INTEGER;
ALTER TABLE tasks ADD COLUMN reviewer_id INTEGER;
ALTER TABLE tasks ADD COLUMN verification_code VARCHAR(100);
ALTER TABLE tasks ADD COLUMN re_work_count INTEGER DEFAULT 0;
ALTER TABLE tasks ADD COLUMN technical_debt_index INTEGER;
ALTER TABLE project_assignments ADD COLUMN contract_id VARCHAR(100);
ALTER TABLE project_assignments ADD COLUMN hourly_rate_override INTEGER;
ALTER TABLE project_assignments ADD COLUMN resource_group_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN override_flag BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN history_log_reference VARCHAR(255);
ALTER TABLE departments ADD COLUMN regional_code VARCHAR(10);
ALTER TABLE departments ADD COLUMN parent_department_id INTEGER;
ALTER TABLE departments ADD COLUMN cost_center_code VARCHAR(50);
ALTER TABLE departments ADD COLUMN accounting_unit VARCHAR(50);
ALTER TABLE departments ADD COLUMN functional_area VARCHAR(100)