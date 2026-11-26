DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS employee_projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS projects;
DROP USER IF EXISTS data_analyst_user;
DROP USER IF EXISTS project_manager_user;

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name TEXT NOT NULL,
    location TEXT,
    budget_code INT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    first_name TEXT NOT NULL,
    last_name TEXT NOT NULL,
    email TEXT UNIQUE NOT NULL,
    salary INT,
    hire_date DATE,
    department_id INT REFERENCES departments(id)
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    title TEXT NOT NULL,
    status TEXT,
    priority INT,
    start_date DATE,
    deadline DATE
);

CREATE TABLE employee_projects (
    employee_id INT REFERENCES employees(id),
    project_id INT REFERENCES projects(id),
    assigned_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    role_description TEXT,
    PRIMARY KEY (employee_id, project_id)
);

CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(id),
    task_name TEXT NOT NULL,
    due_date DATE,
    is_completed BOOLEAN DEFAULT FALSE,
    assigned_to_employee_id INT REFERENCES employees(id)
);

CREATE USER data_analyst_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER project_manager_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT ON departments TO data_analyst_user;
GRANT SELECT ON employees TO data_analyst_user;
GRANT SELECT ON projects TO data_analyst_user;
GRANT SELECT ON employee_projects TO data_analyst_user;
GRANT SELECT ON project_tasks TO data_analyst_user;

GRANT SELECT, INSERT, UPDATE ON projects TO project_manager_user;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO project_manager_user;
GRANT SELECT, INSERT ON employee_projects TO project_manager_user;

INSERT INTO departments (name, location, budget_code) VALUES ('Engineering', 'New York', 101);
INSERT INTO departments (name, location, budget_code) VALUES ('Marketing', 'San Francisco', 202);
INSERT INTO departments (name, location, budget_code) VALUES ('Human Resources', 'Chicago', 303);
INSERT INTO departments (name, location, budget_code) VALUES ('Sales', 'Austin', 404);
INSERT INTO departments (name, location, budget_code) VALUES ('Support', 'Seattle', 505);

INSERT INTO employees (first_name, last_name, email, salary, hire_date, department_id) VALUES ('John', 'Doe', 'jdoe@example.com', 95000, '2020-01-15', 1);
INSERT INTO employees (first_name, last_name, email, salary, hire_date, department_id) VALUES ('Jane', 'Smith', 'jsmith@example.com', 88000, '2019-03-22', 2);
INSERT INTO employees (first_name, last_name, email, salary, hire_date, department_id) VALUES ('Alice', 'Brown', 'abrown@example.com', 72000, '2021-06-10', 1);
INSERT INTO employees (first_name, last_name, email, salary, hire_date, department_id) VALUES ('Bob', 'Davis', 'bdavis@example.com', 65000, '2022-09-01', 3);
INSERT INTO employees (first_name, last_name, email, salary, hire_date, department_id) VALUES ('Charlie', 'Wilson', 'cwilson@example.com', 92000, '2018-11-20', 4);

INSERT INTO projects (title, status, priority, start_date, deadline) VALUES ('Alpha Phase', 'Active', 1, '2023-01-01', '2023-12-31');
INSERT INTO projects (title, status, priority, start_date, deadline) VALUES ('Beta Launch', 'Planning', 2, '2023-05-01', '2024-05-01');
INSERT INTO projects (title, status, priority, start_date, deadline) VALUES ('Database Migration', 'Active', 1, '2023-02-15', '2023-08-15');
INSERT INTO projects (title, status, priority, start_date, deadline) VALUES ('UX Overhaul', 'On Hold', 3, '2023-07-01', '2024-01-01');
INSERT INTO projects (title, status, priority, start_date, deadline) VALUES ('Security Audit', 'Active', 1, '2023-09-01', '2023-11-01');

INSERT INTO employee_projects (employee_id, project_id, role_description) VALUES (1, 1, 'Lead Architect');
INSERT INTO employee_projects (employee_id, project_id, role_description) VALUES (2, 2, 'Marketing Lead');
INSERT INTO employee_projects (employee_id, project_id, role_description) VALUES (3, 3, 'Data Engineer');
INSERT INTO employee_projects (employee_id, project_id, role_description) VALUES (4, 4, 'Compliance Officer');
INSERT INTO employee_projects (employee_id, project_id, role_description) VALUES (5, 5, 'Sales Liaison');

INSERT INTO project_tasks (project_id, task_name, due_date, is_completed, assigned_to_employee_id) VALUES (1, 'Schema Design', '2023-02-01', TRUE, 1);
INSERT INTO project_tasks (project_id, task_name, due_date, is_completed, assigned_to_employee_id) VALUES (1, 'Implementation', '2023-06-01', FALSE, 1);
INSERT INTO project_tasks (project_id, task_name, due_date, is_completed, assigned_to_employee_id) VALUES (3, 'Data Extraction', '2023-03-01', TRUE, 3);
INSERT INTO project_tasks (project_id, task_name, due_date, is_completed, assigned_to_employee_id) VALUES (3, 'Transformation', '2023-05-01', FALSE, 3);
INSERT INTO project_tasks (project_id, task_name, due_date, is_completed, assigned_to_employee_id) VALUES (5, 'Threat Analysis', '2023-09-15', FALSE, 5);

ALTER TABLE employees ADD COLUMN active BOOLEAN DEFAULT TRUE;
ALTER TABLE employees ADD COLUMN seniority_level TEXT;
ALTER TABLE projects ADD COLUMN cost_estimate INT;
ALTER TABLE projects ADD COLUMN budget_approved BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN priority_label TEXT;