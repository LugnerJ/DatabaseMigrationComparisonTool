DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_user;
DROP ROLE IF EXISTS staff_user;

CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    location VARCHAR(255),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    department_id INTEGER REFERENCES departments(department_id),
    salary INTEGER,
    hire_date DATE
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    priority INTEGER,
    status VARCHAR(50)
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title VARCHAR(255),
    description TEXT,
    assigned_to INTEGER REFERENCES employees(employee_id),
    due_date DATE
);

CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(task_id),
    comment_text TEXT,
    author_id INTEGER REFERENCES employees(employee_id),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    role VARCHAR(100),
    hours_allocated INTEGER
);

CREATE ROLE manager_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE staff_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON departments TO manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON task_comments TO manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_assignments TO manager_user;

GRANT SELECT ON departments TO staff_user;
GRANT SELECT ON employees TO staff_user;
GRANT SELECT ON projects TO staff_user;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO staff_user;
GRANT SELECT, INSERT ON task_comments TO staff_user;

INSERT INTO departments (name, budget, location) VALUES ('Engineering', 500000.00, 'Building A');
INSERT INTO departments (name, budget, location) VALUES ('Sales', 200000.00, 'Building B');
INSERT INTO departments (name, budget, location) VALUES ('Human Resources', 150000.00, 'Building C');
INSERT INTO departments (name, budget, location) VALUES ('Marketing', 300000.00, 'Building D');
INSERT INTO departments (name, budget, location) VALUES ('Operations', 250000.00, 'Building E');

INSERT INTO employees (first_name, last_name, email, department_id, salary, hire_date) VALUES ('Alice', 'Smith', 'alice@company.com', 1, 95000, '2020-01-15');
INSERT INTO employees (first_name, last_name, email, department_id, salary, hire_date) VALUES ('Bob', 'Johnson', 'bob@company.com', 1, 85000, '2021-03-22');
INSERT INTO employees (first_name, last_name, email, department_id, salary, hire_date) VALUES ('Charlie', 'Davis', 'charlie@company.com', 2, 75000, '2019-06-10');
INSERT INTO employees (first_name, last_name, email, department_id, salary, hire_date) VALUES ('Diana', 'Evans', 'diana@company.com', 3, 70000, '2022-09-01');

INSERT INTO projects (title, start_date, end_date, priority, status) VALUES ('System Migration', '2024-01-01', '2024-12-31', 1, 'In Progress');
INSERT INTO projects (title, start_date, end_date, priority, status) VALUES ('Cloud Deployment', '2024-02-01', '2024-08-01', 2, 'Planning');
INSERT INTO projects (title, start_date, end_date, priority, status) VALUES ('Employee Training', '2024-03-01', '2024-06-01', 3, 'Completed');

INSERT INTO project_tasks (project_id, title, description, assigned_to, due_date) VALUES (1, 'Database Audit', 'Perform initial security audit', 1, '2024-02-15');
INSERT INTO project_tasks (project_id, title, description, assigned_to, due_date) VALUES (1, 'Schema Design', 'Define new relational schemas', 2, '2024-03-20');
INSERT INTO project_tasks (project_id, title, description, assigned_to, due_date) VALUES (2, 'Infrastructure Setup', 'Provision VPC and subnets', 1, '2024-04-10');

INSERT INTO task_comments (task_id, comment_text, author_id) VALUES (1, 'Audit initiated.', 1);
INSERT INTO task_comments (task_id, comment_text, author_id) VALUES (1, 'Looking good so far.', 2);
INSERT INTO task_comments (task_id, comment_text, author_id) VALUES (2, 'Need to review foreign keys.', 2);

INSERT INTO project_assignments (project_id, employee_id, role, hours_allocated) VALUES (1, 1, 'Lead Architect', 160);
INSERT INTO project_assignments (project_id, employee_id, role, hours_allocated) VALUES (1, 2, 'Database Admin', 120);
INSERT INTO project_assignments (project_id, employee_id, role, hours_allocated) VALUES (2, 1, 'Lead Architect', 80);

ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN budget_estimate NUMERIC(15, 2);
ALTER TABLE project_tasks ADD COLUMN is_completed BOOLEAN DEFAULT FALSE;
ALTER TABLE task_comments ADD COLUMN importance_level INTEGER;
ALTER TABLE project_assignments ADD COLUMN start_date DATE;

UPDATE departments SET internal_code = 'ENG01' WHERE name = 'Engineering';
UPDATE departments SET internal_code = 'SAL02' WHERE name = 'Sales';
UPDATE departments SET internal_code = 'HR03' WHERE name = 'Human Resources';
UPDATE departments SET internal_code = 'MKT04' WHERE name = 'Marketing';
UPDATE departments SET internal_code = 'OPS05' WHERE name = 'Operations';

UPDATE employees SET phone_number = '555-0101' WHERE employee_id = 1;
UPDATE employees SET phone_number = '555-0102' WHERE employee_id = 2;
UPDATE employees SET phone_number = '555-0103' WHERE employee_id = 3;
UPDATE employees SET phone_number = '555-0104' WHERE employee_id = 4;

UPDATE projects SET budget_estimate = 50000.00 WHERE project_id = 1;
UPDATE projects SET budget_estimate = 75000.00 WHERE project_id = 2;
UPDATE projects SET budget_estimate = 10000.00 WHERE project_id = 3;

UPDATE project_tasks SET is_completed = TRUE WHERE task_id = 1;
UPDATE task_comments SET importance_level = 1 WHERE comment_id = 1;
UPDATE task_comments SET importance_level = 2 WHERE comment_id = 2;
UPDATE task_comments SET importance_level = 3 WHERE comment_id = 3;
UPDATE project_assignments SET start_date = '2024-01-01' WHERE assignment_id = 1;
UPDATE project_assignments SET start_date = '2024-01-01' WHERE assignment_id = 2;
UPDATE project_assignments SET start_date = '2024-02-01' WHERE assignment_id = 3;

SELECT * FROM departments;
SELECT * FROM employees;
SELECT * FROM projects;
SELECT * FROM project_tasks;
SELECT * FROM task_comments;
SELECT * FROM project_assignments;