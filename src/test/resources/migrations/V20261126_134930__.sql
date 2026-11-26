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
    location VARCHAR(255),
    budget_limit NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    department_id INTEGER REFERENCES departments(department_id),
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    salary INTEGER,
    hire_date DATE,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    department_id INTEGER REFERENCES departments(department_id),
    title VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    status VARCHAR(50),
    description TEXT
);

CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    assignee_id INTEGER REFERENCES employees(employee_id),
    title VARCHAR(255),
    priority INTEGER,
    estimated_hours REAL,
    is_completed BOOLEAN DEFAULT FALSE
);

CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    comment_text TEXT,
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

GRANT SELECT, INSERT, UPDATE ON departments TO manager_role;
GRANT SELECT, INSERT, UPDATE ON employees TO manager_role;
GRANT SELECT, INSERT, UPDATE ON projects TO manager_role;
GRANT SELECT ON departments TO analyst_user;
GRANT SELECT ON employees TO analyst_user;

INSERT INTO departments (name, location, budget_limit) VALUES ('Engineering', 'Building A', 500000.00);
INSERT INTO departments (name, location, budget_limit) VALUES ('Marketing', 'Building B', 250000.00);
INSERT INTO employees (department_id, first_name, last_name, email, salary) VALUES (1, 'John', 'Doe', 'john@example.com', 85000);
INSERT INTO employees (department_id, first_name, last_name, email, salary) VALUES (2, 'Jane', 'Smith', 'jane@example.com', 75000);
INSERT INTO projects (department_id, title, status) VALUES (1, 'System Migration', 'In Progress');
INSERT INTO tasks (project_id, assignee_id, title, priority, estimated_hours) VALUES (1, 1, 'Database Schema Setup', 1, 40.5);
INSERT INTO tasks (project_id, assignee_id, title, priority, estimated_hours) VALUES (1, 1, 'Index Optimization', 2, 12.0);
INSERT INTO task_comments (task_id, employee_id, comment_text) VALUES (1, 1, 'Initial phase completed');
INSERT INTO project_assignments (project_id, employee_id, role_name) VALUES (1, 1, 'Lead Developer');

ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN priority_level INTEGER;
ALTER TABLE tasks ADD COLUMN due_date TIMESTAMP;
ALTER TABLE task_comments ADD COLUMN is_read BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN is_active BOOLEAN DEFAULT TRUE;

INSERT INTO departments (name, location, budget_limit, internal_code) VALUES ('HR', 'Building C', 100000.00, 'HR01');
INSERT INTO employees (department_id, first_name, last_name, email, salary, phone_number) VALUES (1, 'Alice', 'Brown', 'alice@example.com', 95000, '555-0101');
INSERT INTO employees (department_id, first_name, last_name, email, salary, phone_number) VALUES (2, 'Bob', 'White', 'bob@example.com', 60000, '555-0102');
INSERT INTO projects (department_id, title, status, priority_level) VALUES (2, 'Campaign Launch', 'Planning', 3);
INSERT INTO tasks (project_id, assignee_id, title, priority, estimated_hours, due_date) VALUES (2, 2, 'Content Creation', 1, 20.0, '2024-12-01 17:00:00');
INSERT INTO task_comments (task_id, employee_id, comment_text, is_read) VALUES (2, 2, 'Starting work on assets', TRUE);
INSERT INTO project_assignments (project_id, employee_id, role_name, is_active) VALUES (2, 2, 'Content Manager', TRUE);

UPDATE employees SET salary = salary + 5000 WHERE salary < 70000;
UPDATE tasks SET priority = priority + 1 WHERE estimated_hours > 30;
UPDATE projects SET status = 'Completed' WHERE title = 'System Migration' AND status = 'In Progress';
UPDATE task_comments SET comment_text = 'Urgent: ' || comment_text WHERE is_read = FALSE;

INSERT INTO departments (name, location, budget_limit, internal_code) VALUES ('Sales', 'Building D', 300000.00, 'SLS01');
INSERT INTO employees (department_id, first_name, last_name, email, salary, phone_number) VALUES (3, 'Charlie', 'Davis', 'charlie@example.com', 70000, '555-0103');
INSERT INTO projects (department_id, title, status, priority_level) VALUES (3, 'Q4 Outreach', 'Active', 1);
INSERT INTO tasks (project_id, assignee_id, title, priority, estimated_hours, due_date) VALUES (3, 3, 'Client Outreach', 1, 100.0, '2024-12-31 17:00:00');
INSERT INTO task_comments (task_id, employee_id, comment_text, is_read) VALUES (3, 3, 'Initial calls made', TRUE);
INSERT INTO project_assignments (project_id, employee_id, role_name, is_active) VALUES (3, 3, 'Account Executive', TRUE);

UPDATE employees SET salary = salary * 1.05 WHERE department_id = 1;
UPDATE departments SET budget_limit = budget_limit * 1.1 WHERE location = 'Building A';
UPDATE tasks SET is_completed = TRUE WHERE estimated_hours < 15;
UPDATE project_assignments SET role_name = 'Senior ' || role_name WHERE role_name NOT LIKE 'Senior%';

INSERT INTO departments (name, location, budget_limit, internal_code) VALUES ('Support', 'Building E', 150000.00, 'SPT01');
INSERT INTO employees (department_id, first_name, last_name, email, salary, phone_number) VALUES (4, 'David', 'Evans', 'david@example.com', 55000, '555-0104');
INSERT INTO projects (department_id, title, status, priority_level) VALUES (4, 'Ticket Resolution', 'Active', 2);
INSERT INTO tasks (project_id, assignee_id, title, priority, estimated_hours, due_date) VALUES (4, 4, 'Resolve backlog', 3, 200.0, '2024-12-15 17:00:00');
INSERT INTO task_comments (task_id, employee_id, comment_text, is_read) VALUES (4, 4, 'Resolving issues', FALSE);
INSERT INTO project_assignments (project_id, employee_id, role_name, is_active) VALUES (4, 4, 'Support Agent', TRUE)