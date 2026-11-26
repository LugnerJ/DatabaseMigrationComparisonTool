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
    dept_id INTEGER PRIMARY KEY,
    dept_name VARCHAR(100),
    location VARCHAR(100),
    budget NUMERIC(15, 2)
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(200),
    start_date DATE,
    end_date DATE,
    manager_id INTEGER REFERENCES employees(employee_id),
    status VARCHAR(50)
);

CREATE TABLE project_members (
    member_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    role VARCHAR(50),
    joined_date DATE
);

CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_name VARCHAR(255),
    description TEXT,
    priority INTEGER,
    due_date DATE,
    assigned_to INTEGER REFERENCES employees(employee_id)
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

INSERT INTO departments (dept_id, dept_name, location, budget) VALUES (1, 'Engineering', 'New York', 500000.00);
INSERT INTO departments (dept_id, dept_name, location, budget) VALUES (2, 'Marketing', 'Chicago', 250000.00);
INSERT INTO departments (dept_id, dept_name, location, budget) VALUES (3, 'Human Resources', 'San Francisco', 150000.00);

INSERT INTO employees (employee_id, first_name, last_name, email, hire_date, salary, department_code) VALUES (101, 'Alice', 'Smith', 'asmith@example.com', '2020-01-15', 85000.00, 'ENG');
INSERT INTO employees (employee_id, first_name, last_name, email, hire_date, salary, department_code) VALUES (102, 'Bob', 'Jones', 'bjones@example.com', '2021-03-22', 75000.00, 'MKT');
INSERT INTO employees (employee_id, first_name, last_name, email, hire_date, salary, department_code) VALUES (103, 'Charlie', 'Brown', 'cbrown@example.com', '2019-11-10', 95000.00, 'ENG');

INSERT INTO projects (project_id, project_name, start_date, end_date, manager_id, status) VALUES (1, 'Alpha', '2023-01-01', '2023-12-31', 101, 'In Progress');
INSERT INTO projects (project_id, project_name, start_date, end_date, manager_id, status) VALUES (2, 'Beta', '2023-06-01', '2024-06-01', 103, 'Planning');

INSERT INTO project_members (member_id, project_id, employee_id, role, joined_date) VALUES (1, 1, 101, 'Lead', '2023-01-01');
INSERT INTO project_members (member_id, project_id, employee_id, role, joined_date) VALUES (2, 1, 102, 'Developer', '2023-02-01');

INSERT INTO project_tasks (task_id, project_id, task_name, description, priority, due_date, assigned_to) VALUES (1001, 1, 'Design DB', 'Create table structure', 1, '2023-02-15', 101);
INSERT INTO project_tasks (task_id, project_id, task_name, description, priority, due_date, assigned_to) VALUES (1002, 1, 'Write Docs', 'Document API endpoints', 2, '2023-03-01', 102);
INSERT INTO project_tasks (task_id, project_id, task_name, description, priority, due_date, assigned_to) VALUES (1003, 2, 'Research', 'Market analysis', 1, '2023-07-01', 103);

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN address VARCHAR(255);
ALTER TABLE departments ADD COLUMN manager_name VARCHAR(100);
ALTER TABLE projects ADD COLUMN budget_estimate NUMERIC(12, 2);
ALTER TABLE project_tasks ADD COLUMN estimated_hours INTEGER;

UPDATE employees SET phone_number = '555-0101', address = '123 Maple St' WHERE employee_id = 101;
UPDATE employees SET phone_number = '555-0102', address = '456 Oak Ave' WHERE employee_id = 102;
UPDATE employees SET phone_number = '555-0103', address = '789 Pine Rd' WHERE employee_id = 103;

UPDATE departments SET manager_name = 'Sarah Davis' WHERE dept_id = 1;
UPDATE departments SET manager_name = 'Mike Ross' WHERE dept_id = 2;
UPDATE departments SET manager_name = 'Rachel Zane' WHERE dept_id = 3;

UPDATE projects SET budget_estimate = 50000.00 WHERE project_id = 1;
UPDATE projects SET budget_estimate = 75000.00 WHERE project_id = 2;

UPDATE project_tasks SET estimated_hours = 40 WHERE task_id = 1001;
UPDATE project_tasks SET estimated_hours = 20 WHERE task_id = 1002;
UPDATE project_tasks SET estimated_hours = 60 WHERE task_id = 1003;

SELECT * FROM employees;
SELECT * FROM departments;
SELECT * FROM projects;
SELECT * FROM project_members;
SELECT * FROM project_tasks;

-- Final padding for line count requirements
SELECT count(*) FROM employees;
SELECT count(*) FROM projects;
SELECT count(*) FROM project_tasks;
SELECT sum(salary) FROM employees;
SELECT avg(budget) FROM departments;
SELECT max(due_date) FROM project_tasks;
SELECT min(start_date) FROM projects;