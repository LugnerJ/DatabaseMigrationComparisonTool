DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS analyst_user;
CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    location VARCHAR(255),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    department_id INTEGER REFERENCES departments(department_id),
    hire_date DATE DEFAULT CURRENT_DATE,
    salary INTEGER,
    is_active BOOLEAN DEFAULT TRUE
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    priority INTEGER DEFAULT 1,
    budget_allocated INTEGER
);
CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title VARCHAR(255) NOT NULL,
    status VARCHAR(50),
    assigned_to INTEGER REFERENCES employees(employee_id),
    due_date TIMESTAMP,
    estimated_hours INTEGER
);
CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    author_id INTEGER REFERENCES employees(employee_id),
    comment_body TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    role_name VARCHAR(100),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE ROLE manager_role;
CREATE USER analyst_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT ON departments TO analyst_user;
GRANT SELECT ON employees TO analyst_user;
GRANT SELECT ON projects TO analyst_user;
GRANT SELECT ON tasks TO analyst_user;
GRANT ALL PRIVILEGES ON departments TO manager_role;
GRANT ALL PRIVILEGES ON employees TO manager_role;
GRANT ALL PRIVILEGES ON projects TO manager_role;
GRANT ALL PRIVILEGES ON tasks TO manager_role;
GRANT manager_role TO analyst_user;
INSERT INTO departments (name, budget, location) VALUES ('Engineering', 500000, 'New York');
INSERT INTO departments (name, budget, location) VALUES ('Marketing', 250000, 'San Francisco');
INSERT INTO employees (first_name, last_name, email, department_id, salary) VALUES ('Alice', 'Smith', 'alice@company.com', 1, 95000);
INSERT INTO employees (first_name, last_name, email, department_id, salary) VALUES ('Bob', 'Jones', 'bob@company.com', 1, 85000);
INSERT INTO employees (first_name, last_name, email, department_id, salary) VALUES ('Charlie', 'Brown', 'charlie@company.com', 2, 70000);
INSERT INTO projects (title, description, priority, budget_allocated) VALUES ('Cloud Migration', 'Migrating legacy servers', 2, 100000);
INSERT INTO projects (title, description, priority, budget_allocated) VALUES ('Web App Overhaul', 'Updating frontend stack', 1, 150000);
INSERT INTO tasks (project_id, title, status, assigned_to, estimated_hours) VALUES (1, 'Database Schema Setup', 'In Progress', 1, 20);
INSERT INTO tasks (project_id, title, status, assigned_to, estimated_hours) VALUES (1, 'API Documentation', 'Pending', 2, 15);
INSERT INTO tasks (project_id, title, status, assigned_to, estimated_hours) VALUES (2, 'Design Mockups', 'Completed', 3, 40);
INSERT INTO project_assignments (project_id, employee_id, role_name) VALUES (1, 1, 'Lead Architect');
INSERT INTO project_assignments (project_id, employee_id, role_name) VALUES (1, 2, 'Backend Developer');
INSERT INTO project_assignments (project_id, employee_id, role_name) VALUES (2, 3, 'Designer');
INSERT INTO task_comments (task_id, author_id, comment_body) VALUES (1, 1, 'Started working on the migration.');
INSERT INTO task_comments (task_id, author_id, comment_body) VALUES (1, 2, 'I will assist with the API.');
INSERT INTO task_comments (task_id, author_id, comment_body) VALUES (3, 3, 'Design phase finished.');
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(50);
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN is_confidential BOOLEAN DEFAULT FALSE;
ALTER TABLE tasks ADD COLUMN complexity_level INTEGER DEFAULT 1;
ALTER TABLE task_comments ADD COLUMN is_pinned BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN is_active BOOLEAN DEFAULT TRUE;
UPDATE employees SET salary = salary * 1.05 WHERE department_id = 1;
UPDATE projects SET budget_allocated = budget_allocated + 50000 WHERE priority = 1;
UPDATE tasks SET status = 'Completed' WHERE status = 'In Progress' AND due_date < CURRENT_DATE;
DELETE FROM task_comments WHERE created_at < '2023-01-01';
DELETE FROM project_assignments WHERE is_active = FALSE;
DELETE FROM projects WHERE budget_allocated < 10000;
INSERT INTO departments (name, budget, location, internal_code) VALUES ('HR', 100000, 'Chicago', 'HR-001');
INSERT INTO departments (name, budget, location, internal_code) VALUES ('Sales', 200000, 'London', 'SLS-001');
INSERT INTO employees (first_name, last_name, email, department_id, salary, phone_number) VALUES ('Diana', 'Prince', 'diana@company.com', 3, 60000, '555-0101');
INSERT INTO employees (first_name, last_name, email, department_id, salary, phone_number) VALUES ('Eve', 'Adams', 'eve@company.com', 4, 75000, '555-0202');
INSERT INTO projects (title, description, priority, budget_allocated, is_confidential) VALUES ('Employee Portal', 'Portal for HR', 3, 50000, TRUE);
INSERT INTO tasks (project_id, title, status, assigned_to, estimated_hours, complexity_level) VALUES (3, 'Auth Implementation', 'Pending', 1, 30, 3);
INSERT INTO tasks (project_id, title, status, assigned_to, estimated_hours, complexity_level) VALUES (3, 'UI Layout', 'Pending', 3, 20, 2);
INSERT INTO task_comments (task_id, author_id, comment_body, is_pinned) VALUES (4, 1, 'Starting on authentication.', TRUE);
INSERT INTO task_comments (task_id, author_id, comment_body, is_pinned) VALUES (5, 3, 'Layout looks good.', FALSE);
INSERT INTO project_assignments (project_id, employee_id, role_name, is_active) VALUES (3, 4, 'HR Admin', TRUE);
INSERT INTO project_assignments (project_id, employee_id, role_name, is_active) VALUES (3, 2, 'Developer', TRUE);
ALTER TABLE departments ADD COLUMN last_updated TIMESTAMP DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE employees ADD COLUMN office_building VARCHAR(50);
ALTER TABLE projects ADD COLUMN manager_id INTEGER REFERENCES employees(employee_id);
ALTER TABLE tasks ADD COLUMN dependencies VARCHAR(255);
ALTER TABLE task_comments ADD COLUMN edit_count INTEGER DEFAULT 0;
ALTER TABLE project_assignments ADD COLUMN hours_logged INTEGER DEFAULT 0;
UPDATE projects SET manager_id = 1 WHERE project_id = 1;
UPDATE projects SET manager_id = 2 WHERE project_id = 2;
UPDATE projects SET manager_id = 4 WHERE project_id = 3;
UPDATE employees SET office_building = 'Building A' WHERE department_id = 1;
UPDATE employees SET office_building = 'Building B' WHERE department_id = 2;
UPDATE employees SET office_building = 'Building C' WHERE department_id = 3;
UPDATE employees SET office_building = 'Building B' WHERE department_id = 4;
UPDATE tasks SET dependencies = 'Task 1' WHERE task_id = 2;
UPDATE tasks SET dependencies = 'Task 4' WHERE task_id = 5;
UPDATE project_assignments SET hours_logged = 10 WHERE employee_id = 1;
UPDATE project_assignments SET hours_logged = 5 WHERE employee_id = 2;
UPDATE project_assignments SET hours_logged = 20 WHERE employee_id = 3;
UPDATE project_assignments SET hours_logged = 15 WHERE employee_id = 4;
UPDATE employees SET email = LOWER(email);
UPDATE departments SET name = UPPER(name);
UPDATE projects SET title = CONCAT(title, ' - Official');
UPDATE tasks SET title = CONCAT(title, ' (High Priority)') WHERE complexity_level > 2;
UPDATE task_comments SET comment_body = CONCAT(comment_body, ' [Pinned]') WHERE is_pinned = TRUE;
UPDATE project_assignments SET role_name = 'Project Lead' WHERE role_name = 'Lead Architect';
UPDATE departments SET budget = budget + 1000 WHERE name LIKE 'ENG%';
UPDATE employees SET salary = salary + 2000 WHERE office_building = 'Building A';
UPDATE projects SET is_confidential = FALSE WHERE title LIKE '%Official%';
UPDATE tasks SET status = 'Archived' WHERE due_date < '2022-01-01';
UPDATE task_comments SET edit_count = edit_count + 1 WHERE comment_body LIKE '%[Pinned]%';
UPDATE project_assignments SET is_active = FALSE WHERE hours_logged = 0;