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
    first_name VARCHAR(50),
    last_name VARCHAR(50),
    email VARCHAR(100) UNIQUE,
    dept_id INTEGER REFERENCES departments(dept_id),
    hire_date DATE,
    salary INTEGER
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(200),
    start_date DATE,
    end_date DATE,
    priority VARCHAR(20)
);

CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_name VARCHAR(200),
    status VARCHAR(50),
    estimated_hours INTEGER
);

CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    emp_id INTEGER REFERENCES employees(emp_id),
    project_id INTEGER REFERENCES projects(project_id),
    role_assigned VARCHAR(100),
    assigned_date DATE
);

CREATE ROLE manager_role;
CREATE ROLE analyst_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT ON departments TO analyst_user;
GRANT SELECT ON employees TO analyst_user;
GRANT SELECT ON projects TO analyst_user;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO manager_role;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO manager_role;

INSERT INTO departments (dept_id, dept_name, location, budget) VALUES (1, 'Engineering', 'New York', 5000000);
INSERT INTO departments (dept_id, dept_name, location, budget) VALUES (2, 'Sales', 'San Francisco', 2000000);
INSERT INTO departments (dept_id, dept_name, location, budget) VALUES (3, 'HR', 'Chicago', 1000000);
INSERT INTO departments (dept_id, dept_name, location, budget) VALUES (4, 'Marketing', 'Austin', 1500000);
INSERT INTO departments (dept_id, dept_name, location, budget) VALUES (5, 'Operations', 'Seattle', 3000000);

INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, hire_date, salary) VALUES (101, 'Alice', 'Smith', 'alice@example.com', 1, '2020-01-15', 95000);
INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, hire_date, salary) VALUES (102, 'Bob', 'Jones', 'bob@example.com', 1, '2021-03-22', 88000);
INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, hire_date, salary) VALUES (103, 'Charlie', 'Brown', 'charlie@example.com', 2, '2019-11-01', 75000);
INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, hire_date, salary) VALUES (104, 'Diana', 'Prince', 'diana@example.com', 3, '2022-06-10', 65000);
INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, hire_date, salary) VALUES (105, 'Eve', 'Adams', 'eve@example.com', 4, '2023-02-14', 70000);

INSERT INTO projects (project_id, project_name, start_date, end_date, priority) VALUES (1, 'Database Migration', '2023-01-01', '2023-12-31', 'High');
INSERT INTO projects (project_id, project_name, start_date, end_date, priority) VALUES (2, 'Cloud Integration', '2023-06-01', '2024-06-01', 'Medium');
INSERT INTO projects (project_id, project_name, start_date, end_date, priority) VALUES (3, 'Security Audit', '2023-09-01', '2023-11-01', 'Critical');
INSERT INTO projects (project_id, project_name, start_date, end_date, priority) VALUES (4, 'UI Redesign', '2024-01-01', '2024-06-01', 'Low');
INSERT INTO projects (project_id, project_name, start_date, end_date, priority) VALUES (5, 'Legacy Refactoring', '2024-02-01', '2024-08-01', 'Medium');

INSERT INTO project_tasks (task_id, project_id, task_name, status, estimated_hours) VALUES (1, 1, 'Schema Design', 'Completed', 40);
INSERT INTO project_tasks (task_id, project_id, task_name, status, estimated_hours) VALUES (2, 1, 'Data Import', 'In Progress', 80);
INSERT INTO project_tasks (task_id, project_id, task_name, status, estimated_hours) VALUES (3, 2, 'Vendor API Setup', 'Pending', 120);
INSERT INTO project_tasks (task_id, project_id, task_name, status, estimated_hours) VALUES (4, 3, 'Firewall Review', 'In Progress', 20);
INSERT INTO project_tasks (task_id, project_id, task_name, status, estimated_hours) VALUES (5, 5, 'Clean Codebase', 'Pending', 200);

INSERT INTO project_assignments (assignment_id, emp_id, project_id, role_assigned, assigned_date) VALUES (1, 101, 1, 'Lead Engineer', '2023-01-05');
INSERT INTO project_assignments (assignment_id, emp_id, project_id, role_assigned, assigned_date) VALUES (2, 102, 1, 'Developer', '2023-01-05');
INSERT INTO project_assignments (assignment_id, emp_id, project_id, role_assigned, assigned_date) VALUES (3, 101, 3, 'Security Consultant', '2023-09-05');
INSERT INTO project_assignments (assignment_id, emp_id, project_id, role_assigned, assigned_date) VALUES (4, 103, 2, 'Analyst', '2023-06-15');
INSERT INTO project_assignments (assignment_id, emp_id, project_id, role_assigned, assigned_date) VALUES (5, 105, 4, 'Marketing Lead', '2024-01-10');

ALTER TABLE employees ADD COLUMN active_status BOOLEAN DEFAULT TRUE;
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE projects ADD COLUMN client_name VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN priority_level INTEGER;

UPDATE employees SET phone_number = '555-0101' WHERE emp_id = 101;
UPDATE employees SET phone_number = '555-0102' WHERE emp_id = 102;
UPDATE employees SET phone_number = '555-0103' WHERE emp_id = 103;
UPDATE employees SET phone_number = '555-0104' WHERE emp_id = 104;
UPDATE employees SET phone_number = '555-0105' WHERE emp_id = 105;

UPDATE departments SET internal_code = 'ENG-01' WHERE dept_id = 1;
UPDATE departments SET internal_code = 'SAL-01' WHERE dept_id = 2;
UPDATE departments SET internal_code = 'HR-01' WHERE dept_id = 3;
UPDATE departments SET internal_code = 'MKT-01' WHERE dept_id = 4;
UPDATE departments SET internal_code = 'OPS-01' WHERE dept_id = 5;

UPDATE projects SET client_name = 'Global Corp' WHERE project_id = 1;
UPDATE projects SET client_name = 'Tech Solutions' WHERE project_id = 2;
UPDATE projects SET client_name = 'Financial Group' WHERE project_id = 3;
UPDATE projects SET client_name = 'Retailers Inc' WHERE project_id = 4;
UPDATE projects SET client_name = 'Logistics Co' WHERE project_id = 5;

UPDATE project_tasks SET priority_level = 1 WHERE task_id = 1;
UPDATE project_tasks SET priority_level = 2 WHERE task_id = 2;
UPDATE project_tasks SET priority_level = 3 WHERE task_id = 3;
UPDATE project_tasks SET priority_level = 1 WHERE task_id = 4;
UPDATE project_tasks SET priority_level = 2 WHERE task_id = 5;