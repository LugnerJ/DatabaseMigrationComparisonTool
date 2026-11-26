DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS audit_logs;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS analyst_user;

CREATE ROLE manager_role;
CREATE ROLE analyst_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE departments (
    department_id INTEGER PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    location VARCHAR(255),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP
);

CREATE TABLE employees (
    employee_id INTEGER PRIMARY KEY,
    department_id INTEGER REFERENCES departments(department_id),
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    hire_date DATE,
    salary NUMERIC(12, 2),
    status VARCHAR(50)
);

CREATE TABLE tasks (
    task_id INTEGER PRIMARY KEY,
    employee_id INTEGER REFERENCES employees(employee_id),
    title VARCHAR(500),
    description TEXT,
    priority INTEGER,
    deadline DATE,
    is_completed BOOLEAN DEFAULT FALSE
);

CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    project_name VARCHAR(255),
    employee_id INTEGER REFERENCES employees(employee_id),
    assigned_date DATE,
    estimated_hours NUMERIC(8, 2),
    actual_hours NUMERIC(8, 2)
);

CREATE TABLE audit_logs (
    log_id SERIAL PRIMARY KEY,
    action_type VARCHAR(100),
    table_name VARCHAR(100),
    record_id INTEGER,
    performed_by VARCHAR(100),
    performed_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    details TEXT
);

GRANT SELECT, INSERT, UPDATE ON departments TO manager_role;
GRANT SELECT, INSERT, UPDATE ON employees TO manager_role;
GRANT SELECT, INSERT, UPDATE ON tasks TO manager_role;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO manager_role;
GRANT SELECT, INSERT ON audit_logs TO manager_role;
GRANT SELECT ON departments TO analyst_user;
GRANT SELECT ON employees TO analyst_user;
GRANT SELECT ON tasks TO analyst_user;
GRANT SELECT ON project_assignments TO analyst_user;

INSERT INTO departments (department_id, name, budget, location) VALUES (1, 'Engineering', 5000000.00, 'Building A');
INSERT INTO departments (department_id, name, budget, location) VALUES (2, 'Marketing', 2000000.00, 'Building B');
INSERT INTO departments (department_id, name, budget, location) VALUES (3, 'Human Resources', 500000.00, 'Building C');
INSERT INTO departments (department_id, name, budget, location) VALUES (4, 'Sales', 1500000.00, 'Building D');
INSERT INTO departments (department_id, name, budget, location) VALUES (5, 'Support', 800000.00, 'Building E');

INSERT INTO employees (employee_id, department_id, first_name, last_name, email, hire_date, salary, status) VALUES (1, 1, 'Alice', 'Smith', 'alice@company.com', '2020-01-15', 85000.00, 'Active');
INSERT INTO employees (employee_id, department_id, first_name, last_name, email, hire_date, salary, status) VALUES (2, 1, 'Bob', 'Jones', 'bob@company.com', '2021-03-22', 92000.00, 'Active');
INSERT INTO employees (employee_id, department_id, first_name, last_name, email, hire_date, salary, status) VALUES (3, 2, 'Charlie', 'Brown', 'charlie@company.com', '2019-11-05', 75000.00, 'Active');
INSERT INTO employees (employee_id, department_id, first_name, last_name, email, hire_date, salary, status) VALUES (4, 3, 'Diana', 'Prince', 'diana@company.com', '2022-06-10', 65000.00, 'Active');
INSERT INTO employees (employee_id, department_id, first_name, last_name, email, hire_date, salary, status) VALUES (5, 4, 'Edward', 'Norton', 'edward@company.com', '2023-01-20', 70000.00, 'Active');

INSERT INTO tasks (task_id, employee_id, title, description, priority, deadline, is_completed) VALUES (1, 1, 'Refactor Auth', 'Rewrite the authentication service', 1, '2024-12-31', FALSE);
INSERT INTO tasks (task_id, employee_id, title, description, priority, deadline, is_completed) VALUES (2, 2, 'Database Migration', 'Migrate DB to Postgres 16', 1, '2024-11-30', TRUE);
INSERT INTO tasks (task_id, employee_id, title, description, priority, deadline, is_completed) VALUES (3, 3, 'Q4 Campaign', 'Planning for the winter season', 2, '2024-12-15', FALSE);
INSERT INTO tasks (task_id, employee_id, title, description, priority, deadline, is_completed) VALUES (4, 4, 'Hiring Drive', 'Interview candidates for QA roles', 3, '2024-10-20', TRUE);
INSERT INTO tasks (task_id, employee_id, title, description, priority, deadline, is_completed) VALUES (5, 5, 'Sales Report', 'Compile weekly sales analytics', 2, '2024-10-25', FALSE);

INSERT INTO project_assignments (assignment_id, project_name, employee_id, assigned_date, estimated_hours, actual_hours) VALUES (1, 'Cloud Migration', 1, '2024-01-01', 120.0, 115.5);
INSERT INTO project_assignments (assignment_id, project_name, employee_id, assigned_date, estimated_hours, actual_hours) VALUES (2, 'Cloud Migration', 2, '2024-01-01', 150.0, 160.0);
INSERT INTO project_assignments (assignment_id, project_name, employee_id, assigned_date, estimated_hours, actual_hours) VALUES (3, 'Ad Campaign', 3, '2024-06-01', 80.0, 75.0);
INSERT INTO project_assignments (assignment_id, project_name, employee_id, assigned_date, estimated_hours, actual_hours) VALUES (4, 'Retention Program', 4, '2024-08-01', 40.0, 42.5);
INSERT INTO project_assignments (assignment_id, project_name, employee_id, assigned_date, estimated_hours, actual_hours) VALUES (5, 'CRM Update', 5, '2024-09-01', 60.0, 55.0);

INSERT INTO audit_logs (action_type, table_name, record_id, performed_by, details) VALUES ('INSERT', 'departments', 1, 'admin', 'Created Engineering dept');
INSERT INTO audit_logs (action_type, table_name, record_id, performed_by, details) VALUES ('INSERT', 'employees', 1, 'admin', 'Onboarded Alice');
INSERT INTO audit_logs (action_type, table_name, record_id, performed_by, details) VALUES ('UPDATE', 'tasks', 2, 'bob', 'Marked migration as complete');
INSERT INTO audit_logs (action_type, table_name, record_id, performed_by, details) VALUES ('INSERT', 'project_assignments', 1, 'admin', 'Added user to cloud migration');
INSERT INTO audit_logs (action_type, table_name, record_id, performed_by, details) VALUES ('UPDATE', 'employees', 2, 'admin', 'Updated salary for bob');

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN address TEXT;
ALTER TABLE tasks ADD COLUMN created_by_user VARCHAR(100);
ALTER TABLE tasks ADD COLUMN last_updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE departments ADD COLUMN active_status BOOLEAN DEFAULT TRUE;

UPDATE employees SET phone_number = '555-0101' WHERE employee_id = 1;
UPDATE employees SET phone_number = '555-0102' WHERE employee_id = 2;
UPDATE employees SET phone_number = '555-0103' WHERE employee_id = 3;
UPDATE employees SET phone_number = '555-0104' WHERE employee_id = 4;
UPDATE employees SET phone_number = '555-0105' WHERE employee_id = 5;

UPDATE tasks SET created_by_user = 'admin' WHERE task_id <= 5;
UPDATE departments SET active_status = TRUE WHERE department_id <= 5;

DELETE FROM audit_logs WHERE log_id < 0;

SELECT count(*) FROM employees;
SELECT sum(salary) FROM employees;
SELECT avg(estimated_hours) FROM project_assignments;
SELECT max(budget) FROM departments;
SELECT min(hire_date) FROM employees;

EXPLAIN SELECT * FROM employees JOIN departments ON employees.department_id = departments.department_id WHERE employees.status = 'Active';
SELECT e.first_name, e.last_name, d.name FROM employees e, departments d WHERE e.department_id = d.department_id AND e.salary > 80000;
SELECT project_name, sum(actual_hours) FROM project_assignments GROUP BY project_name HAVING sum(actual_hours) > 100;
SELECT title FROM tasks WHERE is_completed = FALSE AND priority = 1;
SELECT email FROM employees WHERE hire_date > '2021-01-01';

-- Final validation queries to ensure state
SELECT * FROM departments LIMIT 10;
SELECT * FROM employees LIMIT 10;
SELECT * FROM tasks LIMIT 10;
SELECT * FROM project_assignments LIMIT 10;
SELECT * FROM audit_logs LIMIT 10;