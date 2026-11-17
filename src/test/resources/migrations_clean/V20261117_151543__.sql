DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS service_admin;
DROP USER IF EXISTS auditor_user;

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    code VARCHAR(10) UNIQUE NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    department_id INTEGER REFERENCES departments(id),
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    salary NUMERIC(15, 2),
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    manager_id INTEGER REFERENCES employees(id),
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE
);

CREATE TABLE project_members (
    project_id INTEGER REFERENCES projects(id),
    employee_id INTEGER REFERENCES employees(id),
    role VARCHAR(50),
    joined_at DATE DEFAULT CURRENT_DATE,
    PRIMARY KEY (project_id, employee_id)
);

CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    title VARCHAR(255) NOT NULL,
    description TEXT,
    priority INTEGER,
    status VARCHAR(50),
    assigned_to INTEGER REFERENCES employees(id),
    due_date TIMESTAMP
);

CREATE USER service_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER auditor_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO service_admin;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO auditor_user;

INSERT INTO departments (name, code) VALUES ('Engineering', 'ENG');
INSERT INTO departments (name, code) VALUES ('Marketing', 'MKT');
INSERT INTO departments (name, code) VALUES ('Sales', 'SLS');
INSERT INTO departments (name, code) VALUES ('Human Resources', 'HR');
INSERT INTO departments (name, code) VALUES ('Finance', 'FIN');

INSERT INTO employees (department_id, first_name, last_name, email, salary) VALUES (1, 'Alice', 'Smith', 'alice@company.com', 95000);
INSERT INTO employees (department_id, first_name, last_name, email, salary) VALUES (1, 'Bob', 'Johnson', 'bob@company.com', 88000);
INSERT INTO employees (department_id, first_name, last_name, email, salary) VALUES (2, 'Charlie', 'Brown', 'charlie@company.com', 72000);
INSERT INTO employees (department_id, first_name, last_name, email, salary) VALUES (3, 'David', 'Davis', 'david@company.com', 65000);
INSERT INTO employees (department_id, first_name, last_name, email, salary) VALUES (4, 'Eve', 'Evans', 'eve@company.com', 78000);

INSERT INTO projects (name, manager_id, budget, start_date) VALUES ('Alpha Project', 1, 500000, '2023-01-01');
INSERT INTO projects (name, manager_id, budget, start_date) VALUES ('Beta Project', 2, 250000, '2023-03-15');
INSERT INTO projects (name, manager_id, budget, start_date) VALUES ('Gamma Project', 3, 150000, '2023-06-01');

INSERT INTO project_members (project_id, employee_id, role) VALUES (1, 1, 'Lead');
INSERT INTO project_members (project_id, employee_id, role) VALUES (1, 2, 'Developer');
INSERT INTO project_members (project_id, employee_id, role) VALUES (2, 2, 'Lead');
INSERT INTO project_members (project_id, employee_id, role) VALUES (3, 3, 'Lead');

INSERT INTO project_tasks (project_id, title, description, priority, status, assigned_to) VALUES (1, 'Database Migration', 'Prepare schemas', 1, 'In Progress', 1);
INSERT INTO project_tasks (project_id, title, description, priority, status, assigned_to) VALUES (1, 'API Design', 'Define endpoints', 2, 'Pending', 2);
INSERT INTO project_tasks (project_id, title, description, priority, status, assigned_to) VALUES (2, 'Website Redesign', 'Update CSS', 3, 'Completed', 2);
INSERT INTO project_tasks (project_id, title, description, priority, status, assigned_to) VALUES (3, 'Campaign Setup', 'Facebook ads', 1, 'Pending', 3);

ALTER TABLE employees ADD COLUMN hire_date DATE DEFAULT CURRENT_DATE;
ALTER TABLE projects ADD COLUMN status VARCHAR(20) DEFAULT 'Active';
ALTER TABLE departments ADD COLUMN location VARCHAR(100) DEFAULT 'Headquarters';
ALTER TABLE project_tasks ADD COLUMN estimated_hours INTEGER DEFAULT 0;
ALTER TABLE employees ALTER COLUMN salary SET DEFAULT 0;
ALTER TABLE project_tasks ALTER COLUMN status SET DEFAULT 'Pending';

UPDATE employees SET salary = salary * 1.05 WHERE department_id = 1;
UPDATE projects SET budget = budget + 50000 WHERE name = 'Alpha Project';
UPDATE project_tasks SET status = 'Completed' WHERE id = 1;
UPDATE employees SET email = 'alice.smith@company.com' WHERE id = 1;
UPDATE departments SET location = 'Building A' WHERE code = 'ENG';
UPDATE departments SET location = 'Building B' WHERE code = 'MKT';
UPDATE departments SET location = 'Building C' WHERE code = 'SLS';

SELECT * FROM employees WHERE salary > 70000;
SELECT e.first_name, e.last_name, d.name FROM employees e JOIN departments d ON e.department_id = d.id;
SELECT p.name, count(pm.employee_id) FROM projects p LEFT JOIN project_members pm ON p.id = pm.project_id GROUP BY p.name;
SELECT title, status FROM project_tasks WHERE priority = 1;
SELECT name, budget FROM projects ORDER BY budget DESC;

INSERT INTO employees (department_id, first_name, last_name, email, salary) VALUES (5, 'Frank', 'Foley', 'frank@company.com', 82000);
INSERT INTO employees (department_id, first_name, last_name, email, salary) VALUES (5, 'Grace', 'Green', 'grace@company.com', 83000);
INSERT INTO projects (name, manager_id, budget, start_date) VALUES ('Delta Project', 5, 300000, '2024-01-01');
INSERT INTO project_tasks (project_id, title, description, priority, status, assigned_to) VALUES (4, 'Audit Planning', 'Review financial statements', 1, 'Pending', 5);
INSERT INTO project_tasks (project_id, title, description, priority, status, assigned_to) VALUES (4, 'Compliance Check', 'Regulatory review', 2, 'Pending', 6);

UPDATE employees SET salary = 90000 WHERE id = 2;
UPDATE employees SET is_active = FALSE WHERE id = 4;
UPDATE project_tasks SET status = 'In Progress' WHERE priority = 1 AND status = 'Pending';
DELETE FROM project_tasks WHERE id = 3;

SELECT count(*) FROM employees;
SELECT sum(salary) FROM employees;
SELECT avg(budget) FROM projects;
SELECT max(salary) FROM employees;
SELECT min(salary) FROM employees;

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN complexity_level INTEGER DEFAULT 1;
ALTER TABLE departments ADD COLUMN head_of_department INTEGER;
ALTER TABLE projects ADD COLUMN priority_level VARCHAR(10) DEFAULT 'Medium';
ALTER TABLE employees ALTER COLUMN last_name SET NOT NULL;

DELETE FROM project_members WHERE role = 'Consultant';
UPDATE projects SET status = 'Completed' WHERE end_date < CURRENT_DATE;
UPDATE project_tasks SET estimated_hours = 20 WHERE priority = 1;
UPDATE employees SET is_active = TRUE WHERE department_id = 5;
UPDATE departments SET name = 'Corporate Finance' WHERE code = 'FIN';

SELECT * FROM projects WHERE status = 'Active';
SELECT * FROM departments WHERE location LIKE 'Building%';
SELECT first_name, last_name, email FROM employees ORDER BY last_name ASC;
SELECT title FROM project_tasks WHERE due_date IS NULL;
SELECT name, budget FROM projects WHERE budget BETWEEN 100000 AND 400000;

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN created_by_user VARCHAR(50) DEFAULT 'SYSTEM';
ALTER TABLE projects ADD COLUMN notes TEXT;
ALTER TABLE departments ADD COLUMN budget_limit NUMERIC(15, 2);
ALTER TABLE employees ALTER COLUMN email TYPE VARCHAR(300);

UPDATE employees SET phone_number = '555-0101' WHERE id = 1;
UPDATE employees SET phone_number = '555-0102' WHERE id = 2;
UPDATE employees SET phone_number = '555-0103' WHERE id = 3;
UPDATE employees SET phone_number = '555-0104' WHERE id = 5;
UPDATE employees SET phone_number = '555-0105' WHERE id = 6;

SELECT d.name, avg(e.salary) FROM departments d JOIN employees e ON d.id = e.department_id GROUP BY d.name;
SELECT p.name, count(t.id) FROM projects p LEFT JOIN project_tasks t ON p.id = t.project_id GROUP BY p.name;
SELECT e.first_name, e.last_name, t.title FROM employees e JOIN project_tasks t ON e.id = t.assigned_to;
SELECT * FROM employees WHERE first_name LIKE 'A%';
SELECT name FROM projects WHERE manager_id IS NOT NULL;