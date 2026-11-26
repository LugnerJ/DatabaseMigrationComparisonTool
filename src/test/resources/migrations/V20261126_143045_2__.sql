DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS analyst_user;

CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    location VARCHAR(100),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE employees (
    emp_id INTEGER PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    dept_id INTEGER REFERENCES departments(dept_id),
    salary INTEGER,
    hire_date DATE DEFAULT CURRENT_DATE,
    job_title VARCHAR(50)
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(100) NOT NULL,
    start_date DATE,
    end_date DATE,
    priority_level INTEGER,
    assigned_dept_id INTEGER REFERENCES departments(dept_id)
);

CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_name VARCHAR(255),
    estimated_hours INTEGER,
    actual_hours INTEGER,
    status VARCHAR(20)
);

CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    emp_id INTEGER REFERENCES employees(emp_id),
    role_description VARCHAR(100),
    assignment_date DATE
);

CREATE ROLE manager_role;
CREATE USER analyst_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO manager_role;
GRANT SELECT, INSERT, UPDATE ON employees TO manager_role;
GRANT SELECT, INSERT, UPDATE ON projects TO manager_role;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO manager_role;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO manager_role;

GRANT SELECT ON departments TO analyst_user;
GRANT SELECT ON employees TO analyst_user;
GRANT SELECT ON projects TO analyst_user;
GRANT SELECT ON project_tasks TO analyst_user;
GRANT SELECT ON project_assignments TO analyst_user;

INSERT INTO departments VALUES (1, 'Engineering', 'Building A', 500000.00, CURRENT_TIMESTAMP, TRUE);
INSERT INTO departments VALUES (2, 'Human Resources', 'Building B', 100000.00, CURRENT_TIMESTAMP, TRUE);
INSERT INTO departments VALUES (3, 'Marketing', 'Building C', 250000.00, CURRENT_TIMESTAMP, TRUE);

INSERT INTO employees VALUES (101, 'Alice', 'Smith', 'asmith@example.com', 1, 95000, '2020-01-15', 'Senior Engineer');
INSERT INTO employees VALUES (102, 'Bob', 'Jones', 'bjones@example.com', 1, 85000, '2021-03-22', 'Engineer');
INSERT INTO employees VALUES (103, 'Charlie', 'Brown', 'cbrown@example.com', 2, 60000, '2019-11-01', 'HR Specialist');

INSERT INTO projects VALUES (1001, 'Cloud Migration', '2023-06-01', '2024-06-01', 1, 1);
INSERT INTO projects VALUES (1002, 'Brand Overhaul', '2023-09-01', '2024-03-01', 2, 3);

INSERT INTO project_tasks VALUES (5001, 1001, 'Analyze existing architecture', 40, 35, 'Completed');
INSERT INTO project_tasks VALUES (5002, 1001, 'Design new schema', 80, 70, 'In Progress');
INSERT INTO project_tasks VALUES (5003, 1002, 'Market research', 120, 100, 'In Progress');

INSERT INTO project_assignments VALUES (9001, 1001, 101, 'Lead Architect', '2023-06-01');
INSERT INTO project_assignments VALUES (9002, 1001, 102, 'Backend Developer', '2023-06-15');
INSERT INTO project_assignments VALUES (9003, 1002, 103, 'Project Coordinator', '2023-09-10');

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(50);
ALTER TABLE employees ADD COLUMN office_phone VARCHAR(20);
ALTER TABLE projects ADD COLUMN progress_percentage INTEGER;
ALTER TABLE projects ADD COLUMN is_confidential BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN parent_dept_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN priority VARCHAR(10);
ALTER TABLE project_tasks ADD COLUMN deadline DATE;
ALTER TABLE projects ALTER COLUMN priority_level SET DEFAULT 3;
ALTER TABLE departments ALTER COLUMN is_active SET DEFAULT TRUE;
ALTER TABLE employees ALTER COLUMN salary SET DEFAULT 0;
ALTER TABLE project_tasks ALTER COLUMN status SET DEFAULT 'Pending';

UPDATE projects SET progress_percentage = 75 WHERE project_id = 1001;
UPDATE projects SET progress_percentage = 40 WHERE project_id = 1002;
UPDATE employees SET office_phone = '555-0101' WHERE emp_id = 101;
UPDATE employees SET office_phone = '555-0102' WHERE emp_id = 102;
UPDATE departments SET parent_dept_id = 1 WHERE dept_id = 2;
UPDATE project_tasks SET priority = 'High' WHERE task_id = 5001;
UPDATE project_tasks SET priority = 'Medium' WHERE task_id = 5002;
UPDATE project_tasks SET priority = 'Low' WHERE task_id = 5003;
UPDATE project_tasks SET deadline = '2024-07-01' WHERE task_id = 5001;
UPDATE project_tasks SET deadline = '2024-08-01' WHERE task_id = 5002;
UPDATE project_tasks SET deadline = '2024-09-01' WHERE task_id = 5003;

INSERT INTO departments (dept_id, dept_name, location, budget) VALUES (4, 'Sales', 'Building D', 300000.00);
INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, salary, job_title) VALUES (104, 'Diana', 'Prince', 'dprince@example.com', 4, 75000, 'Sales Manager');
INSERT INTO projects (project_id, project_name, start_date, end_date, priority_level, assigned_dept_id, progress_percentage) VALUES (1003, 'Global Sales Expansion', '2024-01-01', '2025-01-01', 1, 4, 10);
INSERT INTO project_tasks (task_id, project_id, task_name, estimated_hours, actual_hours, status, priority, deadline) VALUES (5004, 1003, 'Develop strategy', 200, 20, 'In Progress', 'High', '2024-12-31');
INSERT INTO project_assignments (assignment_id, project_id, emp_id, role_description, assignment_date) VALUES (9004, 1003, 104, 'Project Manager', '2024-01-02');

ALTER TABLE employees RENAME COLUMN middle_name TO middle_initial;
ALTER TABLE departments RENAME COLUMN dept_name TO department_title;
ALTER TABLE projects RENAME COLUMN project_name TO project_label;
ALTER TABLE project_tasks RENAME COLUMN task_name TO task_description;
ALTER TABLE project_assignments RENAME COLUMN role_description TO job_role;

ALTER TABLE employees ALTER COLUMN middle_initial TYPE CHAR(1);
ALTER TABLE projects ALTER COLUMN project_label TYPE VARCHAR(150);
ALTER TABLE departments ALTER COLUMN department_title TYPE VARCHAR(150);