DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS employee_tasks;
DROP TABLE IF EXISTS project_metadata;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS office_locations;
DROP ROLE IF EXISTS analyst_user;
DROP ROLE IF EXISTS manager_user;
CREATE TABLE office_locations (
    location_id SERIAL PRIMARY KEY,
    office_code VARCHAR(20) UNIQUE NOT NULL,
    city_name VARCHAR(100),
    floor_number INTEGER,
    building_capacity INTEGER,
    active_status BOOLEAN DEFAULT TRUE,
    last_audit_date TIMESTAMP
);
CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    dept_code VARCHAR(10) UNIQUE NOT NULL,
    dept_name VARCHAR(255) NOT NULL,
    parent_dept_id INTEGER,
    manager_name VARCHAR(255),
    budget_allocation NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    full_name VARCHAR(255) NOT NULL,
    email_address VARCHAR(255) UNIQUE NOT NULL,
    hire_date DATE,
    department_id INTEGER REFERENCES departments(department_id),
    location_id INTEGER REFERENCES office_locations(location_id),
    job_title VARCHAR(100),
    is_active BOOLEAN DEFAULT TRUE,
    years_of_service INTEGER
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    start_date DATE,
    estimated_end_date DATE,
    project_lead_id INTEGER REFERENCES employees(employee_id),
    status_flag VARCHAR(50),
    priority_level INTEGER
);
CREATE TABLE project_metadata (
    metadata_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    internal_ref_code VARCHAR(50),
    resource_url TEXT,
    notes TEXT,
    security_clearance_level INTEGER,
    last_updated_by VARCHAR(100)
);
CREATE TABLE employee_tasks (
    task_id SERIAL PRIMARY KEY,
    employee_id INTEGER REFERENCES employees(employee_id),
    task_description TEXT,
    assigned_date DATE,
    due_date DATE,
    is_completed BOOLEAN DEFAULT FALSE,
    completion_percentage INTEGER
);
CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    role_description VARCHAR(255),
    hours_allocated INTEGER,
    assignment_start_date DATE
);
CREATE USER analyst_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER manager_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT ON office_locations TO analyst_user;
GRANT SELECT ON departments TO analyst_user;
GRANT SELECT ON employees TO analyst_user;
GRANT SELECT ON projects TO analyst_user;
GRANT SELECT ON project_metadata TO analyst_user;
GRANT SELECT ON employee_tasks TO analyst_user;
GRANT SELECT ON project_assignments TO analyst_user;
GRANT SELECT, INSERT, UPDATE ON projects TO manager_user;
GRANT SELECT, INSERT, UPDATE ON employee_tasks TO manager_user;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO manager_user;
GRANT SELECT, INSERT ON employees TO manager_user;
INSERT INTO office_locations (office_code, city_name, floor_number, building_capacity) VALUES ('LON-01', 'London', 5, 500);
INSERT INTO office_locations (office_code, city_name, floor_number, building_capacity) VALUES ('NYC-01', 'New York', 12, 1200);
INSERT INTO office_locations (office_code, city_name, floor_number, building_capacity) VALUES ('BER-01', 'Berlin', 2, 300);
INSERT INTO departments (dept_code, dept_name, budget_allocation) VALUES ('IT', 'Information Technology', 500000.00);
INSERT INTO departments (dept_code, dept_name, budget_allocation) VALUES ('HR', 'Human Resources', 150000.00);
INSERT INTO departments (dept_code, dept_name, budget_allocation) VALUES ('FIN', 'Finance', 300000.00);
INSERT INTO employees (full_name, email_address, hire_date, department_id, job_title) VALUES ('Alice Smith', 'alice@company.com', '2020-01-15', 1, 'Senior Developer');
INSERT INTO employees (full_name, email_address, hire_date, department_id, job_title) VALUES ('Bob Jones', 'bob@company.com', '2021-03-22', 2, 'HR Specialist');
INSERT INTO employees (full_name, email_address, hire_date, department_id, job_title) VALUES ('Charlie Brown', 'charlie@company.com', '2019-07-10', 3, 'Analyst');
INSERT INTO projects (project_name, start_date, status_flag, priority_level) VALUES ('System Upgrade', '2023-01-01', 'ACTIVE', 1);
INSERT INTO projects (project_name, start_date, status_flag, priority_level) VALUES ('Compliance Audit', '2023-06-01', 'PENDING', 2);
INSERT INTO project_metadata (project_id, internal_ref_code, notes) VALUES (1, 'REF-001', 'Primary server migration');
INSERT INTO project_metadata (project_id, internal_ref_code, notes) VALUES (2, 'REF-002', 'Annual regulatory review');
INSERT INTO employee_tasks (employee_id, task_description, assigned_date, completion_percentage) VALUES (1, 'Update database drivers', '2023-02-01', 80);
INSERT INTO employee_tasks (employee_id, task_description, assigned_date, completion_percentage) VALUES (2, 'Review employee handbooks', '2023-06-05', 50);
INSERT INTO project_assignments (project_id, employee_id, role_description, hours_allocated) VALUES (1, 1, 'Lead Developer', 160);
INSERT INTO project_assignments (project_id, employee_id, role_description, hours_allocated) VALUES (2, 3, 'Data Analyst', 40);
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN salary_level INTEGER;
ALTER TABLE projects ADD COLUMN cost_center VARCHAR(20);
ALTER TABLE projects ADD COLUMN risk_rating INTEGER;
ALTER TABLE departments ADD COLUMN internal_mail_stop VARCHAR(10);
ALTER TABLE departments ADD COLUMN head_count_limit INTEGER;
ALTER TABLE office_locations ADD COLUMN emergency_contact VARCHAR(100);
ALTER TABLE office_locations ADD COLUMN access_key_required BOOLEAN;
ALTER TABLE project_metadata ADD COLUMN archived BOOLEAN DEFAULT FALSE;
ALTER TABLE project_metadata ADD COLUMN version_number INTEGER DEFAULT 1;
ALTER TABLE employee_tasks ADD COLUMN priority VARCHAR(20);
ALTER TABLE employee_tasks ADD COLUMN is_delegated BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN phase_name VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN is_remote BOOLEAN DEFAULT FALSE;