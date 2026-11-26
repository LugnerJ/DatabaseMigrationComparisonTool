DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS office_locations;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS data_analyst;

CREATE TABLE office_locations (
    location_id INTEGER PRIMARY KEY,
    location_name VARCHAR(255) NOT NULL,
    street_address VARCHAR(255),
    city VARCHAR(100),
    postal_code VARCHAR(20),
    country VARCHAR(100) DEFAULT 'USA',
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE departments (
    department_id INTEGER PRIMARY KEY,
    department_name VARCHAR(100) NOT NULL,
    location_id INTEGER REFERENCES office_locations(location_id),
    budget NUMERIC(15, 2),
    is_active BOOLEAN DEFAULT TRUE,
    managed_by VARCHAR(100)
);

CREATE TABLE employees (
    employee_id INTEGER PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    hire_date DATE DEFAULT CURRENT_DATE,
    department_id INTEGER REFERENCES departments(department_id),
    salary INTEGER,
    job_title VARCHAR(100),
    work_phone VARCHAR(20),
    emergency_contact_name VARCHAR(100),
    emergency_contact_phone VARCHAR(20)
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    department_id INTEGER REFERENCES departments(department_id),
    priority_level INTEGER DEFAULT 1,
    description TEXT,
    budget_allocated INTEGER,
    is_completed BOOLEAN DEFAULT FALSE
);

CREATE TABLE tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_name VARCHAR(255) NOT NULL,
    assigned_to INTEGER REFERENCES employees(employee_id),
    due_date DATE,
    status VARCHAR(50),
    estimated_hours INTEGER,
    actual_hours INTEGER,
    notes TEXT
);

CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    role_name VARCHAR(100),
    assigned_date DATE DEFAULT CURRENT_DATE,
    is_lead BOOLEAN DEFAULT FALSE,
    weekly_commitment_hours INTEGER
);

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER data_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO project_manager;
GRANT SELECT, INSERT, UPDATE ON employees TO project_manager;
GRANT SELECT, INSERT, UPDATE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE ON tasks TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO project_manager;
GRANT SELECT ON office_locations TO project_manager;

GRANT SELECT ON office_locations TO data_analyst;
GRANT SELECT ON departments TO data_analyst;
GRANT SELECT ON employees TO data_analyst;
GRANT SELECT ON projects TO data_analyst;
GRANT SELECT ON tasks TO data_analyst;
GRANT SELECT ON project_assignments TO data_analyst;

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(50);
ALTER TABLE employees ADD COLUMN date_of_birth DATE;
ALTER TABLE employees ADD COLUMN blood_type VARCHAR(5);
ALTER TABLE employees ADD COLUMN marital_status VARCHAR(20);
ALTER TABLE employees ADD COLUMN residence_address TEXT;
ALTER TABLE employees ADD COLUMN personal_email VARCHAR(100);
ALTER TABLE employees ADD COLUMN passport_number VARCHAR(50);
ALTER TABLE employees ADD COLUMN social_security_number VARCHAR(20);

ALTER TABLE projects ADD COLUMN client_name VARCHAR(255);
ALTER TABLE projects ADD COLUMN region_code VARCHAR(10);
ALTER TABLE projects ADD COLUMN technology_stack TEXT;
ALTER TABLE projects ADD COLUMN complexity_score INTEGER;
ALTER TABLE projects ADD COLUMN security_clearance_level VARCHAR(50);
ALTER TABLE projects ADD COLUMN server_cluster_id VARCHAR(50);
ALTER TABLE projects ADD COLUMN support_contract_id VARCHAR(50);
ALTER TABLE projects ADD COLUMN audit_trail_enabled BOOLEAN DEFAULT TRUE;

ALTER TABLE tasks ADD COLUMN parent_task_id INTEGER;
ALTER TABLE tasks ADD COLUMN dependency_task_id INTEGER;
ALTER TABLE tasks ADD COLUMN priority_label VARCHAR(20);
ALTER TABLE tasks ADD COLUMN sprint_id INTEGER;
ALTER TABLE tasks ADD COLUMN reviewer_id INTEGER;
ALTER TABLE tasks ADD COLUMN acceptance_criteria TEXT;
ALTER TABLE tasks ADD COLUMN blocker_reason TEXT;
ALTER TABLE tasks ADD COLUMN qa_passed BOOLEAN DEFAULT FALSE;

ALTER TABLE departments ADD COLUMN division_head VARCHAR(100);
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE departments ADD COLUMN cost_center_id VARCHAR(20);
ALTER TABLE departments ADD COLUMN office_floor_number INTEGER;
ALTER TABLE departments ADD COLUMN requires_vpu_access BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN external_partner_contact VARCHAR(100);
ALTER TABLE departments ADD COLUMN business_unit_type VARCHAR(50);
ALTER TABLE departments ADD COLUMN fiscal_year_start_month INTEGER;

ALTER TABLE office_locations ADD COLUMN latitude NUMERIC(10, 7);
ALTER TABLE office_locations ADD COLUMN longitude NUMERIC(10, 7);
ALTER TABLE office_locations ADD COLUMN time_zone VARCHAR(50);
ALTER TABLE office_locations ADD COLUMN facility_manager VARCHAR(100);
ALTER TABLE office_locations ADD COLUMN parking_capacity INTEGER;
ALTER TABLE office_locations ADD COLUMN cafeteria_available BOOLEAN DEFAULT FALSE;
ALTER TABLE office_locations ADD COLUMN building_access_code VARCHAR(50);
ALTER TABLE office_locations ADD COLUMN network_subnet_range VARCHAR(50);

ALTER TABLE project_assignments ADD COLUMN phase_name VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN allocation_percentage INTEGER;
ALTER TABLE project_assignments ADD COLUMN soft_skills_rating INTEGER;
ALTER TABLE project_assignments ADD COLUMN hard_skills_rating INTEGER;
ALTER TABLE project_assignments ADD COLUMN evaluation_score INTEGER;
ALTER TABLE project_assignments ADD COLUMN feedback_comments TEXT;
ALTER TABLE project_assignments ADD COLUMN is_remote_enabled BOOLEAN DEFAULT TRUE;
ALTER TABLE project_assignments ADD COLUMN hardware_provision_id VARCHAR(50);