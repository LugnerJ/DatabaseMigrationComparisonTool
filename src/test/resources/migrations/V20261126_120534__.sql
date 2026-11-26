DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS project_milestones;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS analyst_user;
DROP ROLE IF EXISTS editor_user;
CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    location VARCHAR(255),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE employees (
    emp_id INTEGER PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    dept_id INTEGER REFERENCES departments(dept_id),
    hire_date DATE,
    salary NUMERIC(12, 2)
);
CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    manager_id INTEGER REFERENCES employees(emp_id)
);
CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title VARCHAR(255),
    status VARCHAR(50),
    priority INTEGER,
    assigned_to INTEGER REFERENCES employees(emp_id)
);
CREATE TABLE project_milestones (
    milestone_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    milestone_name VARCHAR(255),
    due_date DATE,
    is_completed BOOLEAN DEFAULT FALSE
);
CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    emp_id INTEGER REFERENCES employees(emp_id),
    role_description TEXT,
    allocated_hours INTEGER
);
CREATE ROLE analyst_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE editor_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT ON ALL TABLES IN SCHEMA public TO analyst_user;
GRANT SELECT, INSERT, UPDATE ON ALL TABLES IN SCHEMA public TO editor_user;
INSERT INTO departments (dept_id, name, location, budget) VALUES (1, 'Engineering', 'New York', 500000.00);
INSERT INTO departments (dept_id, name, location, budget) VALUES (2, 'Marketing', 'San Francisco', 250000.00);
INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, hire_date, salary) VALUES (101, 'Alice', 'Smith', 'alice@company.com', 1, '2020-01-15', 95000.00);
INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, hire_date, salary) VALUES (102, 'Bob', 'Jones', 'bob@company.com', 1, '2021-03-22', 88000.00);
INSERT INTO projects (project_id, title, description, start_date, end_date, manager_id) VALUES (50, 'Cloud Migration', 'Migrate on-prem servers to cloud', '2023-06-01', '2024-06-01', 101);
INSERT INTO project_tasks (task_id, project_id, title, status, priority, assigned_to) VALUES (1001, 50, 'Database Schema Design', 'Completed', 1, 101);
INSERT INTO project_tasks (task_id, project_id, title, status, priority, assigned_to) VALUES (1002, 50, 'API Development', 'In Progress', 2, 102);
INSERT INTO project_milestones (milestone_id, project_id, milestone_name, due_date, is_completed) VALUES (201, 50, 'Alpha Release', '2023-12-31', TRUE);
INSERT INTO project_assignments (assignment_id, project_id, emp_id, role_description, allocated_hours) VALUES (301, 50, 101, 'Lead Architect', 1000);
INSERT INTO project_assignments (assignment_id, project_id, emp_id, role_description, allocated_hours) VALUES (302, 50, 102, 'Backend Developer', 1200);
ALTER TABLE employees ADD COLUMN middle_name VARCHAR(50);
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN is_active BOOLEAN DEFAULT TRUE;
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE project_tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE project_tasks ADD COLUMN actual_hours INTEGER;
ALTER TABLE project_milestones ADD COLUMN description TEXT;
ALTER TABLE project_assignments ADD COLUMN start_date DATE;
ALTER TABLE project_assignments ADD COLUMN end_date DATE;
UPDATE employees SET middle_name = 'Ann' WHERE emp_id = 101;
UPDATE employees SET middle_name = 'Ray' WHERE emp_id = 102;
UPDATE departments SET internal_code = 'ENG' WHERE dept_id = 1;
UPDATE departments SET internal_code = 'MKT' WHERE dept_id = 2;
UPDATE project_tasks SET estimated_hours = 40, actual_hours = 35 WHERE task_id = 1001;
UPDATE project_tasks SET estimated_hours = 80, actual_hours = 20 WHERE task_id = 1002;
UPDATE projects SET is_active = TRUE WHERE project_id = 50;
UPDATE project_milestones SET description = 'Complete core modules' WHERE milestone_id = 201;
UPDATE project_assignments SET start_date = '2023-06-01', end_date = '2024-06-01' WHERE assignment_id = 301;
UPDATE project_assignments SET start_date = '2023-07-01', end_date = '2024-05-01' WHERE assignment_id = 302;