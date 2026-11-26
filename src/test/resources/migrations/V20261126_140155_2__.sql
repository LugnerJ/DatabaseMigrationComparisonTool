DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS employee_role;
DROP ROLE IF EXISTS db_admin_user;

CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    location VARCHAR(255),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    budget NUMERIC(15, 2),
    is_active BOOLEAN DEFAULT TRUE,
    manager_name VARCHAR(255)
);

CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    hire_date DATE DEFAULT CURRENT_DATE,
    department_id INTEGER REFERENCES departments(department_id),
    salary INTEGER,
    job_title VARCHAR(100),
    phone_number VARCHAR(20),
    address_text TEXT,
    is_full_time BOOLEAN DEFAULT TRUE
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    budget_allocated INTEGER,
    priority_level INTEGER,
    project_manager_id INTEGER REFERENCES employees(employee_id),
    description TEXT,
    status VARCHAR(50) DEFAULT 'planned'
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_name VARCHAR(255) NOT NULL,
    assigned_to INTEGER REFERENCES employees(employee_id),
    due_date DATE,
    estimated_hours INTEGER,
    actual_hours INTEGER,
    priority INTEGER,
    is_completed BOOLEAN DEFAULT FALSE,
    comments TEXT
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    role_in_project VARCHAR(100),
    joined_date DATE DEFAULT CURRENT_DATE
);

CREATE ROLE manager_role;
CREATE ROLE employee_role;
CREATE USER db_admin_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO manager_role;
GRANT SELECT, INSERT, UPDATE ON employees TO manager_role;
GRANT SELECT, INSERT, UPDATE ON projects TO manager_role;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO manager_role;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO manager_role;

GRANT SELECT ON departments TO employee_role;
GRANT SELECT ON employees TO employee_role;
GRANT SELECT ON projects TO employee_role;
GRANT SELECT ON project_tasks TO employee_role;
GRANT SELECT ON project_assignments TO employee_role;

GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA public TO db_admin_user;

ALTER TABLE departments ADD COLUMN internal_code VARCHAR(50);
ALTER TABLE departments ADD COLUMN cost_center INTEGER;
ALTER TABLE departments ADD COLUMN primary_contact_email VARCHAR(255);
ALTER TABLE departments ADD COLUMN secondary_contact_email VARCHAR(255);
ALTER TABLE departments ADD COLUMN office_building VARCHAR(100);
ALTER TABLE departments ADD COLUMN floor_number INTEGER;
ALTER TABLE departments ADD COLUMN wing_section VARCHAR(10);
ALTER TABLE departments ADD COLUMN is_remote_friendly BOOLEAN;
ALTER TABLE departments ADD COLUMN max_occupancy INTEGER;
ALTER TABLE departments ADD COLUMN current_occupancy INTEGER;

ALTER TABLE employees ADD COLUMN date_of_birth DATE;
ALTER TABLE employees ADD COLUMN emergency_contact_name VARCHAR(255);
ALTER TABLE employees ADD COLUMN emergency_contact_phone VARCHAR(20);
ALTER TABLE employees ADD COLUMN blood_type VARCHAR(5);
ALTER TABLE employees ADD COLUMN bank_account_number VARCHAR(50);
ALTER TABLE employees ADD COLUMN tax_id VARCHAR(50);
ALTER TABLE employees ADD COLUMN insurance_provider VARCHAR(100);
ALTER TABLE employees ADD COLUMN nationality VARCHAR(100);
ALTER TABLE employees ADD COLUMN marital_status VARCHAR(50);
ALTER TABLE employees ADD COLUMN military_status VARCHAR(50);

ALTER TABLE projects ADD COLUMN sponsor_name VARCHAR(255);
ALTER TABLE projects ADD COLUMN sponsor_email VARCHAR(255);
ALTER TABLE projects ADD COLUMN contract_reference_number VARCHAR(100);
ALTER TABLE projects ADD COLUMN is_confidential BOOLEAN;
ALTER TABLE projects ADD COLUMN security_clearance_level INTEGER;
ALTER TABLE projects ADD COLUMN risk_assessment_score INTEGER;
ALTER TABLE projects ADD COLUMN methodology_type VARCHAR(50);
ALTER TABLE projects ADD COLUMN documentation_url TEXT;
ALTER TABLE projects ADD COLUMN client_feedback_rating INTEGER;
ALTER TABLE projects ADD COLUMN is_archived BOOLEAN;

ALTER TABLE project_tasks ADD COLUMN sub_task_count INTEGER;
ALTER TABLE project_tasks ADD COLUMN dependency_task_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN blocker_reason TEXT;
ALTER TABLE project_tasks ADD COLUMN severity_level VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN hardware_requirements TEXT;
ALTER TABLE project_tasks ADD COLUMN software_requirements TEXT;
ALTER TABLE project_tasks ADD COLUMN is_billable BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN hourly_rate_multiplier NUMERIC(5,2);
ALTER TABLE project_tasks ADD COLUMN review_status VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN approved_by_manager_id INTEGER;

ALTER TABLE project_assignments ADD COLUMN work_allocation_percentage INTEGER;
ALTER TABLE project_assignments ADD COLUMN is_primary_project BOOLEAN;
ALTER TABLE project_assignments ADD COLUMN access_level_code VARCHAR(10);
ALTER TABLE project_assignments ADD COLUMN time_zone_offset VARCHAR(10);
ALTER TABLE project_assignments ADD COLUMN preferred_working_hours VARCHAR(100);
ALTER TABLE project_assignments ADD COLUMN remote_work_eligibility BOOLEAN;
ALTER TABLE project_assignments ADD COLUMN manager_approval_timestamp TIMESTAMP;
ALTER TABLE project_assignments ADD COLUMN equipment_issued_list TEXT;
ALTER TABLE project_assignments ADD COLUMN project_clearance_code VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN audit_trail_log TEXT;