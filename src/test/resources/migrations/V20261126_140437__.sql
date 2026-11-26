DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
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
    salary INTEGER,
    dept_id INTEGER REFERENCES departments(dept_id)
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(150) NOT NULL,
    start_date DATE,
    end_date DATE,
    priority INTEGER DEFAULT 1,
    manager_id INTEGER REFERENCES employees(emp_id)
);

CREATE TABLE project_members (
    project_id INTEGER REFERENCES projects(project_id),
    emp_id INTEGER REFERENCES employees(emp_id),
    role VARCHAR(50),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (project_id, emp_id)
);

CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_description TEXT,
    is_completed BOOLEAN DEFAULT FALSE,
    estimated_hours INTEGER,
    actual_hours INTEGER
);

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER data_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO project_manager;
GRANT SELECT, INSERT, UPDATE ON employees TO project_manager;
GRANT SELECT, INSERT, UPDATE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_members TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO project_manager;

GRANT SELECT ON departments TO data_analyst;
GRANT SELECT ON employees TO data_analyst;
GRANT SELECT ON projects TO data_analyst;
GRANT SELECT ON project_tasks TO data_analyst;

INSERT INTO departments (dept_id, dept_name, location, budget) VALUES (1, 'Engineering', 'New York', 500000.00);
INSERT INTO departments (dept_id, dept_name, location, budget) VALUES (2, 'Marketing', 'London', 250000.00);
INSERT INTO departments (dept_id, dept_name, location, budget) VALUES (3, 'HR', 'San Francisco', 150000.00);

INSERT INTO employees (emp_id, first_name, last_name, email, hire_date, salary, dept_id) VALUES (101, 'Alice', 'Smith', 'alice@company.com', '2020-01-15', 85000, 1);
INSERT INTO employees (emp_id, first_name, last_name, email, hire_date, salary, dept_id) VALUES (102, 'Bob', 'Jones', 'bob@company.com', '2019-03-22', 72000, 1);
INSERT INTO employees (emp_id, first_name, last_name, email, hire_date, salary, dept_id) VALUES (103, 'Charlie', 'Davis', 'charlie@company.com', '2021-06-01', 65000, 2);

INSERT INTO projects (project_id, project_name, start_date, end_date, priority, manager_id) VALUES (1001, 'Cloud Migration', '2023-01-01', '2023-12-31', 3, 101);
INSERT INTO projects (project_id, project_name, start_date, end_date, priority, manager_id) VALUES (1002, 'Brand Refresh', '2023-02-01', '2023-08-30', 2, 103);

INSERT INTO project_tasks (task_id, project_id, task_description, is_completed, estimated_hours, actual_hours) VALUES (5001, 1001, 'Database Schema Design', TRUE, 40, 35);
INSERT INTO project_tasks (task_id, project_id, task_description, is_completed, estimated_hours, actual_hours) VALUES (5002, 1001, 'API Integration', FALSE, 80, 20);
INSERT INTO project_tasks (task_id, project_id, task_description, is_completed, estimated_hours, actual_hours) VALUES (5003, 1002, 'Social Media Campaign', FALSE, 120, 0);

ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN budget_approved BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN priority_level INTEGER DEFAULT 0;
ALTER TABLE project_members ADD COLUMN hours_allocated INTEGER DEFAULT 0;

UPDATE departments SET internal_code = 'ENG-01' WHERE dept_id = 1;
UPDATE departments SET internal_code = 'MKT-01' WHERE dept_id = 2;
UPDATE departments SET internal_code = 'HR-01' WHERE dept_id = 3;

UPDATE employees SET phone_number = '555-0101' WHERE emp_id = 101;
UPDATE employees SET phone_number = '555-0102' WHERE emp_id = 102;
UPDATE employees SET phone_number = '555-0103' WHERE emp_id = 103;

UPDATE projects SET budget_approved = TRUE WHERE project_id = 1001;
UPDATE projects SET budget_approved = FALSE WHERE project_id = 1002;

UPDATE project_tasks SET priority_level = 10 WHERE task_id = 5001;
UPDATE project_tasks SET priority_level = 5 WHERE task_id = 5002;
UPDATE project_tasks SET priority_level = 2 WHERE task_id = 5003;

UPDATE project_members SET hours_allocated = 100 WHERE project_id = 1001 AND emp_id = 101;
UPDATE project_members SET hours_allocated = 50 WHERE project_id = 1001 AND emp_id = 102;

ALTER TABLE departments RENAME COLUMN dept_name TO department_label;
ALTER TABLE employees RENAME COLUMN last_name TO family_name;
ALTER TABLE projects RENAME COLUMN project_name TO title;
ALTER TABLE project_tasks RENAME COLUMN task_description TO summary;

ALTER TABLE departments RENAME COLUMN department_label TO dept_name;
ALTER TABLE employees RENAME COLUMN family_name TO last_name;
ALTER TABLE projects RENAME COLUMN title TO project_name;
ALTER TABLE project_tasks RENAME COLUMN summary TO task_description;

ALTER TABLE employees ALTER COLUMN salary TYPE NUMERIC(12, 2);
ALTER TABLE project_tasks ALTER COLUMN estimated_hours TYPE NUMERIC(8, 2);
ALTER TABLE project_tasks ALTER COLUMN actual_hours TYPE NUMERIC(8, 2);

SELECT COUNT(*) FROM departments;
SELECT COUNT(*) FROM employees;
SELECT COUNT(*) FROM projects;
SELECT COUNT(*) FROM project_tasks;
SELECT COUNT(*) FROM project_members;

SELECT SUM(salary) FROM employees;
SELECT AVG(budget) FROM departments;
SELECT MAX(actual_hours) FROM project_tasks;
SELECT MIN(start_date) FROM projects;
SELECT COUNT(*) FROM employees WHERE salary > 70000;

ALTER TABLE departments ADD COLUMN description_text TEXT;
ALTER TABLE employees ADD COLUMN active_status BOOLEAN DEFAULT TRUE;
ALTER TABLE projects ADD COLUMN progress_percentage INTEGER DEFAULT 0;
ALTER TABLE project_tasks ADD COLUMN deadline DATE;
ALTER TABLE project_members ADD COLUMN job_title VARCHAR(100);

UPDATE departments SET description_text = 'Core Engineering team responsible for all platform development.';
UPDATE employees SET active_status = TRUE;
UPDATE projects SET progress_percentage = 25 WHERE project_id = 1001;
UPDATE project_tasks SET deadline = '2023-12-31' WHERE project_id = 1001;
UPDATE project_members SET job_title = 'Lead Developer' WHERE emp_id = 101;

SELECT * FROM departments;
SELECT * FROM employees;
SELECT * FROM projects;
SELECT * FROM project_tasks;
SELECT * FROM project_members;