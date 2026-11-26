DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS employee_role;
DROP ROLE IF EXISTS app_user;

CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    location VARCHAR(100),
    budget_code INTEGER,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    emp_id INTEGER PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE,
    dept_id INTEGER REFERENCES departments(dept_id),
    hire_date DATE,
    salary NUMERIC(12, 2),
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(150) NOT NULL,
    start_date DATE,
    end_date DATE,
    manager_id INTEGER REFERENCES employees(emp_id),
    priority_level INTEGER
);

CREATE TABLE project_members (
    member_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    emp_id INTEGER REFERENCES employees(emp_id),
    role_description VARCHAR(50),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_name VARCHAR(200),
    assigned_to INTEGER REFERENCES employees(emp_id),
    due_date DATE,
    status VARCHAR(20)
);

CREATE ROLE manager_role;
CREATE ROLE employee_role;
CREATE USER app_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO manager_role;
GRANT SELECT, INSERT, UPDATE ON employees TO manager_role;
GRANT SELECT, INSERT, UPDATE ON projects TO manager_role;
GRANT SELECT, INSERT, UPDATE ON project_members TO manager_role;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO manager_role;

GRANT SELECT ON departments TO employee_role;
GRANT SELECT ON employees TO employee_role;
GRANT SELECT ON projects TO employee_role;
GRANT SELECT ON project_members TO employee_role;
GRANT SELECT ON project_tasks TO employee_role;

GRANT manager_role TO app_user;

INSERT INTO departments (dept_id, dept_name, location, budget_code) VALUES (1, 'Engineering', 'Building A', 1001);
INSERT INTO departments (dept_id, dept_name, location, budget_code) VALUES (2, 'HR', 'Building B', 1002);
INSERT INTO departments (dept_id, dept_name, location, budget_code) VALUES (3, 'Finance', 'Building C', 1003);

INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, hire_date, salary) VALUES (1, 'John', 'Doe', 'john.doe@corp.com', 1, '2020-01-10', 80000);
INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, hire_date, salary) VALUES (2, 'Jane', 'Smith', 'jane.smith@corp.com', 1, '2021-05-15', 85000);
INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, hire_date, salary) VALUES (3, 'Bob', 'Johnson', 'bob.j@corp.com', 2, '2019-03-22', 60000);

INSERT INTO projects (project_id, project_name, start_date, end_date, manager_id, priority_level) VALUES (101, 'Cloud Migration', '2023-01-01', '2024-01-01', 1, 1);
INSERT INTO projects (project_id, project_name, start_date, end_date, manager_id, priority_level) VALUES (102, 'Onboarding Portal', '2023-06-01', '2023-12-31', 2, 2);

INSERT INTO project_members (member_id, project_id, emp_id, role_description) VALUES (1, 101, 1, 'Lead Architect');
INSERT INTO project_members (member_id, project_id, emp_id, role_description) VALUES (2, 101, 2, 'Developer');
INSERT INTO project_members (member_id, project_id, emp_id, role_description) VALUES (3, 102, 3, 'HR Consultant');

INSERT INTO project_tasks (task_id, project_id, task_name, assigned_to, due_date, status) VALUES (1001, 101, 'Database Schema Setup', 1, '2023-02-01', 'COMPLETED');
INSERT INTO project_tasks (task_id, project_id, task_name, assigned_to, due_date, status) VALUES (1002, 101, 'API Integration', 2, '2023-03-01', 'IN_PROGRESS');
INSERT INTO project_tasks (task_id, project_id, task_name, assigned_to, due_date, status) VALUES (1003, 102, 'Requirement Gathering', 3, '2023-07-01', 'COMPLETED');

ALTER TABLE employees ADD COLUMN seniority_level VARCHAR(20) DEFAULT 'Junior';
ALTER TABLE employees ADD COLUMN office_phone VARCHAR(20);
ALTER TABLE employees ADD COLUMN birth_date DATE;
ALTER TABLE employees ADD COLUMN emergency_contact_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN emergency_contact_phone VARCHAR(20);
ALTER TABLE departments ADD COLUMN internal_mail_stop VARCHAR(10);
ALTER TABLE departments ADD COLUMN parent_dept_id INTEGER;
ALTER TABLE projects ADD COLUMN budget_total NUMERIC(15, 2);
ALTER TABLE projects ADD COLUMN is_confidential BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN priority_rank INTEGER;
ALTER TABLE project_tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE project_tasks ADD COLUMN actual_hours INTEGER;
ALTER TABLE project_tasks ADD COLUMN blocker_comment TEXT;

UPDATE employees SET seniority_level = 'Senior' WHERE emp_id = 1;
UPDATE employees SET seniority_level = 'Mid' WHERE emp_id = 2;
UPDATE employees SET seniority_level = 'Junior' WHERE emp_id = 3;

UPDATE projects SET budget_total = 500000.00 WHERE project_id = 101;
UPDATE projects SET budget_total = 150000.00 WHERE project_id = 102;

UPDATE project_tasks SET priority_rank = 1 WHERE task_id = 1001;
UPDATE project_tasks SET priority_rank = 2 WHERE task_id = 1002;
UPDATE project_tasks SET priority_rank = 3 WHERE task_id = 1003;

UPDATE project_tasks SET estimated_hours = 40 WHERE task_id = 1001;
UPDATE project_tasks SET estimated_hours = 80 WHERE task_id = 1002;
UPDATE project_tasks SET estimated_hours = 20 WHERE task_id = 1003;

UPDATE project_tasks SET actual_hours = 35 WHERE task_id = 1001;
UPDATE project_tasks SET actual_hours = 10 WHERE task_id = 1002;
UPDATE project_tasks SET actual_hours = 20 WHERE task_id = 1003;

UPDATE employees SET office_phone = '555-0101' WHERE emp_id = 1;
UPDATE employees SET office_phone = '555-0102' WHERE emp_id = 2;
UPDATE employees SET office_phone = '555-0103' WHERE emp_id = 3;

UPDATE departments SET internal_mail_stop = 'A1' WHERE dept_id = 1;
UPDATE departments SET internal_mail_stop = 'B2' WHERE dept_id = 2;
UPDATE departments SET internal_mail_stop = 'C3' WHERE dept_id = 3;

UPDATE employees SET birth_date = '1985-05-20' WHERE emp_id = 1;
UPDATE employees SET birth_date = '1990-08-15' WHERE emp_id = 2;
UPDATE employees SET birth_date = '1995-12-01' WHERE emp_id = 3;

UPDATE employees SET emergency_contact_name = 'Alice Doe' WHERE emp_id = 1;
UPDATE employees SET emergency_contact_name = 'Bob Smith' WHERE emp_id = 2;
UPDATE employees SET emergency_contact_name = 'Charlie Johnson' WHERE emp_id = 3;

UPDATE employees SET emergency_contact_phone = '555-9999' WHERE emp_id = 1;
UPDATE employees SET emergency_contact_phone = '555-8888' WHERE emp_id = 2;
UPDATE employees SET emergency_contact_phone = '555-7777' WHERE emp_id = 3;

UPDATE project_tasks SET blocker_comment = 'None' WHERE task_id = 1001;
UPDATE project_tasks SET blocker_comment = 'Waiting for server access' WHERE task_id = 1002;
UPDATE project_tasks SET blocker_comment = 'None' WHERE task_id = 1003;

ALTER TABLE departments RENAME COLUMN budget_code TO department_code;
ALTER TABLE projects RENAME COLUMN priority_level TO project_priority;
ALTER TABLE employees RENAME COLUMN is_active TO status_active;
ALTER TABLE project_tasks RENAME COLUMN status TO task_status;
ALTER TABLE project_members RENAME COLUMN role_description TO job_title;
ALTER TABLE project_tasks RENAME COLUMN task_name TO title;
ALTER TABLE employees RENAME COLUMN hire_date TO date_of_hiring;
ALTER TABLE projects RENAME COLUMN start_date TO date_start;
ALTER TABLE projects RENAME COLUMN end_date TO date_end;
ALTER TABLE project_tasks RENAME COLUMN due_date TO date_deadline;
ALTER TABLE departments RENAME COLUMN dept_name TO name;
ALTER TABLE employees RENAME COLUMN first_name TO given_name;
ALTER TABLE employees RENAME COLUMN last_name TO family_name;
ALTER TABLE projects RENAME COLUMN project_name TO name;
ALTER TABLE project_members RENAME COLUMN assigned_at TO date_assignment;
ALTER TABLE project_tasks RENAME COLUMN estimated_hours TO time_estimate;
ALTER TABLE project_tasks RENAME COLUMN actual_hours TO time_actual;
ALTER TABLE project_tasks RENAME COLUMN blocker_comment TO notes;