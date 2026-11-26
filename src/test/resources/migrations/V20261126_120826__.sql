DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS staff_user;

CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    location VARCHAR(255),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    metadata_info TEXT
);

CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    hire_date DATE NOT NULL,
    department_id INTEGER REFERENCES departments(department_id),
    salary INTEGER,
    job_title VARCHAR(100),
    phone_number VARCHAR(20),
    address_line1 VARCHAR(255),
    city VARCHAR(100),
    postal_code VARCHAR(20),
    country VARCHAR(100),
    is_manager BOOLEAN DEFAULT FALSE
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    budget_allocated INTEGER,
    status VARCHAR(50),
    priority_level INTEGER,
    manager_id INTEGER REFERENCES employees(employee_id),
    client_name VARCHAR(255),
    contract_value INTEGER,
    is_billable BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_members (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    role_name VARCHAR(100),
    hours_allocated INTEGER,
    joined_date DATE,
    is_lead BOOLEAN DEFAULT FALSE,
    special_notes TEXT
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_name VARCHAR(255) NOT NULL,
    assigned_to INTEGER REFERENCES employees(employee_id),
    due_date DATE,
    estimated_hours INTEGER,
    actual_hours INTEGER,
    completion_percentage INTEGER,
    status VARCHAR(50),
    complexity_score INTEGER,
    tags VARCHAR(500),
    is_urgent BOOLEAN DEFAULT FALSE,
    created_by INTEGER REFERENCES employees(employee_id)
);

CREATE ROLE manager_role;
CREATE ROLE staff_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON ALL TABLES IN SCHEMA public TO manager_role;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO staff_user;

INSERT INTO departments (name, location, budget, metadata_info) VALUES ('Engineering', 'New York', 5000000, 'Primary development hub');
INSERT INTO departments (name, location, budget, metadata_info) VALUES ('Marketing', 'London', 2000000, 'Global brand outreach');
INSERT INTO departments (name, location, budget, metadata_info) VALUES ('Human Resources', 'Berlin', 1000000, 'Internal operations');
INSERT INTO departments (name, location, budget, metadata_info) VALUES ('Sales', 'Tokyo', 3500000, 'Regional sales force');
INSERT INTO departments (name, location, budget, metadata_info) VALUES ('Operations', 'Austin', 4000000, 'Facility maintenance');

INSERT INTO employees (first_name, last_name, email, hire_date, department_id, salary, job_title) VALUES ('Alice', 'Smith', 'alice.s@corp.com', '2020-01-15', 1, 95000, 'Lead Engineer');
INSERT INTO employees (first_name, last_name, email, hire_date, department_id, salary, job_title) VALUES ('Bob', 'Johnson', 'bob.j@corp.com', '2021-03-22', 2, 85000, 'Marketing Manager');
INSERT INTO employees (first_name, last_name, email, hire_date, department_id, salary, job_title) VALUES ('Charlie', 'Davis', 'charlie.d@corp.com', '2019-11-05', 1, 92000, 'Senior Developer');
INSERT INTO employees (first_name, last_name, email, hire_date, department_id, salary, job_title) VALUES ('Diana', 'Evans', 'diana.e@corp.com', '2022-06-10', 4, 78000, 'Sales Representative');
INSERT INTO employees (first_name, last_name, email, hire_date, department_id, salary, job_title) VALUES ('Edward', 'Miller', 'edward.m@corp.com', '2018-09-30', 3, 72000, 'HR Specialist');

INSERT INTO projects (title, description, start_date, budget_allocated, status, manager_id) VALUES ('Project Alpha', 'Cloud migration', '2023-01-01', 500000, 'In Progress', 1);
INSERT INTO projects (title, description, start_date, budget_allocated, status, manager_id) VALUES ('Project Beta', 'Market research', '2023-02-15', 250000, 'Planning', 2);
INSERT INTO projects (title, description, start_date, budget_allocated, status, manager_id) VALUES ('Project Gamma', 'System audit', '2023-03-01', 100000, 'Completed', 1);

INSERT INTO project_members (project_id, employee_id, role_name, hours_allocated) VALUES (1, 1, 'Manager', 100);
INSERT INTO project_members (project_id, employee_id, role_name, hours_allocated) VALUES (1, 3, 'Developer', 200);
INSERT INTO project_members (project_id, employee_id, role_name, hours_allocated) VALUES (2, 2, 'Lead', 150);
INSERT INTO project_members (project_id, employee_id, role_name, hours_allocated) VALUES (3, 3, 'Consultant', 50);

INSERT INTO project_tasks (project_id, task_name, assigned_to, due_date, estimated_hours, status) VALUES (1, 'Define API', 1, '2023-04-01', 20, 'Pending');
INSERT INTO project_tasks (project_id, task_name, assigned_to, due_date, estimated_hours, status) VALUES (1, 'Write Documentation', 3, '2023-04-15', 40, 'In Progress');
INSERT INTO project_tasks (project_id, task_name, assigned_to, due_date, estimated_hours, status) VALUES (2, 'Gather Data', 2, '2023-05-01', 80, 'Pending');
INSERT INTO project_tasks (project_id, task_name, assigned_to, due_date, estimated_hours, status) VALUES (3, 'Review Logs', 3, '2023-03-20', 10, 'Completed');
INSERT INTO project_tasks (project_id, task_name, assigned_to, due_date, estimated_hours, status) VALUES (2, 'Analyze Trends', 2, '2023-06-01', 120, 'Pending');

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE projects ADD COLUMN project_manager_email VARCHAR(255);
ALTER TABLE projects ADD COLUMN is_confidential BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN department_head_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN priority_weight INTEGER;
ALTER TABLE project_tasks ADD COLUMN is_milestone BOOLEAN DEFAULT FALSE;
ALTER TABLE project_members ADD COLUMN security_clearance_level INTEGER;
ALTER TABLE employees ALTER COLUMN salary SET DEFAULT 0;
ALTER TABLE projects ALTER COLUMN status SET DEFAULT 'Pending';
ALTER TABLE departments ALTER COLUMN is_active SET DEFAULT TRUE;
ALTER TABLE project_tasks ALTER COLUMN status SET DEFAULT 'Not Started';
ALTER TABLE project_members ALTER COLUMN joined_date SET DEFAULT CURRENT_DATE;
ALTER TABLE employees ADD COLUMN office_building_code VARCHAR(50);
ALTER TABLE employees ADD COLUMN parking_spot_number INTEGER;
ALTER TABLE projects ADD COLUMN internal_code VARCHAR(50);
ALTER TABLE departments ADD COLUMN parent_department_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN risk_level VARCHAR(20);
ALTER TABLE employees ADD COLUMN last_login_date DATE;
ALTER TABLE employees ADD COLUMN preferred_language VARCHAR(10);
ALTER TABLE projects ADD COLUMN stakeholder_email VARCHAR(255);
ALTER TABLE projects ADD COLUMN approval_date DATE;
ALTER TABLE project_members ADD COLUMN performance_rating NUMERIC(3, 2);
ALTER TABLE project_tasks ADD COLUMN quality_score INTEGER;
ALTER TABLE project_tasks ADD COLUMN blockers_found INTEGER;
ALTER TABLE employees ADD COLUMN badge_id VARCHAR(50);
ALTER TABLE employees ADD COLUMN remote_work_status BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN resource_count INTEGER;
ALTER TABLE departments ADD COLUMN audit_code VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN retry_count INTEGER;