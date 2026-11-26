DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_user;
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
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE,
    hire_date DATE,
    salary INTEGER,
    dept_id INTEGER REFERENCES departments(dept_id),
    status VARCHAR(20) DEFAULT 'active'
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(100) NOT NULL,
    start_date DATE,
    end_date DATE,
    manager_id INTEGER REFERENCES employees(emp_id),
    priority INTEGER DEFAULT 1,
    project_type VARCHAR(50)
);

CREATE TABLE tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    description TEXT,
    assigned_to INTEGER REFERENCES employees(emp_id),
    due_date TIMESTAMP,
    is_completed BOOLEAN DEFAULT FALSE,
    estimated_hours INTEGER
);

CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    emp_id INTEGER REFERENCES employees(emp_id),
    role_name VARCHAR(50),
    assigned_date DATE
);

CREATE ROLE manager_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE analyst_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON departments TO manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON tasks TO manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_assignments TO manager_user;

GRANT SELECT ON departments TO analyst_user;
GRANT SELECT ON employees TO analyst_user;
GRANT SELECT ON projects TO analyst_user;
GRANT SELECT ON tasks TO analyst_user;
GRANT SELECT ON project_assignments TO analyst_user;

INSERT INTO departments (dept_id, dept_name, location, budget) VALUES (1, 'Engineering', 'New York', 500000);
INSERT INTO departments (dept_id, dept_name, location, budget) VALUES (2, 'HR', 'San Francisco', 200000);
INSERT INTO employees (emp_id, first_name, last_name, email, hire_date, salary, dept_id) VALUES (101, 'John', 'Doe', 'jdoe@corp.com', '2020-01-10', 85000, 1);
INSERT INTO employees (emp_id, first_name, last_name, email, hire_date, salary, dept_id) VALUES (102, 'Jane', 'Smith', 'jsmith@corp.com', '2021-03-15', 90000, 1);
INSERT INTO projects (project_id, project_name, start_date, manager_id, priority) VALUES (5001, 'Cloud Migration', '2023-05-01', 102, 1);
INSERT INTO tasks (task_id, project_id, description, assigned_to, estimated_hours) VALUES (9001, 5001, 'Refactor DB schema', 101, 40);
INSERT INTO project_assignments (assignment_id, project_id, emp_id, role_name, assigned_date) VALUES (1, 5001, 101, 'Lead', '2023-05-01');

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN description TEXT;
ALTER TABLE departments ADD COLUMN manager_email VARCHAR(100);
ALTER TABLE tasks ADD COLUMN severity_level VARCHAR(10);
ALTER TABLE project_assignments ADD COLUMN is_active BOOLEAN DEFAULT TRUE;

INSERT INTO departments (dept_id, dept_name, location, budget) VALUES (3, 'Finance', 'London', 350000);
INSERT INTO departments (dept_id, dept_name, location, budget) VALUES (4, 'Marketing', 'Berlin', 250000);
INSERT INTO employees (emp_id, first_name, last_name, email, hire_date, salary, dept_id) VALUES (103, 'Alice', 'Brown', 'abrown@corp.com', '2022-07-20', 75000, 2);
INSERT INTO employees (emp_id, first_name, last_name, email, hire_date, salary, dept_id) VALUES (104, 'Bob', 'Wilson', 'bwilson@corp.com', '2019-11-05', 95000, 3);
INSERT INTO employees (emp_id, first_name, last_name, email, hire_date, salary, dept_id) VALUES (105, 'Charlie', 'Davis', 'cdavis@corp.com', '2023-02-12', 65000, 4);
INSERT INTO projects (project_id, project_name, start_date, manager_id, priority) VALUES (5002, 'Quarterly Audit', '2023-09-01', 104, 2);
INSERT INTO projects (project_id, project_name, start_date, manager_id, priority) VALUES (5003, 'Global Campaign', '2023-10-01', 105, 3);
INSERT INTO tasks (task_id, project_id, description, assigned_to, estimated_hours) VALUES (9002, 5002, 'Gather reports', 104, 20);
INSERT INTO tasks (task_id, project_id, description, assigned_to, estimated_hours) VALUES (9003, 5003, 'Design banners', 105, 15);
INSERT INTO project_assignments (assignment_id, project_id, emp_id, role_name, assigned_date) VALUES (2, 5002, 104, 'Manager', '2023-09-01');
INSERT INTO project_assignments (assignment_id, project_id, emp_id, role_name, assigned_date) VALUES (3, 5003, 105, 'Designer', '2023-10-01');

ALTER TABLE tasks ADD COLUMN priority_score INTEGER DEFAULT 0;
ALTER TABLE projects ADD COLUMN client_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN address TEXT;
ALTER TABLE departments ADD COLUMN head_of_dept INTEGER;
ALTER TABLE project_assignments ADD COLUMN workload_percent INTEGER;

UPDATE tasks SET priority_score = 10 WHERE task_id = 9001;
UPDATE projects SET client_name = 'Alpha Corp' WHERE project_id = 5001;
UPDATE employees SET address = '123 Main St' WHERE emp_id = 101;
UPDATE departments SET head_of_dept = 101 WHERE dept_id = 1;
UPDATE project_assignments SET workload_percent = 80 WHERE assignment_id = 1;

INSERT INTO departments (dept_id, dept_name, location, budget) VALUES (5, 'Operations', 'Paris', 450000);
INSERT INTO employees (emp_id, first_name, last_name, email, hire_date, salary, dept_id) VALUES (106, 'Diana', 'Prince', 'dprince@corp.com', '2021-08-19', 88000, 5);
INSERT INTO projects (project_id, project_name, start_date, manager_id, priority) VALUES (5004, 'Ops Improvement', '2023-11-01', 106, 1);
INSERT INTO tasks (task_id, project_id, description, assigned_to, estimated_hours) VALUES (9004, 5004, 'Optimize workflow', 106, 30);
INSERT INTO project_assignments (assignment_id, project_id, emp_id, role_name, assigned_date) VALUES (4, 5004, 106, 'Lead', '2023-11-01');

ALTER TABLE employees ADD COLUMN nationality VARCHAR(50);
ALTER TABLE projects ADD COLUMN budget_estimate NUMERIC(15,2);
ALTER TABLE tasks ADD COLUMN complexity_index INTEGER;
ALTER TABLE departments ADD COLUMN foundation_year INTEGER;
ALTER TABLE project_assignments ADD COLUMN notes TEXT;