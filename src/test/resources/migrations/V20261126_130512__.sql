DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employee_details;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS users_auth;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS analyst_role;
DROP ROLE IF EXISTS db_admin_user;

CREATE ROLE manager_role;
CREATE ROLE analyst_role;

CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    office_location VARCHAR(100)
);

CREATE TABLE employee_details (
    emp_id INTEGER PRIMARY KEY,
    first_name VARCHAR(50),
    last_name VARCHAR(50),
    dept_id INTEGER REFERENCES departments(dept_id),
    hire_date DATE,
    salary NUMERIC(12, 2),
    email_address VARCHAR(150)
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(200),
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    status VARCHAR(50)
);

CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_description TEXT,
    priority INTEGER,
    estimated_hours INTEGER
);

CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    emp_id INTEGER REFERENCES employee_details(emp_id),
    task_id INTEGER REFERENCES project_tasks(task_id),
    assigned_date TIMESTAMP
);

CREATE TABLE users_auth (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(50) UNIQUE,
    password_hash VARCHAR(255),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE ROLE db_admin_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO manager_role;
GRANT SELECT, INSERT, UPDATE ON employee_details TO manager_role;
GRANT SELECT ON projects TO manager_role;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO manager_role;
GRANT SELECT, INSERT ON project_assignments TO manager_role;
GRANT SELECT ON departments TO analyst_role;
GRANT SELECT ON employee_details TO analyst_role;
GRANT SELECT ON projects TO analyst_role;
GRANT SELECT ON project_tasks TO analyst_role;
GRANT SELECT ON project_assignments TO analyst_role;

INSERT INTO departments VALUES (1, 'Engineering', 'Building A');
INSERT INTO departments VALUES (2, 'Human Resources', 'Building B');
INSERT INTO departments VALUES (3, 'Finance', 'Building C');
INSERT INTO departments VALUES (4, 'Marketing', 'Building D');
INSERT INTO departments VALUES (5, 'Sales', 'Building E');

INSERT INTO employee_details VALUES (101, 'Alice', 'Smith', 1, '2020-01-15', 85000.00, 'alice@company.com');
INSERT INTO employee_details VALUES (102, 'Bob', 'Jones', 1, '2021-03-22', 78000.00, 'bob@company.com');
INSERT INTO employee_details VALUES (103, 'Charlie', 'Brown', 2, '2019-11-02', 65000.00, 'charlie@company.com');
INSERT INTO employee_details VALUES (104, 'David', 'Miller', 3, '2022-05-10', 92000.00, 'david@company.com');
INSERT INTO employee_details VALUES (105, 'Eve', 'Davis', 4, '2023-01-20', 70000.00, 'eve@company.com');

INSERT INTO projects VALUES (1001, 'Cloud Migration', 500000.00, '2024-01-01', '2024-12-31', 'Active');
INSERT INTO projects VALUES (1002, 'Security Audit', 250000.00, '2024-02-01', '2024-06-30', 'In Progress');
INSERT INTO projects VALUES (1003, 'Website Redesign', 150000.00, '2024-03-01', '2024-09-30', 'Planning');
INSERT INTO projects VALUES (1004, 'Data Warehouse', 750000.00, '2024-04-01', '2025-03-31', 'Active');
INSERT INTO projects VALUES (1005, 'Mobile App', 300000.00, '2024-05-01', '2024-11-30', 'Active');

INSERT INTO project_tasks VALUES (5001, 1001, 'Setup cloud environment', 1, 160);
INSERT INTO project_tasks VALUES (5002, 1001, 'Database migration', 1, 320);
INSERT INTO project_tasks VALUES (5003, 1002, 'Analyze vulnerabilities', 2, 80);
INSERT INTO project_tasks VALUES (5004, 1003, 'Design UI/UX', 3, 120);
INSERT INTO project_tasks VALUES (5005, 1004, 'Define schema', 1, 200);

INSERT INTO project_assignments VALUES (1, 101, 5001, CURRENT_TIMESTAMP);
INSERT INTO project_assignments VALUES (2, 102, 5002, CURRENT_TIMESTAMP);
INSERT INTO project_assignments VALUES (3, 101, 5003, CURRENT_TIMESTAMP);
INSERT INTO project_assignments VALUES (4, 105, 5004, CURRENT_TIMESTAMP);
INSERT INTO project_assignments VALUES (5, 104, 5005, CURRENT_TIMESTAMP);

ALTER TABLE employee_details ALTER COLUMN salary SET DEFAULT 50000.00;
ALTER TABLE projects ALTER COLUMN status SET DEFAULT 'Pending';
ALTER TABLE project_tasks ALTER COLUMN priority SET DEFAULT 3;
ALTER TABLE departments ALTER COLUMN office_location SET DEFAULT 'HQ';
ALTER TABLE projects ALTER COLUMN project_name SET DATA TYPE VARCHAR(255);
ALTER TABLE employee_details ALTER COLUMN last_name SET DATA TYPE VARCHAR(100);
ALTER TABLE project_tasks ALTER COLUMN task_description SET DATA TYPE TEXT;
ALTER TABLE departments ALTER COLUMN dept_name SET DATA TYPE VARCHAR(150);
ALTER TABLE users_auth ALTER COLUMN username SET DATA TYPE VARCHAR(100);
ALTER TABLE project_assignments ALTER COLUMN assigned_date SET DEFAULT CURRENT_TIMESTAMP;