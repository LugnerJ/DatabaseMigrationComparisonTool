DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS admin_user;
DROP ROLE IF EXISTS analyst_user;

CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    location VARCHAR(255),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    hire_date DATE NOT NULL,
    salary INTEGER,
    department_id INTEGER REFERENCES departments(department_id),
    job_title VARCHAR(100),
    phone_number VARCHAR(20),
    address_line1 VARCHAR(255),
    city VARCHAR(100),
    postal_code VARCHAR(20)
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    priority INTEGER,
    status VARCHAR(50),
    manager_id INTEGER REFERENCES employees(employee_id),
    department_id INTEGER REFERENCES departments(department_id),
    description TEXT,
    is_internal BOOLEAN DEFAULT FALSE,
    project_code VARCHAR(50) UNIQUE
);

CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_name VARCHAR(255) NOT NULL,
    due_date DATE,
    completion_percentage INTEGER,
    assigned_to INTEGER REFERENCES employees(employee_id),
    priority_level VARCHAR(20),
    complexity_score INTEGER,
    category VARCHAR(100)
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    role_description VARCHAR(255),
    hours_allocated INTEGER,
    assigned_date DATE
);

CREATE ROLE admin_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE analyst_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO admin_user;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO analyst_user;

INSERT INTO departments (name, location, budget) VALUES ('Engineering', 'Building A', 500000.00);
INSERT INTO departments (name, location, budget) VALUES ('Marketing', 'Building B', 250000.00);
INSERT INTO departments (name, location, budget) VALUES ('HR', 'Building C', 100000.00);
INSERT INTO departments (name, location, budget) VALUES ('Sales', 'Building D', 300000.00);
INSERT INTO departments (name, location, budget) VALUES ('Operations', 'Building E', 400000.00);

INSERT INTO employees (first_name, last_name, email, hire_date, salary, department_id, job_title) VALUES ('John', 'Doe', 'john.doe@corp.com', '2020-01-15', 85000, 1, 'Senior Engineer');
INSERT INTO employees (first_name, last_name, email, hire_date, salary, department_id, job_title) VALUES ('Jane', 'Smith', 'jane.smith@corp.com', '2019-05-20', 95000, 1, 'Manager');
INSERT INTO employees (first_name, last_name, email, hire_date, salary, department_id, job_title) VALUES ('Alice', 'Johnson', 'alice.j@corp.com', '2021-03-10', 70000, 2, 'Analyst');
INSERT INTO employees (first_name, last_name, email, hire_date, salary, department_id, job_title) VALUES ('Bob', 'Brown', 'bob.b@corp.com', '2022-07-01', 65000, 3, 'Specialist');
INSERT INTO employees (first_name, last_name, email, hire_date, salary, department_id, job_title) VALUES ('Charlie', 'Davis', 'charlie.d@corp.com', '2018-11-12', 75000, 4, 'Consultant');

INSERT INTO projects (project_name, start_date, end_date, priority, status, manager_id, project_code) VALUES ('Cloud Migration', '2023-01-01', '2023-12-31', 1, 'In Progress', 2, 'PRJ-001');
INSERT INTO projects (project_name, start_date, end_date, priority, status, manager_id, project_code) VALUES ('Website Redesign', '2023-02-01', '2023-06-01', 2, 'Completed', 2, 'PRJ-002');
INSERT INTO projects (project_name, start_date, end_date, priority, status, manager_id, project_code) VALUES ('Market Research', '2023-03-01', '2023-09-01', 3, 'Pending', 3, 'PRJ-003');

INSERT INTO tasks (project_id, task_name, due_date, completion_percentage, assigned_to, priority_level) VALUES (1, 'Database Schema Design', '2023-02-15', 100, 1, 'High');
INSERT INTO tasks (project_id, task_name, due_date, completion_percentage, assigned_to, priority_level) VALUES (1, 'Load Testing', '2023-03-15', 50, 1, 'Medium');
INSERT INTO tasks (project_id, task_name, due_date, completion_percentage, assigned_to, priority_level) VALUES (2, 'UI Mockups', '2023-04-15', 100, 3, 'High');

INSERT INTO project_assignments (project_id, employee_id, role_description, hours_allocated) VALUES (1, 1, 'Lead Architect', 160);
INSERT INTO project_assignments (project_id, employee_id, role_description, hours_allocated) VALUES (2, 3, 'Design Lead', 80);
INSERT INTO project_assignments (project_id, employee_id, role_description, hours_allocated) VALUES (3, 3, 'Analyst', 120);

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN nationality VARCHAR(50);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(100);
ALTER TABLE employees ADD COLUMN passport_number VARCHAR(50);
ALTER TABLE projects ADD COLUMN budget_estimate NUMERIC(15, 2);
ALTER TABLE projects ADD COLUMN funding_source VARCHAR(100);
ALTER TABLE projects ADD COLUMN sponsor_department VARCHAR(100);
ALTER TABLE tasks ADD COLUMN feedback_notes TEXT;
ALTER TABLE tasks ADD COLUMN peer_reviewer_id INTEGER;
ALTER TABLE tasks ADD COLUMN archived BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(20);
ALTER TABLE departments ADD COLUMN division_head VARCHAR(100);
ALTER TABLE departments ADD COLUMN operating_hours VARCHAR(100);
ALTER TABLE departments ADD COLUMN reporting_line VARCHAR(100);
ALTER TABLE project_assignments ADD COLUMN milestone_marker VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN quality_rating INTEGER;
ALTER TABLE project_assignments ADD COLUMN billable_hours INTEGER;
ALTER TABLE project_assignments ADD COLUMN cost_center VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN override_flag BOOLEAN DEFAULT FALSE;
ALTER TABLE tasks ADD COLUMN dependency_task_id INTEGER;
ALTER TABLE tasks ADD COLUMN automation_script_path VARCHAR(255);
ALTER TABLE tasks ADD COLUMN performance_metric_id INTEGER;
ALTER TABLE tasks ADD COLUMN environment_target VARCHAR(50);
ALTER TABLE tasks ADD COLUMN retry_count INTEGER;
ALTER TABLE projects ADD COLUMN risk_level VARCHAR(20);
ALTER TABLE projects ADD COLUMN compliance_standard VARCHAR(50);
ALTER TABLE projects ADD COLUMN sustainability_impact BOOLEAN;
ALTER TABLE projects ADD COLUMN stakeholder_email VARCHAR(255);
ALTER TABLE projects ADD COLUMN archival_date DATE;
ALTER TABLE employees ADD COLUMN security_clearance VARCHAR(50);
ALTER TABLE employees ADD COLUMN workspace_id VARCHAR(50);
ALTER TABLE employees ADD COLUMN supervisor_id INTEGER;
ALTER TABLE employees ADD COLUMN shift_pattern VARCHAR(50);
ALTER TABLE employees ADD COLUMN license_number VARCHAR(50);
ALTER TABLE departments ADD COLUMN floor_number INTEGER;
ALTER TABLE departments ADD COLUMN building_code VARCHAR(20);
ALTER TABLE departments ADD COLUMN zone_identifier VARCHAR(20);
ALTER TABLE departments ADD COLUMN emergency_ext VARCHAR(10);
ALTER TABLE departments ADD COLUMN access_level VARCHAR(20);