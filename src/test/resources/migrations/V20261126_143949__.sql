DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS intern_user;

CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    dept_name VARCHAR(255) NOT NULL,
    location VARCHAR(255),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    emp_id INTEGER PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    hire_date DATE NOT NULL,
    salary INTEGER,
    dept_id INTEGER REFERENCES departments(dept_id),
    is_active BOOLEAN DEFAULT TRUE,
    job_title VARCHAR(100)
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    manager_id INTEGER REFERENCES employees(emp_id),
    status VARCHAR(50),
    priority INTEGER,
    budget_allocated INTEGER
);

CREATE TABLE tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_description TEXT,
    assigned_to INTEGER REFERENCES employees(emp_id),
    due_date TIMESTAMP WITH TIME ZONE,
    estimated_hours INTEGER,
    actual_hours INTEGER,
    completion_percentage INTEGER
);

CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    emp_id INTEGER REFERENCES employees(emp_id),
    role_description VARCHAR(255),
    start_date DATE,
    end_date DATE,
    is_lead BOOLEAN DEFAULT FALSE
);

CREATE ROLE manager_role;
CREATE ROLE intern_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT ON departments TO manager_role;
GRANT SELECT ON employees TO manager_role;
GRANT SELECT, INSERT, UPDATE ON projects TO manager_role;
GRANT SELECT, INSERT, UPDATE ON tasks TO manager_role;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO manager_role;
GRANT manager_role TO intern_user;

INSERT INTO departments (dept_id, dept_name, location, budget) VALUES (1, 'Engineering', 'New York', 500000);
INSERT INTO departments (dept_id, dept_name, location, budget) VALUES (2, 'Marketing', 'London', 250000);
INSERT INTO departments (dept_id, dept_name, location, budget) VALUES (3, 'HR', 'Tokyo', 150000);

INSERT INTO employees (emp_id, first_name, last_name, email, hire_date, salary, dept_id, job_title) VALUES (101, 'Alice', 'Smith', 'alice@company.com', '2020-01-15', 85000, 1, 'Lead Dev');
INSERT INTO employees (emp_id, first_name, last_name, email, hire_date, salary, dept_id, job_title) VALUES (102, 'Bob', 'Jones', 'bob@company.com', '2021-03-22', 60000, 2, 'Marketing Lead');
INSERT INTO employees (emp_id, first_name, last_name, email, hire_date, salary, dept_id, job_title) VALUES (103, 'Charlie', 'Brown', 'charlie@company.com', '2022-06-10', 55000, 1, 'Junior Dev');

INSERT INTO projects (project_id, project_name, start_date, end_date, manager_id, status, priority, budget_allocated) VALUES (1, 'Cloud Migration', '2023-01-01', '2023-12-31', 101, 'In Progress', 1, 100000);
INSERT INTO projects (project_id, project_name, start_date, end_date, manager_id, status, priority, budget_allocated) VALUES (2, 'Marketing Campaign', '2023-02-01', '2023-08-01', 102, 'Planned', 2, 50000);

INSERT INTO tasks (task_id, project_id, task_description, assigned_to, due_date, estimated_hours, actual_hours, completion_percentage) VALUES (501, 1, 'Setup Database Cluster', 101, '2023-06-01 17:00:00', 40, 35, 90);
INSERT INTO tasks (task_id, project_id, task_description, assigned_to, due_date, estimated_hours, actual_hours, completion_percentage) VALUES (502, 1, 'Migrate User Data', 103, '2023-07-01 17:00:00', 80, 20, 25);
INSERT INTO tasks (task_id, project_id, task_description, assigned_to, due_date, estimated_hours, actual_hours, completion_percentage) VALUES (503, 2, 'Prepare Social Assets', 102, '2023-06-15 12:00:00', 20, 0, 0);

INSERT INTO project_assignments (assignment_id, project_id, emp_id, role_description, start_date, is_lead) VALUES (1001, 1, 101, 'Tech Lead', '2023-01-01', TRUE);
INSERT INTO project_assignments (assignment_id, project_id, emp_id, role_description, start_date, is_lead) VALUES (1002, 1, 103, 'Developer', '2023-01-01', FALSE);
INSERT INTO project_assignments (assignment_id, project_id, emp_id, role_description, start_date, is_lead) VALUES (1003, 2, 102, 'Marketing Manager', '2023-02-01', TRUE);

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(100);
ALTER TABLE projects ADD COLUMN project_notes TEXT;
ALTER TABLE projects ADD COLUMN version_code VARCHAR(10);
ALTER TABLE tasks ADD COLUMN task_priority VARCHAR(20);
ALTER TABLE tasks ADD COLUMN is_flagged BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE departments ADD COLUMN cost_center INTEGER;
ALTER TABLE project_assignments ADD COLUMN internal_tag VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN billable_hours INTEGER;