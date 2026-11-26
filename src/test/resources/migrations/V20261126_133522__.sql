DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS developer_user;

CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    dept_name VARCHAR(255) NOT NULL,
    dept_code VARCHAR(10) UNIQUE,
    location_city VARCHAR(100),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    manager_name TEXT,
    office_floor INTEGER
);

CREATE TABLE employees (
    emp_id INTEGER PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    hire_date DATE,
    salary NUMERIC(12, 2),
    dept_id INTEGER REFERENCES departments(dept_id),
    job_title VARCHAR(100),
    phone_number VARCHAR(20),
    address_line1 TEXT,
    postal_code VARCHAR(20),
    country VARCHAR(50),
    is_manager BOOLEAN DEFAULT FALSE,
    years_of_experience INTEGER
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    budget_allocated NUMERIC(15, 2),
    status VARCHAR(50),
    priority_level INTEGER,
    client_name VARCHAR(255),
    project_lead_id INTEGER REFERENCES employees(emp_id),
    department_id INTEGER REFERENCES departments(dept_id),
    is_internal BOOLEAN,
    notes TEXT
);

CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_description TEXT,
    assigned_to_id INTEGER REFERENCES employees(emp_id),
    estimated_hours NUMERIC(8, 2),
    actual_hours NUMERIC(8, 2),
    is_completed BOOLEAN DEFAULT FALSE,
    due_date DATE,
    priority_score INTEGER,
    complexity_level VARCHAR(20),
    category VARCHAR(50),
    is_billable BOOLEAN DEFAULT TRUE
);

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER developer_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON departments TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO project_manager;

GRANT SELECT ON departments TO developer_user;
GRANT SELECT ON employees TO developer_user;
GRANT SELECT ON projects TO developer_user;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO developer_user;

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN date_of_birth DATE;
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE employees ADD COLUMN social_security_num VARCHAR(20);
ALTER TABLE employees ADD COLUMN bank_account_num VARCHAR(50);
ALTER TABLE employees ADD COLUMN skill_set TEXT;
ALTER TABLE employees ADD COLUMN preferred_language VARCHAR(50);
ALTER TABLE employees ADD COLUMN work_email VARCHAR(255);
ALTER TABLE employees ADD COLUMN office_building VARCHAR(50);
ALTER TABLE employees ADD COLUMN parking_spot_id VARCHAR(20);

ALTER TABLE projects ADD COLUMN version_number INTEGER;
ALTER TABLE projects ADD COLUMN git_repository_url TEXT;
ALTER TABLE projects ADD COLUMN staging_server_ip VARCHAR(50);
ALTER TABLE projects ADD COLUMN production_server_ip VARCHAR(50);
ALTER TABLE projects ADD COLUMN documentation_link TEXT;
ALTER TABLE projects ADD COLUMN jira_ticket_prefix VARCHAR(10);
ALTER TABLE projects ADD COLUMN kpi_target_percentage NUMERIC(5, 2);
ALTER TABLE projects ADD COLUMN compliance_standard VARCHAR(100);
ALTER TABLE projects ADD COLUMN audit_required BOOLEAN;
ALTER TABLE projects ADD COLUMN risk_assessment_score INTEGER;

ALTER TABLE project_tasks ADD COLUMN sprint_number INTEGER;
ALTER TABLE project_tasks ADD COLUMN block_reason TEXT;
ALTER TABLE project_tasks ADD COLUMN is_high_priority BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN tags VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN last_modified_by VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN sub_task_count INTEGER;
ALTER TABLE project_tasks ADD COLUMN dependency_task_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN quality_assurance_passed BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN testing_environment VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN deployment_gate_id VARCHAR(50);

ALTER TABLE departments ADD COLUMN division_name VARCHAR(100);
ALTER TABLE departments ADD COLUMN hq_phone VARCHAR(20);
ALTER TABLE departments ADD COLUMN is_remote_friendly BOOLEAN;
ALTER TABLE departments ADD COLUMN total_headcount INTEGER;
ALTER TABLE departments ADD COLUMN cost_center_id VARCHAR(50);
ALTER TABLE departments ADD COLUMN time_zone VARCHAR(50);
ALTER TABLE departments ADD COLUMN internal_wiki_url TEXT;
ALTER TABLE departments ADD COLUMN vendor_contact_email VARCHAR(255);
ALTER TABLE departments ADD COLUMN security_clearance_level VARCHAR(20);
ALTER TABLE departments ADD COLUMN annual_audit_date DATE;