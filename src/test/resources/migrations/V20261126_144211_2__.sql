DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS developer_user;
DROP USER IF EXISTS analyst_user;

CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    dept_name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    manager_id INTEGER
);

CREATE TABLE employees (
    emp_id INTEGER PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    salary NUMERIC(12, 2),
    hire_date DATE DEFAULT CURRENT_DATE,
    dept_id INTEGER REFERENCES departments(dept_id)
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(255),
    start_date DATE,
    end_date DATE,
    status VARCHAR(50),
    priority INTEGER DEFAULT 1
);

CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    assigned_emp_id INTEGER REFERENCES employees(emp_id),
    task_description TEXT,
    due_date TIMESTAMP,
    is_completed BOOLEAN DEFAULT FALSE
);

CREATE USER developer_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER analyst_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON departments TO developer_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO developer_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO developer_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO developer_user;
GRANT SELECT ON departments TO analyst_user;
GRANT SELECT ON employees TO analyst_user;
GRANT SELECT ON projects TO analyst_user;
GRANT SELECT ON project_tasks TO analyst_user;

INSERT INTO departments (dept_id, dept_name, budget, manager_id) VALUES (1, 'Engineering', 500000.00, 101);
INSERT INTO departments (dept_id, dept_name, budget, manager_id) VALUES (2, 'HR', 150000.00, 102);
INSERT INTO departments (dept_id, dept_name, budget, manager_id) VALUES (3, 'Marketing', 250000.00, 103);
INSERT INTO departments (dept_id, dept_name, budget, manager_id) VALUES (4, 'Sales', 300000.00, 104);
INSERT INTO departments (dept_id, dept_name, budget, manager_id) VALUES (5, 'Support', 200000.00, 105);

INSERT INTO employees (emp_id, first_name, last_name, email, salary, dept_id) VALUES (101, 'John', 'Doe', 'john.doe@corp.com', 85000.00, 1);
INSERT INTO employees (emp_id, first_name, last_name, email, salary, dept_id) VALUES (102, 'Jane', 'Smith', 'jane.smith@corp.com', 75000.00, 2);
INSERT INTO employees (emp_id, first_name, last_name, email, salary, dept_id) VALUES (103, 'Alice', 'Brown', 'alice.brown@corp.com', 72000.00, 3);
INSERT INTO employees (emp_id, first_name, last_name, email, salary, dept_id) VALUES (104, 'Bob', 'Wilson', 'bob.wilson@corp.com', 68000.00, 4);
INSERT INTO employees (emp_id, first_name, last_name, email, salary, dept_id) VALUES (105, 'Charlie', 'Davis', 'charlie.davis@corp.com', 60000.00, 5);

INSERT INTO projects (project_id, project_name, start_date, end_date, status, priority) VALUES (1, 'Cloud Migration', '2023-01-01', '2024-01-01', 'Active', 1);
INSERT INTO projects (project_id, project_name, start_date, end_date, status, priority) VALUES (2, 'HR Portal Update', '2023-02-15', '2023-08-15', 'Planning', 2);
INSERT INTO projects (project_id, project_name, start_date, end_date, status, priority) VALUES (3, 'Campaign Alpha', '2023-03-01', '2023-12-31', 'Active', 3);
INSERT INTO projects (project_id, project_name, start_date, end_date, status, priority) VALUES (4, 'Market Expansion', '2023-06-01', '2024-06-01', 'Proposed', 4);
INSERT INTO projects (project_id, project_name, start_date, end_date, status, priority) VALUES (5, 'Customer Retention', '2023-04-10', '2023-10-10', 'Active', 2);

INSERT INTO project_tasks (task_id, project_id, assigned_emp_id, task_description, due_date, is_completed) VALUES (1001, 1, 101, 'Design Architecture', '2023-04-01 12:00:00', TRUE);
INSERT INTO project_tasks (task_id, project_id, assigned_emp_id, task_description, due_date, is_completed) VALUES (1002, 1, 101, 'Setup Kubernetes', '2023-05-01 12:00:00', FALSE);
INSERT INTO project_tasks (task_id, project_id, assigned_emp_id, task_description, due_date, is_completed) VALUES (2001, 2, 102, 'Database Schema', '2023-06-01 12:00:00', FALSE);
INSERT INTO project_tasks (task_id, project_id, assigned_emp_id, task_description, due_date, is_completed) VALUES (3001, 3, 103, 'Ad Creative', '2023-07-01 12:00:00', FALSE);
INSERT INTO project_tasks (task_id, project_id, assigned_emp_id, task_description, due_date, is_completed) VALUES (5001, 5, 105, 'Call Customers', '2023-08-01 12:00:00', FALSE);

ALTER TABLE employees ADD COLUMN active BOOLEAN DEFAULT TRUE;
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN address TEXT;
ALTER TABLE projects ADD COLUMN budget_estimate NUMERIC(15, 2);
ALTER TABLE projects ADD COLUMN sponsor_id INTEGER;
ALTER TABLE departments ADD COLUMN office_location VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN priority_level INTEGER DEFAULT 1;
ALTER TABLE project_tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE project_tasks ADD COLUMN actual_hours INTEGER;
ALTER TABLE project_tasks ADD COLUMN comments TEXT;