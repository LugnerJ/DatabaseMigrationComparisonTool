DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_user;
DROP ROLE IF EXISTS analyst_user;

CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    budget NUMERIC(15, 2)
);

CREATE TABLE employees (
    emp_id INTEGER PRIMARY KEY,
    first_name VARCHAR(50),
    last_name VARCHAR(50),
    dept_id INTEGER REFERENCES departments(dept_id),
    hire_date DATE,
    salary NUMERIC(12, 2)
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(100),
    start_date DATE,
    end_date DATE,
    status VARCHAR(20)
);

CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    emp_id INTEGER REFERENCES employees(emp_id),
    role VARCHAR(50)
);

CREATE TABLE tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    assigned_to INTEGER REFERENCES employees(emp_id),
    description TEXT,
    priority INTEGER,
    due_date DATE
);

CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    comment_text TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    assigned_date DATE,
    notes VARCHAR(255)
);

CREATE ROLE manager_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE analyst_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO manager_user;
GRANT SELECT, INSERT, UPDATE ON employees TO manager_user;
GRANT SELECT, INSERT, UPDATE ON projects TO manager_user;
GRANT SELECT, INSERT, UPDATE ON project_members TO manager_user;
GRANT SELECT, INSERT, UPDATE ON tasks TO manager_user;
GRANT SELECT, INSERT, UPDATE ON task_comments TO manager_user;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO manager_user;

GRANT SELECT ON departments TO analyst_user;
GRANT SELECT ON employees TO analyst_user;
GRANT SELECT ON projects TO analyst_user;
GRANT SELECT ON project_members TO analyst_user;
GRANT SELECT ON tasks TO analyst_user;
GRANT SELECT ON task_comments TO analyst_user;
GRANT SELECT ON project_assignments TO analyst_user;

ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE departments ADD COLUMN head_count INTEGER;
ALTER TABLE departments ADD COLUMN location VARCHAR(100);
ALTER TABLE departments ADD COLUMN active BOOLEAN;
ALTER TABLE departments ADD COLUMN region VARCHAR(50);

ALTER TABLE employees ADD COLUMN email VARCHAR(100);
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN address TEXT;
ALTER TABLE employees ADD COLUMN job_title VARCHAR(50);
ALTER TABLE employees ADD COLUMN is_remote BOOLEAN;

ALTER TABLE projects ADD COLUMN priority_level INTEGER;
ALTER TABLE projects ADD COLUMN client_name VARCHAR(100);
ALTER TABLE projects ADD COLUMN total_budget NUMERIC(15, 2);
ALTER TABLE projects ADD COLUMN sponsor VARCHAR(100);
ALTER TABLE projects ADD COLUMN methodology VARCHAR(50);

ALTER TABLE tasks ADD COLUMN estimated_hours NUMERIC(5, 2);
ALTER TABLE tasks ADD COLUMN actual_hours NUMERIC(5, 2);
ALTER TABLE tasks ADD COLUMN completion_percentage INTEGER;
ALTER TABLE tasks ADD COLUMN blocker_reason TEXT;
ALTER TABLE tasks ADD COLUMN is_urgent BOOLEAN;

INSERT INTO departments (dept_id, dept_name, budget, internal_code, head_count, location, active, region) VALUES (1, 'Engineering', 500000.00, 'ENG-01', 50, 'New York', TRUE, 'North');
INSERT INTO departments (dept_id, dept_name, budget, internal_code, head_count, location, active, region) VALUES (2, 'Marketing', 200000.00, 'MKT-01', 20, 'London', TRUE, 'Europe');
INSERT INTO departments (dept_id, dept_name, budget, internal_code, head_count, location, active, region) VALUES (3, 'HR', 100000.00, 'HR-01', 10, 'Tokyo', TRUE, 'Asia');
INSERT INTO departments (dept_id, dept_name, budget, internal_code, head_count, location, active, region) VALUES (4, 'Sales', 300000.00, 'SAL-01', 30, 'Berlin', TRUE, 'Europe');
INSERT INTO departments (dept_id, dept_name, budget, internal_code, head_count, location, active, region) VALUES (5, 'Research', 400000.00, 'RES-01', 25, 'Paris', TRUE, 'Europe');

INSERT INTO employees (emp_id, first_name, last_name, dept_id, hire_date, salary, email, phone_number, address, job_title, is_remote) VALUES (101, 'Alice', 'Smith', 1, '2020-01-15', 85000.00, 'alice.smith@corp.com', '555-0101', '123 Pine St', 'Senior Engineer', TRUE);
INSERT INTO employees (emp_id, first_name, last_name, dept_id, hire_date, salary, email, phone_number, address, job_title, is_remote) VALUES (102, 'Bob', 'Jones', 1, '2021-03-22', 72000.00, 'bob.jones@corp.com', '555-0102', '456 Oak St', 'Junior Engineer', FALSE);
INSERT INTO employees (emp_id, first_name, last_name, dept_id, hire_date, salary, email, phone_number, address, job_title, is_remote) VALUES (103, 'Charlie', 'Brown', 2, '2019-07-10', 65000.00, 'charlie.brown@corp.com', '555-0103', '789 Elm St', 'Marketing Manager', TRUE);
INSERT INTO employees (emp_id, first_name, last_name, dept_id, hire_date, salary, email, phone_number, address, job_title, is_remote) VALUES (104, 'David', 'Wilson', 3, '2022-02-14', 55000.00, 'david.wilson@corp.com', '555-0104', '101 Maple St', 'HR Specialist', FALSE);
INSERT INTO employees (emp_id, first_name, last_name, dept_id, hire_date, salary, email, phone_number, address, job_title, is_remote) VALUES (105, 'Eve', 'Davis', 4, '2023-05-30', 90000.00, 'eve.davis@corp.com', '555-0105', '202 Birch St', 'Sales Director', TRUE);