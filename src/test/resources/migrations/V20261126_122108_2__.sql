DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_milestones;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS office_locations;
DROP ROLE IF EXISTS manager_user;
DROP ROLE IF EXISTS employee_user;
CREATE TABLE office_locations (
    location_id SERIAL PRIMARY KEY,
    office_code VARCHAR(20) NOT NULL,
    city_name VARCHAR(100),
    floor_number INTEGER,
    building_capacity INTEGER,
    active_status BOOLEAN DEFAULT TRUE,
    last_audit_date TIMESTAMP
);
CREATE TABLE departments (
    dept_id SERIAL PRIMARY KEY,
    dept_name VARCHAR(255) NOT NULL,
    location_id INTEGER REFERENCES office_locations(location_id),
    budget_amount NUMERIC(15, 2),
    head_of_dept_id INTEGER,
    is_operational BOOLEAN,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE employees (
    emp_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email_address VARCHAR(255) UNIQUE,
    hire_date DATE,
    salary_level INTEGER,
    dept_id INTEGER REFERENCES departments(dept_id),
    job_title VARCHAR(150),
    is_contractor BOOLEAN DEFAULT FALSE,
    termination_date DATE,
    department_head_id INTEGER REFERENCES employees(emp_id)
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    manager_id INTEGER REFERENCES employees(emp_id),
    priority_rating INTEGER,
    project_phase VARCHAR(50),
    is_confidential BOOLEAN DEFAULT FALSE,
    budget_limit NUMERIC(15, 2),
    documentation_path TEXT
);
CREATE TABLE project_members (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    emp_id INTEGER REFERENCES employees(emp_id),
    role_assigned VARCHAR(100),
    joined_date DATE,
    is_active BOOLEAN
);
CREATE TABLE project_milestones (
    milestone_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    milestone_name VARCHAR(255),
    target_date DATE,
    completion_status BOOLEAN DEFAULT FALSE,
    complexity_score INTEGER,
    reviewer_name VARCHAR(100)
);
CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    milestone_id INTEGER REFERENCES project_milestones(milestone_id),
    task_description TEXT,
    assigned_to INTEGER REFERENCES employees(emp_id),
    hours_estimated INTEGER,
    hours_actual INTEGER,
    task_priority VARCHAR(20),
    is_billable BOOLEAN
);
CREATE TABLE project_assignments (
    log_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(task_id),
    worker_id INTEGER REFERENCES employees(emp_id),
    start_timestamp TIMESTAMP,
    end_timestamp TIMESTAMP,
    notes TEXT,
    is_approved BOOLEAN DEFAULT FALSE,
    supervisor_id INTEGER REFERENCES employees(emp_id)
);
CREATE ROLE manager_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE employee_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE ON ALL TABLES IN SCHEMA public TO manager_user;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO employee_user;
ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(100);
ALTER TABLE employees ADD COLUMN blood_type VARCHAR(5);
ALTER TABLE employees ADD COLUMN home_address TEXT;
ALTER TABLE projects ADD COLUMN sponsor_name VARCHAR(255);
ALTER TABLE projects ADD COLUMN project_domain VARCHAR(100);
ALTER TABLE projects ADD COLUMN total_risk_factor FLOAT;
ALTER TABLE projects ADD COLUMN public_key_reference TEXT;
ALTER TABLE projects ADD COLUMN primary_technology_stack VARCHAR(255);
ALTER TABLE departments ADD COLUMN regional_code VARCHAR(10);
ALTER TABLE departments ADD COLUMN cost_center_id VARCHAR(50);
ALTER TABLE departments ADD COLUMN requires_security_clearance BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN secondary_location_id INTEGER;
ALTER TABLE departments ADD COLUMN reporting_line VARCHAR(100);
INSERT INTO office_locations (office_code, city_name, floor_number, building_capacity) VALUES ('HQ-01', 'New York', 1, 500);
INSERT INTO departments (dept_name, location_id, budget_amount, is_operational) VALUES ('Engineering', 1, 1000000.00, TRUE);
INSERT INTO employees (first_name, last_name, email_address, hire_date, salary_level, dept_id) VALUES ('John', 'Doe', 'john.doe@corp.com', '2023-01-01', 5, 1);
INSERT INTO projects (project_name, manager_id, priority_rating) VALUES ('System Overhaul', 1, 1);
INSERT INTO project_milestones (project_id, milestone_name, target_date) VALUES (1, 'Phase 1 Init', '2024-01-01');
INSERT INTO project_tasks (milestone_id, task_description, assigned_to) VALUES (1, 'Initial Analysis', 1);
INSERT INTO project_assignments (task_id, worker_id, start_timestamp) VALUES (1, 1, CURRENT_TIMESTAMP);