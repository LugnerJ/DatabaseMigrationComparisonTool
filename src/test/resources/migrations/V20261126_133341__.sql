DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS project_files;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS data_analyst;

CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    dept_name VARCHAR(255) NOT NULL,
    location VARCHAR(255),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    emp_id INTEGER PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    dept_id INTEGER REFERENCES departments(dept_id),
    hire_date DATE,
    salary INTEGER,
    job_title VARCHAR(100)
);

CREATE TABLE projects (
    proj_id INTEGER PRIMARY KEY,
    proj_name VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    status VARCHAR(50),
    manager_id INTEGER REFERENCES employees(emp_id),
    priority INTEGER DEFAULT 1,
    budget_allocated INTEGER
);

CREATE TABLE project_members (
    member_id INTEGER PRIMARY KEY,
    proj_id INTEGER REFERENCES projects(proj_id),
    emp_id INTEGER REFERENCES employees(emp_id),
    role_description TEXT,
    assignment_date DATE
);

CREATE TABLE project_files (
    file_id INTEGER PRIMARY KEY,
    proj_id INTEGER REFERENCES projects(proj_id),
    file_name VARCHAR(500),
    file_size_kb INTEGER,
    upload_date TIMESTAMP
);

CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    proj_id INTEGER REFERENCES projects(proj_id),
    task_name VARCHAR(255),
    assigned_to INTEGER REFERENCES employees(emp_id),
    due_date DATE,
    is_completed BOOLEAN DEFAULT FALSE,
    description TEXT
);

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER data_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO project_manager;
GRANT SELECT, INSERT, UPDATE ON employees TO project_manager;
GRANT SELECT, INSERT, UPDATE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_members TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_files TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO project_manager;

GRANT SELECT ON departments TO data_analyst;
GRANT SELECT ON employees TO data_analyst;
GRANT SELECT ON projects TO data_analyst;
GRANT SELECT ON project_members TO data_analyst;
GRANT SELECT ON project_tasks TO data_analyst;

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN active_status BOOLEAN DEFAULT TRUE;
ALTER TABLE projects ADD COLUMN progress_percentage INTEGER DEFAULT 0;
ALTER TABLE projects ADD COLUMN category VARCHAR(100);
ALTER TABLE departments ADD COLUMN manager_emp_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN priority_level INTEGER DEFAULT 3;
ALTER TABLE project_tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE project_files ADD COLUMN file_type VARCHAR(50);
ALTER TABLE project_files ADD COLUMN storage_path VARCHAR(1000);
ALTER TABLE departments ADD COLUMN region VARCHAR(100);
ALTER TABLE projects ADD COLUMN security_level VARCHAR(50);
ALTER TABLE project_members ADD COLUMN hours_allocated INTEGER;
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(50);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE departments ADD COLUMN cost_center VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN completion_date TIMESTAMP;
ALTER TABLE project_files ADD COLUMN uploaded_by_emp_id INTEGER;
ALTER TABLE projects ADD COLUMN department_id INTEGER;
ALTER TABLE project_members ADD COLUMN internal_rate NUMERIC(10, 2);
ALTER TABLE employees ADD COLUMN home_address TEXT;
ALTER TABLE departments ADD COLUMN parent_dept_id INTEGER;
ALTER TABLE projects ADD COLUMN version_number INTEGER DEFAULT 1;
ALTER TABLE project_tasks ADD COLUMN dependency_task_id INTEGER;
ALTER TABLE project_files ADD COLUMN checksum_hash VARCHAR(255);
ALTER TABLE projects ADD COLUMN audit_trail TEXT;
ALTER TABLE employees ADD COLUMN bank_account VARCHAR(100);
ALTER TABLE departments ADD COLUMN overhead_rate NUMERIC(5, 2);
ALTER TABLE project_tasks ADD COLUMN complexity_score INTEGER;
ALTER TABLE project_members ADD COLUMN access_rights VARCHAR(50);
ALTER TABLE projects ADD COLUMN client_name VARCHAR(255);
ALTER TABLE employees ADD COLUMN certification_date DATE;
ALTER TABLE departments ADD COLUMN office_floor INTEGER;
ALTER TABLE project_tasks ADD COLUMN verification_status VARCHAR(50);
ALTER TABLE project_files ADD COLUMN compression_flag BOOLEAN;
ALTER TABLE projects ADD COLUMN template_id INTEGER;
ALTER TABLE project_members ADD COLUMN department_id INTEGER;
ALTER TABLE employees ADD COLUMN office_location VARCHAR(255);
ALTER TABLE departments ADD COLUMN fiscal_year_start DATE;
ALTER TABLE project_tasks ADD COLUMN workflow_stage VARCHAR(50);
ALTER TABLE project_files ADD COLUMN access_policy TEXT;
ALTER TABLE projects ADD COLUMN external_reference_id VARCHAR(255);
ALTER TABLE project_members ADD COLUMN supervisor_id INTEGER;
ALTER TABLE employees ADD COLUMN salary_grade VARCHAR(20);
ALTER TABLE departments ADD COLUMN department_head_email VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN recurring_flag BOOLEAN;
ALTER TABLE project_files ADD COLUMN encryption_standard VARCHAR(50);
ALTER TABLE projects ADD COLUMN risk_level VARCHAR(20);
ALTER TABLE project_members ADD COLUMN contract_type VARCHAR(50);
ALTER TABLE employees ADD COLUMN language_skill VARCHAR(100);
ALTER TABLE departments ADD COLUMN internal_phone_ext VARCHAR(20)