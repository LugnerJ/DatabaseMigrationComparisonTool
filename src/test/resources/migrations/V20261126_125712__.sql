DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS employee_role;
DROP ROLE IF EXISTS developer_user;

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
    first_name VARCHAR(50),
    last_name VARCHAR(50),
    email VARCHAR(100) UNIQUE,
    dept_id INTEGER REFERENCES departments(dept_id),
    hire_date DATE,
    salary INTEGER,
    job_title VARCHAR(50)
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(100),
    start_date DATE,
    end_date DATE,
    priority_level INTEGER,
    manager_id INTEGER REFERENCES employees(emp_id),
    status VARCHAR(20)
);

CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_description TEXT,
    assigned_to INTEGER REFERENCES employees(emp_id),
    due_date DATE,
    is_completed BOOLEAN DEFAULT FALSE
);

CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    emp_id INTEGER REFERENCES employees(emp_id),
    role_description VARCHAR(100),
    hours_allocated INTEGER,
    start_date DATE
);

CREATE ROLE manager_role;
CREATE ROLE employee_role;
CREATE USER developer_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO manager_role;
GRANT SELECT, INSERT, UPDATE ON employees TO manager_role;
GRANT SELECT, INSERT, UPDATE ON projects TO manager_role;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO manager_role;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO manager_role;

GRANT SELECT ON departments TO employee_role;
GRANT SELECT ON employees TO employee_role;
GRANT SELECT, UPDATE ON project_tasks TO employee_role;

GRANT manager_role TO developer_user;

INSERT INTO departments VALUES (1, 'Engineering', 'Building A', 500000.00, CURRENT_TIMESTAMP, TRUE);
INSERT INTO departments VALUES (2, 'Design', 'Building B', 200000.00, CURRENT_TIMESTAMP, TRUE);
INSERT INTO departments VALUES (3, 'HR', 'Building C', 100000.00, CURRENT_TIMESTAMP, TRUE);

INSERT INTO employees VALUES (1, 'John', 'Doe', 'jdoe@corp.com', 1, '2020-01-01', 90000, 'Lead Dev');
INSERT INTO employees VALUES (2, 'Jane', 'Smith', 'jsmith@corp.com', 1, '2021-02-15', 85000, 'Dev');
INSERT INTO employees VALUES (3, 'Bob', 'Brown', 'bbrown@corp.com', 2, '2022-03-10', 70000, 'Designer');

INSERT INTO projects VALUES (101, 'Cloud Migration', '2023-01-01', '2023-12-31', 1, 1, 'Active');
INSERT INTO projects VALUES (102, 'Brand Refresh', '2023-06-01', '2023-09-01', 2, 1, 'Planning');

INSERT INTO project_tasks VALUES (1001, 101, 'Setup VPC', 1, '2023-02-01', TRUE);
INSERT INTO project_tasks VALUES (1002, 101, 'Database Migration', 2, '2023-03-01', FALSE);
INSERT INTO project_tasks VALUES (1003, 102, 'Logo Design', 3, '2023-07-01', FALSE);

INSERT INTO project_assignments VALUES (501, 101, 1, 'Lead Architect', 40, '2023-01-01');
INSERT INTO project_assignments VALUES (502, 101, 2, 'Backend Dev', 40, '2023-01-01');
INSERT INTO project_assignments VALUES (503, 102, 3, 'Lead Designer', 30, '2023-06-01');

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN project_notes TEXT;
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE project_tasks ADD COLUMN priority_score INTEGER;
ALTER TABLE project_assignments ADD COLUMN is_remote BOOLEAN;

INSERT INTO departments (dept_id, dept_name, location, budget, created_at, is_active, internal_code) VALUES (4, 'Sales', 'Building D', 300000.00, CURRENT_TIMESTAMP, TRUE, 'SAL-01');
INSERT INTO departments (dept_id, dept_name, location, budget, created_at, is_active, internal_code) VALUES (5, 'Marketing', 'Building E', 250000.00, CURRENT_TIMESTAMP, TRUE, 'MAR-01');

INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, hire_date, salary, job_title, phone_number) VALUES (4, 'Alice', 'White', 'awhite@corp.com', 4, '2022-04-01', 75000, 'Account Manager', '555-0101');
INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, hire_date, salary, job_title, phone_number) VALUES (5, 'Charlie', 'Black', 'cblack@corp.com', 5, '2022-05-01', 72000, 'Social Media', '555-0102');

UPDATE projects SET project_notes = 'High priority migration task' WHERE project_id = 101;
UPDATE projects SET project_notes = 'Rebranding for Q3' WHERE project_id = 102;

UPDATE project_tasks SET priority_score = 10 WHERE task_id = 1001;
UPDATE project_tasks SET priority_score = 8 WHERE task_id = 1002;
UPDATE project_tasks SET priority_score = 5 WHERE task_id = 1003;

UPDATE project_assignments SET is_remote = TRUE WHERE assignment_id = 501;
UPDATE project_assignments SET is_remote = FALSE WHERE assignment_id = 502;
UPDATE project_assignments SET is_remote = TRUE WHERE assignment_id = 503;

ALTER TABLE employees ALTER COLUMN phone_number SET DEFAULT '000-000-0000';
ALTER TABLE projects ALTER COLUMN status SET DEFAULT 'Not Started';
ALTER TABLE departments ALTER COLUMN internal_code SET DEFAULT 'GEN-00';
ALTER TABLE project_tasks ALTER COLUMN priority_score SET DEFAULT 1;
ALTER TABLE project_assignments ALTER COLUMN is_remote SET DEFAULT FALSE;

CREATE TABLE audit_log (
    log_id SERIAL PRIMARY KEY,
    table_name VARCHAR(50),
    action_type VARCHAR(20),
    executed_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    username VARCHAR(50)
);

INSERT INTO audit_log (table_name, action_type, username) VALUES ('departments', 'INSERT', 'admin');
INSERT INTO audit_log (table_name, action_type, username) VALUES ('employees', 'INSERT', 'admin');
INSERT INTO audit_log (table_name, action_type, username) VALUES ('projects', 'INSERT', 'admin');
INSERT INTO audit_log (table_name, action_type, username) VALUES ('project_tasks', 'INSERT', 'admin');
INSERT INTO audit_log (table_name, action_type, username) VALUES ('project_assignments', 'INSERT', 'admin');

ALTER TABLE audit_log ADD COLUMN comment VARCHAR(255);
UPDATE audit_log SET comment = 'Initialization of database schema' WHERE log_id = 1;
UPDATE audit_log SET comment = 'Adding initial workforce' WHERE log_id = 2;
UPDATE audit_log SET comment = 'Adding strategic projects' WHERE log_id = 3;
UPDATE audit_log SET comment = 'Defining project tasks' WHERE log_id = 4;
UPDATE audit_log SET comment = 'Assigning staff to projects' WHERE log_id = 5;

REVOKE ALL PRIVILEGES ON ALL TABLES IN SCHEMA public FROM developer_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO manager_role;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO employee_role;
GRANT manager_role TO developer_user;