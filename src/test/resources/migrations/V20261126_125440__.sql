DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS data_analyst;

CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    location VARCHAR(100),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    emp_id INTEGER PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE,
    hire_date DATE,
    dept_id INTEGER REFERENCES departments(dept_id),
    salary INTEGER,
    job_title VARCHAR(50)
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(100) NOT NULL,
    start_date DATE,
    end_date DATE,
    status VARCHAR(20),
    priority INTEGER,
    managed_by INTEGER REFERENCES employees(emp_id)
);

CREATE TABLE tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_description TEXT,
    assigned_to INTEGER REFERENCES employees(emp_id),
    due_date DATE,
    is_completed BOOLEAN DEFAULT FALSE,
    estimated_hours INTEGER
);

CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(emp_id),
    role_assigned VARCHAR(50),
    hours_allocated INTEGER,
    start_date DATE,
    end_date DATE
);

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER data_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO project_manager;
GRANT SELECT, INSERT, UPDATE ON employees TO project_manager;
GRANT SELECT, INSERT, UPDATE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE ON tasks TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO project_manager;
GRANT SELECT ON departments TO data_analyst;
GRANT SELECT ON employees TO data_analyst;
GRANT SELECT ON projects TO data_analyst;
GRANT SELECT ON tasks TO data_analyst;
GRANT SELECT ON project_assignments TO data_analyst;

INSERT INTO departments (dept_id, dept_name, location, budget) VALUES (1, 'Engineering', 'Building A', 500000);
INSERT INTO departments (dept_id, dept_name, location, budget) VALUES (2, 'Marketing', 'Building B', 250000);
INSERT INTO employees (emp_id, first_name, last_name, email, hire_date, dept_id, salary, job_title) VALUES (101, 'Alice', 'Smith', 'alice@company.com', '2020-01-15', 1, 95000, 'Lead Developer');
INSERT INTO employees (emp_id, first_name, last_name, email, hire_date, dept_id, salary, job_title) VALUES (102, 'Bob', 'Jones', 'bob@company.com', '2021-03-22', 2, 70000, 'Marketing Specialist');
INSERT INTO projects (project_id, project_name, start_date, end_date, status, priority, managed_by) VALUES (1, 'Migration Project', '2023-01-01', '2023-12-31', 'Active', 1, 101);
INSERT INTO tasks (task_id, project_id, task_description, assigned_to, due_date, is_completed, estimated_hours) VALUES (1, 1, 'Database Schema Design', 101, '2023-02-01', TRUE, 40);
INSERT INTO tasks (task_id, project_id, task_description, assigned_to, due_date, is_completed, estimated_hours) VALUES (2, 1, 'Write SQL Migration', 101, '2023-03-01', FALSE, 80);
INSERT INTO project_assignments (assignment_id, project_id, employee_id, role_assigned, hours_allocated, start_date, end_date) VALUES (1, 1, 101, 'Lead', 500, '2023-01-01', '2023-12-31');

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(100);
ALTER TABLE projects ADD COLUMN budget_estimate NUMERIC(15, 2);
ALTER TABLE projects ADD COLUMN stakeholder_notes TEXT;
ALTER TABLE tasks ADD COLUMN complexity_level VARCHAR(10);
ALTER TABLE tasks ADD COLUMN dependency_task_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN is_active BOOLEAN DEFAULT TRUE;
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);

INSERT INTO departments (dept_id, dept_name, location, budget, internal_code) VALUES (3, 'HR', 'Building C', 150000, 'HR01');
INSERT INTO employees (emp_id, first_name, last_name, email, hire_date, dept_id, salary, job_title, phone_number) VALUES (103, 'Charlie', 'Brown', 'charlie@company.com', '2022-05-10', 3, 60000, 'HR Manager', '555-0101');
INSERT INTO projects (project_id, project_name, start_date, end_date, status, priority, managed_by, budget_estimate) VALUES (2, 'Office Renovation', '2023-06-01', '2023-09-01', 'Planned', 3, 103, 75000);
INSERT INTO tasks (task_id, project_id, task_description, assigned_to, due_date, is_completed, estimated_hours, complexity_level) VALUES (3, 2, 'Furniture Procurement', 103, '2023-07-01', FALSE, 20, 'Medium');
INSERT INTO project_assignments (assignment_id, project_id, employee_id, role_assigned, hours_allocated, start_date, end_date, is_active) VALUES (2, 2, 103, 'Coordinator', 100, '2023-06-01', '2023-09-01', TRUE);

ALTER TABLE employees RENAME COLUMN job_title TO employee_role;
ALTER TABLE projects RENAME COLUMN status TO progress_state;
ALTER TABLE departments RENAME COLUMN dept_name TO department_name;

UPDATE employees SET salary = salary + 5000 WHERE dept_id = 1;
UPDATE projects SET budget_estimate = budget_estimate * 1.10 WHERE priority = 1;
UPDATE tasks SET is_completed = TRUE WHERE task_id = 2;
UPDATE project_assignments SET hours_allocated = hours_allocated + 50 WHERE employee_id = 101;
UPDATE departments SET budget = budget + 10000 WHERE internal_code = 'HR01';

SELECT * FROM employees;
SELECT * FROM projects;
SELECT * FROM tasks;
SELECT * FROM departments;
SELECT * FROM project_assignments;