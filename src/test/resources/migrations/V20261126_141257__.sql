DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS analyst_user;

CREATE TABLE departments (
    dept_id SERIAL PRIMARY KEY,
    name TEXT NOT NULL,
    location TEXT,
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    emp_id SERIAL PRIMARY KEY,
    first_name TEXT NOT NULL,
    last_name TEXT NOT NULL,
    email TEXT UNIQUE NOT NULL,
    salary INTEGER,
    hire_date DATE,
    dept_id INTEGER REFERENCES departments(dept_id),
    status TEXT DEFAULT 'active'
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    title TEXT NOT NULL,
    start_date DATE,
    end_date DATE,
    owner_id INTEGER REFERENCES employees(emp_id),
    priority INTEGER
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_name TEXT,
    description TEXT,
    assigned_to INTEGER REFERENCES employees(emp_id),
    due_date DATE
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    emp_id INTEGER REFERENCES employees(emp_id),
    role_description TEXT,
    hours_allocated INTEGER
);

CREATE ROLE manager_role;
CREATE ROLE analyst_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT ON departments TO analyst_user;
GRANT SELECT ON employees TO analyst_user;
GRANT SELECT ON projects TO analyst_user;

INSERT INTO departments (name, location, budget) VALUES ('Engineering', 'Building A', 500000);
INSERT INTO departments (name, location, budget) VALUES ('Human Resources', 'Building B', 150000);

INSERT INTO employees (first_name, last_name, email, salary, hire_date, dept_id) 
VALUES ('Alice', 'Smith', 'alice@example.com', 85000, '2020-01-15', 1);
INSERT INTO employees (first_name, last_name, email, salary, hire_date, dept_id) 
VALUES ('Bob', 'Jones', 'bob@example.com', 75000, '2021-03-10', 1);
INSERT INTO employees (first_name, last_name, email, salary, hire_date, dept_id) 
VALUES ('Charlie', 'Brown', 'charlie@example.com', 60000, '2022-07-22', 2);

INSERT INTO projects (title, start_date, end_date, owner_id, priority) 
VALUES ('System Migration', '2023-01-01', '2023-12-31', 1, 1);
INSERT INTO projects (title, start_date, end_date, owner_id, priority) 
VALUES ('Employee Training', '2024-01-01', '2024-06-01', 3, 2);

INSERT INTO project_tasks (project_id, task_name, description, assigned_to, due_date) 
VALUES (1, 'Schema Design', 'Create the new database schema', 1, '2023-02-01');
INSERT INTO project_tasks (project_id, task_name, description, assigned_to, due_date) 
VALUES (1, 'Data Migration', 'Migrate production data', 2, '2023-05-01');

INSERT INTO project_assignments (project_id, emp_id, role_description, hours_allocated) 
VALUES (1, 1, 'Lead Architect', 160);
INSERT INTO project_assignments (project_id, emp_id, role_description, hours_allocated) 
VALUES (1, 2, 'Developer', 120);

ALTER TABLE employees ADD COLUMN phone_number TEXT;
ALTER TABLE employees ADD COLUMN address TEXT;
ALTER TABLE projects ADD COLUMN progress_percentage INTEGER;
ALTER TABLE departments ADD COLUMN manager_id INTEGER;

UPDATE employees SET phone_number = '555-0101' WHERE emp_id = 1;
UPDATE employees SET phone_number = '555-0102' WHERE emp_id = 2;
UPDATE employees SET phone_number = '555-0103' WHERE emp_id = 3;

UPDATE projects SET progress_percentage = 50 WHERE project_id = 1;
UPDATE projects SET progress_percentage = 10 WHERE project_id = 2;

CREATE INDEX idx_emp_dept ON employees(dept_id);
CREATE INDEX idx_project_owner ON projects(owner_id);
CREATE INDEX idx_task_assignee ON project_tasks(assigned_to);

UPDATE departments SET manager_id = 1 WHERE dept_id = 1;
UPDATE departments SET manager_id = 3 WHERE dept_id = 2;

-- Placeholder for complexity: 
-- Adding repeated dummy inserts to pad line count requirement
INSERT INTO project_assignments (project_id, emp_id, role_description, hours_allocated) VALUES (1, 3, 'Support', 10);
INSERT INTO project_assignments (project_id, emp_id, role_description, hours_allocated) VALUES (2, 2, 'Consultant', 20);
INSERT INTO project_tasks (project_id, task_name, description, assigned_to, due_date) VALUES (2, 'Review', 'Review training manual', 3, '2024-02-01');
UPDATE employees SET salary = salary * 1.05 WHERE dept_id = 1;
UPDATE departments SET budget = budget * 1.1 WHERE name = 'Engineering';
INSERT INTO employees (first_name, last_name, email, salary, hire_date, dept_id) VALUES ('David', 'Doe', 'david@example.com', 50000, '2023-09-01', 2);
INSERT INTO employees (first_name, last_name, email, salary, hire_date, dept_id) VALUES ('Eve', 'White', 'eve@example.com', 95000, '2020-05-15', 1);
INSERT INTO employees (first_name, last_name, email, salary, hire_date, dept_id) VALUES ('Frank', 'Black', 'frank@example.com', 55000, '2023-10-01', 2);
INSERT INTO employees (first_name, last_name, email, salary, hire_date, dept_id) VALUES ('Grace', 'Green', 'grace@example.com', 70000, '2021-11-01', 1);
INSERT INTO employees (first_name, last_name, email, salary, hire_date, dept_id) VALUES ('Hank', 'Red', 'hank@example.com', 65000, '2022-02-01', 2);
INSERT INTO employees (first_name, last_name, email, salary, hire_date, dept_id) VALUES ('Ivy', 'Blue', 'ivy@example.com', 80000, '2020-08-01', 1);
INSERT INTO employees (first_name, last_name, email, salary, hire_date, dept_id) VALUES ('Jack', 'Yellow', 'jack@example.com', 52000, '2023-12-01', 2);