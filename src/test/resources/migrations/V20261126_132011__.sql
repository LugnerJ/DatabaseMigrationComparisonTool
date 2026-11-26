DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS project_manager_user;
DROP USER IF EXISTS data_analyst_user;

CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    location VARCHAR(255),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    manager_name VARCHAR(255),
    is_active BOOLEAN DEFAULT TRUE,
    office_code INTEGER,
    department_code CHAR(5)
);

CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    hire_date DATE DEFAULT CURRENT_DATE,
    salary INTEGER,
    job_title VARCHAR(100),
    department_id INTEGER REFERENCES departments(department_id),
    phone_number VARCHAR(20),
    address VARCHAR(500),
    birth_date DATE,
    is_full_time BOOLEAN DEFAULT TRUE
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    budget_allocated INTEGER,
    status VARCHAR(50),
    priority_level INTEGER,
    client_name VARCHAR(255),
    lead_employee_id INTEGER REFERENCES employees(employee_id),
    description TEXT
);

CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    role_assigned VARCHAR(100),
    joined_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_lead BOOLEAN DEFAULT FALSE,
    hours_allocated INTEGER,
    performance_score INTEGER,
    notes TEXT
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_name VARCHAR(255) NOT NULL,
    due_date TIMESTAMP,
    assigned_to INTEGER REFERENCES employees(employee_id),
    status VARCHAR(50),
    priority VARCHAR(20),
    estimated_hours INTEGER,
    actual_hours INTEGER,
    completion_percentage INTEGER,
    task_description TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE USER project_manager_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER data_analyst_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON departments TO project_manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO project_manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO project_manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_members TO project_manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO project_manager_user;
GRANT SELECT ON departments TO data_analyst_user;
GRANT SELECT ON employees TO data_analyst_user;
GRANT SELECT ON projects TO data_analyst_user;
GRANT SELECT ON project_members TO data_analyst_user;
GRANT SELECT ON project_tasks TO data_analyst_user;

ALTER TABLE departments ADD COLUMN internal_code VARCHAR(50);
ALTER TABLE departments ADD COLUMN region_id INTEGER;
ALTER TABLE departments ADD COLUMN primary_contact_email VARCHAR(255);
ALTER TABLE departments ADD COLUMN secondary_contact_email VARCHAR(255);
ALTER TABLE departments ADD COLUMN emergency_phone VARCHAR(20);
ALTER TABLE departments ADD COLUMN tax_id_number VARCHAR(50);
ALTER TABLE departments ADD COLUMN is_remote_friendly BOOLEAN;
ALTER TABLE departments ADD COLUMN current_headcount INTEGER;
ALTER TABLE departments ADD COLUMN max_headcount INTEGER;
ALTER TABLE departments ADD COLUMN facility_type VARCHAR(50);

ALTER TABLE employees ADD COLUMN passport_number VARCHAR(50);
ALTER TABLE employees ADD COLUMN driving_license_number VARCHAR(50);
ALTER TABLE employees ADD COLUMN emergency_contact_name VARCHAR(255);
ALTER TABLE employees ADD COLUMN emergency_contact_phone VARCHAR(20);
ALTER TABLE employees ADD COLUMN highest_education VARCHAR(100);
ALTER TABLE employees ADD COLUMN university_name VARCHAR(255);
ALTER TABLE employees ADD COLUMN graduation_year INTEGER;
ALTER TABLE employees ADD COLUMN is_on_probation BOOLEAN;
ALTER TABLE employees ADD COLUMN security_clearance_level VARCHAR(50);
ALTER TABLE employees ADD COLUMN preferred_language VARCHAR(50);

ALTER TABLE projects ADD COLUMN client_email VARCHAR(255);
ALTER TABLE projects ADD COLUMN client_phone VARCHAR(20);
ALTER TABLE projects ADD COLUMN billing_address TEXT;
ALTER TABLE projects ADD COLUMN project_manager_email VARCHAR(255);
ALTER TABLE projects ADD COLUMN project_type VARCHAR(50);
ALTER TABLE projects ADD COLUMN confidentiality_agreement BOOLEAN;
ALTER TABLE projects ADD COLUMN risk_assessment_score INTEGER;
ALTER TABLE projects ADD COLUMN software_stack_tags TEXT;
ALTER TABLE projects ADD COLUMN hardware_requirements TEXT;
ALTER TABLE projects ADD COLUMN compliance_standard VARCHAR(100);

ALTER TABLE project_tasks ADD COLUMN sprint_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN difficulty_points INTEGER;
ALTER TABLE project_tasks ADD COLUMN blocker_notes TEXT;
ALTER TABLE project_tasks ADD COLUMN dependency_task_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN resolution_reason VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN qa_passed BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN peer_reviewed_by VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN code_repository_link TEXT;
ALTER TABLE project_tasks ADD COLUMN documentation_link TEXT;
ALTER TABLE project_tasks ADD COLUMN estimated_cost_impact NUMERIC(10, 2);

INSERT INTO departments (name, budget, location, manager_name) VALUES ('Research', 500000.00, 'North Building', 'Dr. Smith');
INSERT INTO departments (name, budget, location, manager_name) VALUES ('Engineering', 1200000.00, 'Main Lab', 'Eng. Jones');
INSERT INTO departments (name, budget, location, manager_name) VALUES ('Sales', 300000.00, 'East Wing', 'Ms. Doe');
INSERT INTO departments (name, budget, location, manager_name) VALUES ('HR', 150000.00, 'Admin Block', 'Mr. Brown');
INSERT INTO departments (name, budget, location, manager_name) VALUES ('Finance', 250000.00, 'Admin Block', 'Ms. White');
INSERT INTO departments (name, budget, location, manager_name) VALUES ('Support', 100000.00, 'Service Center', 'Mr. Green');
INSERT INTO departments (name, budget, location, manager_name) VALUES ('Marketing', 400000.00, 'East Wing', 'Ms. Black');
INSERT INTO departments (name, budget, location, manager_name) VALUES ('IT', 600000.00, 'Main Lab', 'Mr. Gray');
INSERT INTO departments (name, budget, location, manager_name) VALUES ('Logistics', 200000.00, 'Warehouse', 'Mr. Blue');
INSERT INTO departments (name, budget, location, manager_name) VALUES ('Legal', 350000.00, 'Admin Block', 'Ms. Gold');