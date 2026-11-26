DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS employee_tasks;
DROP TABLE IF EXISTS department_resources;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_user;
DROP ROLE IF EXISTS analyst_user;
CREATE ROLE manager_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE analyst_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    dept_name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    location VARCHAR(100),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP
);
CREATE TABLE employees (
    emp_id INTEGER PRIMARY KEY,
    dept_id INTEGER REFERENCES departments(dept_id),
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    hire_date DATE,
    salary NUMERIC(12, 2),
    status VARCHAR(50)
);
CREATE TABLE department_resources (
    resource_id INTEGER PRIMARY KEY,
    dept_id INTEGER REFERENCES departments(dept_id),
    resource_name VARCHAR(255),
    quantity INTEGER,
    last_maintained DATE
);
CREATE TABLE employee_tasks (
    task_id INTEGER PRIMARY KEY,
    emp_id INTEGER REFERENCES employees(emp_id),
    task_description TEXT,
    priority INTEGER,
    deadline TIMESTAMP
);
CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    task_id INTEGER REFERENCES employee_tasks(task_id),
    project_code VARCHAR(50),
    assigned_hours INTEGER
);
INSERT INTO departments (dept_id, dept_name, budget, location) VALUES (1, 'Engineering', 500000.00, 'New York');
INSERT INTO departments (dept_id, dept_name, budget, location) VALUES (2, 'Sales', 250000.00, 'Chicago');
INSERT INTO employees (emp_id, dept_id, first_name, last_name, email, hire_date, salary, status) VALUES (101, 1, 'Alice', 'Smith', 'alice@company.com', '2020-01-15', 95000.00, 'Active');
INSERT INTO employees (emp_id, dept_id, first_name, last_name, email, hire_date, salary, status) VALUES (102, 2, 'Bob', 'Jones', 'bob@company.com', '2021-03-22', 70000.00, 'Active');
INSERT INTO employee_tasks (task_id, emp_id, task_description, priority, deadline) VALUES (5001, 101, 'Refactor Auth module', 1, '2024-12-01 17:00:00');
INSERT INTO employee_tasks (task_id, emp_id, task_description, priority, deadline) VALUES (5002, 102, 'Contact Lead A', 2, '2024-11-15 09:00:00');
INSERT INTO project_assignments (assignment_id, task_id, project_code, assigned_hours) VALUES (9001, 5001, 'PROJ-X', 40);
INSERT INTO project_assignments (assignment_id, task_id, project_code, assigned_hours) VALUES (9002, 5002, 'PROJ-Y', 20);
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE departments ADD COLUMN manager_id INTEGER;
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN last_login TIMESTAMP;
ALTER TABLE employee_tasks ADD COLUMN category VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN status_flag BOOLEAN;
GRANT SELECT ON departments TO analyst_user;
GRANT SELECT ON employees TO analyst_user;
GRANT SELECT, INSERT, UPDATE ON employee_tasks TO manager_user;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO manager_user;
GRANT SELECT, INSERT, UPDATE ON department_resources TO manager_user;
GRANT ALL PRIVILEGES ON TABLE departments TO manager_user;
GRANT ALL PRIVILEGES ON TABLE employees TO manager_user;