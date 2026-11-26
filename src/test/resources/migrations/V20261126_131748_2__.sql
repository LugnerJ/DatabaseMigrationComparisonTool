DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_milestones;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS analyst_role;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS readonly_user;

CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    department_name VARCHAR(255) NOT NULL,
    location VARCHAR(255),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    hire_date DATE,
    department_id INTEGER REFERENCES departments(department_id),
    salary INTEGER,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    manager_id INTEGER REFERENCES employees(employee_id),
    status VARCHAR(50)
);

CREATE TABLE project_milestones (
    milestone_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title VARCHAR(255),
    due_date DATE,
    is_completed BOOLEAN DEFAULT FALSE
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    milestone_id INTEGER REFERENCES project_milestones(milestone_id),
    task_description TEXT,
    priority INTEGER,
    assigned_employee_id INTEGER REFERENCES employees(employee_id)
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    role_description VARCHAR(255),
    hours_allocated INTEGER
);

CREATE ROLE analyst_role;
CREATE ROLE manager_role;
CREATE USER readonly_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT ON ALL TABLES IN SCHEMA public TO analyst_role;
GRANT SELECT, INSERT, UPDATE ON ALL TABLES IN SCHEMA public TO manager_role;
GRANT analyst_role TO readonly_user;

INSERT INTO departments (department_name, location, budget) VALUES ('Engineering', 'New York', 500000);
INSERT INTO departments (department_name, location, budget) VALUES ('Marketing', 'San Francisco', 250000);
INSERT INTO departments (department_name, location, budget) VALUES ('Human Resources', 'Chicago', 150000);
INSERT INTO departments (department_name, location, budget) VALUES ('Finance', 'Boston', 300000);
INSERT INTO departments (department_name, location, budget) VALUES ('Sales', 'Austin', 200000);

INSERT INTO employees (first_name, last_name, email, hire_date, department_id, salary) VALUES ('Alice', 'Smith', 'alice@company.com', '2020-01-15', 1, 95000);
INSERT INTO employees (first_name, last_name, email, hire_date, department_id, salary) VALUES ('Bob', 'Jones', 'bob@company.com', '2019-03-22', 1, 98000);
INSERT INTO employees (first_name, last_name, email, hire_date, department_id, salary) VALUES ('Charlie', 'Brown', 'charlie@company.com', '2021-06-10', 2, 75000);
INSERT INTO employees (first_name, last_name, email, hire_date, department_id, salary) VALUES ('David', 'Wilson', 'david@company.com', '2018-11-05', 3, 70000);
INSERT INTO employees (first_name, last_name, email, hire_date, department_id, salary) VALUES ('Eve', 'Davis', 'eve@company.com', '2022-02-12', 4, 85000);

INSERT INTO projects (project_name, start_date, end_date, manager_id, status) VALUES ('Cloud Migration', '2023-01-01', '2023-12-31', 1, 'In Progress');
INSERT INTO projects (project_name, start_date, end_date, manager_id, status) VALUES ('Website Redesign', '2023-03-01', '2023-09-01', 2, 'Planning');
INSERT INTO projects (project_name, start_date, end_date, manager_id, status) VALUES ('Annual Audit', '2023-06-01', '2023-08-30', 5, 'Active');

INSERT INTO project_milestones (project_id, title, due_date) VALUES (1, 'Initial Setup', '2023-03-31');
INSERT INTO project_milestones (project_id, title, due_date) VALUES (1, 'Data Transfer', '2023-06-30');
INSERT INTO project_milestones (project_id, title, due_date) VALUES (2, 'Design Approval', '2023-04-15');

INSERT INTO project_tasks (milestone_id, task_description, priority, assigned_employee_id) VALUES (1, 'Configure VPC', 1, 1);
INSERT INTO project_tasks (milestone_id, task_description, priority, assigned_employee_id) VALUES (1, 'Deploy Instances', 1, 2);
INSERT INTO project_tasks (milestone_id, task_description, priority, assigned_employee_id) VALUES (3, 'Create Mockups', 2, 3);

INSERT INTO project_assignments (project_id, employee_id, role_description, hours_allocated) VALUES (1, 1, 'Lead Architect', 160);
INSERT INTO project_assignments (project_id, employee_id, role_description, hours_allocated) VALUES (1, 2, 'Security Engineer', 120);
INSERT INTO project_assignments (project_id, employee_id, role_description, hours_allocated) VALUES (2, 3, 'Designer', 80);

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN address VARCHAR(500);
ALTER TABLE projects ADD COLUMN priority_level INTEGER;
ALTER TABLE projects ADD COLUMN internal_code VARCHAR(50);
ALTER TABLE departments ADD COLUMN manager_email VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE project_tasks ADD COLUMN completion_percentage INTEGER;
ALTER TABLE projects ADD COLUMN budget_estimate NUMERIC(15, 2);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE departments ADD COLUMN is_active BOOLEAN DEFAULT TRUE;
ALTER TABLE project_assignments ADD COLUMN is_primary BOOLEAN DEFAULT FALSE;
ALTER TABLE project_milestones ADD COLUMN priority_rank INTEGER;
ALTER TABLE projects ADD COLUMN category VARCHAR(100);
ALTER TABLE employees ADD COLUMN certification_level VARCHAR(50);
ALTER TABLE departments ADD COLUMN region VARCHAR(100);
ALTER TABLE projects ADD COLUMN risk_factor INTEGER;
ALTER TABLE project_tasks ADD COLUMN dependency_id INTEGER;
ALTER TABLE project_milestones ADD COLUMN description TEXT;
ALTER TABLE project_assignments ADD COLUMN rate_per_hour NUMERIC(10, 2);
ALTER TABLE employees ADD COLUMN last_review_date DATE;