DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS admin_user;
DROP ROLE IF EXISTS analyst_user;
CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    location VARCHAR(255),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE
);
CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    department_id INTEGER REFERENCES departments(department_id),
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    hire_date DATE NOT NULL,
    salary NUMERIC(12, 2),
    job_title VARCHAR(100)
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    department_id INTEGER REFERENCES departments(department_id),
    title VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    status VARCHAR(50),
    priority INTEGER
);
CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title VARCHAR(255) NOT NULL,
    description TEXT,
    assigned_to INTEGER REFERENCES employees(employee_id),
    due_date DATE,
    is_completed BOOLEAN DEFAULT FALSE
);
CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    role VARCHAR(100),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE ROLE admin_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE analyst_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO admin_user;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO analyst_user;
INSERT INTO departments (name, location, budget) VALUES ('Engineering', 'Building A', 500000.00);
INSERT INTO departments (name, location, budget) VALUES ('HR', 'Building B', 100000.00);
INSERT INTO employees (department_id, first_name, last_name, email, hire_date, salary, job_title) VALUES (1, 'John', 'Doe', 'john.doe@example.com', '2020-01-01', 85000.00, 'Software Engineer');
INSERT INTO employees (department_id, first_name, last_name, email, hire_date, salary, job_title) VALUES (1, 'Jane', 'Smith', 'jane.smith@example.com', '2021-03-15', 92000.00, 'Senior Engineer');
INSERT INTO projects (department_id, title, start_date, end_date, status, priority) VALUES (1, 'Migration V1', '2023-01-01', '2023-12-31', 'In Progress', 1);
INSERT INTO tasks (project_id, title, description, assigned_to, due_date) VALUES (1, 'Schema Setup', 'Define tables', 1, '2023-02-01');
INSERT INTO tasks (project_id, title, description, assigned_to, due_date) VALUES (1, 'Permission Setup', 'Grant access', 2, '2023-02-15');
INSERT INTO project_assignments (project_id, employee_id, role) VALUES (1, 1, 'Lead');
INSERT INTO project_assignments (project_id, employee_id, role) VALUES (1, 2, 'Developer');
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN address TEXT;
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE projects ADD COLUMN manager_id INTEGER REFERENCES employees(employee_id);
ALTER TABLE projects ADD COLUMN budget_estimate NUMERIC(15, 2);
ALTER TABLE projects ADD COLUMN client_name VARCHAR(255);
ALTER TABLE tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE tasks ADD COLUMN actual_hours INTEGER;
ALTER TABLE tasks ADD COLUMN complexity_score INTEGER;
ALTER TABLE departments ADD COLUMN manager_name VARCHAR(255);
ALTER TABLE departments ADD COLUMN region VARCHAR(100);
ALTER TABLE departments ADD COLUMN cost_center_code VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN is_primary BOOLEAN DEFAULT TRUE;
ALTER TABLE project_assignments ADD COLUMN assignment_notes TEXT;
ALTER TABLE project_assignments ADD COLUMN allocation_percentage INTEGER;
ALTER TABLE employees ALTER COLUMN salary SET DEFAULT 0.00;
ALTER TABLE tasks ALTER COLUMN is_completed SET DEFAULT FALSE;
ALTER TABLE projects ALTER COLUMN status SET DEFAULT 'Planning';
ALTER TABLE departments ALTER COLUMN is_active SET DEFAULT TRUE;
ALTER TABLE project_assignments ALTER COLUMN is_primary SET DEFAULT TRUE;
INSERT INTO departments (name, location, budget) VALUES ('Finance', 'Building C', 250000.00);
INSERT INTO employees (department_id, first_name, last_name, email, hire_date, salary, job_title) VALUES (3, 'Bob', 'Johnson', 'bob.j@example.com', '2022-05-10', 75000.00, 'Analyst');
INSERT INTO projects (department_id, title, status, priority) VALUES (3, 'Audit 2024', 'Not Started', 2);
INSERT INTO tasks (project_id, title, description) VALUES (2, 'Data Cleaning', 'Normalize datasets');
INSERT INTO project_assignments (project_id, employee_id, role) VALUES (2, 3, 'Auditor');
UPDATE employees SET salary = salary * 1.05 WHERE salary < 80000;
UPDATE projects SET status = 'Completed' WHERE end_date < CURRENT_DATE;
UPDATE tasks SET is_completed = TRUE WHERE due_date < CURRENT_DATE;
UPDATE departments SET budget = budget * 1.10 WHERE name = 'Engineering';
UPDATE project_assignments SET allocation_percentage = 100 WHERE role = 'Lead';
DELETE FROM project_assignments WHERE assignment_id = 999;
DELETE FROM tasks WHERE task_id = 999;
DELETE FROM employees WHERE employee_id = 999;
DELETE FROM projects WHERE project_id = 999;
DELETE FROM departments WHERE department_id = 999;
INSERT INTO employees (department_id, first_name, last_name, email, hire_date, salary, job_title) VALUES (2, 'Alice', 'Brown', 'alice.b@example.com', '2021-09-01', 60000.00, 'HR Assistant');
INSERT INTO projects (department_id, title, status) VALUES (2, 'Recruitment Drive', 'Active');
INSERT INTO tasks (project_id, title, description) VALUES (3, 'Interviewing', 'Interview candidates');
INSERT INTO project_assignments (project_id, employee_id, role) VALUES (3, 4, 'HR Liaison');
UPDATE employees SET job_title = 'HR Specialist' WHERE first_name = 'Alice';
UPDATE projects SET status = 'Urgent' WHERE title = 'Recruitment Drive';
UPDATE tasks SET complexity_score = 5 WHERE title = 'Interviewing';
ALTER TABLE tasks ADD COLUMN priority_level VARCHAR(20);
ALTER TABLE projects ADD COLUMN tags VARCHAR(255);
ALTER TABLE departments ADD COLUMN head_of_department VARCHAR(255);
UPDATE departments SET head_of_department = 'John Smith' WHERE name = 'Engineering';
UPDATE departments SET head_of_department = 'Sarah Connor' WHERE name = 'Finance';
UPDATE departments SET head_of_department = 'Marcus Wright' WHERE name = 'HR';
SELECT * FROM employees;
SELECT * FROM projects;
SELECT * FROM tasks;
SELECT * FROM departments;
SELECT * FROM project_assignments;