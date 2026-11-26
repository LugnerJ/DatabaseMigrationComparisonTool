DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS developer_role;
DROP ROLE IF EXISTS alice_user;
DROP ROLE IF EXISTS bob_user;

CREATE ROLE manager_role;
CREATE ROLE developer_role;
CREATE ROLE alice_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE bob_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

GRANT developer_role TO alice_user;
GRANT manager_role TO bob_user;

CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    emp_id INTEGER PRIMARY KEY,
    first_name VARCHAR(50),
    last_name VARCHAR(50),
    dept_id INTEGER REFERENCES departments(dept_id),
    email VARCHAR(100) UNIQUE,
    salary NUMERIC(12, 2),
    hire_date DATE
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(100),
    manager_id INTEGER REFERENCES employees(emp_id),
    start_date DATE,
    end_date DATE,
    status VARCHAR(20)
);

CREATE TABLE tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title VARCHAR(200),
    assigned_to INTEGER REFERENCES employees(emp_id),
    priority INTEGER,
    due_date TIMESTAMP
);

CREATE TABLE task_comments (
    comment_id INTEGER PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    author_id INTEGER REFERENCES employees(emp_id),
    content TEXT,
    created_at TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(emp_id),
    role_description VARCHAR(100)
);

GRANT SELECT, INSERT, UPDATE ON departments TO manager_role;
GRANT SELECT, INSERT, UPDATE ON employees TO manager_role;
GRANT SELECT, INSERT, UPDATE ON projects TO manager_role;
GRANT SELECT, INSERT, UPDATE ON tasks TO manager_role;
GRANT SELECT, INSERT, UPDATE ON task_comments TO manager_role;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO manager_role;

GRANT SELECT ON departments TO developer_role;
GRANT SELECT ON employees TO developer_role;
GRANT SELECT ON projects TO developer_role;
GRANT SELECT, INSERT, UPDATE ON tasks TO developer_role;
GRANT SELECT, INSERT, UPDATE ON task_comments TO developer_role;
GRANT SELECT ON project_assignments TO developer_role;

INSERT INTO departments (dept_id, dept_name, budget) VALUES (1, 'Engineering', 500000.00);
INSERT INTO departments (dept_id, dept_name, budget) VALUES (2, 'Design', 250000.00);
INSERT INTO employees (emp_id, first_name, last_name, dept_id, email, salary, hire_date) VALUES (101, 'John', 'Doe', 1, 'john.doe@corp.com', 85000.00, '2020-01-15');
INSERT INTO employees (emp_id, first_name, last_name, dept_id, email, salary, hire_date) VALUES (102, 'Jane', 'Smith', 2, 'jane.smith@corp.com', 78000.00, '2021-03-22');
INSERT INTO projects (project_id, project_name, manager_id, start_date, end_date, status) VALUES (501, 'Cloud Migration', 101, '2023-01-01', '2023-12-31', 'Active');
INSERT INTO tasks (task_id, project_id, title, assigned_to, priority, due_date) VALUES (1001, 501, 'Setup Terraform', 101, 1, '2023-02-01 17:00:00');
INSERT INTO task_comments (comment_id, task_id, author_id, content, created_at) VALUES (9001, 1001, 101, 'Initial infrastructure commit', '2023-01-20 10:00:00');
INSERT INTO project_assignments (assignment_id, project_id, employee_id, role_description) VALUES (5001, 501, 102, 'UI Designer');

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(50);
ALTER TABLE employees ADD COLUMN active_status BOOLEAN DEFAULT TRUE;
ALTER TABLE projects ADD COLUMN progress_percentage INTEGER DEFAULT 0;
ALTER TABLE projects ADD COLUMN external_reference VARCHAR(50);
ALTER TABLE tasks ADD COLUMN estimated_hours NUMERIC(5, 2);
ALTER TABLE tasks ADD COLUMN actual_hours NUMERIC(5, 2);
ALTER TABLE departments ADD COLUMN location VARCHAR(100);
ALTER TABLE departments ADD COLUMN head_of_department VARCHAR(100);
ALTER TABLE task_comments ADD COLUMN is_private BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN allocation_percentage INTEGER;

INSERT INTO departments (dept_id, dept_name, budget, location, head_of_department) VALUES (3, 'HR', 150000.00, 'Building A', 'Sarah Miller');
INSERT INTO departments (dept_id, dept_name, budget, location, head_of_department) VALUES (4, 'Sales', 300000.00, 'Building B', 'David Brown');
INSERT INTO departments (dept_id, dept_name, budget, location, head_of_department) VALUES (5, 'Marketing', 200000.00, 'Building A', 'Laura Wilson');

INSERT INTO employees (emp_id, first_name, last_name, dept_id, email, salary, hire_date, middle_name, active_status) VALUES (103, 'Robert', 'White', 3, 'robert.white@corp.com', 60000.00, '2019-05-10', 'J', TRUE);
INSERT INTO employees (emp_id, first_name, last_name, dept_id, email, salary, hire_date, middle_name, active_status) VALUES (104, 'Emma', 'Davis', 4, 'emma.davis@corp.com', 95000.00, '2018-11-30', 'K', TRUE);
INSERT INTO employees (emp_id, first_name, last_name, dept_id, email, salary, hire_date, middle_name, active_status) VALUES (105, 'Michael', 'Clark', 5, 'michael.clark@corp.com', 72000.00, '2022-02-14', 'A', TRUE);

INSERT INTO projects (project_id, project_name, manager_id, start_date, end_date, status, progress_percentage, external_reference) VALUES (502, 'CRM Upgrade', 104, '2023-06-01', '2024-06-01', 'Planning', 10, 'REF-CRM-2023');
INSERT INTO projects (project_id, project_name, manager_id, start_date, end_date, status, progress_percentage, external_reference) VALUES (503, 'Global Branding', 105, '2023-07-01', '2023-12-01', 'Active', 45, 'REF-BRAND-01');

INSERT INTO tasks (task_id, project_id, title, assigned_to, priority, due_date, estimated_hours, actual_hours) VALUES (1002, 502, 'Requirement Gathering', 104, 2, '2023-07-01 09:00:00', 40.00, 35.50);
INSERT INTO tasks (task_id, project_id, title, assigned_to, priority, due_date, estimated_hours, actual_hours) VALUES (1003, 503, 'Logo Redesign', 102, 1, '2023-08-15 17:00:00', 80.00, 0.00);

INSERT INTO project_assignments (assignment_id, project_id, employee_id, role_description, allocation_percentage) VALUES (5002, 502, 104, 'Project Lead', 100);
INSERT INTO project_assignments (assignment_id, project_id, employee_id, role_description, allocation_percentage) VALUES (5003, 503, 105, 'Marketing Lead', 50);
INSERT INTO project_assignments (assignment_id, project_id, employee_id, role_description, allocation_percentage) VALUES (5004, 503, 102, 'Lead Designer', 100);

UPDATE employees SET salary = salary * 1.05 WHERE dept_id = 1;
UPDATE projects SET status = 'Completed' WHERE status = 'Active' AND end_date < CURRENT_DATE;
UPDATE tasks SET priority = 3 WHERE priority = 4;
UPDATE task_comments SET content = 'Archived: ' || content WHERE created_at < '2023-02-01';
UPDATE project_assignments SET allocation_percentage = 100 WHERE role_description = 'Project Lead';

ALTER TABLE employees RENAME TO staff_directory;
ALTER TABLE departments RENAME TO corporate_units;
ALTER TABLE tasks RENAME COLUMN title TO task_subject;
ALTER TABLE projects RENAME TO business_projects;
ALTER TABLE task_comments RENAME TO feedback_logs;
ALTER TABLE project_assignments RENAME TO resource_allocations;

ALTER TABLE staff_directory ADD COLUMN last_login TIMESTAMP;
ALTER TABLE corporate_units ADD COLUMN region VARCHAR(50);
ALTER TABLE business_projects ADD COLUMN project_type VARCHAR(20);
ALTER TABLE resource_allocations ADD COLUMN is_billable BOOLEAN DEFAULT TRUE;

UPDATE corporate_units SET region = 'North America' WHERE dept_name = 'Engineering';
UPDATE corporate_units SET region = 'Europe' WHERE dept_name = 'Design';
UPDATE corporate_units SET region = 'Asia' WHERE dept_name = 'HR';
UPDATE corporate_units SET region = 'North America' WHERE dept_name = 'Sales';
UPDATE corporate_units SET region = 'Global' WHERE dept_name = 'Marketing';

UPDATE business_projects SET project_type = 'Internal' WHERE project_name LIKE '%Migration%';
UPDATE business_projects SET project_type = 'External' WHERE project_name LIKE '%CRM%';
UPDATE business_projects SET project_type = 'Marketing' WHERE project_name LIKE '%Branding%';

ALTER TABLE feedback_logs ADD COLUMN severity_level INTEGER DEFAULT 1;
ALTER TABLE resource_allocations ADD COLUMN project_milestone_id INTEGER;

GRANT SELECT ON staff_directory TO manager_role;
GRANT SELECT ON corporate_units TO manager_role;
GRANT SELECT ON business_projects TO manager_role;
GRANT SELECT ON resource_allocations TO manager_role;
GRANT SELECT ON feedback_logs TO manager_role;

CREATE TABLE audit_trail (
    event_id INTEGER PRIMARY KEY,
    event_name VARCHAR(100),
    event_timestamp TIMESTAMP,
    affected_table VARCHAR(50)
);

INSERT INTO audit_trail VALUES (1, 'Initial Migration Complete', CURRENT_TIMESTAMP, 'ALL');

ALTER TABLE audit_trail ADD COLUMN user_responsible VARCHAR(50);
ALTER TABLE audit_trail ADD COLUMN transaction_id VARCHAR(50);

INSERT INTO audit_trail (event_id, event_name, event_timestamp, affected_table, user_responsible) 
VALUES (2, 'Post-Migration Cleanup', CURRENT_TIMESTAMP, 'resource_allocations', 'SystemAdmin');

ALTER TABLE staff_directory ALTER COLUMN salary TYPE NUMERIC(15, 2);
ALTER TABLE business_projects ALTER COLUMN project_name TYPE VARCHAR(150);

COMMIT;