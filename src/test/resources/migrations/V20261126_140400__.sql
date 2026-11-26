DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS project_manager_user;
DROP USER IF EXISTS data_analyst_user;

CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    location VARCHAR(100),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    emp_id INTEGER PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    hire_date DATE NOT NULL,
    salary NUMERIC(12, 2),
    dept_id INTEGER REFERENCES departments(dept_id),
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(200) NOT NULL,
    start_date DATE,
    end_date DATE,
    budget NUMERIC(15, 2),
    dept_id INTEGER REFERENCES departments(dept_id)
);

CREATE TABLE project_members (
    member_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    emp_id INTEGER REFERENCES employees(emp_id),
    role VARCHAR(50),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_name VARCHAR(255) NOT NULL,
    status VARCHAR(50),
    priority INTEGER,
    assigned_to INTEGER REFERENCES employees(emp_id),
    due_date DATE
);

CREATE USER project_manager_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER data_analyst_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON departments TO project_manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO project_manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO project_manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_members TO project_manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO project_manager_user;

GRANT SELECT ON departments TO data_analyst_user;
GRANT SELECT ON employees TO data_analyst_user;
GRANT SELECT ON projects TO data_analyst_user;
GRANT SELECT ON project_members TO data_analyst_user;
GRANT SELECT ON project_tasks TO data_analyst_user;

INSERT INTO departments (dept_id, dept_name, location, budget) VALUES (1, 'Engineering', 'New York', 500000.00);
INSERT INTO departments (dept_id, dept_name, location, budget) VALUES (2, 'Marketing', 'San Francisco', 250000.00);

INSERT INTO employees (emp_id, first_name, last_name, email, hire_date, salary, dept_id) VALUES (101, 'Alice', 'Smith', 'alice.smith@company.com', '2020-01-15', 85000.00, 1);
INSERT INTO employees (emp_id, first_name, last_name, email, hire_date, salary, dept_id) VALUES (102, 'Bob', 'Jones', 'bob.jones@company.com', '2021-03-22', 72000.00, 1);
INSERT INTO employees (emp_id, first_name, last_name, email, hire_date, salary, dept_id) VALUES (103, 'Charlie', 'Brown', 'charlie.brown@company.com', '2019-11-05', 95000.00, 2);

INSERT INTO projects (project_id, project_name, start_date, end_date, budget, dept_id) VALUES (501, 'Cloud Migration', '2023-01-01', '2023-12-31', 100000.00, 1);
INSERT INTO projects (project_id, project_name, start_date, end_date, budget, dept_id) VALUES (502, 'Market Analysis', '2023-06-01', '2024-06-01', 50000.00, 2);

INSERT INTO project_members (member_id, project_id, emp_id, role) VALUES (1001, 501, 101, 'Lead');
INSERT INTO project_members (member_id, project_id, emp_id, role) VALUES (1002, 501, 102, 'Developer');
INSERT INTO project_members (member_id, project_id, emp_id, role) VALUES (1003, 502, 103, 'Analyst');

INSERT INTO project_tasks (task_id, project_id, task_name, status, priority, assigned_to, due_date) VALUES (1, 501, 'Setup AWS environment', 'Completed', 1, 101, '2023-02-01');
INSERT INTO project_tasks (task_id, project_id, task_name, status, priority, assigned_to, due_date) VALUES (2, 501, 'Migrate DB', 'In Progress', 1, 102, '2023-05-01');
INSERT INTO project_tasks (task_id, project_id, task_name, status, priority, assigned_to, due_date) VALUES (3, 502, 'Data Cleaning', 'Pending', 2, 103, '2023-07-01');

INSERT INTO project_tasks (task_id, project_id, task_name, status, priority, assigned_to, due_date) VALUES (4, 501, 'Security Review', 'Pending', 3, 101, '2023-06-01');
INSERT INTO project_tasks (task_id, project_id, task_name, status, priority, assigned_to, due_date) VALUES (5, 502, 'Report Generation', 'Pending', 2, 103, '2023-08-01');

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN office_room VARCHAR(10);
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE projects ADD COLUMN status VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN description TEXT;

UPDATE employees SET phone_number = '555-0101' WHERE emp_id = 101;
UPDATE employees SET phone_number = '555-0102' WHERE emp_id = 102;
UPDATE employees SET phone_number = '555-0103' WHERE emp_id = 103;

UPDATE departments SET internal_code = 'ENG-01' WHERE dept_id = 1;
UPDATE departments SET internal_code = 'MKT-01' WHERE dept_id = 2;

UPDATE projects SET status = 'Active' WHERE project_id = 501;
UPDATE projects SET status = 'Planning' WHERE project_id = 502;

UPDATE project_tasks SET description = 'Configure S3 and EC2 instances' WHERE task_id = 1;
UPDATE project_tasks SET description = 'Dump and restore database' WHERE task_id = 2;
UPDATE project_tasks SET description = 'Remove duplicate entries' WHERE task_id = 3;
UPDATE project_tasks SET description = 'Conduct audit for compliance' WHERE task_id = 4;
UPDATE project_tasks SET description = 'Create dashboard for stakeholders' WHERE task_id = 5;

ALTER TABLE employees RENAME COLUMN salary TO base_salary;
ALTER TABLE projects RENAME COLUMN project_name TO title;
ALTER TABLE project_tasks RENAME COLUMN task_name TO task_title;

CREATE TABLE audit_log (
    log_id SERIAL PRIMARY KEY,
    action_type VARCHAR(50),
    table_name VARCHAR(50),
    performed_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

INSERT INTO audit_log (action_type, table_name) VALUES ('INSERT', 'departments');
INSERT INTO audit_log (action_type, table_name) VALUES ('INSERT', 'employees');
INSERT INTO audit_log (action_type, table_name) VALUES ('INSERT', 'projects');
INSERT INTO audit_log (action_type, table_name) VALUES ('INSERT', 'project_tasks');
INSERT INTO audit_log (action_type, table_name) VALUES ('UPDATE', 'employees');
INSERT INTO audit_log (action_type, table_name) VALUES ('UPDATE', 'departments');
INSERT INTO audit_log (action_type, table_name) VALUES ('UPDATE', 'projects');
INSERT INTO audit_log (action_type, table_name) VALUES ('UPDATE', 'project_tasks');