DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employee_details;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_user;
DROP ROLE IF EXISTS analyst_user;

CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    dept_name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    location VARCHAR(100),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE employee_details (
    emp_id INTEGER PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    dept_id INTEGER REFERENCES departments(dept_id),
    hire_date DATE,
    salary INTEGER,
    job_title VARCHAR(100)
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    dept_id INTEGER REFERENCES departments(dept_id),
    status VARCHAR(50),
    priority INTEGER
);

CREATE TABLE project_members (
    member_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    emp_id INTEGER REFERENCES employee_details(emp_id),
    role_description TEXT,
    assigned_date DATE
);

CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_name VARCHAR(255),
    estimated_hours INTEGER,
    actual_hours INTEGER,
    task_status VARCHAR(50),
    deadline DATE
);

CREATE ROLE manager_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE analyst_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON departments TO manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON employee_details TO manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_members TO manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO manager_user;

GRANT SELECT ON departments TO analyst_user;
GRANT SELECT ON employee_details TO analyst_user;
GRANT SELECT ON projects TO analyst_user;
GRANT SELECT ON project_members TO analyst_user;
GRANT SELECT ON project_tasks TO analyst_user;

INSERT INTO departments (dept_id, dept_name, budget, location) VALUES (1, 'Engineering', 500000, 'New York');
INSERT INTO departments (dept_id, dept_name, budget, location) VALUES (2, 'Marketing', 200000, 'London');
INSERT INTO employee_details (emp_id, first_name, last_name, email, dept_id, hire_date, salary, job_title) VALUES (101, 'John', 'Doe', 'john@example.com', 1, '2020-01-15', 85000, 'Lead Engineer');
INSERT INTO employee_details (emp_id, first_name, last_name, email, dept_id, hire_date, salary, job_title) VALUES (102, 'Jane', 'Smith', 'jane@example.com', 2, '2021-03-22', 72000, 'Campaign Manager');
INSERT INTO projects (project_id, project_name, start_date, end_date, dept_id, status, priority) VALUES (1, 'Cloud Migration', '2023-01-01', '2023-12-31', 1, 'In Progress', 1);
INSERT INTO projects (project_id, project_name, start_date, end_date, dept_id, status, priority) VALUES (2, 'Market Analysis', '2023-06-01', '2023-09-01', 2, 'Planning', 2);
INSERT INTO project_members (member_id, project_id, emp_id, role_description, assigned_date) VALUES (1, 1, 101, 'Architect', '2023-01-02');
INSERT INTO project_members (member_id, project_id, emp_id, role_description, assigned_date) VALUES (2, 2, 102, 'Lead Researcher', '2023-06-05');
INSERT INTO project_tasks (task_id, project_id, task_name, estimated_hours, actual_hours, task_status, deadline) VALUES (1, 1, 'Infrastructure Setup', 100, 20, 'Completed', '2023-02-01');
INSERT INTO project_tasks (task_id, project_id, task_name, estimated_hours, actual_hours, task_status, deadline) VALUES (2, 1, 'Data Migration', 200, 0, 'Pending', '2023-11-01');
INSERT INTO project_tasks (task_id, project_id, task_name, estimated_hours, actual_hours, task_status, deadline) VALUES (3, 2, 'Competitor Review', 50, 10, 'In Progress', '2023-07-01');

ALTER TABLE departments ADD COLUMN internal_code VARCHAR(20);
ALTER TABLE employee_details ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE projects ADD COLUMN category VARCHAR(50);
ALTER TABLE project_members ADD COLUMN hours_allocated INTEGER;
ALTER TABLE project_tasks ADD COLUMN priority_level INTEGER;
ALTER TABLE departments ALTER COLUMN dept_name SET NOT NULL;
ALTER TABLE employee_details ALTER COLUMN salary SET DEFAULT 0;
ALTER TABLE projects ALTER COLUMN project_name SET NOT NULL;
ALTER TABLE project_members ALTER COLUMN assigned_date SET DEFAULT CURRENT_DATE;
ALTER TABLE project_tasks ALTER COLUMN task_name SET NOT NULL;

UPDATE departments SET internal_code = 'ENG-001' WHERE dept_id = 1;
UPDATE departments SET internal_code = 'MKT-001' WHERE dept_id = 2;
UPDATE employee_details SET middle_name = 'A' WHERE emp_id = 101;
UPDATE employee_details SET middle_name = 'B' WHERE emp_id = 102;
UPDATE projects SET category = 'Infrastructure' WHERE project_id = 1;
UPDATE projects SET category = 'Research' WHERE project_id = 2;
UPDATE project_members SET hours_allocated = 40 WHERE member_id = 1;
UPDATE project_members SET hours_allocated = 20 WHERE member_id = 2;
UPDATE project_tasks SET priority_level = 1 WHERE task_id = 1;
UPDATE project_tasks SET priority_level = 2 WHERE task_id = 2;
UPDATE project_tasks SET priority_level = 3 WHERE task_id = 3;