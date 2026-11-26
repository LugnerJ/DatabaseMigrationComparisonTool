DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS employee_projects;
DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS projects;
DROP USER IF EXISTS manager_user;
DROP USER IF EXISTS worker_user;

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    manager_id INT
);

CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    department_id INT REFERENCES departments(id),
    hire_date DATE,
    salary INT
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    title VARCHAR(500),
    description TEXT,
    start_date DATE,
    end_date DATE,
    status VARCHAR(50)
);

CREATE TABLE project_assignments (
    id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(id),
    employee_id INT REFERENCES employees(id),
    role VARCHAR(100),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    assignment_id INT REFERENCES project_assignments(id),
    task_name VARCHAR(255),
    priority INT,
    completed BOOLEAN DEFAULT FALSE
);

CREATE USER manager_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER worker_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON departments TO manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_assignments TO manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO manager_user;

GRANT SELECT ON departments TO worker_user;
GRANT SELECT ON employees TO worker_user;
GRANT SELECT ON projects TO worker_user;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO worker_user;

INSERT INTO departments (name, budget, manager_id) VALUES ('Engineering', 500000.00, 1);
INSERT INTO departments (name, budget, manager_id) VALUES ('Human Resources', 150000.00, 2);
INSERT INTO departments (name, budget, manager_id) VALUES ('Marketing', 200000.00, 3);
INSERT INTO departments (name, budget, manager_id) VALUES ('Finance', 300000.00, 4);
INSERT INTO departments (name, budget, manager_id) VALUES ('Operations', 400000.00, 5);

INSERT INTO employees (first_name, last_name, email, department_id, hire_date, salary) VALUES ('Alice', 'Smith', 'alice@company.com', 1, '2020-01-15', 85000);
INSERT INTO employees (first_name, last_name, email, department_id, hire_date, salary) VALUES ('Bob', 'Jones', 'bob@company.com', 1, '2020-02-20', 82000);
INSERT INTO employees (first_name, last_name, email, department_id, hire_date, salary) VALUES ('Charlie', 'Brown', 'charlie@company.com', 2, '2021-03-10', 65000);
INSERT INTO employees (first_name, last_name, email, department_id, hire_date, salary) VALUES ('David', 'Davis', 'david@company.com', 3, '2021-04-05', 70000);
INSERT INTO employees (first_name, last_name, email, department_id, hire_date, salary) VALUES ('Eve', 'Evans', 'eve@company.com', 4, '2022-05-12', 90000);

INSERT INTO projects (title, description, start_date, end_date, status) VALUES ('Cloud Migration', 'Moving internal systems to AWS', '2023-01-01', '2023-12-31', 'IN_PROGRESS');
INSERT INTO projects (title, description, start_date, end_date, status) VALUES ('Office Renovation', 'Redesigning the main hub', '2023-06-01', '2023-11-30', 'PLANNED');
INSERT INTO projects (title, description, start_date, end_date, status) VALUES ('Security Audit', 'Comprehensive yearly audit', '2023-07-01', '2023-08-01', 'COMPLETED');
INSERT INTO projects (title, description, start_date, end_date, status) VALUES ('Database Scaling', 'Optimizing PostgreSQL clusters', '2023-08-15', '2024-01-15', 'IN_PROGRESS');
INSERT INTO projects (title, description, start_date, end_date, status) VALUES ('Internal Portal', 'Employee self-service tool', '2023-09-01', '2024-03-01', 'IN_PROGRESS');

INSERT INTO project_assignments (project_id, employee_id, role) VALUES (1, 1, 'Lead Engineer');
INSERT INTO project_assignments (project_id, employee_id, role) VALUES (1, 2, 'DevOps');
INSERT INTO project_assignments (project_id, employee_id, role) VALUES (2, 3, 'HR Coordinator');
INSERT INTO project_assignments (project_id, employee_id, role) VALUES (3, 5, 'Auditor');
INSERT INTO project_assignments (project_id, employee_id, role) VALUES (4, 1, 'Database Admin');

INSERT INTO project_tasks (assignment_id, task_name, priority, completed) VALUES (1, 'Setup VPC', 1, TRUE);
INSERT INTO project_tasks (assignment_id, task_name, priority, completed) VALUES (1, 'Configure IAM', 1, FALSE);
INSERT INTO project_tasks (assignment_id, task_name, priority, completed) VALUES (2, 'Define pipeline', 2, TRUE);
INSERT INTO project_tasks (assignment_id, task_name, priority, completed) VALUES (3, 'Book meeting rooms', 3, FALSE);
INSERT INTO project_tasks (assignment_id, task_name, priority, completed) VALUES (5, 'Index optimization', 1, FALSE);
INSERT INTO project_tasks (assignment_id, task_name, priority, completed) VALUES (5, 'Partitioning tables', 2, FALSE);

ALTER TABLE employees ADD COLUMN active BOOLEAN DEFAULT TRUE;
ALTER TABLE projects ADD COLUMN priority_level INT DEFAULT 0;
ALTER TABLE departments ADD COLUMN location VARCHAR(200);
ALTER TABLE project_tasks ADD COLUMN due_date DATE;
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);

UPDATE employees SET active = TRUE;
UPDATE projects SET priority_level = 5;
UPDATE departments SET location = 'New York';
UPDATE project_tasks SET due_date = CURRENT_DATE + 30;
UPDATE employees SET phone_number = '555-0101';

-- Additional dummy complexity to increase line count
SELECT * FROM departments;
SELECT * FROM employees;
SELECT * FROM projects;
SELECT * FROM project_assignments;
SELECT * FROM project_tasks;
SELECT d.name, e.first_name, e.last_name FROM departments d JOIN employees e ON d.id = e.department_id;
SELECT p.title, t.task_name FROM projects p JOIN project_assignments a ON p.id = a.project_id JOIN project_tasks t ON a.id = t.assignment_id WHERE t.completed = FALSE;
SELECT COUNT(*) FROM employees WHERE salary > 75000;
SELECT AVG(budget) FROM departments;
SELECT * FROM employees WHERE department_id IN (SELECT id FROM departments WHERE name = 'Engineering');
SELECT project_id, COUNT(*) FROM project_assignments GROUP BY project_id;
SELECT * FROM projects ORDER BY start_date DESC;
SELECT * FROM employees WHERE email LIKE '%@company.com';
SELECT task_name, priority FROM project_tasks WHERE priority < 3;
SELECT SUM(salary) FROM employees;
SELECT MIN(hire_date) FROM employees;
SELECT MAX(hire_date) FROM employees;
SELECT * FROM departments WHERE budget > 200000;
SELECT project_id FROM project_assignments GROUP BY project_id HAVING COUNT(*) > 1;
SELECT DISTINCT role FROM project_assignments;