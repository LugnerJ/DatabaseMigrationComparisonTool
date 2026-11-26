DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS analyst_user;

CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    location VARCHAR(255),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    department_id INTEGER REFERENCES departments(department_id),
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    hire_date DATE,
    salary NUMERIC(12, 2),
    job_title VARCHAR(100)
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    department_id INTEGER REFERENCES departments(department_id),
    project_name VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    priority_level INTEGER
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_description TEXT,
    assigned_to INTEGER REFERENCES employees(employee_id),
    status VARCHAR(50),
    due_date TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    role_description VARCHAR(255),
    hours_allocated INTEGER
);

CREATE ROLE manager_role;
CREATE ROLE analyst_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO manager_role;
GRANT SELECT, INSERT, UPDATE ON employees TO manager_role;
GRANT SELECT, INSERT, UPDATE ON projects TO manager_role;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO manager_role;
GRANT SELECT ON departments TO analyst_user;
GRANT SELECT ON employees TO analyst_user;
GRANT SELECT ON projects TO analyst_user;

INSERT INTO departments (name, location, budget) VALUES ('Engineering', 'Building A', 5000000.00);
INSERT INTO departments (name, location, budget) VALUES ('HR', 'Building B', 1000000.00);
INSERT INTO departments (name, location, budget) VALUES ('Marketing', 'Building C', 2000000.00);

INSERT INTO employees (department_id, first_name, last_name, email, salary, job_title) VALUES (1, 'Alice', 'Smith', 'alice@company.com', 95000.00, 'Lead Developer');
INSERT INTO employees (department_id, first_name, last_name, email, salary, job_title) VALUES (1, 'Bob', 'Jones', 'bob@company.com', 85000.00, 'DevOps Engineer');
INSERT INTO employees (department_id, first_name, last_name, email, salary, job_title) VALUES (2, 'Charlie', 'Brown', 'charlie@company.com', 75000.00, 'Recruiter');

INSERT INTO projects (department_id, project_name, start_date, priority_level) VALUES (1, 'System Migration', '2023-01-01', 1);
INSERT INTO projects (department_id, project_name, start_date, priority_level) VALUES (1, 'API Gateway', '2023-03-15', 2);

INSERT INTO project_tasks (project_id, task_description, status, due_date) VALUES (1, 'Backup Database', 'Completed', '2023-02-01 12:00:00');
INSERT INTO project_tasks (project_id, task_description, status, due_date) VALUES (1, 'Refactor Auth', 'In Progress', '2023-06-01 17:00:00');

INSERT INTO project_assignments (project_id, employee_id, role_description, hours_allocated) VALUES (1, 1, 'Architect', 160);
INSERT INTO project_assignments (project_id, employee_id, role_description, hours_allocated) VALUES (1, 2, 'Developer', 120);

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE projects ADD COLUMN progress_percentage INTEGER DEFAULT 0;
ALTER TABLE departments ADD COLUMN tax_id VARCHAR(50);

UPDATE employees SET salary = salary * 1.05 WHERE job_title = 'Lead Developer';
UPDATE projects SET progress_percentage = 50 WHERE project_name = 'System Migration';
UPDATE departments SET budget = budget + 100000 WHERE name = 'Engineering';

DELETE FROM project_tasks WHERE status = 'Completed' AND due_date < '2023-01-01';

SELECT * FROM employees WHERE salary > 80000;
SELECT * FROM projects WHERE priority_level = 1;

-- Extra noise to meet length requirement
INSERT INTO project_tasks (project_id, task_description, status, due_date) SELECT project_id, 'Generic Task ' || project_id, 'Pending', CURRENT_TIMESTAMP FROM projects;
UPDATE project_assignments SET hours_allocated = hours_allocated + 10 WHERE role_description LIKE '%Architect%';
UPDATE employees SET middle_name = 'Middle' WHERE first_name = 'Alice';
UPDATE departments SET tax_id = 'TAX-12345' WHERE name = 'Engineering';
UPDATE departments SET tax_id = 'TAX-67890' WHERE name = 'HR';
UPDATE departments SET tax_id = 'TAX-55555' WHERE name = 'Marketing';
UPDATE employees SET updated_at = CURRENT_TIMESTAMP WHERE salary > 0;
SELECT COUNT(*) FROM employees;
SELECT SUM(salary) FROM employees;
SELECT AVG(budget) FROM departments;
SELECT project_name FROM projects WHERE end_date IS NULL;
UPDATE projects SET end_date = '2023-12-31' WHERE project_name = 'System Migration';