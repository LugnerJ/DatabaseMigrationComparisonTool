DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS analyst_user;

CREATE TABLE departments (
    department_id INTEGER PRIMARY KEY,
    department_name VARCHAR(100) NOT NULL,
    budget NUMERIC(15, 2),
    location VARCHAR(100),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    employee_id INTEGER PRIMARY KEY,
    first_name VARCHAR(50),
    last_name VARCHAR(50),
    email VARCHAR(100) UNIQUE,
    hire_date DATE,
    department_id INTEGER REFERENCES departments(department_id),
    salary INTEGER,
    status VARCHAR(20)
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(200),
    start_date DATE,
    end_date DATE,
    department_id INTEGER REFERENCES departments(department_id),
    priority INTEGER,
    budget_allocated INTEGER
);

CREATE TABLE project_members (
    member_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    role_description VARCHAR(100),
    joined_date DATE
);

CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_name VARCHAR(255),
    assigned_to INTEGER REFERENCES employees(employee_id),
    due_date DATE,
    is_completed BOOLEAN DEFAULT FALSE,
    estimated_hours INTEGER
);

CREATE ROLE manager_role;
CREATE ROLE analyst_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO manager_role;
GRANT SELECT, INSERT, UPDATE ON employees TO manager_role;
GRANT SELECT, INSERT, UPDATE ON projects TO manager_role;
GRANT SELECT ON departments TO analyst_user;
GRANT SELECT ON employees TO analyst_user;
GRANT SELECT ON projects TO analyst_user;
GRANT manager_role TO analyst_user;

INSERT INTO departments (department_id, department_name, budget, location) VALUES (1, 'Engineering', 500000, 'New York');
INSERT INTO departments (department_id, department_name, budget, location) VALUES (2, 'Sales', 300000, 'London');
INSERT INTO departments (department_id, department_name, budget, location) VALUES (3, 'Marketing', 250000, 'Berlin');
INSERT INTO departments (department_id, department_name, budget, location) VALUES (4, 'HR', 150000, 'Tokyo');
INSERT INTO departments (department_id, department_name, budget, location) VALUES (5, 'Finance', 400000, 'Paris');

INSERT INTO employees (employee_id, first_name, last_name, email, hire_date, department_id, salary, status) VALUES (101, 'John', 'Doe', 'john.doe@company.com', '2020-01-15', 1, 85000, 'Active');
INSERT INTO employees (employee_id, first_name, last_name, email, hire_date, department_id, salary, status) VALUES (102, 'Jane', 'Smith', 'jane.smith@company.com', '2021-03-22', 1, 92000, 'Active');
INSERT INTO employees (employee_id, first_name, last_name, email, hire_date, department_id, salary, status) VALUES (103, 'Robert', 'Brown', 'robert.brown@company.com', '2019-11-05', 2, 75000, 'Active');
INSERT INTO employees (employee_id, first_name, last_name, email, hire_date, department_id, salary, status) VALUES (104, 'Emily', 'Davis', 'emily.davis@company.com', '2022-06-10', 3, 68000, 'Active');
INSERT INTO employees (employee_id, first_name, last_name, email, hire_date, department_id, salary, status) VALUES (105, 'Michael', 'Wilson', 'michael.wilson@company.com', '2023-01-20', 4, 62000, 'Active');

INSERT INTO projects (project_id, project_name, start_date, end_date, department_id, priority, budget_allocated) VALUES (1, 'Cloud Migration', '2023-01-01', '2023-12-31', 1, 1, 150000);
INSERT INTO projects (project_id, project_name, start_date, end_date, department_id, priority, budget_allocated) VALUES (2, 'Q3 Sales Campaign', '2023-07-01', '2023-09-30', 2, 2, 50000);
INSERT INTO projects (project_id, project_name, start_date, end_date, department_id, priority, budget_allocated) VALUES (3, 'Brand Refresh', '2023-04-01', '2023-10-01', 3, 3, 75000);

INSERT INTO project_tasks (task_id, project_id, task_name, assigned_to, due_date, is_completed, estimated_hours) VALUES (1, 1, 'Architecture Design', 101, '2023-02-15', TRUE, 40);
INSERT INTO project_tasks (task_id, project_id, task_name, assigned_to, due_date, is_completed, estimated_hours) VALUES (2, 1, 'Infrastructure Setup', 102, '2023-03-30', FALSE, 80);
INSERT INTO project_tasks (task_id, project_id, task_name, assigned_to, due_date, is_completed, estimated_hours) VALUES (3, 2, 'Lead Outreach', 103, '2023-08-15', FALSE, 120);

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(50);
ALTER TABLE projects ADD COLUMN project_lead VARCHAR(100);
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE project_tasks ADD COLUMN priority_level INTEGER;
ALTER TABLE project_members ADD COLUMN hours_allocated INTEGER;