DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS service_app;

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    office_location VARCHAR(255),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    salary INTEGER,
    department_id INTEGER,
    hire_date DATE,
    status VARCHAR(50)
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    description TEXT,
    deadline TIMESTAMP WITH TIME ZONE,
    manager_id INTEGER,
    priority_level INTEGER
);

CREATE TABLE project_members (
    id SERIAL PRIMARY KEY,
    project_id INTEGER NOT NULL,
    employee_id INTEGER NOT NULL,
    role_name VARCHAR(100),
    assigned_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER NOT NULL,
    task_name VARCHAR(255) NOT NULL,
    estimated_hours NUMERIC(10, 2),
    is_completed BOOLEAN DEFAULT FALSE,
    completion_date TIMESTAMP WITH TIME ZONE,
    priority_score INTEGER
);

CREATE USER service_app WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO service_app;
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO service_app;
GRANT SELECT, INSERT, UPDATE ON projects TO service_app;
GRANT SELECT, INSERT, UPDATE ON project_members TO service_app;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO service_app;

INSERT INTO departments (name, office_location, budget) VALUES ('Engineering', 'Building A', 500000.00);
INSERT INTO departments (name, office_location, budget) VALUES ('Marketing', 'Building B', 250000.00);
INSERT INTO departments (name, office_location, budget) VALUES ('Human Resources', 'Building C', 150000.00);
INSERT INTO departments (name, office_location, budget) VALUES ('Sales', 'Building D', 300000.00);
INSERT INTO departments (name, office_location, budget) VALUES ('Legal', 'Building E', 200000.00);

INSERT INTO employees (first_name, last_name, email, salary, department_id, hire_date) VALUES ('Alice', 'Smith', 'alice.smith@example.com', 85000, 1, '2020-01-15');
INSERT INTO employees (first_name, last_name, email, salary, department_id, hire_date) VALUES ('Bob', 'Johnson', 'bob.johnson@example.com', 75000, 1, '2021-03-10');
INSERT INTO employees (first_name, last_name, email, salary, department_id, hire_date) VALUES ('Charlie', 'Brown', 'charlie.brown@example.com', 95000, 2, '2019-11-05');
INSERT INTO employees (first_name, last_name, email, salary, department_id, hire_date) VALUES ('David', 'Davis', 'david.davis@example.com', 65000, 3, '2022-06-20');
INSERT INTO employees (first_name, last_name, email, salary, department_id, hire_date) VALUES ('Eve', 'Evans', 'eve.evans@example.com', 80000, 4, '2020-08-12');

INSERT INTO projects (title, description, deadline, manager_id, priority_level) VALUES ('Alpha', 'Core infrastructure migration', '2025-12-31 23:59:59', 1, 1);
INSERT INTO projects (title, description, deadline, manager_id, priority_level) VALUES ('Beta', 'New feature rollout', '2025-06-30 23:59:59', 3, 2);
INSERT INTO projects (title, description, deadline, manager_id, priority_level) VALUES ('Gamma', 'Market analysis', '2025-09-15 23:59:59', 5, 3);

INSERT INTO project_tasks (project_id, task_name, estimated_hours, priority_score) VALUES (1, 'Database Schema Setup', 20.5, 10);
INSERT INTO project_tasks (project_id, task_name, estimated_hours, priority_score) VALUES (1, 'API Endpoint Implementation', 40.0, 9);
INSERT INTO project_tasks (project_id, task_name, estimated_hours, priority_score) VALUES (2, 'Design UI Mockups', 15.0, 8);
INSERT INTO project_tasks (project_id, task_name, estimated_hours, priority_score) VALUES (2, 'Client Side Integration', 25.0, 7);
INSERT INTO project_tasks (project_id, task_name, estimated_hours, priority_score) VALUES (3, 'Surveys', 10.0, 5);

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN address TEXT;
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE employees ADD COLUMN social_security_number VARCHAR(11);
ALTER TABLE employees ADD COLUMN personal_email VARCHAR(255);

ALTER TABLE projects ADD COLUMN status VARCHAR(50);
ALTER TABLE projects ADD COLUMN category VARCHAR(100);
ALTER TABLE projects ADD COLUMN budget_estimate NUMERIC(15, 2);
ALTER TABLE projects ADD COLUMN git_repository_url VARCHAR(500);
ALTER TABLE projects ADD COLUMN client_name VARCHAR(255);

ALTER TABLE project_tasks ADD COLUMN assignee_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN complexity_level INTEGER;
ALTER TABLE project_tasks ADD COLUMN sprint_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN dependency_task_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN review_status VARCHAR(50);

INSERT INTO project_members (project_id, employee_id, role_name) SELECT id, 1, 'Lead' FROM projects WHERE title = 'Alpha';
INSERT INTO project_members (project_id, employee_id, role_name) SELECT id, 2, 'Developer' FROM projects WHERE title = 'Alpha';
INSERT INTO project_members (project_id, employee_id, role_name) SELECT id, 3, 'Lead' FROM projects WHERE title = 'Beta';
INSERT INTO project_members (project_id, employee_id, role_name) SELECT id, 5, 'Lead' FROM projects WHERE title = 'Gamma';

UPDATE employees SET salary = salary * 1.05 WHERE department_id = 1;
UPDATE projects SET budget_estimate = 100000.00 WHERE priority_level = 1;
UPDATE project_tasks SET priority_score = priority_score + 1 WHERE estimated_hours > 30;
UPDATE departments SET budget = budget * 1.10 WHERE name = 'Engineering';
UPDATE employees SET status = 'Full-Time' WHERE salary > 70000;

DELETE FROM project_tasks WHERE complexity_level IS NULL AND id < 0;
DELETE FROM project_members WHERE project_id NOT IN (SELECT id FROM projects);
DELETE FROM employees WHERE email LIKE '%@temporary.com';
DELETE FROM projects WHERE deadline < CURRENT_DATE - INTERVAL '1 year';
DELETE FROM departments WHERE budget <= 0;