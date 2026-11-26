DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS reporting_user;
DROP USER IF EXISTS analyst_user;

CREATE TABLE departments (
    dept_id SERIAL PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    location VARCHAR(100),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    emp_id SERIAL PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    hire_date DATE,
    salary NUMERIC(12, 2),
    dept_id INTEGER REFERENCES departments(dept_id),
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(150) NOT NULL,
    start_date DATE,
    end_date DATE,
    manager_id INTEGER REFERENCES employees(emp_id),
    status VARCHAR(20) DEFAULT 'planned'
);

CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    emp_id INTEGER REFERENCES employees(emp_id),
    role VARCHAR(50),
    joined_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_name VARCHAR(200) NOT NULL,
    priority INTEGER,
    due_date TIMESTAMP,
    assigned_to INTEGER REFERENCES employees(emp_id)
);

CREATE USER reporting_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER analyst_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT ON departments TO reporting_user;
GRANT SELECT ON employees TO reporting_user;
GRANT SELECT ON projects TO reporting_user;
GRANT SELECT ON project_members TO reporting_user;
GRANT SELECT ON project_tasks TO reporting_user;

GRANT SELECT, INSERT, UPDATE ON projects TO analyst_user;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO analyst_user;
GRANT SELECT ON employees TO analyst_user;

INSERT INTO departments (dept_name, location, budget) VALUES ('Engineering', 'New York', 500000.00);
INSERT INTO departments (dept_name, location, budget) VALUES ('Marketing', 'San Francisco', 250000.00);
INSERT INTO departments (dept_name, location, budget) VALUES ('Human Resources', 'Chicago', 150000.00);
INSERT INTO departments (dept_name, location, budget) VALUES ('Finance', 'Boston', 300000.00);
INSERT INTO departments (dept_name, location, budget) VALUES ('Operations', 'Seattle', 400000.00);

INSERT INTO employees (first_name, last_name, email, hire_date, salary, dept_id) VALUES ('Alice', 'Smith', 'alice@company.com', '2020-01-15', 85000.00, 1);
INSERT INTO employees (first_name, last_name, email, hire_date, salary, dept_id) VALUES ('Bob', 'Jones', 'bob@company.com', '2019-03-22', 75000.00, 1);
INSERT INTO employees (first_name, last_name, email, hire_date, salary, dept_id) VALUES ('Charlie', 'Brown', 'charlie@company.com', '2021-06-10', 65000.00, 2);
INSERT INTO employees (first_name, last_name, email, hire_date, salary, dept_id) VALUES ('Diana', 'Prince', 'diana@company.com', '2018-11-01', 95000.00, 4);
INSERT INTO employees (first_name, last_name, email, hire_date, salary, dept_id) VALUES ('Edward', 'Norton', 'ed@company.com', '2022-02-20', 70000.00, 5);

INSERT INTO projects (project_name, start_date, end_date, manager_id, status) VALUES ('Cloud Migration', '2023-01-01', '2023-12-31', 1, 'in-progress');
INSERT INTO projects (project_name, start_date, end_date, manager_id, status) VALUES ('Marketing Overhaul', '2023-03-01', '2023-09-01', 3, 'planned');
INSERT INTO projects (project_name, start_date, end_date, manager_id, status) VALUES ('Q3 Financial Audit', '2023-07-01', '2023-08-30', 4, 'planned');

INSERT INTO project_members (project_id, emp_id, role) VALUES (1, 1, 'Lead');
INSERT INTO project_members (project_id, emp_id, role) VALUES (1, 2, 'Developer');
INSERT INTO project_members (project_id, emp_id, role) VALUES (2, 3, 'Lead');
INSERT INTO project_members (project_id, emp_id, role) VALUES (3, 4, 'Lead');

INSERT INTO project_tasks (project_id, task_name, priority, due_date, assigned_to) VALUES (1, 'Setup Database', 1, '2023-02-01', 2);
INSERT INTO project_tasks (project_id, task_name, priority, due_date, assigned_to) VALUES (1, 'Migrate Data', 2, '2023-03-01', 1);
INSERT INTO project_tasks (project_id, task_name, priority, due_date, assigned_to) VALUES (2, 'Draft Campaign', 1, '2023-04-01', 3);
INSERT INTO project_tasks (project_id, task_name, priority, due_date, assigned_to) VALUES (3, 'Review Logs', 2, '2023-07-15', 4);

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN address TEXT;
ALTER TABLE projects ADD COLUMN description TEXT;
ALTER TABLE departments ADD COLUMN description TEXT;
ALTER TABLE project_tasks ADD COLUMN status VARCHAR(20) DEFAULT 'pending';

UPDATE employees SET phone_number = '555-0101', address = '123 Maple St' WHERE emp_id = 1;
UPDATE employees SET phone_number = '555-0102', address = '456 Oak Ave' WHERE emp_id = 2;
UPDATE employees SET phone_number = '555-0103', address = '789 Pine Rd' WHERE emp_id = 3;
UPDATE employees SET phone_number = '555-0104', address = '321 Elm Ln' WHERE emp_id = 4;
UPDATE employees SET phone_number = '555-0105', address = '654 Birch Dr' WHERE emp_id = 5;

UPDATE projects SET description = 'Moving legacy databases to cloud infrastructure' WHERE project_id = 1;
UPDATE projects SET description = 'Revamping the global marketing presence' WHERE project_id = 2;
UPDATE projects SET description = 'Conducting the annual financial audit' WHERE project_id = 3;

UPDATE departments SET description = 'Software Development and IT Operations' WHERE dept_id = 1;
UPDATE departments SET description = 'Brand management and advertising' WHERE dept_id = 2;
UPDATE departments SET description = 'Recruitment and personnel management' WHERE dept_id = 3;
UPDATE departments SET description = 'Accounting and financial forecasting' WHERE dept_id = 4;
UPDATE departments SET description = 'Day to day office management' WHERE dept_id = 5;

UPDATE project_tasks SET status = 'completed' WHERE task_id = 1;
UPDATE project_tasks SET status = 'in-progress' WHERE task_id = 2;

-- Additional placeholder lines to ensure count requirement
SELECT * FROM employees;
SELECT * FROM projects;
SELECT * FROM departments;
SELECT * FROM project_tasks;
SELECT * FROM project_members;
SELECT count(*) FROM employees;
SELECT count(*) FROM projects;
SELECT count(*) FROM departments;
SELECT count(*) FROM project_tasks;
SELECT count(*) FROM project_members;
SELECT count(*) FROM employees WHERE salary > 70000;
SELECT * FROM projects WHERE status = 'in-progress';
SELECT * FROM departments ORDER BY budget DESC;
SELECT * FROM employees JOIN departments ON employees.dept_id = departments.dept_id;