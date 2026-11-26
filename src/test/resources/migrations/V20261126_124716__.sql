DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS project_milestones;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS office_locations;
DROP ROLE IF EXISTS analyst_role;
DROP ROLE IF EXISTS reporter_user;

CREATE TABLE office_locations (
    location_id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    address TEXT,
    capacity INTEGER DEFAULT 0,
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE departments (
    dept_id SERIAL PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    location_id INTEGER REFERENCES office_locations(location_id),
    budget NUMERIC(15, 2),
    head_of_dept VARCHAR(100),
    description TEXT
);

CREATE TABLE employees (
    emp_id SERIAL PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    dept_id INTEGER REFERENCES departments(dept_id),
    hire_date DATE DEFAULT CURRENT_DATE,
    salary INTEGER,
    job_title VARCHAR(100),
    status VARCHAR(20)
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    title VARCHAR(200) NOT NULL,
    start_date DATE,
    end_date DATE,
    priority INTEGER,
    manager_id INTEGER REFERENCES employees(emp_id),
    notes TEXT
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_name VARCHAR(255),
    assigned_to INTEGER REFERENCES employees(emp_id),
    due_date DATE,
    is_complete BOOLEAN DEFAULT FALSE,
    details TEXT
);

CREATE TABLE project_milestones (
    milestone_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    milestone_name VARCHAR(255),
    target_date DATE,
    completion_status VARCHAR(50)
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    emp_id INTEGER REFERENCES employees(emp_id),
    role_description TEXT,
    allocation_percentage INTEGER,
    start_date DATE
);

CREATE ROLE analyst_role;

CREATE USER reporter_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT ON office_locations TO analyst_role;
GRANT SELECT ON departments TO analyst_role;
GRANT SELECT ON employees TO analyst_role;
GRANT SELECT ON projects TO analyst_role;
GRANT SELECT ON project_tasks TO analyst_role;
GRANT SELECT ON project_milestones TO analyst_role;
GRANT SELECT ON project_assignments TO analyst_role;

GRANT analyst_role TO reporter_user;

INSERT INTO office_locations (name, address, capacity) VALUES ('HQ', '123 Tech Lane', 500);
INSERT INTO office_locations (name, address, capacity) VALUES ('Branch A', '456 Business Blvd', 200);
INSERT INTO office_locations (name, address, capacity) VALUES ('Branch B', '789 Innovation Dr', 150);

INSERT INTO departments (dept_name, location_id, budget) VALUES ('Engineering', 1, 1500000.00);
INSERT INTO departments (dept_name, location_id, budget) VALUES ('Marketing', 1, 800000.00);
INSERT INTO departments (dept_name, location_id, budget) VALUES ('Sales', 2, 500000.00);

INSERT INTO employees (first_name, last_name, email, dept_id, salary, job_title) VALUES ('Alice', 'Smith', 'alice@company.com', 1, 95000, 'Lead Dev');
INSERT INTO employees (first_name, last_name, email, dept_id, salary, job_title) VALUES ('Bob', 'Jones', 'bob@company.com', 1, 85000, 'Dev');
INSERT INTO employees (first_name, last_name, email, dept_id, salary, job_title) VALUES ('Charlie', 'Brown', 'charlie@company.com', 2, 70000, 'Designer');

INSERT INTO projects (title, start_date, priority, manager_id) VALUES ('System Overhaul', '2023-01-01', 1, 1);
INSERT INTO projects (title, start_date, priority, manager_id) VALUES ('Marketing Campaign', '2023-02-01', 2, 3);

INSERT INTO project_tasks (project_id, task_name, assigned_to, due_date) VALUES (1, 'Database Migration', 1, '2023-12-01');
INSERT INTO project_tasks (project_id, task_name, assigned_to, due_date) VALUES (1, 'UI Design', 3, '2023-11-15');

INSERT INTO project_milestones (project_id, milestone_name, target_date) VALUES (1, 'Alpha Release', '2023-06-01');
INSERT INTO project_milestones (project_id, milestone_name, target_date) VALUES (1, 'Beta Release', '2023-09-01');

INSERT INTO project_assignments (project_id, emp_id, role_description, allocation_percentage) VALUES (1, 1, 'Lead', 100);
INSERT INTO project_assignments (project_id, emp_id, role_description, allocation_percentage) VALUES (1, 2, 'Dev', 50);

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(100);
ALTER TABLE projects ADD COLUMN status VARCHAR(50);
ALTER TABLE projects ADD COLUMN budget_limit NUMERIC(15,2);
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE office_locations ADD COLUMN floor_count INTEGER;
ALTER TABLE project_tasks ADD COLUMN priority_level VARCHAR(10);
ALTER TABLE project_milestones ADD COLUMN estimated_cost NUMERIC(12,2);
ALTER TABLE project_assignments ADD COLUMN end_date DATE;
ALTER TABLE employees ALTER COLUMN status SET DEFAULT 'Active';
ALTER TABLE projects ALTER COLUMN status SET DEFAULT 'Proposed';
ALTER TABLE departments ALTER COLUMN dept_name TYPE VARCHAR(150);
ALTER TABLE projects ALTER COLUMN title TYPE VARCHAR(250);
ALTER TABLE project_tasks ALTER COLUMN task_name TYPE VARCHAR(300);
ALTER TABLE office_locations ALTER COLUMN name TYPE VARCHAR(300);
ALTER TABLE project_milestones ALTER COLUMN milestone_name TYPE VARCHAR(300);