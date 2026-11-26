DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS analyst_user;

CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    budget NUMERIC(15, 2),
    location VARCHAR(255),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    department_id INTEGER REFERENCES departments(department_id),
    hire_date DATE,
    salary INTEGER,
    status VARCHAR(20)
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(200) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    department_id INTEGER REFERENCES departments(department_id),
    status VARCHAR(50)
);

CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    role VARCHAR(50)
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_name VARCHAR(200),
    assigned_to INTEGER REFERENCES employees(employee_id),
    due_date TIMESTAMP,
    priority INTEGER,
    details TEXT
);

CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(task_id),
    author_id INTEGER REFERENCES employees(employee_id),
    content TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    hours_allocated INTEGER,
    assignment_date DATE
);

CREATE ROLE manager_role;
CREATE ROLE analyst_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON departments TO manager_role;
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO manager_role;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO manager_role;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO manager_role;
GRANT SELECT ON departments TO analyst_user;
GRANT SELECT ON employees TO analyst_user;
GRANT SELECT ON projects TO analyst_user;

INSERT INTO departments (name, budget, location) VALUES ('Engineering', 500000, 'New York');
INSERT INTO departments (name, budget, location) VALUES ('HR', 150000, 'Chicago');
INSERT INTO departments (name, budget, location) VALUES ('Marketing', 250000, 'San Francisco');
INSERT INTO departments (name, budget, location) VALUES ('Sales', 300000, 'Dallas');
INSERT INTO departments (name, budget, location) VALUES ('Legal', 100000, 'Boston');
INSERT INTO departments (name, budget, location) VALUES ('Research', 400000, 'Seattle');
INSERT INTO departments (name, budget, location) VALUES ('IT', 200000, 'Austin');
INSERT INTO departments (name, budget, location) VALUES ('Finance', 350000, 'Atlanta');
INSERT INTO departments (name, budget, location) VALUES ('Logistics', 120000, 'Denver');
INSERT INTO departments (name, budget, location) VALUES ('Operations', 280000, 'Miami');

INSERT INTO employees (first_name, last_name, email, department_id, hire_date, salary, status) VALUES ('John', 'Doe', 'john.doe@corp.com', 1, '2020-01-15', 95000, 'Active');
INSERT INTO employees (first_name, last_name, email, department_id, hire_date, salary, status) VALUES ('Jane', 'Smith', 'jane.smith@corp.com', 1, '2021-03-22', 105000, 'Active');
INSERT INTO employees (first_name, last_name, email, department_id, hire_date, salary, status) VALUES ('Robert', 'Brown', 'robert.b@corp.com', 2, '2019-06-10', 80000, 'Active');
INSERT INTO employees (first_name, last_name, email, department_id, hire_date, salary, status) VALUES ('Alice', 'Davis', 'alice.d@corp.com', 3, '2022-09-01', 88000, 'Active');
INSERT INTO employees (first_name, last_name, email, department_id, hire_date, salary, status) VALUES ('Charlie', 'Miller', 'charlie.m@corp.com', 4, '2018-11-12', 92000, 'Active');
INSERT INTO employees (first_name, last_name, email, department_id, hire_date, salary, status) VALUES ('Diana', 'Wilson', 'diana.w@corp.com', 5, '2023-01-20', 110000, 'Active');
INSERT INTO employees (first_name, last_name, email, department_id, hire_date, salary, status) VALUES ('Evan', 'Moore', 'evan.m@corp.com', 6, '2020-05-15', 98000, 'Active');
INSERT INTO employees (first_name, last_name, email, department_id, hire_date, salary, status) VALUES ('Fiona', 'Taylor', 'fiona.t@corp.com', 7, '2021-07-30', 85000, 'Active');
INSERT INTO employees (first_name, last_name, email, department_id, hire_date, salary, status) VALUES ('George', 'Anderson', 'george.a@corp.com', 8, '2017-02-14', 120000, 'Active');
INSERT INTO employees (first_name, last_name, email, department_id, hire_date, salary, status) VALUES ('Helen', 'Thomas', 'helen.t@corp.com', 9, '2022-04-05', 75000, 'Active');

INSERT INTO projects (project_name, description, start_date, end_date, department_id, status) VALUES ('Alpha', 'Core System Update', '2024-01-01', '2024-12-31', 1, 'In Progress');
INSERT INTO projects (project_name, description, start_date, end_date, department_id, status) VALUES ('Beta', 'Market Expansion', '2024-02-01', '2024-11-01', 3, 'Planned');
INSERT INTO projects (project_name, description, start_date, end_date, department_id, status) VALUES ('Gamma', 'Legal Audit', '2024-03-01', '2024-06-01', 5, 'In Progress');
INSERT INTO projects (project_name, description, start_date, end_date, department_id, status) VALUES ('Delta', 'Cloud Migration', '2024-04-01', '2025-04-01', 7, 'Active');
INSERT INTO projects (project_name, description, start_date, end_date, department_id, status) VALUES ('Epsilon', 'Finance Reporting', '2024-05-01', '2024-12-01', 8, 'Active');

INSERT INTO project_tasks (project_id, task_name, assigned_to, due_date, priority, details) VALUES (1, 'Define Architecture', 1, '2024-02-01', 1, 'Initial design');
INSERT INTO project_tasks (project_id, task_name, assigned_to, due_date, priority, details) VALUES (1, 'Database Schema', 2, '2024-03-01', 2, 'DDL writing');
INSERT INTO project_tasks (project_id, task_name, assigned_to, due_date, priority, details) VALUES (2, 'Brand Research', 4, '2024-03-15', 3, 'Competitor analysis');
INSERT INTO project_tasks (project_id, task_name, assigned_to, due_date, priority, details) VALUES (3, 'Compliance check', 6, '2024-05-01', 1, 'Regulatory review');
INSERT INTO project_tasks (project_id, task_name, assigned_to, due_date, priority, details) VALUES (4, 'Server provisioning', 8, '2024-06-01', 2, 'Setup of cloud env');

INSERT INTO project_members (project_id, employee_id, role) VALUES (1, 1, 'Lead');
INSERT INTO project_members (project_id, employee_id, role) VALUES (1, 2, 'Developer');
INSERT INTO project_members (project_id, employee_id, role) VALUES (2, 4, 'Consultant');
INSERT INTO project_members (project_id, employee_id, role) VALUES (3, 6, 'Legal Officer');
INSERT INTO project_members (project_id, employee_id, role) VALUES (4, 8, 'IT Admin');

INSERT INTO task_comments (task_id, author_id, content) VALUES (1, 1, 'Starting architecture work');
INSERT INTO task_comments (task_id, author_id, content) VALUES (2, 2, 'Schema looks solid');
INSERT INTO task_comments (task_id, author_id, content) VALUES (3, 4, 'Need more budget info');
INSERT INTO task_comments (task_id, author_id, content) VALUES (4, 6, 'Compliance is on track');
INSERT INTO task_comments (task_id, author_id, content) VALUES (5, 8, 'Provisioning started');

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN address VARCHAR(255);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(100);
ALTER TABLE departments ADD COLUMN department_head_id INTEGER;
ALTER TABLE projects ADD COLUMN project_manager_id INTEGER;

UPDATE employees SET phone_number = '555-0101', address = '123 Main St', emergency_contact = 'Alice Doe' WHERE employee_id = 1;
UPDATE employees SET phone_number = '555-0102', address = '456 Oak Ave', emergency_contact = 'Bob Smith' WHERE employee_id = 2;
UPDATE employees SET phone_number = '555-0103', address = '789 Pine Ln', emergency_contact = 'Carol Brown' WHERE employee_id = 3;
UPDATE employees SET phone_number = '555-0104', address = '101 Maple Dr', emergency_contact = 'Dan Davis' WHERE employee_id = 4;
UPDATE employees SET phone_number = '555-0105', address = '202 Birch Ct', emergency_contact = 'Eve Miller' WHERE employee_id = 5;

UPDATE departments SET department_head_id = 1 WHERE department_id = 1;
UPDATE departments SET department_head_id = 3 WHERE department_id = 2;
UPDATE departments SET department_head_id = 4 WHERE department_id = 3;
UPDATE departments SET department_head_id = 5 WHERE department_id = 4;
UPDATE departments SET department_head_id = 6 WHERE department_id = 5;

UPDATE projects SET project_manager_id = 1 WHERE project_id = 1;
UPDATE projects SET project_manager_id = 4 WHERE project_id = 2;
UPDATE projects SET project_manager_id = 6 WHERE project_id = 3;
UPDATE projects SET project_manager_id = 8 WHERE project_id = 4;
UPDATE projects SET project_manager_id = 9 WHERE project_id = 5;

ALTER TABLE project_tasks ALTER COLUMN priority SET DEFAULT 3;
ALTER TABLE projects ALTER COLUMN status SET DEFAULT 'New';
ALTER TABLE employees ALTER COLUMN status SET DEFAULT 'Active';
ALTER TABLE departments ALTER COLUMN is_active SET DEFAULT TRUE;
ALTER TABLE task_comments ALTER COLUMN created_at SET DEFAULT CURRENT_TIMESTAMP;

UPDATE employees SET salary = salary * 1.05 WHERE status = 'Active';
UPDATE departments SET budget = budget * 1.10 WHERE location = 'New York';
UPDATE project_tasks SET details = 'Updated' WHERE details IS NULL;
UPDATE projects SET end_date = end_date + INTERVAL '30 days' WHERE status = 'Active';
UPDATE employees SET email = LOWER(email) WHERE email IS NOT NULL;

DELETE FROM task_comments WHERE content = 'Delete Me';
DELETE FROM project_assignments WHERE hours_allocated < 0;
DELETE FROM employees WHERE status = 'Terminated';
DELETE FROM projects WHERE status = 'Archived';
DELETE FROM departments WHERE name = 'TBD';

SELECT count(*) FROM employees;
SELECT sum(salary) FROM employees;
SELECT avg(budget) FROM departments;
SELECT max(hire_date) FROM employees;
SELECT min(start_date) FROM projects;
SELECT count(*) FROM project_tasks WHERE priority = 1;
SELECT count(*) FROM project_members WHERE role = 'Lead';
SELECT sum(hours_allocated) FROM project_assignments;
SELECT count(*) FROM departments WHERE is_active = TRUE;
SELECT count(*) FROM projects WHERE status = 'In Progress'