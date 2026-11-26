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
    employee_id INTEGER PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    hire_date DATE,
    salary NUMERIC(12, 2),
    is_active BOOLEAN DEFAULT TRUE,
    department_code VARCHAR(10)
);

CREATE TABLE departments (
    department_id INTEGER PRIMARY KEY,
    department_name VARCHAR(100),
    location_city VARCHAR(100),
    budget NUMERIC(15, 2)
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(200),
    start_date DATE,
    end_date DATE,
    manager_id INTEGER
);

CREATE TABLE project_members (
    member_id INTEGER PRIMARY KEY,
    project_id INTEGER,
    employee_id INTEGER,
    role_description TEXT
);

CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER,
    task_name VARCHAR(255),
    priority_level INTEGER,
    estimated_hours INTEGER,
    actual_hours INTEGER,
    status_code VARCHAR(20)
);

INSERT INTO departments (department_id, department_name, location_city, budget) VALUES (1, 'Engineering', 'New York', 500000.00);
INSERT INTO departments (department_id, department_name, location_city, budget) VALUES (2, 'Marketing', 'San Francisco', 250000.00);
INSERT INTO employees (employee_id, first_name, last_name, email, hire_date, salary, department_code) VALUES (101, 'Alice', 'Smith', 'alice.smith@company.com', '2020-01-15', 85000.00, 'ENG');
INSERT INTO employees (employee_id, first_name, last_name, email, hire_date, salary, department_code) VALUES (102, 'Bob', 'Jones', 'bob.jones@company.com', '2021-03-22', 72000.00, 'MKT');
INSERT INTO projects (project_id, project_name, start_date, end_date, manager_id) VALUES (1, 'Alpha Migration', '2023-01-01', '2023-12-31', 101);
INSERT INTO project_members (member_id, project_id, employee_id, role_description) VALUES (1, 1, 101, 'Lead Architect');
INSERT INTO project_tasks (task_id, project_id, task_name, priority_level, estimated_hours, actual_hours, status_code) VALUES (5001, 1, 'Database Schema Design', 1, 40, 35, 'COMPLETED');
INSERT INTO project_tasks (task_id, project_id, task_name, priority_level, estimated_hours, actual_hours, status_code) VALUES (5002, 1, 'API Documentation', 2, 20, 15, 'IN_PROGRESS');

GRANT SELECT ON employees TO data_analyst;
GRANT SELECT ON departments TO data_analyst;
GRANT SELECT ON project_tasks TO data_analyst;
GRANT ALL PRIVILEGES ON TABLE projects TO project_manager;
GRANT ALL PRIVILEGES ON TABLE project_tasks TO project_manager;

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN office_building VARCHAR(50);
ALTER TABLE projects ADD COLUMN priority_score INTEGER;
ALTER TABLE projects ADD COLUMN client_name VARCHAR(150);
ALTER TABLE departments ADD COLUMN internal_code CHAR(5);
ALTER TABLE departments ADD COLUMN manager_name VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN due_date DATE;
ALTER TABLE project_tasks ADD COLUMN complexity_factor FLOAT;

INSERT INTO employees (employee_id, first_name, last_name, email, hire_date, salary, department_code, phone_number, office_building) VALUES (103, 'Charlie', 'Brown', 'charlie.b@company.com', '2022-06-01', 95000.00, 'ENG', '555-0101', 'HQ-A');
INSERT INTO employees (employee_id, first_name, last_name, email, hire_date, salary, department_code, phone_number, office_building) VALUES (104, 'Diana', 'Prince', 'diana.p@company.com', '2022-07-10', 92000.00, 'ENG', '555-0102', 'HQ-B');
INSERT INTO projects (project_id, project_name, start_date, end_date, manager_id, priority_score, client_name) VALUES (2, 'Beta Cloud', '2023-06-01', '2024-06-01', 103, 10, 'GlobalTech');
INSERT INTO project_tasks (task_id, project_id, task_name, priority_level, estimated_hours, actual_hours, status_code, due_date, complexity_factor) VALUES (5003, 2, 'Cloud Provisioning', 1, 100, 0, 'PLANNED', '2023-12-01', 9.5);
INSERT INTO project_tasks (task_id, project_id, task_name, priority_level, estimated_hours, actual_hours, status_code, due_date, complexity_factor) VALUES (5004, 2, 'Security Audit', 1, 80, 0, 'PLANNED', '2023-11-15', 8.2);

UPDATE employees SET salary = salary * 1.05 WHERE department_code = 'ENG';
UPDATE projects SET priority_score = 15 WHERE project_id = 1;
UPDATE project_tasks SET status_code = 'COMPLETED' WHERE task_id = 5002;

GRANT SELECT, INSERT, UPDATE ON TABLE employees TO project_manager;
GRANT SELECT, INSERT, UPDATE ON TABLE departments TO project_manager;