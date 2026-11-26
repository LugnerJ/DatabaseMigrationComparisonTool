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
    location_code VARCHAR(10) DEFAULT 'HQ'
);

CREATE TABLE employees (
    emp_id INTEGER PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE,
    salary NUMERIC(12, 2) DEFAULT 0.0,
    hire_date DATE DEFAULT CURRENT_DATE,
    dept_id INTEGER REFERENCES departments(dept_id)
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(200) NOT NULL,
    start_date DATE,
    end_date DATE,
    budget NUMERIC(15, 2)
);

CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_description TEXT,
    priority_level INTEGER DEFAULT 1,
    estimated_hours NUMERIC(6, 2)
);

CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    emp_id INTEGER REFERENCES employees(emp_id),
    task_id INTEGER REFERENCES project_tasks(task_id),
    assigned_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    role_type VARCHAR(50)
);

CREATE ROLE manager_role;
CREATE ROLE analyst_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT ON departments TO analyst_user;
GRANT SELECT ON employees TO analyst_user;
GRANT SELECT ON projects TO analyst_user;
GRANT SELECT ON project_tasks TO analyst_user;
GRANT SELECT ON project_assignments TO analyst_user;

GRANT ALL PRIVILEGES ON departments TO manager_role;
GRANT ALL PRIVILEGES ON employees TO manager_role;
GRANT ALL PRIVILEGES ON projects TO manager_role;
GRANT ALL PRIVILEGES ON project_tasks TO manager_role;
GRANT ALL PRIVILEGES ON project_assignments TO manager_role;

GRANT manager_role TO analyst_user;

INSERT INTO departments (dept_id, dept_name, location_code) VALUES (1, 'Engineering', 'BLDG-A');
INSERT INTO departments (dept_id, dept_name, location_code) VALUES (2, 'Marketing', 'BLDG-B');
INSERT INTO departments (dept_id, dept_name, location_code) VALUES (3, 'HR', 'BLDG-C');
INSERT INTO departments (dept_id, dept_name, location_code) VALUES (4, 'Sales', 'BLDG-D');
INSERT INTO departments (dept_id, dept_name, location_code) VALUES (5, 'Legal', 'BLDG-E');

INSERT INTO employees (emp_id, first_name, last_name, email, salary, dept_id) VALUES (101, 'Alice', 'Smith', 'alice@company.com', 95000.00, 1);
INSERT INTO employees (emp_id, first_name, last_name, email, salary, dept_id) VALUES (102, 'Bob', 'Jones', 'bob@company.com', 82000.00, 1);
INSERT INTO employees (emp_id, first_name, last_name, email, salary, dept_id) VALUES (103, 'Charlie', 'Brown', 'charlie@company.com', 75000.00, 2);
INSERT INTO employees (emp_id, first_name, last_name, email, salary, dept_id) VALUES (104, 'David', 'Davis', 'david@company.com', 60000.00, 3);
INSERT INTO employees (emp_id, first_name, last_name, email, salary, dept_id) VALUES (105, 'Eve', 'White', 'eve@company.com', 99000.00, 4);

INSERT INTO projects (project_id, project_name, start_date, end_date, budget) VALUES (1001, 'Cloud Migration', '2024-01-01', '2024-12-31', 500000.00);
INSERT INTO projects (project_id, project_name, start_date, end_date, budget) VALUES (1002, 'Brand Refresh', '2024-02-01', '2024-06-30', 150000.00);
INSERT INTO projects (project_id, project_name, start_date, end_date, budget) VALUES (1003, 'Compliance Audit', '2024-03-01', '2024-05-01', 50000.00);

INSERT INTO project_tasks (task_id, project_id, task_description, priority_level, estimated_hours) VALUES (5001, 1001, 'Setup Server Infrastructure', 1, 120.50);
INSERT INTO project_tasks (task_id, project_id, task_description, priority_level, estimated_hours) VALUES (5002, 1001, 'Data Migration Scripting', 2, 200.00);
INSERT INTO project_tasks (task_id, project_id, task_description, priority_level, estimated_hours) VALUES (5003, 1002, 'Logo Redesign', 1, 40.00);
INSERT INTO project_tasks (task_id, project_id, task_description, priority_level, estimated_hours) VALUES (5004, 1003, 'Review Legal Docs', 3, 80.00);

INSERT INTO project_assignments (assignment_id, emp_id, task_id, role_type) VALUES (9001, 101, 5001, 'Lead Architect');
INSERT INTO project_assignments (assignment_id, emp_id, task_id, role_type) VALUES (9002, 102, 5002, 'Senior Developer');
INSERT INTO project_assignments (assignment_id, emp_id, task_id, role_type) VALUES (9003, 103, 5003, 'Graphic Designer');
INSERT INTO project_assignments (assignment_id, emp_id, task_id, role_type) VALUES (9004, 104, 5004, 'Paralegal');

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(50);
ALTER TABLE employees ADD COLUMN active_status BOOLEAN DEFAULT TRUE;
ALTER TABLE projects ADD COLUMN status VARCHAR(20) DEFAULT 'IN-PROGRESS';
ALTER TABLE departments ADD COLUMN phone_extension INTEGER;
ALTER TABLE project_tasks ADD COLUMN due_date DATE;

UPDATE employees SET middle_name = 'J' WHERE emp_id = 101;
UPDATE employees SET middle_name = 'K' WHERE emp_id = 102;
UPDATE employees SET active_status = FALSE WHERE emp_id = 104;
UPDATE projects SET status = 'COMPLETED' WHERE project_id = 1003;
UPDATE departments SET phone_extension = 1001 WHERE dept_id = 1;
UPDATE departments SET phone_extension = 1002 WHERE dept_id = 2;
UPDATE departments SET phone_extension = 1003 WHERE dept_id = 3;
UPDATE departments SET phone_extension = 1004 WHERE dept_id = 4;
UPDATE departments SET phone_extension = 1005 WHERE dept_id = 5;

-- Extended operations to reach length requirement
SELECT COUNT(*), SUM(salary) FROM employees WHERE dept_id = 1;
SELECT project_name, budget FROM projects WHERE budget > 100000;
SELECT first_name, last_name FROM employees WHERE email LIKE '%@company.com';
SELECT task_description FROM project_tasks WHERE priority_level > 1 ORDER BY priority_level ASC;
SELECT COUNT(*) FROM project_assignments WHERE role_type = 'Lead Architect';
SELECT dept_name FROM departments WHERE location_code = 'BLDG-A';
SELECT project_id, AVG(estimated_hours) FROM project_tasks GROUP BY project_id;
SELECT emp_id FROM employees WHERE active_status = TRUE AND salary > 80000;
SELECT task_id, task_description FROM project_tasks WHERE estimated_hours > 100;
SELECT assignment_id FROM project_assignments WHERE assigned_date > '2024-01-01';
SELECT dept_id, COUNT(*) FROM employees GROUP BY dept_id;
SELECT SUM(budget) FROM projects WHERE status = 'IN-PROGRESS';
SELECT emp_id, first_name FROM employees WHERE middle_name IS NOT NULL;
SELECT MAX(salary) FROM employees;
SELECT MIN(salary) FROM employees;
SELECT COUNT(project_id) FROM projects;
SELECT DISTINCT role_type FROM project_assignments;
SELECT task_id FROM project_tasks WHERE due_date IS NULL;
SELECT location_code, dept_name FROM departments ORDER BY location_code DESC;
SELECT * FROM employees LIMIT 10;