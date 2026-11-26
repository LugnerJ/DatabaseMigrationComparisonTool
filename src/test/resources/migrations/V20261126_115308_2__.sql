DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employee_details;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS application_user;
DROP USER IF EXISTS reporting_user;
CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    dept_name VARCHAR(255) NOT NULL,
    location VARCHAR(255),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    manager_name VARCHAR(255),
    is_active BOOLEAN DEFAULT TRUE,
    office_code VARCHAR(50),
    headcount_limit INTEGER
);
CREATE TABLE employees (
    emp_id INTEGER PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    dept_id INTEGER REFERENCES departments(dept_id),
    hire_date DATE DEFAULT CURRENT_DATE,
    salary NUMERIC(12, 2),
    job_title VARCHAR(100),
    phone_number VARCHAR(20),
    reports_to INTEGER
);
CREATE TABLE employee_details (
    detail_id SERIAL PRIMARY KEY,
    emp_id INTEGER REFERENCES employees(emp_id),
    bio TEXT,
    skills TEXT[],
    emergency_contact VARCHAR(255),
    address_line1 VARCHAR(255),
    city VARCHAR(100),
    zip_code VARCHAR(20),
    date_of_birth DATE,
    years_of_experience INTEGER
);
CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    priority VARCHAR(20),
    budget_allocated NUMERIC(15, 2),
    status VARCHAR(50),
    client_name VARCHAR(255),
    lead_developer_id INTEGER REFERENCES employees(emp_id),
    project_category VARCHAR(100)
);
CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_description TEXT,
    due_date DATE,
    estimated_hours INTEGER,
    actual_hours INTEGER,
    task_status VARCHAR(50),
    complexity_level INTEGER,
    reviewer_notes TEXT,
    is_milestone BOOLEAN DEFAULT FALSE
);
CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    emp_id INTEGER REFERENCES employees(emp_id),
    task_id INTEGER REFERENCES project_tasks(task_id),
    assignment_date DATE DEFAULT CURRENT_DATE,
    role_description VARCHAR(255),
    percentage_allocation INTEGER,
    is_primary_assignment BOOLEAN DEFAULT TRUE,
    supervisor_approval BOOLEAN DEFAULT FALSE,
    comments TEXT,
    last_modified TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE USER application_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER reporting_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE, DELETE ON departments TO application_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO application_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON employee_details TO application_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO application_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO application_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_assignments TO application_user;
GRANT SELECT ON departments TO reporting_user;
GRANT SELECT ON employees TO reporting_user;
GRANT SELECT ON employee_details TO reporting_user;
GRANT SELECT ON projects TO reporting_user;
GRANT SELECT ON project_tasks TO reporting_user;
GRANT SELECT ON project_assignments TO reporting_user;
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE departments ADD COLUMN region VARCHAR(100);
ALTER TABLE departments ADD COLUMN audit_date TIMESTAMP;
ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN preferred_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN termination_date DATE;
ALTER TABLE employees ADD COLUMN badge_number VARCHAR(50);
ALTER TABLE employees ADD COLUMN clearance_level INTEGER;
ALTER TABLE projects ADD COLUMN version_number INTEGER;
ALTER TABLE projects ADD COLUMN project_domain VARCHAR(100);
ALTER TABLE projects ADD COLUMN archive_flag BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN dependency_task_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN effort_variance NUMERIC(10, 2);
ALTER TABLE project_tasks ADD COLUMN verification_code VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN phase_id VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN override_flag BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN resource_type VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN hourly_rate_override NUMERIC(12, 2);
ALTER TABLE project_assignments ADD COLUMN security_clearance_required BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN time_zone_offset INTERVAL;
ALTER TABLE employee_details ADD COLUMN preferred_language VARCHAR(50);
ALTER TABLE employee_details ADD COLUMN medical_notes_flag BOOLEAN DEFAULT FALSE;
ALTER TABLE employee_details ADD COLUMN tax_status VARCHAR(50);
ALTER TABLE employee_details ADD COLUMN bank_routing_number VARCHAR(20);
ALTER TABLE employee_details ADD COLUMN account_number VARCHAR(50);
ALTER TABLE employee_details ADD COLUMN emergency_contact_phone VARCHAR(20);
ALTER TABLE employee_details ADD COLUMN secondary_emergency_contact VARCHAR(255);
ALTER TABLE employee_details ADD COLUMN secondary_emergency_phone VARCHAR(20);
ALTER TABLE departments ADD COLUMN sector_name VARCHAR(100);
ALTER TABLE departments ADD COLUMN functional_unit VARCHAR(100);
ALTER TABLE departments ADD COLUMN cost_center_id VARCHAR(50);
ALTER TABLE departments ADD COLUMN profit_center_id VARCHAR(50);
ALTER TABLE departments ADD COLUMN reporting_entity VARCHAR(100);
ALTER TABLE departments ADD COLUMN legal_entity_name VARCHAR(255);
ALTER TABLE departments ADD COLUMN head_of_department_id INTEGER;
ALTER TABLE employees ADD COLUMN blood_type VARCHAR(5);
ALTER TABLE employees ADD COLUMN nationality VARCHAR(100);
ALTER TABLE employees ADD COLUMN passport_number VARCHAR(50);
ALTER TABLE employees ADD COLUMN visa_type VARCHAR(50);
ALTER TABLE employees ADD COLUMN marital_status VARCHAR(20);
ALTER TABLE employees ADD COLUMN spouse_name VARCHAR(255);
ALTER TABLE employees ADD COLUMN number_of_dependents INTEGER;
ALTER TABLE projects ADD COLUMN project_charter_summary TEXT;
ALTER TABLE projects ADD COLUMN risk_assessment_score INTEGER;
ALTER TABLE projects ADD COLUMN stakeholder_list TEXT;
ALTER TABLE projects ADD COLUMN project_methodology VARCHAR(50);
ALTER TABLE projects ADD COLUMN primary_technology_stack TEXT;
ALTER TABLE projects ADD COLUMN infrastructure_requirements TEXT;
ALTER TABLE project_tasks ADD COLUMN quality_assurance_passed BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN failure_count INTEGER DEFAULT 0;
ALTER TABLE project_tasks ADD COLUMN retest_required BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN automation_script_path VARCHAR(500);
ALTER TABLE project_tasks ADD COLUMN build_version VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN environment_target VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN deployment_window_id VARCHAR(50)