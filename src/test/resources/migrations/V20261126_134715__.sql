DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS analyst_user;

CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    location VARCHAR(100),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    manager_name VARCHAR(100),
    office_code VARCHAR(10),
    headcount INTEGER DEFAULT 0,
    region VARCHAR(50),
    fiscal_year INTEGER
);

CREATE TABLE employees (
    emp_id INTEGER PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE,
    salary INTEGER,
    hire_date DATE,
    job_title VARCHAR(50),
    dept_id INTEGER REFERENCES departments(dept_id),
    phone_number VARCHAR(20),
    is_manager BOOLEAN DEFAULT FALSE,
    skills TEXT[],
    access_level INTEGER DEFAULT 1,
    performance_rating NUMERIC(3, 2),
    contract_type VARCHAR(20)
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(200) NOT NULL,
    start_date DATE,
    end_date DATE,
    priority VARCHAR(20),
    status VARCHAR(20),
    manager_id INTEGER REFERENCES employees(emp_id),
    budget_allocated INTEGER,
    phase VARCHAR(50),
    client_name VARCHAR(100),
    objective TEXT,
    tags TEXT[],
    is_confidential BOOLEAN DEFAULT FALSE
);

CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_description TEXT,
    assigned_to INTEGER REFERENCES employees(emp_id),
    due_date DATE,
    estimated_hours NUMERIC(5, 2),
    completion_percentage INTEGER DEFAULT 0,
    task_type VARCHAR(30),
    priority_level INTEGER,
    comments TEXT,
    is_recurring BOOLEAN DEFAULT FALSE,
    verification_required BOOLEAN DEFAULT TRUE,
    dependency_task_id INTEGER
);

CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    emp_id INTEGER REFERENCES employees(emp_id),
    role_description TEXT,
    hours_allocated NUMERIC(5, 2),
    start_date DATE,
    end_date DATE,
    assignment_status VARCHAR(20),
    resource_type VARCHAR(20),
    is_billable BOOLEAN DEFAULT TRUE,
    notes TEXT
);

CREATE ROLE manager_role;
CREATE ROLE analyst_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT ON departments TO analyst_user;
GRANT SELECT ON employees TO analyst_user;
GRANT SELECT ON projects TO analyst_user;
GRANT SELECT ON project_tasks TO analyst_user;
GRANT SELECT ON project_assignments TO analyst_user;

GRANT SELECT, INSERT, UPDATE, DELETE ON departments TO manager_role;
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO manager_role;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO manager_role;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO manager_role;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_assignments TO manager_role;

GRANT manager_role TO analyst_user;

INSERT INTO departments (dept_id, dept_name, location, budget, office_code, fiscal_year) 
VALUES (1, 'Engineering', 'New York', 5000000, 'NYC01', 2024);

INSERT INTO employees (emp_id, first_name, last_name, email, salary, job_title, dept_id) 
VALUES (101, 'John', 'Doe', 'jdoe@example.com', 85000, 'Senior Engineer', 1);

INSERT INTO projects (project_id, project_name, status, manager_id, budget_allocated) 
VALUES (500, 'Database Migration', 'In Progress', 101, 100000);

INSERT INTO project_tasks (task_id, project_id, task_description, assigned_to, due_date) 
VALUES (1001, 500, 'Schema Definition', 101, '2024-12-31');

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(50);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(100);
ALTER TABLE projects ADD COLUMN version_code VARCHAR(20);
ALTER TABLE departments ADD COLUMN internal_mail_id VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN priority_label VARCHAR(20);
ALTER TABLE project_assignments ADD COLUMN cost_center VARCHAR(20);
ALTER TABLE employees ADD COLUMN blood_type VARCHAR(5);
ALTER TABLE projects ADD COLUMN category VARCHAR(50);
ALTER TABLE departments ADD COLUMN department_head_email VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN is_blocked BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN office_floor INTEGER;
ALTER TABLE projects ADD COLUMN risk_level VARCHAR(20);
ALTER TABLE departments ADD COLUMN country_code VARCHAR(5);
ALTER TABLE project_assignments ADD COLUMN override_hourly_rate NUMERIC(10, 2);
ALTER TABLE employees ADD COLUMN home_address TEXT;
ALTER TABLE projects ADD COLUMN owner_dept_id INTEGER REFERENCES departments(dept_id);
ALTER TABLE departments ADD COLUMN cost_center_code VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN reviewed_by INTEGER REFERENCES employees(emp_id);
ALTER TABLE employees ADD COLUMN parking_spot_id VARCHAR(20);
ALTER TABLE projects ADD COLUMN documentation_link TEXT;
ALTER TABLE departments ADD COLUMN iso_region_code VARCHAR(10);
ALTER TABLE project_assignments ADD COLUMN approved_by INTEGER REFERENCES employees(emp_id);
ALTER TABLE employees ADD COLUMN language_preference VARCHAR(10);
ALTER TABLE projects ADD COLUMN stakeholder_list TEXT;
ALTER TABLE departments ADD COLUMN contact_extension INTEGER;
ALTER TABLE project_tasks ADD COLUMN approval_timestamp TIMESTAMP;
ALTER TABLE employees ADD COLUMN termination_date DATE;
ALTER TABLE projects ADD COLUMN archive_flag BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN primary_hub BOOLEAN DEFAULT TRUE;
ALTER TABLE project_assignments ADD COLUMN timesheet_required BOOLEAN DEFAULT TRUE;
ALTER TABLE employees ADD COLUMN emergency_phone VARCHAR(20);
ALTER TABLE projects ADD COLUMN delivery_lead_days INTEGER;
ALTER TABLE departments ADD COLUMN tax_id_reference VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN task_complexity_score INTEGER;
ALTER TABLE employees ADD COLUMN secondary_email VARCHAR(100);
ALTER TABLE projects ADD COLUMN financial_code VARCHAR(30);
ALTER TABLE departments ADD COLUMN office_capacity INTEGER;
ALTER TABLE project_assignments ADD COLUMN resource_group_id INTEGER;
ALTER TABLE employees ADD COLUMN badge_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN roadmap_id INTEGER;
ALTER TABLE departments ADD COLUMN building_number VARCHAR(10);
ALTER TABLE project_tasks ADD COLUMN milestone_id INTEGER;
ALTER TABLE employees ADD COLUMN work_station_id VARCHAR(20);
ALTER TABLE projects ADD COLUMN sustainability_impact TEXT;
ALTER TABLE departments ADD COLUMN environmental_rating VARCHAR(10);
ALTER TABLE project_assignments ADD COLUMN utilization_percentage INTEGER;
ALTER TABLE employees ADD COLUMN tax_withholding_rate NUMERIC(5, 4);
ALTER TABLE projects ADD COLUMN total_estimated_cost NUMERIC(15, 2);
ALTER TABLE departments ADD COLUMN maintenance_schedule TEXT;
ALTER TABLE project_tasks ADD COLUMN external_ticket_id VARCHAR(50)