DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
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
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    emp_id INTEGER PRIMARY KEY,
    first_name VARCHAR(50),
    last_name VARCHAR(50),
    email VARCHAR(100) UNIQUE,
    dept_id INTEGER REFERENCES departments(dept_id),
    hire_date DATE,
    salary INTEGER,
    active BOOLEAN DEFAULT TRUE
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(200),
    start_date DATE,
    end_date DATE,
    status VARCHAR(50),
    priority INTEGER
);

CREATE TABLE project_members (
    member_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    emp_id INTEGER REFERENCES employees(emp_id),
    role_name VARCHAR(50),
    assignment_date DATE
);

CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_description TEXT,
    assigned_to INTEGER REFERENCES employees(emp_id),
    due_date DATE,
    completion_percentage INTEGER
);

CREATE ROLE manager_role;
CREATE ROLE analyst_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO manager_role;
GRANT SELECT, INSERT, UPDATE ON employees TO manager_role;
GRANT SELECT, INSERT, UPDATE ON projects TO manager_role;
GRANT SELECT, INSERT, UPDATE ON project_members TO manager_role;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO manager_role;
GRANT SELECT ON departments TO analyst_user;
GRANT SELECT ON employees TO analyst_user;
GRANT SELECT ON projects TO analyst_user;
GRANT SELECT ON project_tasks TO analyst_user;

INSERT INTO departments (dept_id, dept_name, location, budget) VALUES (1, 'Engineering', 'New York', 500000);
INSERT INTO departments (dept_id, dept_name, location, budget) VALUES (2, 'Sales', 'London', 300000);
INSERT INTO departments (dept_id, dept_name, location, budget) VALUES (3, 'HR', 'Tokyo', 150000);
INSERT INTO departments (dept_id, dept_name, location, budget) VALUES (4, 'Marketing', 'Paris', 200000);
INSERT INTO departments (dept_id, dept_name, location, budget) VALUES (5, 'Legal', 'Berlin', 250000);

INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, hire_date, salary) VALUES (101, 'Alice', 'Smith', 'alice@company.com', 1, '2020-01-15', 85000);
INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, hire_date, salary) VALUES (102, 'Bob', 'Jones', 'bob@company.com', 1, '2021-03-22', 92000);
INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, hire_date, salary) VALUES (103, 'Charlie', 'Brown', 'charlie@company.com', 2, '2019-07-10', 70000);
INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, hire_date, salary) VALUES (104, 'David', 'Miller', 'david@company.com', 2, '2022-11-05', 72000);
INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, hire_date, salary) VALUES (105, 'Eve', 'Davis', 'eve@company.com', 3, '2021-02-14', 60000);

INSERT INTO projects (project_id, project_name, start_date, end_date, status, priority) VALUES (1, 'Cloud Migration', '2023-01-01', '2023-12-31', 'In Progress', 1);
INSERT INTO projects (project_id, project_name, start_date, end_date, status, priority) VALUES (2, 'CRM Upgrade', '2023-06-01', '2024-06-01', 'Planning', 2);
INSERT INTO projects (project_id, project_name, start_date, end_date, status, priority) VALUES (3, 'Web Portal', '2023-08-15', '2024-02-15', 'In Progress', 1);

INSERT INTO project_members (member_id, project_id, emp_id, role_name, assignment_date) VALUES (1, 1, 101, 'Lead', '2023-01-01');
INSERT INTO project_members (member_id, project_id, emp_id, role_name, assignment_date) VALUES (2, 1, 102, 'Developer', '2023-01-15');
INSERT INTO project_members (member_id, project_id, emp_id, role_name, assignment_date) VALUES (3, 2, 103, 'Manager', '2023-06-01');
INSERT INTO project_members (member_id, project_id, emp_id, role_name, assignment_date) VALUES (4, 3, 104, 'Developer', '2023-08-15');
INSERT INTO project_members (member_id, project_id, emp_id, role_name, assignment_date) VALUES (5, 3, 101, 'Architect', '2023-08-20');

INSERT INTO project_tasks (task_id, project_id, task_description, assigned_to, due_date, completion_percentage) VALUES (1, 1, 'Architecture Design', 101, '2023-02-01', 100);
INSERT INTO project_tasks (task_id, project_id, task_description, assigned_to, due_date, completion_percentage) VALUES (2, 1, 'Infrastructure Setup', 102, '2023-03-01', 80);
INSERT INTO project_tasks (task_id, project_id, task_description, assigned_to, due_date, completion_percentage) VALUES (3, 2, 'Requirements Gathering', 103, '2023-07-01', 50);
INSERT INTO project_tasks (task_id, project_id, task_description, assigned_to, due_date, completion_percentage) VALUES (4, 3, 'Frontend Prototype', 104, '2023-09-01', 20);
INSERT INTO project_tasks (task_id, project_id, task_description, assigned_to, due_date, completion_percentage) VALUES (5, 1, 'Security Review', 101, '2023-11-01', 0);

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN manager_id INTEGER REFERENCES employees(emp_id);
ALTER TABLE departments ADD COLUMN description TEXT;
ALTER TABLE project_tasks ADD COLUMN priority_level INTEGER;
ALTER TABLE project_members ADD COLUMN hours_allocated INTEGER;
ALTER TABLE employees ADD COLUMN address TEXT;
ALTER TABLE projects ADD COLUMN budget_estimate NUMERIC(15, 2);
ALTER TABLE departments ADD COLUMN head_of_department INTEGER;
ALTER TABLE project_tasks ADD COLUMN dependencies VARCHAR(255);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(100);