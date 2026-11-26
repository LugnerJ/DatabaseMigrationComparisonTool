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
    dept_id INTEGER REFERENCES departments(dept_id),
    email VARCHAR(100) UNIQUE,
    hire_date DATE,
    salary INTEGER,
    status VARCHAR(20)
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(100),
    start_date DATE,
    end_date DATE,
    lead_emp_id INTEGER REFERENCES employees(emp_id),
    priority_level INTEGER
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
    role_name VARCHAR(50),
    hours_allocated INTEGER
);

CREATE ROLE manager_role;
CREATE ROLE analyst_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO manager_role;
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO manager_role;
GRANT SELECT, INSERT, UPDATE ON projects TO manager_role;
GRANT SELECT ON departments TO analyst_user;
GRANT SELECT ON employees TO analyst_user;
GRANT SELECT ON projects TO analyst_user;

INSERT INTO departments VALUES (1, 'Engineering', 'Building A', 500000.00, CURRENT_TIMESTAMP);
INSERT INTO departments VALUES (2, 'Marketing', 'Building B', 250000.00, CURRENT_TIMESTAMP);
INSERT INTO departments VALUES (3, 'Human Resources', 'Building C', 150000.00, CURRENT_TIMESTAMP);

INSERT INTO employees VALUES (101, 'Alice', 'Smith', 1, 'alice.s@company.com', '2020-01-15', 85000, 'Active');
INSERT INTO employees VALUES (102, 'Bob', 'Jones', 1, 'bob.j@company.com', '2021-03-22', 75000, 'Active');
INSERT INTO employees VALUES (103, 'Charlie', 'Brown', 2, 'charlie.b@company.com', '2019-11-05', 65000, 'Active');
INSERT INTO employees VALUES (104, 'Diana', 'Prince', 3, 'diana.p@company.com', '2022-07-10', 70000, 'Active');

INSERT INTO projects VALUES (501, 'Cloud Migration', '2023-01-01', '2023-12-31', 101, 1);
INSERT INTO projects VALUES (502, 'Brand Refresh', '2023-02-01', '2023-06-30', 103, 2);

INSERT INTO project_tasks VALUES (1001, 501, 'Setup environment', 101, '2023-02-01', TRUE);
INSERT INTO project_tasks VALUES (1002, 501, 'Data migration', 102, '2023-05-01', FALSE);
INSERT INTO project_tasks VALUES (1003, 502, 'Design logos', 103, '2023-04-01', FALSE);

INSERT INTO project_assignments VALUES (9001, 501, 101, 'Lead', 40);
INSERT INTO project_assignments VALUES (9002, 501, 102, 'Developer', 80);
INSERT INTO project_assignments VALUES (9003, 502, 103, 'Designer', 60);

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN internal_code VARCHAR(20);
ALTER TABLE departments ADD COLUMN manager_id INTEGER;

UPDATE employees SET phone_number = '555-0101' WHERE emp_id = 101;
UPDATE employees SET phone_number = '555-0102' WHERE emp_id = 102;
UPDATE employees SET phone_number = '555-0103' WHERE emp_id = 103;
UPDATE employees SET phone_number = '555-0104' WHERE emp_id = 104;

UPDATE projects SET internal_code = 'CM-2023' WHERE project_id = 501;
UPDATE projects SET internal_code = 'BR-2023' WHERE project_id = 502;

UPDATE departments SET manager_id = 101 WHERE dept_id = 1;
UPDATE departments SET manager_id = 103 WHERE dept_id = 2;
UPDATE departments SET manager_id = 104 WHERE dept_id = 3;

GRANT manager_role TO analyst_user;

SELECT * FROM departments;
SELECT * FROM employees;
SELECT * FROM projects;
SELECT * FROM project_tasks;
SELECT * FROM project_assignments;

INSERT INTO departments VALUES (4, 'Sales', 'Building D', 300000.00, CURRENT_TIMESTAMP);
INSERT INTO departments VALUES (5, 'IT Support', 'Building A', 200000.00, CURRENT_TIMESTAMP);

UPDATE employees SET salary = salary * 1.05 WHERE dept_id = 1;

DELETE FROM project_tasks WHERE project_id = 502 AND due_date < '2023-01-01';

INSERT INTO employees VALUES (105, 'Eve', 'White', 2, 'eve.w@company.com', '2023-01-15', 55000, 'Active', '555-0999');

UPDATE projects SET priority_level = 3 WHERE project_id = 501;

GRANT SELECT ON project_tasks TO analyst_user;

SELECT e.first_name, e.last_name, d.dept_name 
FROM employees e 
JOIN departments d ON e.dept_id = d.dept_id;

UPDATE departments SET budget = budget + 50000 WHERE dept_name = 'Engineering';

SELECT count(*) FROM employees WHERE salary > 70000;

SELECT project_name, lead_emp_id FROM projects WHERE priority_level = 1;

UPDATE projects SET end_date = '2024-01-31' WHERE project_name = 'Cloud Migration';

INSERT INTO project_assignments VALUES (9004, 502, 105, 'Assistant', 20);

SELECT * FROM employees WHERE status = 'Active' ORDER BY last_name;

UPDATE employees SET status = 'Inactive' WHERE emp_id = 103;

SELECT d.dept_name, SUM(e.salary) as total_dept_salary 
FROM departments d 
JOIN employees e ON d.dept_id = e.dept_id 
GROUP BY d.dept_name;

UPDATE project_tasks SET is_completed = TRUE WHERE task_id = 1002;

SELECT task_description FROM project_tasks WHERE is_completed = FALSE;

UPDATE employees SET phone_number = '555-0000' WHERE phone_number IS NULL;

SELECT * FROM projects WHERE start_date > '2023-01-01';

UPDATE departments SET location = 'Building E' WHERE dept_name = 'Sales';

SELECT * FROM project_assignments WHERE hours_allocated > 30;

UPDATE projects SET priority_level = 2 WHERE project_id = 501;

SELECT * FROM employees ORDER BY hire_date DESC LIMIT 5;

UPDATE departments SET budget = 600000 WHERE dept_id = 1;

SELECT * FROM employees WHERE email LIKE '%company.com';