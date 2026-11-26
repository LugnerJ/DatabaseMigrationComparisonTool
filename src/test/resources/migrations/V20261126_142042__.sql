DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS department_employees;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS organization_metadata;
DROP TABLE IF EXISTS company_profiles;
DROP USER IF EXISTS service_admin;
DROP USER IF EXISTS data_analyst;

CREATE TABLE company_profiles (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    tax_identifier VARCHAR(50) UNIQUE NOT NULL,
    founded_date DATE,
    is_active BOOLEAN DEFAULT TRUE,
    hq_region VARCHAR(100),
    legal_entity_type VARCHAR(50)
);

CREATE TABLE organization_metadata (
    meta_key VARCHAR(100) PRIMARY KEY,
    meta_value TEXT,
    last_updated TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    environment_code VARCHAR(10)
);

CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    hire_date DATE NOT NULL,
    salary NUMERIC(12, 2),
    performance_rating INT,
    manager_id INT REFERENCES employees(employee_id)
);

CREATE TABLE departments (
    dept_id SERIAL PRIMARY KEY,
    dept_name VARCHAR(150) UNIQUE NOT NULL,
    location_city VARCHAR(100),
    budget_limit NUMERIC(15, 2),
    is_operating BOOLEAN
);

CREATE TABLE department_employees (
    assignment_id SERIAL PRIMARY KEY,
    employee_id INT REFERENCES employees(employee_id),
    dept_id INT REFERENCES departments(dept_id),
    start_date DATE,
    role_description TEXT
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    title VARCHAR(200) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    priority_level INT,
    assigned_dept_id INT REFERENCES departments(dept_id)
);

CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    employee_id INT REFERENCES employees(employee_id),
    allocation_percentage INT,
    role_type VARCHAR(50)
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    task_name VARCHAR(255),
    due_date TIMESTAMP,
    is_completed BOOLEAN DEFAULT FALSE,
    estimated_hours INT,
    actual_hours INT,
    complexity_score INT
);

CREATE USER service_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER data_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON company_profiles TO service_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON organization_metadata TO service_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO service_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON departments TO service_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON department_employees TO service_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO service_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_members TO service_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO service_admin;

GRANT SELECT ON company_profiles TO data_analyst;
GRANT SELECT ON organization_metadata TO data_analyst;
GRANT SELECT ON employees TO data_analyst;
GRANT SELECT ON departments TO data_analyst;
GRANT SELECT ON department_employees TO data_analyst;
GRANT SELECT ON projects TO data_analyst;
GRANT SELECT ON project_members TO data_analyst;
GRANT SELECT ON project_tasks TO data_analyst;

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN office_phone VARCHAR(20);
ALTER TABLE employees ADD COLUMN remote_work_eligibility BOOLEAN;
ALTER TABLE employees ADD COLUMN blood_type VARCHAR(5);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE departments ADD COLUMN parent_dept_id INT;
ALTER TABLE departments ADD COLUMN head_employee_id INT;
ALTER TABLE departments ADD COLUMN mission_statement TEXT;
ALTER TABLE departments ADD COLUMN building_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN funding_source VARCHAR(100);
ALTER TABLE projects ADD COLUMN kpi_goal NUMERIC(10, 2);
ALTER TABLE projects ADD COLUMN external_reference_id VARCHAR(50);
ALTER TABLE projects ADD COLUMN risk_assessment_score INT;
ALTER TABLE projects ADD COLUMN compliance_flag BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN priority_label VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN assigned_manager_id INT;
ALTER TABLE project_tasks ADD COLUMN dependency_task_id INT;
ALTER TABLE project_tasks ADD COLUMN milestone_marker BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN feedback_notes TEXT;
ALTER TABLE organization_metadata ADD COLUMN category VARCHAR(50);
ALTER TABLE organization_metadata ADD COLUMN version_number INT;
ALTER TABLE organization_metadata ADD COLUMN created_by_user VARCHAR(50);
ALTER TABLE organization_metadata ADD COLUMN encryption_enabled BOOLEAN;
ALTER TABLE organization_metadata ADD COLUMN retention_days INT;
ALTER TABLE company_profiles ADD COLUMN website_url VARCHAR(500);
ALTER TABLE company_profiles ADD COLUMN fiscal_year_end INT;
ALTER TABLE company_profiles ADD COLUMN primary_industry VARCHAR(100);
ALTER TABLE company_profiles ADD COLUMN total_employee_count INT;
ALTER TABLE company_profiles ADD COLUMN registration_country VARCHAR(50)