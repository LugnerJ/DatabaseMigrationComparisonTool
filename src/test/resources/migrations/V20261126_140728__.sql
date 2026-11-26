DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS developer_role;
DROP ROLE IF EXISTS admin_user;

CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    location_code VARCHAR(10)
);

CREATE TABLE employees (
    emp_id INTEGER PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE,
    hire_date DATE DEFAULT CURRENT_DATE,
    dept_id INTEGER REFERENCES departments(dept_id)
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(100) NOT NULL,
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE
);

CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    emp_id INTEGER REFERENCES employees(emp_id),
    project_id INTEGER REFERENCES projects(project_id),
    role_description TEXT
);

CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_name VARCHAR(200),
    priority INTEGER,
    status VARCHAR(20),
    assigned_to INTEGER REFERENCES employees(emp_id)
);

CREATE ROLE developer_role;
CREATE USER admin_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO developer_role;
GRANT SELECT, INSERT, UPDATE ON employees TO developer_role;
GRANT SELECT, INSERT, UPDATE ON projects TO developer_role;
GRANT SELECT, INSERT, UPDATE ON project_members TO developer_role;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO developer_role;

GRANT developer_role TO admin_user;

INSERT INTO departments VALUES (1, 'Engineering', 'US-NY');
INSERT INTO departments VALUES (2, 'Design', 'US-CA');

INSERT INTO employees VALUES (101, 'Alice', 'Smith', 'alice@company.com', '2020-01-15', 1);
INSERT INTO employees VALUES (102, 'Bob', 'Jones', 'bob@company.com', '2021-03-22', 1);
INSERT INTO employees VALUES (103, 'Charlie', 'Brown', 'charlie@company.com', '2019-11-05', 2);

INSERT INTO projects VALUES (1, 'Alpha Migration', 50000.00, '2023-01-01', '2023-12-31');
INSERT INTO projects VALUES (2, 'Beta Platform', 75000.00, '2023-06-01', '2024-06-01');

INSERT INTO project_members (emp_id, project_id, role_description) VALUES (101, 1, 'Lead Architect');
INSERT INTO project_members (emp_id, project_id, role_description) VALUES (102, 1, 'Backend Dev');
INSERT INTO project_members (emp_id, project_id, role_description) VALUES (103, 2, 'UI Designer');

INSERT INTO project_tasks VALUES (1001, 1, 'Database Schema Design', 1, 'Completed', 101);
INSERT INTO project_tasks VALUES (1002, 1, 'API Integration', 2, 'In Progress', 102);
INSERT INTO project_tasks VALUES (1003, 2, 'Wireframe Mockups', 1, 'Pending', 103);

ALTER TABLE employees ADD COLUMN active BOOLEAN DEFAULT TRUE;
ALTER TABLE projects ADD COLUMN is_archived BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN manager_id INTEGER;

INSERT INTO departments VALUES (3, 'HR', 'US-TX', 102);
INSERT INTO departments VALUES (4, 'Sales', 'US-FL', 101);
INSERT INTO departments VALUES (5, 'Legal', 'US-NY', 103);

INSERT INTO employees VALUES (201, 'Dave', 'Wilson', 'dave@company.com', '2022-05-10', 3);
INSERT INTO employees VALUES (202, 'Eve', 'Davis', 'eve@company.com', '2022-06-15', 4);
INSERT INTO employees VALUES (203, 'Frank', 'Miller', 'frank@company.com', '2022-07-20', 5);

INSERT INTO projects VALUES (3, 'Internal Audit', 10000.00, '2023-09-01', '2023-12-01');
INSERT INTO projects VALUES (4, 'Q4 Sales Drive', 20000.00, '2023-10-01', '2023-12-31');
INSERT INTO projects VALUES (5, 'Legal Compliance', 15000.00, '2023-11-01', '2024-01-31');

INSERT INTO project_members (emp_id, project_id, role_description) VALUES (201, 3, 'Auditor');
INSERT INTO project_members (emp_id, project_id, role_description) VALUES (202, 4, 'Sales Lead');
INSERT INTO project_members (emp_id, project_id, role_description) VALUES (203, 5, 'Legal Advisor');

INSERT INTO project_tasks VALUES (2001, 3, 'Audit Report', 1, 'Pending', 201);
INSERT INTO project_tasks VALUES (2002, 4, 'Lead Generation', 2, 'In Progress', 202);
INSERT INTO project_tasks VALUES (2003, 5, 'Document Review', 3, 'Pending', 203);

ALTER TABLE project_tasks ADD COLUMN due_date DATE;
ALTER TABLE projects ADD COLUMN priority_level INTEGER;
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);

UPDATE project_tasks SET due_date = '2023-12-31' WHERE task_id < 2000;
UPDATE project_tasks SET due_date = '2024-01-15' WHERE task_id >= 2000;

UPDATE projects SET priority_level = 1 WHERE budget > 50000;
UPDATE projects SET priority_level = 2 WHERE budget <= 50000;

ALTER TABLE departments ADD COLUMN budget_allocation NUMERIC(15, 2);

UPDATE departments SET budget_allocation = 500000.00 WHERE dept_id = 1;
UPDATE departments SET budget_allocation = 250000.00 WHERE dept_id = 2;
UPDATE departments SET budget_allocation = 150000.00 WHERE dept_id = 3;
UPDATE departments SET budget_allocation = 300000.00 WHERE dept_id = 4;
UPDATE departments SET budget_allocation = 100000.00 WHERE dept_id = 5;

ALTER TABLE employees ADD COLUMN salary_grade INTEGER;

UPDATE employees SET salary_grade = 5 WHERE emp_id < 200;
UPDATE employees SET salary_grade = 4 WHERE emp_id >= 200;

ALTER TABLE project_members ADD COLUMN hours_allocated INTEGER;

UPDATE project_members SET hours_allocated = 40 WHERE member_id = 1;
UPDATE project_members SET hours_allocated = 30 WHERE member_id = 2;
UPDATE project_members SET hours_allocated = 20 WHERE member_id = 3;
UPDATE project_members SET hours_allocated = 25 WHERE member_id = 4;
UPDATE project_members SET hours_allocated = 35 WHERE member_id = 5;
UPDATE project_members SET hours_allocated = 15 WHERE member_id = 6;

ALTER TABLE projects ADD COLUMN owner_id INTEGER;
UPDATE projects SET owner_id = 101 WHERE project_id = 1;
UPDATE projects SET owner_id = 102 WHERE project_id = 2;
UPDATE projects SET owner_id = 201 WHERE project_id = 3;
UPDATE projects SET owner_id = 202 WHERE project_id = 4;
UPDATE projects SET owner_id = 203 WHERE project_id = 5;