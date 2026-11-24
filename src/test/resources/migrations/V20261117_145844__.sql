DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_user;
DROP ROLE IF EXISTS analyst_user;

CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    dept_name VARCHAR(255) NOT NULL,
    location VARCHAR(255),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    emp_id INTEGER PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    dept_id INTEGER REFERENCES departments(dept_id),
    hire_date DATE,
    salary INTEGER,
    status VARCHAR(50),
    job_title VARCHAR(100)
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(255),
    start_date DATE,
    end_date DATE,
    manager_id INTEGER REFERENCES employees(emp_id),
    priority_level INTEGER,
    is_active BOOLEAN DEFAULT TRUE,
    description TEXT
);

CREATE TABLE tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_name VARCHAR(255),
    estimated_hours INTEGER,
    actual_hours INTEGER,
    due_date DATE,
    completion_percentage INTEGER
);

CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    emp_id INTEGER REFERENCES employees(emp_id),
    project_id INTEGER REFERENCES projects(project_id),
    assigned_date DATE,
    role_description VARCHAR(255)
);

CREATE ROLE manager_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE analyst_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON departments TO manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON tasks TO manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_assignments TO manager_user;

GRANT SELECT ON departments TO analyst_user;
GRANT SELECT ON employees TO analyst_user;
GRANT SELECT ON projects TO analyst_user;
GRANT SELECT ON tasks TO analyst_user;
GRANT SELECT ON project_assignments TO analyst_user;

INSERT INTO departments (dept_id, dept_name, location, budget) VALUES (1, 'Engineering', 'Building A', 500000);
INSERT INTO departments (dept_id, dept_name, location, budget) VALUES (2, 'HR', 'Building B', 100000);
INSERT INTO departments (dept_id, dept_name, location, budget) VALUES (3, 'Sales', 'Building C', 250000);
INSERT INTO departments (dept_id, dept_name, location, budget) VALUES (4, 'Marketing', 'Building D', 300000);
INSERT INTO departments (dept_id, dept_name, location, budget) VALUES (5, 'IT', 'Building E', 400000);

INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, hire_date, salary, status, job_title) VALUES (101, 'Alice', 'Smith', 'alice@company.com', 1, '2020-01-15', 85000, 'Active', 'Lead Developer');
INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, hire_date, salary, status, job_title) VALUES (102, 'Bob', 'Johnson', 'bob@company.com', 1, '2021-03-22', 75000, 'Active', 'Developer');
INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, hire_date, salary, status, job_title) VALUES (103, 'Charlie', 'Davis', 'charlie@company.com', 2, '2019-06-10', 60000, 'Active', 'HR Specialist');
INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, hire_date, salary, status, job_title) VALUES (104, 'Diana', 'Evans', 'diana@company.com', 3, '2022-02-12', 70000, 'Active', 'Sales Rep');
INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, hire_date, salary, status, job_title) VALUES (105, 'Edward', 'Foster', 'edward@company.com', 4, '2023-01-05', 65000, 'Active', 'Analyst');

INSERT INTO projects (project_id, project_name, start_date, end_date, manager_id, priority_level, is_active, description) VALUES (501, 'Cloud Migration', '2024-01-01', '2024-12-31', 101, 1, TRUE, 'Migrate servers to cloud');
INSERT INTO projects (project_id, project_name, start_date, end_date, manager_id, priority_level, is_active, description) VALUES (502, 'Internal Portal', '2024-02-01', '2024-06-01', 102, 2, TRUE, 'Build employee portal');
INSERT INTO projects (project_id, project_name, start_date, end_date, manager_id, priority_level, is_active, description) VALUES (503, 'Market Campaign', '2024-03-01', '2024-09-01', 105, 3, TRUE, 'Launch new ad campaign');

INSERT INTO tasks (task_id, project_id, task_name, estimated_hours, actual_hours, due_date, completion_percentage) VALUES (1001, 501, 'Setup environment', 20, 15, '2024-01-15', 100);
INSERT INTO tasks (task_id, project_id, task_name, estimated_hours, actual_hours, due_date, completion_percentage) VALUES (1002, 501, 'Migrate database', 50, 45, '2024-02-15', 90);
INSERT INTO tasks (task_id, project_id, task_name, estimated_hours, actual_hours, due_date, completion_percentage) VALUES (1003, 502, 'Define specs', 10, 10, '2024-02-10', 100);
INSERT INTO tasks (task_id, project_id, task_name, estimated_hours, actual_hours, due_date, completion_percentage) VALUES (1004, 502, 'Frontend dev', 40, 0, '2024-05-01', 0);
INSERT INTO tasks (task_id, project_id, task_name, estimated_hours, actual_hours, due_date, completion_percentage) VALUES (1005, 503, 'Ad design', 30, 10, '2024-03-15', 30);

INSERT INTO project_assignments (assignment_id, emp_id, project_id, assigned_date, role_description) VALUES (2001, 101, 501, '2024-01-01', 'Project Lead');
INSERT INTO project_assignments (assignment_id, emp_id, project_id, assigned_date, role_description) VALUES (2002, 102, 501, '2024-01-01', 'Database Expert');
INSERT INTO project_assignments (assignment_id, emp_id, project_id, assigned_date, role_description) VALUES (2003, 102, 502, '2024-02-01', 'Lead Developer');
INSERT INTO project_assignments (assignment_id, emp_id, project_id, assigned_date, role_description) VALUES (2004, 105, 503, '2024-03-01', 'Lead Analyst');

ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN budget_estimate NUMERIC(15, 2);
ALTER TABLE tasks ADD COLUMN difficulty_level INTEGER;
ALTER TABLE project_assignments ADD COLUMN is_primary BOOLEAN;

UPDATE departments SET internal_code = 'ENG-01' WHERE dept_id = 1;
UPDATE departments SET internal_code = 'HR-02' WHERE dept_id = 2;
UPDATE departments SET internal_code = 'SLS-03' WHERE dept_id = 3;
UPDATE departments SET internal_code = 'MKT-04' WHERE dept_id = 4;
UPDATE departments SET internal_code = 'IT-05' WHERE dept_id = 5;

UPDATE employees SET phone_number = '555-0101' WHERE emp_id = 101;
UPDATE employees SET phone_number = '555-0102' WHERE emp_id = 102;
UPDATE employees SET phone_number = '555-0103' WHERE emp_id = 103;
UPDATE employees SET phone_number = '555-0104' WHERE emp_id = 104;
UPDATE employees SET phone_number = '555-0105' WHERE emp_id = 105;

UPDATE projects SET budget_estimate = 150000.00 WHERE project_id = 501;
UPDATE projects SET budget_estimate = 50000.00 WHERE project_id = 502;
UPDATE projects SET budget_estimate = 75000.00 WHERE project_id = 503;

UPDATE tasks SET difficulty_level = 5 WHERE task_id = 1001;
UPDATE tasks SET difficulty_level = 8 WHERE task_id = 1002;
UPDATE tasks SET difficulty_level = 3 WHERE task_id = 1003;
UPDATE tasks SET difficulty_level = 7 WHERE task_id = 1004;
UPDATE tasks SET difficulty_level = 4 WHERE task_id = 1005;

UPDATE project_assignments SET is_primary = TRUE WHERE assignment_id = 2001;
UPDATE project_assignments SET is_primary = FALSE WHERE assignment_id = 2002;
UPDATE project_assignments SET is_primary = TRUE WHERE assignment_id = 2003;
UPDATE project_assignments SET is_primary = TRUE WHERE assignment_id = 2004;

ALTER TABLE employees RENAME COLUMN salary TO annual_salary;
ALTER TABLE projects RENAME COLUMN description TO project_summary;
ALTER TABLE tasks RENAME COLUMN task_name TO title;
ALTER TABLE departments RENAME TO company_divisions;
ALTER TABLE company_divisions RENAME TO departments;

ALTER TABLE employees ALTER COLUMN status SET DEFAULT 'Pending';
ALTER TABLE tasks ALTER COLUMN completion_percentage SET DEFAULT 0;
ALTER TABLE projects ALTER COLUMN priority_level SET DEFAULT 3;
ALTER TABLE project_assignments ALTER COLUMN assigned_date SET DEFAULT CURRENT_DATE;
ALTER TABLE departments ALTER COLUMN created_at SET DEFAULT CURRENT_TIMESTAMP;

ALTER TABLE employees ALTER COLUMN job_title SET DATA TYPE VARCHAR(150);
ALTER TABLE projects ALTER COLUMN project_name SET DATA TYPE VARCHAR(300);
ALTER TABLE tasks ALTER COLUMN title SET DATA TYPE VARCHAR(300);
ALTER TABLE departments ALTER COLUMN dept_name SET DATA TYPE VARCHAR(300);
ALTER TABLE project_assignments ALTER COLUMN role_description SET DATA TYPE VARCHAR(300);

ALTER TABLE employees ALTER COLUMN email SET NOT NULL;
ALTER TABLE projects ALTER COLUMN project_name SET NOT NULL;
ALTER TABLE tasks ALTER COLUMN title SET NOT NULL;
ALTER TABLE departments ALTER COLUMN dept_name SET NOT NULL;
ALTER TABLE project_assignments ALTER COLUMN emp_id SET NOT NULL;

INSERT INTO departments (dept_id, dept_name, location, budget, internal_code) VALUES (6, 'Research', 'Building F', 600000, 'RSR-06');
INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, hire_date, annual_salary, status, job_title, phone_number) VALUES (106, 'Frank', 'Geller', 'frank@company.com', 6, '2024-05-01', 95000, 'Active', 'Lead Researcher', '555-0999');
INSERT INTO projects (project_id, project_name, start_date, end_date, manager_id, priority_level, is_active, project_summary, budget_estimate) VALUES (504, 'AI Research', '2024-06-01', '2025-06-01', 106, 1, TRUE, 'Research into AI models', 500000.00);
INSERT INTO tasks (task_id, project_id, title, estimated_hours, actual_hours, due_date, completion_percentage, difficulty_level) VALUES (1006, 504, 'Literature Review', 100, 20, '2024-07-01', 20, 9);
INSERT INTO project_assignments (assignment_id, emp_id, project_id, assigned_date, role_description, is_primary) VALUES (2005, 106, 504, '2024-06-01', 'Primary Researcher', TRUE)