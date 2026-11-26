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
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    emp_id INTEGER PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE,
    dept_id INTEGER REFERENCES departments(dept_id),
    hire_date DATE DEFAULT CURRENT_DATE,
    salary NUMERIC(12, 2)
);

CREATE TABLE projects (
    proj_id INTEGER PRIMARY KEY,
    proj_name VARCHAR(100) NOT NULL,
    start_date DATE,
    end_date DATE,
    manager_id INTEGER REFERENCES employees(emp_id)
);

CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    proj_id INTEGER REFERENCES projects(proj_id),
    task_description TEXT,
    priority_level INTEGER,
    status VARCHAR(20)
);

CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    emp_id INTEGER REFERENCES employees(emp_id),
    task_id INTEGER REFERENCES project_tasks(task_id),
    hours_allocated NUMERIC(5, 2),
    assigned_date DATE DEFAULT CURRENT_DATE
);

CREATE ROLE manager_role;
CREATE ROLE analyst_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO manager_role;
GRANT SELECT, INSERT, UPDATE ON employees TO manager_role;
GRANT SELECT, INSERT, UPDATE ON projects TO manager_role;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO manager_role;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO manager_role;

GRANT SELECT ON departments TO analyst_user;
GRANT SELECT ON employees TO analyst_user;
GRANT SELECT ON projects TO analyst_user;
GRANT SELECT ON project_tasks TO analyst_user;

INSERT INTO departments (dept_id, dept_name, location, budget) VALUES (1, 'Engineering', 'New York', 500000.00);
INSERT INTO departments (dept_id, dept_name, location, budget) VALUES (2, 'Marketing', 'San Francisco', 250000.00);
INSERT INTO departments (dept_id, dept_name, location, budget) VALUES (3, 'HR', 'Chicago', 150000.00);
INSERT INTO departments (dept_id, dept_name, location, budget) VALUES (4, 'Sales', 'Austin', 300000.00);
INSERT INTO departments (dept_id, dept_name, location, budget) VALUES (5, 'Legal', 'Washington', 200000.00);

INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, salary) VALUES (101, 'John', 'Doe', 'john.doe@company.com', 1, 95000.00);
INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, salary) VALUES (102, 'Jane', 'Smith', 'jane.smith@company.com', 1, 98000.00);
INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, salary) VALUES (103, 'Alice', 'Johnson', 'alice.j@company.com', 2, 75000.00);
INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, salary) VALUES (104, 'Bob', 'Brown', 'bob.b@company.com', 2, 72000.00);
INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, salary) VALUES (105, 'Charlie', 'Davis', 'charlie.d@company.com', 3, 65000.00);

INSERT INTO projects (proj_id, proj_name, start_date, end_date, manager_id) VALUES (1, 'Cloud Migration', '2023-01-01', '2023-12-31', 101);
INSERT INTO projects (proj_id, proj_name, start_date, end_date, manager_id) VALUES (2, 'Brand Overhaul', '2023-06-01', '2024-01-01', 103);
INSERT INTO projects (proj_id, proj_name, start_date, end_date, manager_id) VALUES (3, 'Recruitment Drive', '2023-02-01', '2023-08-01', 105);

INSERT INTO project_tasks (task_id, proj_id, task_description, priority_level, status) VALUES (1, 1, 'Setup Database Servers', 1, 'Completed');
INSERT INTO project_tasks (task_id, proj_id, task_description, priority_level, status) VALUES (2, 1, 'Configure Networking', 2, 'In Progress');
INSERT INTO project_tasks (task_id, proj_id, task_description, priority_level, status) VALUES (3, 2, 'Design New Logo', 1, 'Pending');
INSERT INTO project_tasks (task_id, proj_id, task_description, priority_level, status) VALUES (4, 3, 'Screen Candidates', 2, 'In Progress');

INSERT INTO project_assignments (assignment_id, emp_id, task_id, hours_allocated) VALUES (1, 101, 1, 40.00);
INSERT INTO project_assignments (assignment_id, emp_id, task_id, hours_allocated) VALUES (2, 102, 1, 35.00);
INSERT INTO project_assignments (assignment_id, emp_id, task_id, hours_allocated) VALUES (3, 102, 2, 20.00);
INSERT INTO project_assignments (assignment_id, emp_id, task_id, hours_allocated) VALUES (4, 103, 3, 50.00);
INSERT INTO project_assignments (assignment_id, emp_id, task_id, hours_allocated) VALUES (5, 104, 3, 45.00);

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN project_status VARCHAR(20);
ALTER TABLE departments ADD COLUMN internal_code CHAR(5);
ALTER TABLE employees ALTER COLUMN salary SET DEFAULT 50000.00;
ALTER TABLE projects ALTER COLUMN project_status SET DEFAULT 'Planning';

UPDATE employees SET phone_number = '555-0101' WHERE emp_id = 101;
UPDATE employees SET phone_number = '555-0102' WHERE emp_id = 102;
UPDATE employees SET phone_number = '555-0103' WHERE emp_id = 103;
UPDATE employees SET phone_number = '555-0104' WHERE emp_id = 104;
UPDATE employees SET phone_number = '555-0105' WHERE emp_id = 105;

UPDATE projects SET project_status = 'Active' WHERE proj_id = 1;
UPDATE projects SET project_status = 'Initiated' WHERE proj_id = 2;
UPDATE projects SET project_status = 'Ongoing' WHERE proj_id = 3;

UPDATE departments SET internal_code = 'ENG01' WHERE dept_id = 1;
UPDATE departments SET internal_code = 'MKT01' WHERE dept_id = 2;
UPDATE departments SET internal_code = 'HR001' WHERE dept_id = 3;
UPDATE departments SET internal_code = 'SLS01' WHERE dept_id = 4;
UPDATE departments SET internal_code = 'LGL01' WHERE dept_id = 5;

ALTER TABLE employees ADD COLUMN address TEXT;
ALTER TABLE projects ADD COLUMN description TEXT;
ALTER TABLE project_tasks ADD COLUMN due_date DATE;
ALTER TABLE departments ADD COLUMN active BOOLEAN DEFAULT TRUE;
ALTER TABLE project_assignments ADD COLUMN note TEXT;

UPDATE employees SET address = '123 Maple St' WHERE emp_id = 101;
UPDATE employees SET address = '456 Oak St' WHERE emp_id = 102;
UPDATE employees SET address = '789 Pine St' WHERE emp_id = 103;
UPDATE employees SET address = '101 Elm St' WHERE emp_id = 104;
UPDATE employees SET address = '202 Cedar St' WHERE emp_id = 105;

UPDATE projects SET description = 'Migrating local infra to cloud' WHERE proj_id = 1;
UPDATE projects SET description = 'Full redesign of brand identity' WHERE proj_id = 2;
UPDATE projects SET description = 'Hiring developers for Q3' WHERE proj_id = 3;

UPDATE project_tasks SET due_date = '2023-12-01' WHERE task_id = 1;
UPDATE project_tasks SET due_date = '2023-12-15' WHERE task_id = 2;
UPDATE project_tasks SET due_date = '2024-01-15' WHERE task_id = 3;
UPDATE project_tasks SET due_date = '2023-09-01' WHERE task_id = 4;

ALTER TABLE employees ADD COLUMN marital_status VARCHAR(15);
ALTER TABLE departments ADD COLUMN cost_center INTEGER;
ALTER TABLE projects ADD COLUMN client_name VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN estimated_hours NUMERIC(6, 2);
ALTER TABLE project_assignments ADD COLUMN billable BOOLEAN DEFAULT TRUE;

UPDATE departments SET cost_center = 1001 WHERE dept_id = 1;
UPDATE departments SET cost_center = 2001 WHERE dept_id = 2;
UPDATE departments SET cost_center = 3001 WHERE dept_id = 3;
UPDATE departments SET cost_center = 4001 WHERE dept_id = 4;
UPDATE departments SET cost_center = 5001 WHERE dept_id = 5;

UPDATE projects SET client_name = 'Internal' WHERE proj_id = 1;
UPDATE projects SET client_name = 'Public Relations Firm' WHERE proj_id = 2;
UPDATE projects SET client_name = 'HR Department' WHERE proj_id = 3;

UPDATE project_tasks SET estimated_hours = 120.00 WHERE task_id = 1;
UPDATE project_tasks SET estimated_hours = 80.00 WHERE task_id = 2;
UPDATE project_tasks SET estimated_hours = 200.00 WHERE task_id = 3;
UPDATE project_tasks SET estimated_hours = 150.00 WHERE task_id = 4;

ALTER TABLE employees ADD COLUMN supervisor_id INTEGER;
ALTER TABLE projects ADD COLUMN budget_limit NUMERIC(15, 2);
ALTER TABLE project_tasks ADD COLUMN creator_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN is_primary BOOLEAN;
ALTER TABLE departments ADD COLUMN manager_email VARCHAR(100);

UPDATE employees SET supervisor_id = 101 WHERE emp_id = 102;
UPDATE employees SET supervisor_id = 101 WHERE emp_id = 104;
UPDATE employees SET supervisor_id = 103 WHERE emp_id = 105;

UPDATE projects SET budget_limit = 50000.00 WHERE proj_id = 1;
UPDATE projects SET budget_limit = 25000.00 WHERE proj_id = 2;
UPDATE projects SET budget_limit = 10000.00 WHERE proj_id = 3;

UPDATE project_tasks SET creator_id = 101 WHERE task_id = 1;
UPDATE project_tasks SET creator_id = 101 WHERE task_id = 2;
UPDATE project_tasks SET creator_id = 103 WHERE task_id = 3;
UPDATE project_tasks SET creator_id = 105 WHERE task_id = 4;

UPDATE project_assignments SET is_primary = TRUE WHERE assignment_id = 1;
UPDATE project_assignments SET is_primary = FALSE WHERE assignment_id = 2;
UPDATE project_assignments SET is_primary = TRUE WHERE assignment_id = 3;
UPDATE project_assignments SET is_primary = TRUE WHERE assignment_id = 4;
UPDATE project_assignments SET is_primary = TRUE WHERE assignment_id = 5;

UPDATE departments SET manager_email = 'eng.mgr@company.com' WHERE dept_id = 1;
UPDATE departments SET manager_email = 'mkt.mgr@company.com' WHERE dept_id = 2;
UPDATE departments SET manager_email = 'hr.mgr@company.com' WHERE dept_id = 3;
UPDATE departments SET manager_email = 'sales.mgr@company.com' WHERE dept_id = 4;
UPDATE departments SET manager_email = 'legal.mgr@company.com' WHERE dept_id = 5;