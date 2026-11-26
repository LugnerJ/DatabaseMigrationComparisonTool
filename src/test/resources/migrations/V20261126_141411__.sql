DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS audit_logs;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS auditor_user;

CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    location VARCHAR(255),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    manager_id INTEGER
);

CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    hire_date DATE NOT NULL,
    salary INTEGER,
    department_id INTEGER REFERENCES departments(department_id),
    is_active BOOLEAN DEFAULT TRUE,
    job_title VARCHAR(100)
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    status VARCHAR(50),
    department_id INTEGER REFERENCES departments(department_id),
    priority_level INTEGER
);

CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_name VARCHAR(255),
    description TEXT,
    due_date TIMESTAMP,
    assigned_to INTEGER REFERENCES employees(employee_id),
    estimated_hours INTEGER,
    actual_hours INTEGER
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    role_name VARCHAR(100),
    assigned_date DATE
);

CREATE TABLE audit_logs (
    log_id SERIAL PRIMARY KEY,
    event_type VARCHAR(50),
    table_name VARCHAR(50),
    record_id INTEGER,
    user_name VARCHAR(100),
    event_timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER auditor_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON departments TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON tasks TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_assignments TO project_manager;
GRANT SELECT ON audit_logs TO auditor_user;

INSERT INTO departments (name, location, budget) VALUES ('Engineering', 'Building A', 500000);
INSERT INTO departments (name, location, budget) VALUES ('Sales', 'Building B', 250000);
INSERT INTO departments (name, location, budget) VALUES ('Marketing', 'Building C', 150000);
INSERT INTO departments (name, location, budget) VALUES ('HR', 'Building A', 100000);
INSERT INTO departments (name, location, budget) VALUES ('Finance', 'Building D', 200000);

INSERT INTO employees (first_name, last_name, email, hire_date, salary, department_id, job_title) VALUES ('Alice', 'Smith', 'alice@company.com', '2020-01-10', 85000, 1, 'Engineer');
INSERT INTO employees (first_name, last_name, email, hire_date, salary, department_id, job_title) VALUES ('Bob', 'Johnson', 'bob@company.com', '2019-03-15', 70000, 2, 'Sales Rep');
INSERT INTO employees (first_name, last_name, email, hire_date, salary, department_id, job_title) VALUES ('Charlie', 'Brown', 'charlie@company.com', '2021-06-20', 65000, 3, 'Analyst');
INSERT INTO employees (first_name, last_name, email, hire_date, salary, department_id, job_title) VALUES ('Diana', 'Prince', 'diana@company.com', '2018-11-05', 90000, 1, 'Lead Engineer');
INSERT INTO employees (first_name, last_name, email, hire_date, salary, department_id, job_title) VALUES ('Eve', 'Davis', 'eve@company.com', '2022-02-12', 55000, 4, 'Recruiter');

INSERT INTO projects (project_name, start_date, end_date, status, department_id, priority_level) VALUES ('Cloud Migration', '2023-01-01', '2023-12-31', 'In Progress', 1, 1);
INSERT INTO projects (project_name, start_date, end_date, status, department_id, priority_level) VALUES ('Q3 Sales Drive', '2023-07-01', '2023-09-30', 'Planned', 2, 2);
INSERT INTO projects (project_name, start_date, end_date, status, department_id, priority_level) VALUES ('Brand Refresh', '2023-04-01', '2023-10-01', 'In Progress', 3, 3);

INSERT INTO tasks (project_id, task_name, description, due_date, assigned_to, estimated_hours, actual_hours) VALUES (1, 'Refactor Auth', 'Rewrite authentication module', '2023-05-01', 1, 40, 35);
INSERT INTO tasks (project_id, task_name, description, due_date, assigned_to, estimated_hours, actual_hours) VALUES (1, 'DB Schema Update', 'Update DB schema to version 2', '2023-05-15', 4, 20, 22);
INSERT INTO tasks (project_id, task_name, description, due_date, assigned_to, estimated_hours, actual_hours) VALUES (2, 'Email Campaign', 'Prepare lead generation email', '2023-08-01', 2, 15, 10);
INSERT INTO tasks (project_id, task_name, description, due_date, assigned_to, estimated_hours, actual_hours) VALUES (3, 'Logo Redesign', 'Coordinate with design agency', '2023-06-01', 3, 30, 30);

INSERT INTO project_assignments (project_id, employee_id, role_name, assigned_date) VALUES (1, 1, 'Developer', '2023-01-05');
INSERT INTO project_assignments (project_id, employee_id, role_name, assigned_date) VALUES (1, 4, 'Lead', '2023-01-05');
INSERT INTO project_assignments (project_id, employee_id, role_name, assigned_date) VALUES (2, 2, 'Coordinator', '2023-07-05');
INSERT INTO project_assignments (project_id, employee_id, role_name, assigned_date) VALUES (3, 3, 'Analyst', '2023-04-10');

INSERT INTO audit_logs (event_type, table_name, record_id, user_name) VALUES ('INSERT', 'departments', 1, 'admin');
INSERT INTO audit_logs (event_type, table_name, record_id, user_name) VALUES ('INSERT', 'departments', 2, 'admin');
INSERT INTO audit_logs (event_type, table_name, record_id, user_name) VALUES ('INSERT', 'employees', 1, 'admin');
INSERT INTO audit_logs (event_type, table_name, record_id, user_name) VALUES ('INSERT', 'employees', 2, 'admin');

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN description TEXT;
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE tasks ADD COLUMN severity_level VARCHAR(20);
ALTER TABLE project_assignments ADD COLUMN is_active BOOLEAN DEFAULT TRUE;

UPDATE employees SET phone_number = '555-0101' WHERE employee_id = 1;
UPDATE employees SET phone_number = '555-0102' WHERE employee_id = 2;
UPDATE employees SET phone_number = '555-0103' WHERE employee_id = 3;
UPDATE employees SET phone_number = '555-0104' WHERE employee_id = 4;
UPDATE employees SET phone_number = '555-0105' WHERE employee_id = 5;

UPDATE projects SET description = 'Moving to AWS Cloud' WHERE project_id = 1;
UPDATE projects SET description = 'Q3 Outreach for sales growth' WHERE project_id = 2;
UPDATE projects SET description = 'Updated corporate visual identity' WHERE project_id = 3;

UPDATE departments SET internal_code = 'ENG-01' WHERE department_id = 1;
UPDATE departments SET internal_code = 'SAL-02' WHERE department_id = 2;
UPDATE departments SET internal_code = 'MAR-03' WHERE department_id = 3;
UPDATE departments SET internal_code = 'HR-04' WHERE department_id = 4;
UPDATE departments SET internal_code = 'FIN-05' WHERE department_id = 5;

UPDATE tasks SET severity_level = 'HIGH' WHERE task_id = 1;
UPDATE tasks SET severity_level = 'MEDIUM' WHERE task_id = 2;
UPDATE tasks SET severity_level = 'LOW' WHERE task_id = 3;
UPDATE tasks SET severity_level = 'MEDIUM' WHERE task_id = 4;

DELETE FROM audit_logs WHERE log_id = 1;
DELETE FROM audit_logs WHERE log_id = 2;
DELETE FROM audit_logs WHERE log_id = 3;
DELETE FROM audit_logs WHERE log_id = 4;

INSERT INTO audit_logs (event_type, table_name, record_id, user_name) VALUES ('UPDATE', 'employees', 1, 'admin');
INSERT INTO audit_logs (event_type, table_name, record_id, user_name) VALUES ('UPDATE', 'projects', 1, 'admin');
INSERT INTO audit_logs (event_type, table_name, record_id, user_name) VALUES ('UPDATE', 'departments', 1, 'admin');
INSERT INTO audit_logs (event_type, table_name, record_id, user_name) VALUES ('UPDATE', 'tasks', 1, 'admin');