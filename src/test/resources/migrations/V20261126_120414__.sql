DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS analyst_role;
DROP ROLE IF EXISTS manager_role;
DROP USER IF EXISTS alice_user;
DROP USER IF EXISTS bob_user;

CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    department_name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    department_id INTEGER REFERENCES departments(department_id),
    hire_date DATE,
    salary INTEGER,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255),
    start_date DATE,
    end_date DATE,
    status VARCHAR(50)
);

CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    assigned_to INTEGER REFERENCES employees(employee_id),
    description TEXT,
    priority INTEGER,
    due_date TIMESTAMP,
    is_completed BOOLEAN DEFAULT FALSE
);

CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    comment_text TEXT,
    created_by INTEGER REFERENCES employees(employee_id),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    role_description VARCHAR(255),
    hours_allocated INTEGER
);

CREATE ROLE analyst_role;
CREATE ROLE manager_role;

CREATE USER alice_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER bob_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT ON departments TO analyst_role;
GRANT SELECT ON employees TO analyst_role;
GRANT SELECT ON projects TO analyst_role;
GRANT SELECT ON tasks TO analyst_role;
GRANT SELECT, INSERT, UPDATE ON projects TO manager_role;
GRANT SELECT, INSERT, UPDATE ON tasks TO manager_role;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO manager_role;

GRANT analyst_role TO alice_user;
GRANT manager_role TO bob_user;

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN manager_id INTEGER REFERENCES employees(employee_id);
ALTER TABLE projects ADD COLUMN complexity_level INTEGER;
ALTER TABLE tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE tasks ADD COLUMN actual_hours INTEGER;
ALTER TABLE departments ADD COLUMN location VARCHAR(255);
ALTER TABLE departments ADD COLUMN manager_name VARCHAR(255);
ALTER TABLE project_assignments ADD COLUMN start_date DATE;
ALTER TABLE task_comments ADD COLUMN updated_at TIMESTAMP;

INSERT INTO departments (department_name, budget, location, manager_name) VALUES ('Engineering', 500000, 'New York', 'John Doe');
INSERT INTO departments (department_name, budget, location, manager_name) VALUES ('HR', 150000, 'San Francisco', 'Jane Smith');
INSERT INTO employees (first_name, last_name, email, department_id, hire_date, salary, middle_name, phone_number) VALUES ('Alice', 'Smith', 'alice@company.com', 1, '2020-01-10', 80000, 'Marie', '555-0101');
INSERT INTO employees (first_name, last_name, email, department_id, hire_date, salary, middle_name, phone_number) VALUES ('Bob', 'Johnson', 'bob@company.com', 1, '2021-05-15', 85000, 'Lee', '555-0102');
INSERT INTO projects (project_name, start_date, end_date, status, complexity_level) VALUES ('Alpha Migration', '2023-01-01', '2023-12-31', 'In Progress', 5);
INSERT INTO projects (project_name, start_date, end_date, status, complexity_level) VALUES ('Beta Infrastructure', '2023-06-01', '2024-06-01', 'Planning', 3);
INSERT INTO tasks (project_id, assigned_to, description, priority, due_date, estimated_hours, actual_hours) VALUES (1, 1, 'Database Schema Design', 1, '2023-03-01', 40, 35);
INSERT INTO tasks (project_id, assigned_to, description, priority, due_date, estimated_hours, actual_hours) VALUES (1, 2, 'API Implementation', 2, '2023-04-01', 60, 50);
INSERT INTO project_assignments (project_id, employee_id, role_description, hours_allocated, start_date) VALUES (1, 1, 'Lead Architect', 500, '2023-01-01');
INSERT INTO project_assignments (project_id, employee_id, role_description, hours_allocated, start_date) VALUES (1, 2, 'Backend Developer', 400, '2023-01-01');
INSERT INTO task_comments (task_id, comment_text, created_by) VALUES (1, 'Initial design looks good.', 2);
INSERT INTO task_comments (task_id, comment_text, created_by) VALUES (2, 'Waiting for external API documentation.', 1);

UPDATE employees SET salary = salary * 1.05 WHERE department_id = 1;
UPDATE projects SET status = 'Completed' WHERE project_id = 1;
UPDATE tasks SET is_completed = TRUE WHERE task_id = 1;
UPDATE departments SET budget = budget + 10000 WHERE department_id = 1;
UPDATE project_assignments SET hours_allocated = hours_allocated + 50 WHERE project_id = 1;
UPDATE task_comments SET updated_at = CURRENT_TIMESTAMP WHERE comment_id = 1;

ALTER TABLE employees ALTER COLUMN first_name SET NOT NULL;
ALTER TABLE employees ALTER COLUMN last_name SET NOT NULL;
ALTER TABLE projects ALTER COLUMN project_name SET NOT NULL;
ALTER TABLE tasks ALTER COLUMN description SET NOT NULL;
ALTER TABLE task_comments ALTER COLUMN comment_text SET NOT NULL;
ALTER TABLE departments ALTER COLUMN department_name SET NOT NULL;