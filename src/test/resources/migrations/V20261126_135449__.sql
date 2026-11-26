DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS api_user;
DROP USER IF EXISTS reporting_user;
CREATE USER api_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER reporting_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE employees (
    employee_id INT PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    hire_date DATE,
    salary NUMERIC(12, 2),
    active BOOLEAN DEFAULT TRUE,
    department_id INT
);
CREATE TABLE departments (
    department_id INT PRIMARY KEY,
    department_name VARCHAR(100),
    location VARCHAR(100),
    budget NUMERIC(15, 2)
);
CREATE TABLE projects (
    project_id INT PRIMARY KEY,
    project_name VARCHAR(200),
    start_date DATE,
    end_date DATE,
    department_id INT REFERENCES departments(department_id),
    priority_level INT
);
CREATE TABLE project_tasks (
    task_id INT PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    task_description TEXT,
    estimated_hours INT,
    status VARCHAR(50)
);
CREATE TABLE project_assignments (
    assignment_id INT PRIMARY KEY,
    employee_id INT REFERENCES employees(employee_id),
    task_id INT REFERENCES project_tasks(task_id),
    role_description VARCHAR(200),
    assigned_date DATE
);
INSERT INTO departments (department_id, department_name, location, budget) VALUES (1, 'Engineering', 'New York', 5000000.00);
INSERT INTO departments (department_id, department_name, location, budget) VALUES (2, 'Sales', 'Chicago', 2000000.00);
INSERT INTO employees (employee_id, first_name, last_name, email, hire_date, salary, active, department_id) VALUES (101, 'John', 'Doe', 'john.doe@example.com', '2020-01-15', 85000.00, TRUE, 1);
INSERT INTO employees (employee_id, first_name, last_name, email, hire_date, salary, active, department_id) VALUES (102, 'Jane', 'Smith', 'jane.smith@example.com', '2021-03-22', 92000.00, TRUE, 1);
INSERT INTO projects (project_id, project_name, start_date, end_date, department_id, priority_level) VALUES (501, 'Cloud Migration', '2023-01-01', '2023-12-31', 1, 1);
INSERT INTO project_tasks (task_id, project_id, task_description, estimated_hours, status) VALUES (1001, 501, 'Setup Virtual Private Cloud', 40, 'Completed');
INSERT INTO project_tasks (task_id, project_id, task_description, estimated_hours, status) VALUES (1002, 501, 'Database Schema Design', 80, 'In Progress');
INSERT INTO project_assignments (assignment_id, employee_id, task_id, role_description, assigned_date) VALUES (5001, 101, 1001, 'Lead Architect', '2023-01-05');
INSERT INTO project_assignments (assignment_id, employee_id, task_id, role_description, assigned_date) VALUES (5002, 102, 1002, 'Database Developer', '2023-02-10');
ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE projects ADD COLUMN project_manager_id INT;
ALTER TABLE projects ADD COLUMN funding_source VARCHAR(100);
ALTER TABLE departments ADD COLUMN division_code VARCHAR(10);
ALTER TABLE departments ADD COLUMN fiscal_year_start DATE;
ALTER TABLE project_tasks ADD COLUMN priority_score INT;
ALTER TABLE project_tasks ADD COLUMN deadline DATE;
ALTER TABLE project_assignments ADD COLUMN hourly_rate NUMERIC(10, 2);
ALTER TABLE project_assignments ADD COLUMN bonus_percentage NUMERIC(5, 2);
GRANT SELECT, INSERT, UPDATE ON employees TO api_user;
GRANT SELECT, INSERT, UPDATE ON departments TO api_user;
GRANT SELECT, INSERT, UPDATE ON projects TO api_user;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO api_user;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO api_user;
GRANT SELECT ON employees TO reporting_user;
GRANT SELECT ON departments TO reporting_user;
GRANT SELECT ON projects TO reporting_user;
GRANT SELECT ON project_tasks TO reporting_user;
GRANT SELECT ON project_assignments TO reporting_user;
INSERT INTO departments (department_id, department_name, location, budget) VALUES (3, 'HR', 'San Francisco', 1000000.00);
INSERT INTO employees (employee_id, first_name, last_name, email, hire_date, salary, active, department_id, middle_name, emergency_contact) VALUES (103, 'Robert', 'Brown', 'robert.brown@example.com', '2022-06-01', 70000.00, TRUE, 3, 'Alan', 'Mary Brown');
INSERT INTO projects (project_id, project_name, start_date, end_date, department_id, priority_level, project_manager_id, funding_source) VALUES (502, 'Employee Portal', '2023-05-01', '2024-05-01', 3, 2, 103, 'Internal Operating');
INSERT INTO project_tasks (task_id, project_id, task_description, estimated_hours, status, priority_score, deadline) VALUES (1003, 502, 'Requirements Gathering', 20, 'Pending', 10, '2023-06-01');
INSERT INTO project_assignments (assignment_id, employee_id, task_id, role_description, assigned_date, hourly_rate, bonus_percentage) VALUES (5003, 103, 1003, 'Project Coordinator', '2023-05-15', 45.00, 5.00);
ALTER TABLE employees ALTER COLUMN salary TYPE NUMERIC(16, 2);
ALTER TABLE departments ALTER COLUMN budget TYPE NUMERIC(18, 2);
ALTER TABLE projects ALTER COLUMN priority_level SET DEFAULT 3;
ALTER TABLE project_tasks ALTER COLUMN status SET DEFAULT 'Pending';
ALTER TABLE project_assignments ALTER COLUMN assigned_date SET DEFAULT CURRENT_DATE;
UPDATE employees SET salary = salary * 1.05 WHERE department_id = 1;
UPDATE projects SET priority_level = 1 WHERE project_name LIKE '%Cloud%';
UPDATE project_tasks SET status = 'Completed' WHERE status = 'In Progress' AND deadline < '2023-08-01';
UPDATE project_assignments SET hourly_rate = hourly_rate + 5.00 WHERE role_description = 'Lead Architect';
UPDATE departments SET budget = budget + 100000.00 WHERE department_name = 'Engineering';