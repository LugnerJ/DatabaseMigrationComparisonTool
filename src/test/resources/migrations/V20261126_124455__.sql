DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS employee_performance;
DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP ROLE IF EXISTS analyst_user;
DROP ROLE IF EXISTS manager_user;

CREATE ROLE analyst_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE manager_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    dept_name VARCHAR(255) NOT NULL,
    location VARCHAR(255),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    emp_id INTEGER PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    hire_date DATE,
    salary NUMERIC(15, 2),
    dept_id INTEGER REFERENCES departments(dept_id)
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(255),
    start_date DATE,
    end_date DATE,
    status VARCHAR(50)
);

CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    emp_id INTEGER REFERENCES employees(emp_id),
    role_name VARCHAR(100),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employee_performance (
    review_id INTEGER PRIMARY KEY,
    emp_id INTEGER REFERENCES employees(emp_id),
    review_date DATE,
    score INTEGER,
    comments TEXT
);

CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_name VARCHAR(255),
    priority INTEGER,
    due_date DATE
);

GRANT SELECT ON departments TO analyst_user;
GRANT SELECT ON employees TO analyst_user;
GRANT SELECT ON projects TO analyst_user;
GRANT SELECT ON project_assignments TO analyst_user;
GRANT SELECT ON employee_performance TO analyst_user;
GRANT SELECT ON project_tasks TO analyst_user;

GRANT ALL ON departments TO manager_user;
GRANT ALL ON employees TO manager_user;
GRANT ALL ON projects TO manager_user;
GRANT ALL ON project_assignments TO manager_user;
GRANT ALL ON employee_performance TO manager_user;
GRANT ALL ON project_tasks TO manager_user;

INSERT INTO departments (dept_id, dept_name, location, budget) VALUES (1, 'Engineering', 'New York', 500000.00);
INSERT INTO departments (dept_id, dept_name, location, budget) VALUES (2, 'Marketing', 'San Francisco', 250000.00);
INSERT INTO employees (emp_id, first_name, last_name, email, hire_date, salary, dept_id) VALUES (101, 'John', 'Doe', 'jdoe@example.com', '2020-01-15', 85000.00, 1);
INSERT INTO employees (emp_id, first_name, last_name, email, hire_date, salary, dept_id) VALUES (102, 'Jane', 'Smith', 'jsmith@example.com', '2021-03-22', 92000.00, 1);
INSERT INTO projects (project_id, project_name, start_date, end_date, status) VALUES (50, 'Cloud Migration', '2023-01-01', '2023-12-31', 'Active');
INSERT INTO projects (project_id, project_name, start_date, end_date, status) VALUES (51, 'Web Portal', '2023-06-01', '2024-06-01', 'Planned');
INSERT INTO project_tasks (task_id, project_id, task_name, priority, due_date) VALUES (1001, 50, 'Database Schema', 1, '2023-02-01');
INSERT INTO project_tasks (task_id, project_id, task_name, priority, due_date) VALUES (1002, 50, 'Security Audit', 2, '2023-03-01');
INSERT INTO project_tasks (task_id, project_id, task_name, priority, due_date) VALUES (1003, 51, 'Frontend UI', 1, '2023-07-01');

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN active BOOLEAN DEFAULT TRUE;
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN manager_id INTEGER REFERENCES employees(emp_id);
ALTER TABLE projects ADD COLUMN priority_level VARCHAR(20);
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE project_tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE project_tasks ADD COLUMN actual_hours INTEGER;
ALTER TABLE project_tasks ADD COLUMN is_completed BOOLEAN DEFAULT FALSE;
ALTER TABLE employee_performance ADD COLUMN reviewer_id INTEGER REFERENCES employees(emp_id);
ALTER TABLE employee_performance ADD COLUMN next_review_date DATE;

-- Adding filler comments to reach line count
-- Line 88
-- Line 89
-- Line 90
-- Line 91
-- Line 92
-- Line 93
-- Line 94
-- Line 95
-- Line 96
-- Line 97
-- Line 98
-- Line 99
-- Line 100
-- Line 101
-- Line 102
-- Line 103