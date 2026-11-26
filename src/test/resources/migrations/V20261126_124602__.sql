DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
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
    project_name VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    lead_employee_id INTEGER REFERENCES employees(employee_id),
    status VARCHAR(50)
);

CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_name VARCHAR(255),
    assigned_to INTEGER REFERENCES employees(employee_id),
    priority INTEGER,
    due_date TIMESTAMP,
    estimated_hours INTEGER
);

CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    author_id INTEGER REFERENCES employees(employee_id),
    content TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    role_description VARCHAR(255),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE ROLE analyst_role;
CREATE ROLE manager_role;

CREATE USER alice_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER bob_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT ON ALL TABLES IN SCHEMA public TO analyst_role;
GRANT SELECT, INSERT, UPDATE ON ALL TABLES IN SCHEMA public TO manager_role;
GRANT analyst_role TO alice_user;
GRANT manager_role TO bob_user;

INSERT INTO departments (department_name, budget) VALUES ('Engineering', 500000.00);
INSERT INTO departments (department_name, budget) VALUES ('Marketing', 250000.00);

INSERT INTO employees (first_name, last_name, email, department_id, salary) 
VALUES ('Alice', 'Smith', 'alice@company.com', 1, 95000);
INSERT INTO employees (first_name, last_name, email, department_id, salary) 
VALUES ('Bob', 'Jones', 'bob@company.com', 2, 85000);

INSERT INTO projects (project_name, status, lead_employee_id) 
VALUES ('Cloud Migration', 'In Progress', 1);

INSERT INTO tasks (project_id, task_name, priority) 
VALUES (1, 'Database Schema Setup', 1);

INSERT INTO task_comments (task_id, author_id, content) 
VALUES (1, 1, 'Initial migration script prepared.');

INSERT INTO project_assignments (project_id, employee_id, role_description) 
VALUES (1, 1, 'Lead Architect');

INSERT INTO project_assignments (project_id, employee_id, role_description) 
VALUES (1, 2, 'Support Specialist');

INSERT INTO tasks (project_id, task_name, priority) VALUES (1, 'Documentation', 3);
INSERT INTO tasks (project_id, task_name, priority) VALUES (1, 'Security Review', 1);
INSERT INTO tasks (project_id, task_name, priority) VALUES (1, 'QA Testing', 2);

INSERT INTO employees (first_name, last_name, email, salary) VALUES ('Charlie', 'Brown', 'c.brown@company.com', 75000);
INSERT INTO employees (first_name, last_name, email, salary) VALUES ('Dana', 'White', 'd.white@company.com', 82000);

INSERT INTO projects (project_name, status) VALUES ('Marketing Campaign', 'Planning');

INSERT INTO task_comments (task_id, author_id, content) VALUES (1, 2, 'Adding more details to the migration plan');
INSERT INTO task_comments (task_id, author_id, content) VALUES (2, 1, 'Documentation is half finished');

UPDATE employees SET salary = salary * 1.05 WHERE department_id = 1;
UPDATE projects SET status = 'Completed' WHERE project_id = 1 AND status = 'In Progress';

INSERT INTO employees (first_name, last_name, email, salary) VALUES ('Eve', 'Davis', 'eve@company.com', 90000);
INSERT INTO employees (first_name, last_name, email, salary) VALUES ('Frank', 'Miller', 'frank@company.com', 92000);
INSERT INTO employees (first_name, last_name, email, salary) VALUES ('Grace', 'Lee', 'grace@company.com', 98000);
INSERT INTO employees (first_name, last_name, email, salary) VALUES ('Hank', 'Hill', 'hank@company.com', 70000);
INSERT INTO employees (first_name, last_name, email, salary) VALUES ('Ivy', 'Chen', 'ivy@company.com', 88000);
INSERT INTO employees (first_name, last_name, email, salary) VALUES ('Jack', 'Ryan', 'jack@company.com', 99000);
INSERT INTO employees (first_name, last_name, email, salary) VALUES ('Kelly', 'Clark', 'kelly@company.com', 85000);
INSERT INTO employees (first_name, last_name, email, salary) VALUES ('Liam', 'Neeson', 'liam@company.com', 87000);

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN office_location VARCHAR(100);
ALTER TABLE tasks ADD COLUMN is_completed BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN budget_estimate NUMERIC(12, 2);

INSERT INTO departments (department_name, budget) VALUES ('HR', 100000.00);
INSERT INTO departments (department_name, budget) VALUES ('Finance', 300000.00);
INSERT INTO departments (department_name, budget) VALUES ('Legal', 200000.00);

UPDATE tasks SET is_completed = TRUE WHERE priority = 1;
UPDATE projects SET budget_estimate = 50000.00 WHERE project_id = 1;

COMMIT;