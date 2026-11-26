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
    id SERIAL PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    hire_date DATE DEFAULT CURRENT_DATE,
    salary NUMERIC(12, 2)
);

CREATE TABLE departments (
    dept_id SERIAL PRIMARY KEY,
    name VARCHAR(100) UNIQUE,
    location VARCHAR(200)
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    name VARCHAR(200),
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    dept_id INTEGER REFERENCES departments(dept_id)
);

CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(id),
    role VARCHAR(50)
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title VARCHAR(255),
    priority INTEGER,
    assigned_to INTEGER REFERENCES employees(id)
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

INSERT INTO departments (name, location) VALUES ('Engineering', 'New York');
INSERT INTO departments (name, location) VALUES ('Human Resources', 'Chicago');
INSERT INTO departments (name, location) VALUES ('Marketing', 'San Francisco');
INSERT INTO departments (name, location) VALUES ('Sales', 'Austin');
INSERT INTO departments (name, location) VALUES ('Operations', 'Seattle');

INSERT INTO employees (first_name, last_name, email, salary) VALUES ('John', 'Doe', 'john.doe@example.com', 75000);
INSERT INTO employees (first_name, last_name, email, salary) VALUES ('Jane', 'Smith', 'jane.smith@example.com', 82000);
INSERT INTO employees (first_name, last_name, email, salary) VALUES ('Alice', 'Johnson', 'alice.j@example.com', 95000);
INSERT INTO employees (first_name, last_name, email, salary) VALUES ('Bob', 'Brown', 'bob.b@example.com', 68000);
INSERT INTO employees (first_name, last_name, email, salary) VALUES ('Charlie', 'Davis', 'charlie.d@example.com', 72000);

INSERT INTO projects (name, budget, start_date, end_date, dept_id) VALUES ('Alpha', 100000, '2023-01-01', '2023-06-30', 1);
INSERT INTO projects (name, budget, start_date, end_date, dept_id) VALUES ('Beta', 150000, '2023-02-01', '2023-08-31', 1);
INSERT INTO projects (name, budget, start_date, end_date, dept_id) VALUES ('Gamma', 200000, '2023-03-01', '2023-12-31', 3);
INSERT INTO projects (name, budget, start_date, end_date, dept_id) VALUES ('Delta', 50000, '2023-04-01', '2023-05-30', 4);
INSERT INTO projects (name, budget, start_date, end_date, dept_id) VALUES ('Epsilon', 300000, '2023-05-01', '2024-01-31', 5);

INSERT INTO project_members (project_id, employee_id, role) VALUES (1, 1, 'Lead');
INSERT INTO project_members (project_id, employee_id, role) VALUES (1, 2, 'Developer');
INSERT INTO project_members (project_id, employee_id, role) VALUES (2, 3, 'Lead');
INSERT INTO project_members (project_id, employee_id, role) VALUES (3, 4, 'Consultant');
INSERT INTO project_members (project_id, employee_id, role) VALUES (4, 5, 'Manager');

INSERT INTO project_tasks (project_id, title, priority, assigned_to) VALUES (1, 'Requirement Analysis', 1, 1);
INSERT INTO project_tasks (project_id, title, priority, assigned_to) VALUES (1, 'Database Design', 2, 2);
INSERT INTO project_tasks (project_id, title, priority, assigned_to) VALUES (2, 'API Implementation', 1, 3);
INSERT INTO project_tasks (project_id, title, priority, assigned_to) VALUES (3, 'Campaign Setup', 3, 4);
INSERT INTO project_tasks (project_id, title, priority, assigned_to) VALUES (4, 'Report Generation', 2, 5);

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN status VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN due_date DATE;
ALTER TABLE departments ADD COLUMN manager_id INTEGER;

UPDATE employees SET middle_name = 'X' WHERE id = 1;
UPDATE employees SET middle_name = 'Y' WHERE id = 2;
UPDATE projects SET status = 'In Progress' WHERE project_id = 1;
UPDATE projects SET status = 'Planned' WHERE project_id = 2;
UPDATE project_tasks SET due_date = '2023-12-31' WHERE task_id = 1;

INSERT INTO employees (first_name, last_name, email, salary) VALUES ('Frank', 'Miller', 'frank.m@example.com', 85000);
INSERT INTO employees (first_name, last_name, email, salary) VALUES ('Grace', 'Wilson', 'grace.w@example.com', 92000);
INSERT INTO employees (first_name, last_name, email, salary) VALUES ('Hank', 'Moore', 'hank.m@example.com', 78000);
INSERT INTO employees (first_name, last_name, email, salary) VALUES ('Ivy', 'Taylor', 'ivy.t@example.com', 88000);
INSERT INTO employees (first_name, last_name, email, salary) VALUES ('Jack', 'Anderson', 'jack.a@example.com', 76000);

INSERT INTO project_tasks (project_id, title, priority, assigned_to) VALUES (5, 'Cloud Migration', 1, 6);
INSERT INTO project_tasks (project_id, title, priority, assigned_to) VALUES (5, 'Server Setup', 2, 7);
INSERT INTO project_tasks (project_id, title, priority, assigned_to) VALUES (2, 'Testing', 1, 8);
INSERT INTO project_tasks (project_id, title, priority, assigned_to) VALUES (3, 'Feedback Collection', 2, 9);
INSERT INTO project_tasks (project_id, title, priority, assigned_to) VALUES (4, 'Client Meeting', 1, 10);

INSERT INTO project_members (project_id, employee_id, role) VALUES (5, 6, 'Architect');
INSERT INTO project_members (project_id, employee_id, role) VALUES (5, 7, 'Engineer');
INSERT INTO project_members (project_id, employee_id, role) VALUES (2, 8, 'QA');
INSERT INTO project_members (project_id, employee_id, role) VALUES (3, 9, 'Coordinator');
INSERT INTO project_members (project_id, employee_id, role) VALUES (4, 10, 'Analyst');

UPDATE projects SET status = 'Closed' WHERE project_id = 3;
UPDATE projects SET status = 'On Hold' WHERE project_id = 4;
UPDATE projects SET status = 'Active' WHERE project_id = 5;

ALTER TABLE employees ALTER COLUMN first_name SET NOT NULL;
ALTER TABLE employees ALTER COLUMN last_name SET NOT NULL;
ALTER TABLE departments ALTER COLUMN name SET NOT NULL;
ALTER TABLE projects ALTER COLUMN name SET NOT NULL;
ALTER TABLE project_tasks ALTER COLUMN title SET NOT NULL;

INSERT INTO employees (first_name, last_name, email, salary) VALUES ('Kevin', 'Thomas', 'kevin.t@example.com', 99000);
INSERT INTO employees (first_name, last_name, email, salary) VALUES ('Laura', 'White', 'laura.w@example.com', 94000);
INSERT INTO employees (first_name, last_name, email, salary) VALUES ('Mike', 'Harris', 'mike.h@example.com', 87000);
INSERT INTO employees (first_name, last_name, email, salary) VALUES ('Nina', 'Martin', 'nina.m@example.com', 83000);
INSERT INTO employees (first_name, last_name, email, salary) VALUES ('Oscar', 'Thompson', 'oscar.t@example.com', 79000);

UPDATE departments SET manager_id = 11 WHERE dept_id = 1;
UPDATE departments SET manager_id = 12 WHERE dept_id = 2;
UPDATE departments SET manager_id = 13 WHERE dept_id = 3;
UPDATE departments SET manager_id = 14 WHERE dept_id = 4;
UPDATE departments SET manager_id = 15 WHERE dept_id = 5;

SELECT count(*) FROM employees;
SELECT count(*) FROM projects;
SELECT count(*) FROM project_tasks;
SELECT sum(salary) FROM employees;
SELECT avg(budget) FROM projects;