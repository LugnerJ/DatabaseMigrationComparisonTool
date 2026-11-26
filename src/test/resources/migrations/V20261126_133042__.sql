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
    location_code VARCHAR(10)
);

CREATE TABLE employees (
    emp_id INTEGER PRIMARY KEY,
    first_name VARCHAR(50),
    last_name VARCHAR(50),
    dept_id INTEGER REFERENCES departments(dept_id),
    hire_date DATE DEFAULT CURRENT_DATE,
    salary NUMERIC(12, 2)
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(100),
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE
);

CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_description TEXT,
    priority_level INTEGER
);

CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    emp_id INTEGER REFERENCES employees(emp_id),
    project_id INTEGER REFERENCES projects(project_id),
    role_name VARCHAR(50)
);

CREATE ROLE manager_role;
CREATE USER analyst_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT ON departments TO analyst_user;
GRANT SELECT ON employees TO analyst_user;
GRANT SELECT ON projects TO analyst_user;
GRANT SELECT ON project_tasks TO analyst_user;
GRANT SELECT ON project_assignments TO analyst_user;

GRANT SELECT, INSERT, UPDATE ON projects TO manager_role;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO manager_role;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO manager_role;

INSERT INTO departments VALUES (1, 'Engineering', 'US-NY');
INSERT INTO departments VALUES (2, 'Marketing', 'US-CA');
INSERT INTO departments VALUES (3, 'Finance', 'UK-LON');
INSERT INTO departments VALUES (4, 'Human Resources', 'DE-BER');
INSERT INTO departments VALUES (5, 'Operations', 'FR-PAR');

INSERT INTO employees VALUES (101, 'Alice', 'Smith', 1, '2020-01-15', 85000.00);
INSERT INTO employees VALUES (102, 'Bob', 'Jones', 1, '2021-03-22', 72000.00);
INSERT INTO employees VALUES (103, 'Charlie', 'Brown', 2, '2019-11-05', 65000.00);
INSERT INTO employees VALUES (104, 'Diana', 'Prince', 3, '2022-07-19', 95000.00);
INSERT INTO employees VALUES (105, 'Edward', 'Norton', 5, '2023-02-10', 58000.00);

INSERT INTO projects VALUES (1001, 'Cloud Migration', 500000.00, '2024-01-01', '2024-12-31');
INSERT INTO projects VALUES (1002, 'Market Analysis', 150000.00, '2024-02-01', '2024-06-30');
INSERT INTO projects VALUES (1003, 'Audit Automation', 300000.00, '2024-03-15', '2025-03-14');

INSERT INTO project_tasks VALUES (1, 1001, 'Refactor Database', 1);
INSERT INTO project_tasks VALUES (2, 1001, 'Deploy Kubernetes', 1);
INSERT INTO project_tasks VALUES (3, 1002, 'Competitive Research', 2);
INSERT INTO project_tasks VALUES (4, 1003, 'Implement Python Script', 3);

INSERT INTO project_assignments VALUES (1, 101, 1001, 'Lead Developer');
INSERT INTO project_assignments VALUES (2, 102, 1001, 'Systems Analyst');
INSERT INTO project_assignments VALUES (3, 103, 1002, 'Marketing Researcher');
INSERT INTO project_assignments VALUES (4, 104, 1003, 'Financial Auditor');

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN email_address VARCHAR(100);
ALTER TABLE projects ADD COLUMN status_code VARCHAR(15);
ALTER TABLE projects ADD COLUMN owner_id INTEGER;
ALTER TABLE departments ADD COLUMN budget_center_code VARCHAR(20);

UPDATE employees SET phone_number = '555-0101' WHERE emp_id = 101;
UPDATE employees SET phone_number = '555-0102' WHERE emp_id = 102;
UPDATE employees SET phone_number = '555-0103' WHERE emp_id = 103;
UPDATE employees SET phone_number = '555-0104' WHERE emp_id = 104;
UPDATE employees SET phone_number = '555-0105' WHERE emp_id = 105;

UPDATE projects SET status_code = 'ACTIVE' WHERE project_id = 1001;
UPDATE projects SET status_code = 'PLANNING' WHERE project_id = 1002;
UPDATE projects SET status_code = 'ON_HOLD' WHERE project_id = 1003;

INSERT INTO departments VALUES (6, 'Sales', 'US-TX', 'SLS-01');
INSERT INTO departments VALUES (7, 'R&D', 'JP-TOK', 'RD-01');

INSERT INTO employees VALUES (106, 'Frank', 'Castle', 6, '2023-05-20', 70000.00, '555-0999', 'frank@corp.com');
INSERT INTO employees VALUES (107, 'Grace', 'Hopper', 7, '2015-08-12', 120000.00, '555-0888', 'grace@corp.com');

INSERT INTO projects VALUES (1004, 'AI Research', 1000000.00, '2024-05-01', '2026-05-01', 'PROPOSED', 107);
INSERT INTO project_tasks VALUES (5, 1004, 'Neural Network Setup', 1);
INSERT INTO project_tasks VALUES (6, 1004, 'Data Cleaning', 2);

INSERT INTO project_assignments VALUES (5, 106, 1004, 'Sales Liaison');
INSERT INTO project_assignments VALUES (6, 107, 1004, 'Project Lead');

UPDATE departments SET dept_name = 'Cloud Engineering' WHERE dept_id = 1;
UPDATE employees SET salary = salary * 1.05 WHERE dept_id = 1;

INSERT INTO departments VALUES (8, 'Support', 'IN-BLR', 'SUP-01');
INSERT INTO employees VALUES (108, 'Hank', 'Pym', 8, '2024-01-01', 55000.00, '555-0777', 'hank@corp.com');
INSERT INTO projects VALUES (1005, 'User Feedback', 50000.00, '2024-06-01', '2024-12-01', 'ACTIVE', 108);
INSERT INTO project_tasks VALUES (7, 1005, 'Categorize Tickets', 3);
INSERT INTO project_assignments VALUES (7, 108, 1005, 'Support Analyst');