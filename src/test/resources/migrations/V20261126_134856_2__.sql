DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS staff_role;
DROP ROLE IF EXISTS junior_dev;

CREATE ROLE manager_role;
CREATE ROLE staff_role;
CREATE ROLE junior_dev WITH PASSWORD 'iAmAHighlySecure!Password!1' LOGIN;

CREATE TABLE departments (
    dept_id SERIAL PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    location VARCHAR(100),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    emp_id SERIAL PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    hire_date DATE NOT NULL,
    salary INTEGER,
    dept_id INTEGER REFERENCES departments(dept_id),
    status VARCHAR(20) DEFAULT 'active',
    emergency_contact_name VARCHAR(100),
    emergency_contact_phone VARCHAR(20),
    job_title VARCHAR(50)
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    priority INTEGER,
    budget_allocated INTEGER,
    manager_id INTEGER REFERENCES employees(emp_id),
    project_phase VARCHAR(50),
    is_internal BOOLEAN DEFAULT TRUE,
    description TEXT
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_name VARCHAR(255) NOT NULL,
    assigned_to INTEGER REFERENCES employees(emp_id),
    due_date DATE,
    estimated_hours INTEGER,
    actual_hours INTEGER,
    completion_percentage INTEGER,
    task_notes TEXT
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    emp_id INTEGER REFERENCES employees(emp_id),
    project_id INTEGER REFERENCES projects(project_id),
    assignment_date DATE,
    role_description VARCHAR(100),
    is_lead BOOLEAN DEFAULT FALSE,
    hours_per_week INTEGER
);

GRANT SELECT, INSERT, UPDATE ON ALL TABLES IN SCHEMA public TO manager_role;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO staff_role;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO junior_dev;

INSERT INTO departments (dept_name, location, budget) VALUES ('Engineering', 'Building A', 500000.00);
INSERT INTO departments (dept_name, location, budget) VALUES ('HR', 'Building B', 100000.00);
INSERT INTO departments (dept_name, location, budget) VALUES ('Sales', 'Building C', 200000.00);
INSERT INTO departments (dept_name, location, budget) VALUES ('Marketing', 'Building D', 150000.00);
INSERT INTO departments (dept_name, location, budget) VALUES ('Finance', 'Building E', 300000.00);

INSERT INTO employees (first_name, last_name, email, hire_date, salary, dept_id, job_title) VALUES ('John', 'Doe', 'john.doe@corp.com', '2020-01-01', 85000, 1, 'Senior Engineer');
INSERT INTO employees (first_name, last_name, email, hire_date, salary, dept_id, job_title) VALUES ('Jane', 'Smith', 'jane.smith@corp.com', '2021-03-15', 75000, 1, 'Engineer');
INSERT INTO employees (first_name, last_name, email, hire_date, salary, dept_id, job_title) VALUES ('Alice', 'Brown', 'alice.brown@corp.com', '2019-05-10', 95000, 5, 'Manager');
INSERT INTO employees (first_name, last_name, email, hire_date, salary, dept_id, job_title) VALUES ('Bob', 'Davis', 'bob.davis@corp.com', '2022-07-01', 60000, 4, 'Associate');

INSERT INTO projects (project_name, start_date, end_date, priority, budget_allocated, manager_id, project_phase) VALUES ('Cloud Migration', '2023-01-01', '2023-12-31', 1, 50000, 1, 'Planning');
INSERT INTO projects (project_name, start_date, end_date, priority, budget_allocated, manager_id, project_phase) VALUES ('Database Upgrade', '2023-02-01', '2023-06-01', 2, 25000, 1, 'Execution');

INSERT INTO project_tasks (project_id, task_name, assigned_to, due_date, estimated_hours, completion_percentage) VALUES (1, 'Initial Audit', 1, '2023-02-01', 40, 100);
INSERT INTO project_tasks (project_id, task_name, assigned_to, due_date, estimated_hours, completion_percentage) VALUES (1, 'Architecture Review', 2, '2023-03-01', 80, 50);

INSERT INTO project_assignments (emp_id, project_id, assignment_date, role_description, is_lead) VALUES (1, 1, '2023-01-01', 'Lead Architect', TRUE);
INSERT INTO project_assignments (emp_id, project_id, assignment_date, role_description, is_lead) VALUES (2, 1, '2023-01-05', 'Developer', FALSE);

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(50);
ALTER TABLE employees ADD COLUMN office_number VARCHAR(10);
ALTER TABLE projects ADD COLUMN version_tag VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN priority_score INTEGER;
ALTER TABLE departments ADD COLUMN phone_extension VARCHAR(10);

UPDATE employees SET middle_name = 'Middle' WHERE emp_id = 1;
UPDATE projects SET version_tag = 'v1.0.0' WHERE project_id = 1;
UPDATE project_tasks SET priority_score = 10 WHERE task_id = 1;
UPDATE departments SET phone_extension = '1001' WHERE dept_id = 1;

-- Creating dummy rows to ensure metadata size
INSERT INTO employees (first_name, last_name, email, hire_date, salary, dept_id) SELECT 'User', i, 'user' || i || '@test.com', '2023-01-01', 50000, 1 FROM generate_series(1, 10) AS i;
INSERT INTO project_tasks (project_id, task_name, assigned_to, due_date) SELECT 1, 'Task' || i, 1, '2023-01-01' FROM generate_series(1, 10) AS i;

-- Extending column length for safety
ALTER TABLE employees ALTER COLUMN first_name TYPE VARCHAR(100);
ALTER TABLE projects ALTER COLUMN project_name TYPE VARCHAR(500);

-- Finalizing roles
GRANT manager_role TO junior_dev;
REVOKE ALL ON project_tasks FROM staff_role;
GRANT SELECT ON project_tasks TO staff_role;

-- Cleanup dummy data potentially inserted
DELETE FROM employees WHERE email LIKE 'user%@test.com' AND emp_id > 4;
DELETE FROM project_tasks WHERE task_name LIKE 'Task%' AND task_id > 2;

-- Additional logic
UPDATE projects SET project_phase = 'Closed' WHERE end_date < CURRENT_DATE;
UPDATE employees SET status = 'inactive' WHERE hire_date < '2010-01-01';