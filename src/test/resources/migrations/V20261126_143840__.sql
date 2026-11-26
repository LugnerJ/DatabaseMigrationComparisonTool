DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS office_locations;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS developer_role;
DROP ROLE IF EXISTS app_user;

CREATE TABLE office_locations (
    location_id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    address VARCHAR(255),
    city VARCHAR(100),
    country VARCHAR(100),
    zip_code VARCHAR(20),
    latitude NUMERIC(10, 8),
    longitude NUMERIC(11, 8),
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE departments (
    dept_id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    location_id INTEGER REFERENCES office_locations(location_id),
    budget NUMERIC(15, 2),
    head_count INTEGER,
    description TEXT,
    is_operational BOOLEAN DEFAULT TRUE,
    managed_by VARCHAR(100)
);

CREATE TABLE employees (
    emp_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    hire_date DATE NOT NULL,
    salary NUMERIC(12, 2),
    dept_id INTEGER REFERENCES departments(dept_id),
    job_title VARCHAR(100),
    status VARCHAR(50),
    phone VARCHAR(50),
    date_of_birth DATE
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    priority INTEGER,
    budget_allocated NUMERIC(15, 2),
    dept_id INTEGER REFERENCES departments(dept_id),
    manager_id INTEGER REFERENCES employees(emp_id),
    project_type VARCHAR(50),
    compliance_level VARCHAR(20)
);

CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    emp_id INTEGER REFERENCES employees(emp_id),
    role_name VARCHAR(100),
    joined_date DATE,
    allocation_percentage NUMERIC(5, 2),
    notes TEXT
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    assigned_to INTEGER REFERENCES employees(emp_id),
    title VARCHAR(255),
    description TEXT,
    due_date DATE,
    status VARCHAR(50),
    estimated_hours NUMERIC(8, 2),
    actual_hours NUMERIC(8, 2),
    priority_level VARCHAR(20)
);

CREATE ROLE manager_role;
CREATE ROLE developer_role;
CREATE USER app_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON employees TO manager_role;
GRANT SELECT, INSERT, UPDATE ON projects TO manager_role;
GRANT SELECT ON office_locations TO manager_role;
GRANT SELECT ON departments TO manager_role;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO developer_role;
GRANT SELECT ON projects TO developer_role;
GRANT SELECT ON employees TO developer_role;
GRANT manager_role TO app_user;
GRANT developer_role TO app_user;

INSERT INTO office_locations (name, city, country) VALUES ('HQ North', 'Berlin', 'Germany');
INSERT INTO departments (name, location_id, budget) VALUES ('Engineering', 1, 500000.00);
INSERT INTO employees (first_name, last_name, email, hire_date, dept_id) VALUES ('John', 'Doe', 'john.doe@example.com', '2023-01-01', 1);
INSERT INTO projects (name, dept_id, manager_id) VALUES ('System Migration', 1, 1);
INSERT INTO project_tasks (project_id, assigned_to, title, status) VALUES (1, 1, 'Refactor Database', 'In Progress');

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN gender VARCHAR(20);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE employees ADD COLUMN passport_number VARCHAR(100);
ALTER TABLE employees ADD COLUMN tax_id VARCHAR(100);
ALTER TABLE employees ADD COLUMN home_address TEXT;
ALTER TABLE employees ADD COLUMN secondary_email VARCHAR(255);
ALTER TABLE employees ADD COLUMN skills TEXT;
ALTER TABLE employees ADD COLUMN certifications TEXT;
ALTER TABLE employees ADD COLUMN internal_notes TEXT;
ALTER TABLE projects ADD COLUMN version_code VARCHAR(50);
ALTER TABLE projects ADD COLUMN security_clearance VARCHAR(50);
ALTER TABLE projects ADD COLUMN repository_url VARCHAR(500);
ALTER TABLE projects ADD COLUMN stakeholder_email VARCHAR(255);
ALTER TABLE projects ADD COLUMN client_name VARCHAR(255);
ALTER TABLE projects ADD COLUMN project_phase VARCHAR(50);
ALTER TABLE projects ADD COLUMN jira_link VARCHAR(500);
ALTER TABLE projects ADD COLUMN wiki_link VARCHAR(500);
ALTER TABLE projects ADD COLUMN slack_channel VARCHAR(100);
ALTER TABLE projects ADD COLUMN server_cluster_id VARCHAR(100);
ALTER TABLE office_locations ADD COLUMN floor_number INTEGER;
ALTER TABLE office_locations ADD COLUMN building_code VARCHAR(50);
ALTER TABLE office_locations ADD COLUMN has_parking BOOLEAN;
ALTER TABLE office_locations ADD COLUMN network_subnet VARCHAR(50);
ALTER TABLE office_locations ADD COLUMN security_level INTEGER;
ALTER TABLE office_locations ADD COLUMN emergency_exit_plan TEXT;
ALTER TABLE office_locations ADD COLUMN utility_provider VARCHAR(100);
ALTER TABLE office_locations ADD COLUMN fiber_optic_available BOOLEAN;
ALTER TABLE office_locations ADD COLUMN access_key_id VARCHAR(100);
ALTER TABLE office_locations ADD COLUMN zone_identifier VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN sub_task_count INTEGER;
ALTER TABLE project_tasks ADD COLUMN blocking_task_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN automated_test_url VARCHAR(500);
ALTER TABLE project_tasks ADD COLUMN deployment_environment VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN quality_gate_status VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN complexity_score INTEGER;
ALTER TABLE project_tasks ADD COLUMN developer_comments TEXT;
ALTER TABLE project_tasks ADD COLUMN reviewer_id INTEGER REFERENCES employees(emp_id);
ALTER TABLE project_tasks ADD COLUMN last_updated_by VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN audit_trail_id VARCHAR(100)