DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS company_meta;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS auditor_user;

CREATE TABLE company_meta (
    meta_id INTEGER PRIMARY KEY,
    company_name VARCHAR(255),
    established_year INTEGER,
    tax_id VARCHAR(50),
    registration_number VARCHAR(50),
    is_active BOOLEAN DEFAULT TRUE,
    website_url VARCHAR(255),
    headquarters_address TEXT,
    industry_sector VARCHAR(100),
    last_audit_date TIMESTAMP
);

CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email_address VARCHAR(255) UNIQUE NOT NULL,
    date_of_joining DATE NOT NULL,
    salary_grade INTEGER,
    job_title VARCHAR(100),
    manager_id INTEGER,
    is_remote BOOLEAN DEFAULT FALSE,
    office_location VARCHAR(100),
    contact_phone VARCHAR(20),
    emergency_contact_name VARCHAR(100),
    emergency_contact_phone VARCHAR(20),
    bank_account_iban VARCHAR(34),
    skill_set TEXT,
    languages_spoken TEXT
);

CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    department_name VARCHAR(100) NOT NULL,
    department_code VARCHAR(10) UNIQUE,
    budget_allocated NUMERIC(15, 2),
    head_of_department_id INTEGER REFERENCES employees(employee_id),
    physical_location_room VARCHAR(50),
    is_internal BOOLEAN DEFAULT TRUE,
    operational_hours_start TIME,
    operational_hours_end TIME,
    email_alias VARCHAR(255),
    floor_number INTEGER
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_title VARCHAR(200) NOT NULL,
    project_description TEXT,
    start_date DATE,
    end_date DATE,
    department_id INTEGER REFERENCES departments(department_id),
    project_priority VARCHAR(20),
    project_status VARCHAR(20),
    estimated_cost NUMERIC(15, 2),
    actual_cost NUMERIC(15, 2),
    client_name VARCHAR(255),
    is_confidential BOOLEAN DEFAULT FALSE,
    external_reference_id VARCHAR(100)
);

CREATE TABLE project_members (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    role_assigned VARCHAR(100),
    allocation_percentage INTEGER,
    start_assignment DATE,
    end_assignment DATE,
    is_active BOOLEAN DEFAULT TRUE,
    manager_approval_date TIMESTAMP,
    comments TEXT
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_name VARCHAR(255) NOT NULL,
    assigned_to_employee_id INTEGER REFERENCES employees(employee_id),
    due_date DATE,
    task_priority INTEGER,
    completion_percentage INTEGER,
    is_blocked BOOLEAN DEFAULT FALSE,
    blocking_task_id INTEGER,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    task_details TEXT,
    estimated_hours NUMERIC(10, 2),
    actual_hours NUMERIC(10, 2)
);

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER auditor_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_members TO project_manager;
GRANT SELECT ON employees TO project_manager;
GRANT SELECT ON departments TO project_manager;

GRANT SELECT ON company_meta TO auditor_user;
GRANT SELECT ON projects TO auditor_user;
GRANT SELECT ON employees TO auditor_user;
GRANT SELECT ON project_tasks TO auditor_user;

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN date_of_birth DATE;
ALTER TABLE employees ADD COLUMN national_id VARCHAR(50);
ALTER TABLE employees ADD COLUMN blood_type VARCHAR(5);
ALTER TABLE employees ADD COLUMN marital_status VARCHAR(20);
ALTER TABLE employees ADD COLUMN highest_education VARCHAR(100);
ALTER TABLE employees ADD COLUMN preferred_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN internal_messenger_id VARCHAR(100);
ALTER TABLE employees ADD COLUMN time_zone VARCHAR(50);
ALTER TABLE employees ADD COLUMN profile_picture_path TEXT;

ALTER TABLE projects ADD COLUMN version_number INTEGER DEFAULT 1;
ALTER TABLE projects ADD COLUMN category VARCHAR(50);
ALTER TABLE projects ADD COLUMN methodology VARCHAR(50);
ALTER TABLE projects ADD COLUMN security_level INTEGER;
ALTER TABLE projects ADD COLUMN reporting_frequency VARCHAR(20);
ALTER TABLE projects ADD COLUMN vendor_name VARCHAR(255);
ALTER TABLE projects ADD COLUMN contract_id VARCHAR(100);
ALTER TABLE projects ADD COLUMN is_taxable BOOLEAN DEFAULT TRUE;
ALTER TABLE projects ADD COLUMN compliance_standard VARCHAR(100);
ALTER TABLE projects ADD COLUMN archival_status VARCHAR(20);

ALTER TABLE project_tasks ADD COLUMN sprint_name VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN severity_level VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN resolution_notes TEXT;
ALTER TABLE project_tasks ADD COLUMN is_billable BOOLEAN DEFAULT TRUE;
ALTER TABLE project_tasks ADD COLUMN complexity_score INTEGER;
ALTER TABLE project_tasks ADD COLUMN review_status VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN reviewer_employee_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN tag_list TEXT;
ALTER TABLE project_tasks ADD COLUMN dependency_type VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN meeting_id VARCHAR(100);