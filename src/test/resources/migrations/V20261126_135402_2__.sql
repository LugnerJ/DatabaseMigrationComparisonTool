DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS company_metadata;
DROP ROLE IF EXISTS manager_user;
DROP ROLE IF EXISTS staff_user;

CREATE TABLE company_metadata (
    id SERIAL PRIMARY KEY,
    key_name VARCHAR(255) NOT NULL,
    key_value TEXT,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    hire_date DATE NOT NULL,
    salary INTEGER,
    active BOOLEAN DEFAULT TRUE
);

CREATE TABLE departments (
    dept_id SERIAL PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    location VARCHAR(100),
    head_employee_id INTEGER REFERENCES employees(employee_id)
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    budget INTEGER,
    start_date DATE,
    end_date DATE,
    dept_id INTEGER REFERENCES departments(dept_id)
);

CREATE TABLE project_members (
    membership_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    role_title VARCHAR(50)
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_name VARCHAR(255) NOT NULL,
    status VARCHAR(50),
    assigned_to INTEGER REFERENCES employees(employee_id),
    due_date DATE
);

CREATE ROLE manager_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE staff_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON employees TO manager_user;
GRANT SELECT, INSERT, UPDATE ON departments TO manager_user;
GRANT SELECT, INSERT, UPDATE ON projects TO manager_user;
GRANT SELECT, INSERT, UPDATE ON project_members TO manager_user;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO manager_user;

GRANT SELECT ON employees TO staff_user;
GRANT SELECT ON departments TO staff_user;
GRANT SELECT ON projects TO staff_user;
GRANT SELECT ON project_members TO staff_user;
GRANT SELECT ON project_tasks TO staff_user;

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE employees ADD COLUMN office_phone VARCHAR(50);
ALTER TABLE employees ADD COLUMN department_id INTEGER;
ALTER TABLE employees ADD COLUMN job_grade INTEGER;
ALTER TABLE employees ADD COLUMN performance_rating INTEGER;
ALTER TABLE employees ADD COLUMN supervisor_id INTEGER;
ALTER TABLE employees ADD COLUMN building_access_code VARCHAR(20);
ALTER TABLE employees ADD COLUMN home_address TEXT;
ALTER TABLE employees ADD COLUMN city VARCHAR(100);
ALTER TABLE employees ADD COLUMN state VARCHAR(50);
ALTER TABLE employees ADD COLUMN zip_code VARCHAR(20);

ALTER TABLE projects ADD COLUMN priority_level INTEGER;
ALTER TABLE projects ADD COLUMN client_name VARCHAR(255);
ALTER TABLE projects ADD COLUMN contractual_terms TEXT;
ALTER TABLE projects ADD COLUMN internal_code VARCHAR(50);
ALTER TABLE projects ADD COLUMN risk_assessment_score INTEGER;
ALTER TABLE projects ADD COLUMN documentation_url TEXT;
ALTER TABLE projects ADD COLUMN sponsor_id INTEGER;
ALTER TABLE projects ADD COLUMN phase VARCHAR(50);
ALTER TABLE projects ADD COLUMN billable_status BOOLEAN;
ALTER TABLE projects ADD COLUMN financial_account_code VARCHAR(50);

ALTER TABLE project_tasks ADD COLUMN description TEXT;
ALTER TABLE project_tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE project_tasks ADD COLUMN actual_hours INTEGER;
ALTER TABLE project_tasks ADD COLUMN dependency_task_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN blocker_reason TEXT;
ALTER TABLE project_tasks ADD COLUMN milestone_flag BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN quality_score INTEGER;
ALTER TABLE project_tasks ADD COLUMN review_required BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN created_by_user VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN last_modified_by VARCHAR(100);

ALTER TABLE company_metadata ADD COLUMN category VARCHAR(100);
ALTER TABLE company_metadata ADD COLUMN is_active BOOLEAN;
ALTER TABLE company_metadata ADD COLUMN version_number INTEGER;
ALTER TABLE company_metadata ADD COLUMN owner_dept_id INTEGER;
ALTER TABLE company_metadata ADD COLUMN description TEXT;
ALTER TABLE company_metadata ADD COLUMN secure_flag BOOLEAN;
ALTER TABLE company_metadata ADD COLUMN external_reference_id VARCHAR(100);
ALTER TABLE company_metadata ADD COLUMN audit_trail_id VARCHAR(100);
ALTER TABLE company_metadata ADD COLUMN maintenance_date DATE;
ALTER TABLE company_metadata ADD COLUMN compliance_level VARCHAR(50)