DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS analyst_role;
DROP USER IF EXISTS project_lead;
DROP USER IF EXISTS data_analyst;

CREATE TABLE departments (
    department_id INTEGER PRIMARY KEY,
    department_name VARCHAR(100) NOT NULL,
    location VARCHAR(100),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE employees (
    employee_id INTEGER PRIMARY KEY,
    department_id INTEGER REFERENCES departments(department_id),
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    hire_date DATE NOT NULL,
    salary INTEGER,
    job_title VARCHAR(50)
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(100) NOT NULL,
    start_date DATE,
    end_date DATE,
    department_id INTEGER REFERENCES departments(department_id),
    priority_level INTEGER,
    status VARCHAR(20)
);

CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_description TEXT,
    assigned_to INTEGER REFERENCES employees(employee_id),
    due_date DATE,
    estimated_hours INTEGER,
    is_completed BOOLEAN DEFAULT FALSE
);

CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    role_description VARCHAR(100),
    allocation_percentage INTEGER
);

CREATE ROLE manager_role;
CREATE ROLE analyst_role;

CREATE USER project_lead WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER data_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT manager_role TO project_lead;
GRANT analyst_role TO data_analyst;

GRANT SELECT, INSERT, UPDATE ON departments TO manager_role;
GRANT SELECT, INSERT, UPDATE ON employees TO manager_role;
GRANT SELECT, INSERT, UPDATE ON projects TO manager_role;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO manager_role;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO manager_role;

GRANT SELECT ON departments TO analyst_role;
GRANT SELECT ON employees TO analyst_role;
GRANT SELECT ON projects TO analyst_role;
GRANT SELECT ON project_tasks TO analyst_role;
GRANT SELECT ON project_assignments TO analyst_role;

ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE departments ADD COLUMN manager_id INTEGER;
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN address TEXT;
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(100);
ALTER TABLE projects ADD COLUMN sponsor VARCHAR(100);
ALTER TABLE projects ADD COLUMN risk_assessment TEXT;
ALTER TABLE project_tasks ADD COLUMN priority_rank INTEGER;
ALTER TABLE project_tasks ADD COLUMN difficulty_rating INTEGER;
ALTER TABLE project_assignments ADD COLUMN start_date DATE;
ALTER TABLE project_assignments ADD COLUMN end_date DATE;
ALTER TABLE project_assignments ADD COLUMN hourly_rate INTEGER;

INSERT INTO departments (department_id, department_name, location, budget) VALUES (1, 'Engineering', 'New York', 5000000);
INSERT INTO departments (department_id, department_name, location, budget) VALUES (2, 'Marketing', 'San Francisco', 2000000);

INSERT INTO employees (employee_id, department_id, first_name, last_name, email, hire_date, salary, job_title) VALUES (1, 1, 'John', 'Doe', 'john.doe@corp.com', '2020-01-01', 120000, 'Senior Engineer');
INSERT INTO employees (employee_id, department_id, first_name, last_name, email, hire_date, salary, job_title) VALUES (2, 2, 'Jane', 'Smith', 'jane.smith@corp.com', '2021-06-15', 95000, 'Marketing Manager');

INSERT INTO projects (project_id, project_name, start_date, end_date, department_id, priority_level, status) VALUES (101, 'Cloud Migration', '2023-01-01', '2023-12-31', 1, 1, 'In Progress');
INSERT INTO projects (project_id, project_name, start_date, end_date, department_id, priority_level, status) VALUES (102, 'Brand Overhaul', '2023-03-01', '2023-09-01', 2, 2, 'Planning');

INSERT INTO project_tasks (task_id, project_id, task_description, assigned_to, due_date, estimated_hours) VALUES (1001, 101, 'Database Schema Design', 1, '2023-02-01', 40);
INSERT INTO project_tasks (task_id, project_id, task_description, assigned_to, due_date, estimated_hours) VALUES (1002, 102, 'Social Media Campaign', 2, '2023-05-01', 120);

INSERT INTO project_assignments (assignment_id, project_id, employee_id, role_description, allocation_percentage) VALUES (5001, 101, 1, 'Lead Architect', 100);
INSERT INTO project_assignments (assignment_id, project_id, employee_id, role_description, allocation_percentage) VALUES (5002, 102, 2, 'Project Manager', 80);