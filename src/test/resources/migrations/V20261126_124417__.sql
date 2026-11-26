DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_user;
DROP ROLE IF EXISTS staff_user;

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
    hire_date DATE NOT NULL,
    salary NUMERIC(12, 2),
    job_title VARCHAR(50)
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(100) NOT NULL,
    start_date DATE NOT NULL,
    end_date DATE,
    status VARCHAR(20) DEFAULT 'planned',
    manager_id INTEGER REFERENCES employees(emp_id)
);

CREATE TABLE tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_name VARCHAR(200) NOT NULL,
    description TEXT,
    priority INTEGER,
    deadline TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    emp_id INTEGER REFERENCES employees(emp_id),
    role_assigned VARCHAR(50),
    assigned_date DATE DEFAULT CURRENT_DATE
);

CREATE ROLE manager_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE staff_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO manager_user;
GRANT SELECT, INSERT, UPDATE ON employees TO manager_user;
GRANT SELECT, INSERT, UPDATE ON projects TO manager_user;
GRANT SELECT, INSERT, UPDATE ON tasks TO manager_user;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO manager_user;

GRANT SELECT ON departments TO staff_user;
GRANT SELECT ON employees TO staff_user;
GRANT SELECT ON projects TO staff_user;
GRANT SELECT ON tasks TO staff_user;
GRANT SELECT ON project_assignments TO staff_user;

INSERT INTO departments (dept_id, dept_name, location, budget) VALUES (1, 'Engineering', 'Building A', 500000.00);
INSERT INTO departments (dept_id, dept_name, location, budget) VALUES (2, 'HR', 'Building B', 150000.00);
INSERT INTO departments (dept_id, dept_name, location, budget) VALUES (3, 'Marketing', 'Building C', 200000.00);
INSERT INTO departments (dept_id, dept_name, location, budget) VALUES (4, 'Finance', 'Building D', 300000.00);
INSERT INTO departments (dept_id, dept_name, location, budget) VALUES (5, 'Operations', 'Building E', 250000.00);

INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, hire_date, salary, job_title) VALUES (101, 'Alice', 'Smith', 'alice@company.com', 1, '2020-01-15', 85000.00, 'Lead Dev');
INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, hire_date, salary, job_title) VALUES (102, 'Bob', 'Johnson', 'bob@company.com', 1, '2021-03-22', 72000.00, 'Developer');
INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, hire_date, salary, job_title) VALUES (103, 'Charlie', 'Davis', 'charlie@company.com', 2, '2019-06-10', 65000.00, 'HR Specialist');
INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, hire_date, salary, job_title) VALUES (104, 'Diana', 'Miller', 'diana@company.com', 3, '2022-01-05', 70000.00, 'Marketing Lead');
INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, hire_date, salary, job_title) VALUES (105, 'Eve', 'Wilson', 'eve@company.com', 4, '2018-11-30', 90000.00, 'Financial Analyst');

INSERT INTO projects (project_id, project_name, start_date, status, manager_id) VALUES (1001, 'Database Migration', '2023-01-01', 'active', 101);
INSERT INTO projects (project_id, project_name, start_date, status, manager_id) VALUES (1002, 'Cloud Transition', '2023-02-01', 'planned', 101);
INSERT INTO projects (project_id, project_name, start_date, status, manager_id) VALUES (1003, 'Annual Review', '2023-03-01', 'active', 103);
INSERT INTO projects (project_id, project_name, start_date, status, manager_id) VALUES (1004, 'Campaign Launch', '2023-04-01', 'active', 104);
INSERT INTO projects (project_id, project_name, start_date, status, manager_id) VALUES (1005, 'Audit Prep', '2023-05-01', 'planned', 105);

INSERT INTO tasks (task_id, project_id, task_name, description, priority, deadline) VALUES (1, 1001, 'Cleanup Tables', 'Remove old indexes', 1, '2023-06-01 12:00:00');
INSERT INTO tasks (task_id, project_id, task_name, description, priority, deadline) VALUES (2, 1001, 'Migrate Data', 'Move to new server', 1, '2023-06-15 12:00:00');
INSERT INTO tasks (task_id, project_id, task_name, description, priority, deadline) VALUES (3, 1003, 'Write Reviews', 'Complete employee evaluations', 2, '2023-06-30 17:00:00');
INSERT INTO tasks (task_id, project_id, task_name, description, priority, deadline) VALUES (4, 1004, 'Ad Creative', 'Design new posters', 3, '2023-07-01 09:00:00');
INSERT INTO tasks (task_id, project_id, task_name, description, priority, deadline) VALUES (5, 1005, 'Check Ledger', 'Verify records', 2, '2023-07-15 15:00:00');

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN address VARCHAR(255);
ALTER TABLE projects ADD COLUMN cost_estimate NUMERIC(15, 2);
ALTER TABLE tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE departments ADD COLUMN contact_email VARCHAR(100);
ALTER TABLE departments ADD COLUMN head_count INTEGER;
ALTER TABLE projects ADD COLUMN priority_level VARCHAR(10);
ALTER TABLE employees ADD COLUMN status_type VARCHAR(20);
ALTER TABLE tasks ADD COLUMN completed_at TIMESTAMP;
ALTER TABLE project_assignments ADD COLUMN comment_field TEXT;

UPDATE departments SET contact_email = 'eng@company.com' WHERE dept_id = 1;
UPDATE departments SET contact_email = 'hr@company.com' WHERE dept_id = 2;
UPDATE departments SET contact_email = 'marketing@company.com' WHERE dept_id = 3;
UPDATE departments SET contact_email = 'finance@company.com' WHERE dept_id = 4;
UPDATE departments SET contact_email = 'ops@company.com' WHERE dept_id = 5;

UPDATE employees SET status_type = 'Full-Time' WHERE emp_id IN (101, 102, 103, 104, 105);
UPDATE projects SET priority_level = 'High' WHERE project_id = 1001;
UPDATE projects SET priority_level = 'Medium' WHERE project_id = 1003;
UPDATE projects SET priority_level = 'Low' WHERE project_id = 1005;
UPDATE tasks SET estimated_hours = 40 WHERE task_id = 1;
UPDATE tasks SET estimated_hours = 80 WHERE task_id = 2;
UPDATE tasks SET estimated_hours = 120 WHERE task_id = 3;
UPDATE tasks SET estimated_hours = 20 WHERE task_id = 4;
UPDATE tasks SET estimated_hours = 60 WHERE task_id = 5;

INSERT INTO project_assignments (project_id, emp_id, role_assigned, comment_field) VALUES (1001, 102, 'Lead Developer', 'Working on index optimization');
INSERT INTO project_assignments (project_id, emp_id, role_assigned, comment_field) VALUES (1003, 103, 'Reviewer', 'Managerial review');
INSERT INTO project_assignments (project_id, emp_id, role_assigned, comment_field) VALUES (1004, 104, 'Coordinator', 'Overseeing marketing assets');
INSERT INTO project_assignments (project_id, emp_id, role_assigned, comment_field) VALUES (1005, 105, 'Auditor', 'Checking financial statements');
INSERT INTO project_assignments (project_id, emp_id, role_assigned, comment_field) VALUES (1002, 101, 'Architect', 'Design infrastructure');

UPDATE employees SET phone_number = '555-0101' WHERE emp_id = 101;
UPDATE employees SET phone_number = '555-0102' WHERE emp_id = 102;
UPDATE employees SET phone_number = '555-0103' WHERE emp_id = 103;
UPDATE employees SET phone_number = '555-0104' WHERE emp_id = 104;
UPDATE employees SET phone_number = '555-0105' WHERE emp_id = 105;

ALTER TABLE departments RENAME COLUMN location TO building_address;
ALTER TABLE projects RENAME COLUMN status TO workflow_status;
ALTER TABLE tasks RENAME COLUMN description TO task_notes;

UPDATE departments SET head_count = 25 WHERE dept_id = 1;
UPDATE departments SET head_count = 10 WHERE dept_id = 2;
UPDATE departments SET head_count = 15 WHERE dept_id = 3;
UPDATE departments SET head_count = 8 WHERE dept_id = 4;
UPDATE departments SET head_count = 20 WHERE dept_id = 5;

UPDATE projects SET cost_estimate = 50000.00 WHERE project_id = 1001;
UPDATE projects SET cost_estimate = 75000.00 WHERE project_id = 1002;
UPDATE projects SET cost_estimate = 10000.00 WHERE project_id = 1003;
UPDATE projects SET cost_estimate = 25000.00 WHERE project_id = 1004;
UPDATE projects SET cost_estimate = 15000.00 WHERE project_id = 1005;

ALTER TABLE project_assignments ADD COLUMN active_status BOOLEAN DEFAULT TRUE;
ALTER TABLE employees ALTER COLUMN salary SET DEFAULT 0.00;
ALTER TABLE projects ALTER COLUMN workflow_status SET DEFAULT 'draft';
ALTER TABLE tasks ALTER COLUMN priority SET DEFAULT 3;
ALTER TABLE employees ADD COLUMN internal_rank INTEGER DEFAULT 1;
ALTER TABLE departments ADD COLUMN region_code VARCHAR(5);
ALTER TABLE projects ADD COLUMN client_ref VARCHAR(20);
ALTER TABLE tasks ADD COLUMN is_billable BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(100);
ALTER TABLE project_assignments ADD COLUMN hours_logged NUMERIC(10, 2) DEFAULT 0.00;