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
    employee_id INT PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    hire_date DATE,
    salary NUMERIC(12, 2),
    is_active BOOLEAN DEFAULT TRUE,
    department_code VARCHAR(10)
);

CREATE TABLE departments (
    dept_id INT PRIMARY KEY,
    dept_name VARCHAR(100),
    location_city VARCHAR(100),
    budget NUMERIC(15, 2),
    manager_id INT REFERENCES employees(employee_id)
);

CREATE TABLE projects (
    project_id INT PRIMARY KEY,
    project_name VARCHAR(200),
    start_date DATE,
    end_date DATE,
    priority_level INT,
    status VARCHAR(50),
    budget_allocated NUMERIC(15, 2)
);

CREATE TABLE project_members (
    member_id INT PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    employee_id INT REFERENCES employees(employee_id),
    role_assigned VARCHAR(50),
    assigned_at TIMESTAMP
);

CREATE TABLE project_tasks (
    task_id INT PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    task_name VARCHAR(255),
    description TEXT,
    due_date TIMESTAMP,
    status VARCHAR(50),
    assigned_to INT REFERENCES employees(employee_id),
    estimated_hours INT,
    actual_hours INT
);

GRANT SELECT, INSERT, UPDATE ON employees TO project_manager;
GRANT SELECT, INSERT, UPDATE ON departments TO project_manager;
GRANT SELECT, INSERT, UPDATE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_members TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO project_manager;
GRANT SELECT ON employees TO data_analyst;
GRANT SELECT ON departments TO data_analyst;
GRANT SELECT ON projects TO data_analyst;
GRANT SELECT ON project_tasks TO data_analyst;

INSERT INTO employees (employee_id, first_name, last_name, email, hire_date, salary, is_active) VALUES (1, 'Alice', 'Smith', 'alice@company.com', '2020-01-01', 85000.00, TRUE);
INSERT INTO employees (employee_id, first_name, last_name, email, hire_date, salary, is_active) VALUES (2, 'Bob', 'Johnson', 'bob@company.com', '2021-05-15', 72000.00, TRUE);
INSERT INTO employees (employee_id, first_name, last_name, email, hire_date, salary, is_active) VALUES (3, 'Charlie', 'Davis', 'charlie@company.com', '2022-03-10', 65000.00, TRUE);
INSERT INTO employees (employee_id, first_name, last_name, email, hire_date, salary, is_active) VALUES (4, 'Diana', 'Evans', 'diana@company.com', '2019-11-20', 95000.00, TRUE);
INSERT INTO departments (dept_id, dept_name, location_city, budget, manager_id) VALUES (10, 'Engineering', 'New York', 500000.00, 1);
INSERT INTO departments (dept_id, dept_name, location_city, budget, manager_id) VALUES (20, 'Data Science', 'San Francisco', 450000.00, 4);
INSERT INTO projects (project_id, project_name, start_date, end_date, priority_level, status, budget_allocated) VALUES (100, 'Cloud Migration', '2023-01-01', '2023-12-31', 1, 'In Progress', 200000.00);
INSERT INTO projects (project_id, project_name, start_date, end_date, priority_level, status, budget_allocated) VALUES (200, 'Data Warehouse', '2023-06-01', '2024-06-01', 2, 'Planning', 150000.00);
INSERT INTO project_members (member_id, project_id, employee_id, role_assigned, assigned_at) VALUES (1, 100, 1, 'Lead', '2023-01-01 09:00:00');
INSERT INTO project_members (member_id, project_id, employee_id, role_assigned, assigned_at) VALUES (2, 100, 2, 'Developer', '2023-01-02 10:00:00');
INSERT INTO project_members (member_id, project_id, employee_id, role_assigned, assigned_at) VALUES (3, 200, 3, 'Analyst', '2023-06-01 08:30:00');
INSERT INTO project_tasks (task_id, project_id, task_name, description, due_date, status, assigned_to, estimated_hours, actual_hours) VALUES (1, 100, 'Setup Environment', 'Prepare AWS infrastructure', '2023-02-01 17:00:00', 'Completed', 1, 40, 38);
INSERT INTO project_tasks (task_id, project_id, task_name, description, due_date, status, assigned_to, estimated_hours, actual_hours) VALUES (2, 100, 'Database Migration', 'Move legacy data to RDS', '2023-03-01 17:00:00', 'In Progress', 2, 120, 50);
INSERT INTO project_tasks (task_id, project_id, task_name, description, due_date, status, assigned_to, estimated_hours, actual_hours) VALUES (3, 200, 'Requirement Gathering', 'Interview stakeholders', '2023-06-15 17:00:00', 'Not Started', 3, 20, 0);

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN version_number INT DEFAULT 1;
ALTER TABLE project_tasks ADD COLUMN priority_weight INT DEFAULT 0;
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(5);
ALTER TABLE project_members ADD COLUMN hours_logged INT DEFAULT 0;

UPDATE employees SET phone_number = '555-0101' WHERE employee_id = 1;
UPDATE employees SET phone_number = '555-0102' WHERE employee_id = 2;
UPDATE employees SET phone_number = '555-0103' WHERE employee_id = 3;
UPDATE employees SET phone_number = '555-0104' WHERE employee_id = 4;
UPDATE projects SET version_number = 2 WHERE project_id = 100;
UPDATE project_tasks SET priority_weight = 10 WHERE task_id = 1;
UPDATE project_tasks SET priority_weight = 5 WHERE task_id = 2;
UPDATE project_tasks SET priority_weight = 8 WHERE task_id = 3;
UPDATE departments SET internal_code = 'ENG01' WHERE dept_id = 10;
UPDATE departments SET internal_code = 'DATA1' WHERE dept_id = 20;
UPDATE project_members SET hours_logged = 38 WHERE member_id = 1;
UPDATE project_members SET hours_logged = 50 WHERE member_id = 2;
UPDATE project_members SET hours_logged = 0 WHERE member_id = 3;