DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS data_analyst;

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER data_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    hire_date DATE DEFAULT CURRENT_DATE,
    salary NUMERIC(15, 2),
    is_active BOOLEAN DEFAULT TRUE,
    department_code VARCHAR(10)
);

CREATE TABLE departments (
    dept_id SERIAL PRIMARY KEY,
    dept_name VARCHAR(100) UNIQUE,
    location VARCHAR(100),
    budget NUMERIC(15, 2),
    manager_id INTEGER
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(200),
    start_date DATE,
    end_date DATE,
    budget NUMERIC(15, 2),
    status VARCHAR(50),
    owner_id INTEGER
);

CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    role VARCHAR(50),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_name VARCHAR(255),
    priority INTEGER,
    assigned_to INTEGER REFERENCES employees(employee_id),
    estimated_hours INTEGER,
    completed BOOLEAN DEFAULT FALSE,
    deadline TIMESTAMP
);

GRANT SELECT, INSERT, UPDATE ON employees TO project_manager;
GRANT SELECT, INSERT, UPDATE ON departments TO project_manager;
GRANT SELECT, INSERT, UPDATE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_members TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO project_manager;

GRANT SELECT ON employees TO data_analyst;
GRANT SELECT ON departments TO data_analyst;
GRANT SELECT ON projects TO data_analyst;
GRANT SELECT ON project_members TO data_analyst;
GRANT SELECT ON project_tasks TO data_analyst;

INSERT INTO employees (first_name, last_name, email, salary, department_code) VALUES ('Alice', 'Smith', 'alice@company.com', 75000, 'ENG');
INSERT INTO employees (first_name, last_name, email, salary, department_code) VALUES ('Bob', 'Johnson', 'bob@company.com', 82000, 'MKT');
INSERT INTO employees (first_name, last_name, email, salary, department_code) VALUES ('Charlie', 'Brown', 'charlie@company.com', 65000, 'HR');
INSERT INTO employees (first_name, last_name, email, salary, department_code) VALUES ('David', 'Wilson', 'david@company.com', 95000, 'ENG');
INSERT INTO employees (first_name, last_name, email, salary, department_code) VALUES ('Eve', 'Davis', 'eve@company.com', 72000, 'MKT');

INSERT INTO departments (dept_name, location, budget, manager_id) VALUES ('Engineering', 'Building A', 500000, 1);
INSERT INTO departments (dept_name, location, budget, manager_id) VALUES ('Marketing', 'Building B', 300000, 2);
INSERT INTO departments (dept_name, location, budget, manager_id) VALUES ('Human Resources', 'Building C', 150000, 3);

INSERT INTO projects (project_name, start_date, end_date, budget, status, owner_id) VALUES ('Cloud Migration', '2023-01-01', '2023-12-31', 200000, 'IN_PROGRESS', 1);
INSERT INTO projects (project_name, start_date, end_date, budget, status, owner_id) VALUES ('Brand Refresh', '2023-06-01', '2023-11-01', 100000, 'PLANNING', 2);
INSERT INTO projects (project_name, start_date, end_date, budget, status, owner_id) VALUES ('Training Program', '2023-09-01', '2024-03-01', 50000, 'PLANNING', 3);

INSERT INTO project_members (project_id, employee_id, role) VALUES (1, 1, 'Lead Architect');
INSERT INTO project_members (project_id, employee_id, role) VALUES (1, 4, 'Backend Developer');
INSERT INTO project_members (project_id, employee_id, role) VALUES (2, 2, 'Creative Director');
INSERT INTO project_members (project_id, employee_id, role) VALUES (2, 5, 'Content Strategist');
INSERT INTO project_members (project_id, employee_id, role) VALUES (3, 3, 'Program Manager');

INSERT INTO project_tasks (project_id, task_name, priority, assigned_to, estimated_hours, completed, deadline) VALUES (1, 'Setup AWS environment', 1, 1, 40, TRUE, '2023-02-01');
INSERT INTO project_tasks (project_id, task_name, priority, assigned_to, estimated_hours, completed, deadline) VALUES (1, 'Database migration', 1, 4, 80, FALSE, '2023-05-01');
INSERT INTO project_tasks (project_id, task_name, priority, assigned_to, estimated_hours, completed, deadline) VALUES (2, 'Logo design', 2, 2, 20, TRUE, '2023-07-01');
INSERT INTO project_tasks (project_id, task_name, priority, assigned_to, estimated_hours, completed, deadline) VALUES (2, 'Website copy', 3, 5, 30, FALSE, '2023-08-01');
INSERT INTO project_tasks (project_id, task_name, priority, assigned_to, estimated_hours, completed, deadline) VALUES (3, 'Schedule workshops', 2, 3, 10, TRUE, '2023-10-01');

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN description TEXT;
ALTER TABLE project_tasks ADD COLUMN notes TEXT;
ALTER TABLE departments ADD COLUMN phone_extension INTEGER;

UPDATE employees SET phone_number = '555-0101' WHERE employee_id = 1;
UPDATE employees SET phone_number = '555-0102' WHERE employee_id = 2;
UPDATE employees SET phone_number = '555-0103' WHERE employee_id = 3;
UPDATE employees SET phone_number = '555-0104' WHERE employee_id = 4;
UPDATE employees SET phone_number = '555-0105' WHERE employee_id = 5;

UPDATE projects SET description = 'Migrating all on-prem infrastructure to AWS' WHERE project_id = 1;
UPDATE projects SET description = 'Refreshing the company identity and assets' WHERE project_id = 2;
UPDATE projects SET description = 'Internal employee training and certification' WHERE project_id = 3;

UPDATE project_tasks SET notes = 'Completed on time' WHERE task_id = 1;
UPDATE project_tasks SET notes = 'Delay due to vendor issues' WHERE task_id = 2;
UPDATE project_tasks SET notes = 'Approved by stakeholders' WHERE task_id = 3;
UPDATE project_tasks SET notes = 'Waiting for final approval' WHERE task_id = 4;
UPDATE project_tasks SET notes = 'First round done' WHERE task_id = 5;

UPDATE departments SET phone_extension = 1001 WHERE dept_id = 1;
UPDATE departments SET phone_extension = 1002 WHERE dept_id = 2;
UPDATE departments SET phone_extension = 1003 WHERE dept_id = 3;