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
    email VARCHAR(100) UNIQUE,
    hire_date DATE DEFAULT CURRENT_DATE,
    salary NUMERIC(12, 2),
    dept_id INTEGER REFERENCES departments(dept_id)
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(200) NOT NULL,
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    status VARCHAR(20) DEFAULT 'planned'
);

CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_description TEXT,
    priority INTEGER DEFAULT 1,
    assigned_to INTEGER REFERENCES employees(emp_id)
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    emp_id INTEGER REFERENCES employees(emp_id),
    role_name VARCHAR(50),
    hours_allocated INTEGER
);

CREATE ROLE manager_role;
CREATE ROLE analyst_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO manager_role;
GRANT SELECT, INSERT, UPDATE ON employees TO manager_role;
GRANT SELECT, INSERT, UPDATE ON projects TO manager_role;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO manager_role;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO manager_role;
GRANT manager_role TO analyst_user;

INSERT INTO departments (dept_id, dept_name, location_code) VALUES (1, 'Engineering', 'US-NY');
INSERT INTO departments (dept_id, dept_name, location_code) VALUES (2, 'Marketing', 'US-CA');
INSERT INTO departments (dept_id, dept_name, location_code) VALUES (3, 'HR', 'US-TX');
INSERT INTO departments (dept_id, dept_name, location_code) VALUES (4, 'Sales', 'US-WA');
INSERT INTO departments (dept_id, dept_name, location_code) VALUES (5, 'Legal', 'US-NY');

INSERT INTO employees (emp_id, first_name, last_name, email, salary, dept_id) VALUES (101, 'Alice', 'Smith', 'alice.s@example.com', 95000, 1);
INSERT INTO employees (emp_id, first_name, last_name, email, salary, dept_id) VALUES (102, 'Bob', 'Jones', 'bob.j@example.com', 85000, 1);
INSERT INTO employees (emp_id, first_name, last_name, email, salary, dept_id) VALUES (103, 'Charlie', 'Brown', 'charlie.b@example.com', 75000, 2);
INSERT INTO employees (emp_id, first_name, last_name, email, salary, dept_id) VALUES (104, 'Diana', 'Prince', 'diana.p@example.com', 90000, 2);
INSERT INTO employees (emp_id, first_name, last_name, email, salary, dept_id) VALUES (105, 'Edward', 'Norton', 'edward.n@example.com', 80000, 3);

INSERT INTO projects (project_id, project_name, budget, start_date, status) VALUES (1, 'Cloud Migration', 500000, '2024-01-01', 'active');
INSERT INTO projects (project_id, project_name, budget, start_date, status) VALUES (2, 'Q1 Campaign', 200000, '2024-02-01', 'planned');
INSERT INTO projects (project_id, project_name, budget, start_date, status) VALUES (3, 'Internal Portal', 150000, '2024-03-01', 'active');

INSERT INTO project_tasks (task_id, project_id, task_description, priority, assigned_to) VALUES (1, 1, 'Analyze legacy systems', 1, 101);
INSERT INTO project_tasks (task_id, project_id, task_description, priority, assigned_to) VALUES (2, 1, 'Database scaling', 2, 102);
INSERT INTO project_tasks (task_id, project_id, task_description, priority, assigned_to) VALUES (3, 2, 'Ad creative design', 1, 103);
INSERT INTO project_tasks (task_id, project_id, task_description, priority, assigned_to) VALUES (4, 3, 'Backend integration', 3, 101);

INSERT INTO project_assignments (project_id, emp_id, role_name, hours_allocated) VALUES (1, 101, 'Lead Architect', 160);
INSERT INTO project_assignments (project_id, emp_id, role_name, hours_allocated) VALUES (1, 102, 'Senior Developer', 160);
INSERT INTO project_assignments (project_id, emp_id, role_name, hours_allocated) VALUES (2, 103, 'Marketing Manager', 80);
INSERT INTO project_assignments (project_id, emp_id, role_name, hours_allocated) VALUES (3, 101, 'Lead Architect', 40);

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(50);
ALTER TABLE employees ADD COLUMN active_status BOOLEAN DEFAULT TRUE;
ALTER TABLE projects ADD COLUMN sponsor_id INTEGER REFERENCES employees(emp_id);
ALTER TABLE departments ADD COLUMN budget_limit NUMERIC(15, 2);
ALTER TABLE project_tasks ADD COLUMN due_date DATE;

UPDATE departments SET budget_limit = 1000000 WHERE dept_id = 1;
UPDATE departments SET budget_limit = 500000 WHERE dept_id = 2;
UPDATE departments SET budget_limit = 250000 WHERE dept_id = 3;
UPDATE departments SET budget_limit = 750000 WHERE dept_id = 4;
UPDATE departments SET budget_limit = 300000 WHERE dept_id = 5;

UPDATE projects SET sponsor_id = 101 WHERE project_id = 1;
UPDATE projects SET sponsor_id = 104 WHERE project_id = 2;
UPDATE projects SET sponsor_id = 101 WHERE project_id = 3;

UPDATE project_tasks SET due_date = '2024-06-01' WHERE task_id = 1;
UPDATE project_tasks SET due_date = '2024-07-01' WHERE task_id = 2;
UPDATE project_tasks SET due_date = '2024-05-15' WHERE task_id = 3;
UPDATE project_tasks SET due_date = '2024-08-01' WHERE task_id = 4;

ALTER TABLE employees RENAME COLUMN salary TO base_salary;
ALTER TABLE projects RENAME COLUMN budget TO allocated_budget;

INSERT INTO departments (dept_id, dept_name, location_code, budget_limit) VALUES (6, 'Research', 'US-CA', 900000);
INSERT INTO employees (emp_id, first_name, last_name, email, base_salary, dept_id, middle_name) VALUES (106, 'Frank', 'Castle', 'frank.c@example.com', 92000, 6, 'J');
INSERT INTO project_assignments (project_id, emp_id, role_name, hours_allocated) VALUES (1, 106, 'Security Specialist', 120);
INSERT INTO projects (project_id, project_name, allocated_budget, start_date, status, sponsor_id) VALUES (4, 'Autonomous Systems', 1200000, '2024-04-01', 'planned', 106);

UPDATE employees SET active_status = FALSE WHERE emp_id = 105;
UPDATE projects SET allocated_budget = allocated_budget * 1.1 WHERE status = 'active';

ALTER TABLE employees ALTER COLUMN base_salary TYPE NUMERIC(14, 2);
ALTER TABLE projects ALTER COLUMN allocated_budget TYPE NUMERIC(16, 2);

INSERT INTO project_tasks (task_id, project_id, task_description, priority, assigned_to, due_date) VALUES (5, 4, 'Research phase', 1, 106, '2024-12-31');
INSERT INTO project_assignments (project_id, emp_id, role_name, hours_allocated) VALUES (4, 106, 'Lead Researcher', 400);

UPDATE employees SET middle_name = 'Ann' WHERE emp_id = 101;
UPDATE employees SET middle_name = 'James' WHERE emp_id = 102;
UPDATE employees SET middle_name = 'Lee' WHERE emp_id = 103;
UPDATE employees SET middle_name = 'Marie' WHERE emp_id = 104;
UPDATE employees SET middle_name = 'Ray' WHERE emp_id = 105;

DELETE FROM project_assignments WHERE hours_allocated < 20;
DELETE FROM project_tasks WHERE priority > 5;

SELECT * FROM employees;
SELECT * FROM projects;
SELECT * FROM project_tasks;
SELECT * FROM departments;
SELECT * FROM project_assignments;

ALTER TABLE employees ADD COLUMN internal_rank INTEGER DEFAULT 1;
ALTER TABLE projects ADD COLUMN completion_percentage INTEGER DEFAULT 0;

UPDATE employees SET internal_rank = 3 WHERE base_salary > 90000;
UPDATE projects SET completion_percentage = 50 WHERE status = 'active';

INSERT INTO employees (emp_id, first_name, last_name, email, base_salary, dept_id, middle_name, internal_rank) VALUES (107, 'Grace', 'Hopper', 'grace.h@example.com', 99000, 1, 'M', 5);
INSERT INTO project_assignments (project_id, emp_id, role_name, hours_allocated) VALUES (3, 107, 'Consultant', 20);

UPDATE projects SET status = 'completed' WHERE project_id = 3;
UPDATE projects SET completion_percentage = 100 WHERE project_id = 3;

ALTER TABLE departments RENAME TO company_units;
ALTER TABLE company_units RENAME COLUMN dept_id TO unit_id;
ALTER TABLE company_units RENAME COLUMN dept_name TO unit_name;

UPDATE employees SET internal_rank = 2 WHERE internal_rank IS NULL;

INSERT INTO project_tasks (task_id, project_id, task_description, priority, assigned_to, due_date) VALUES (6, 2, 'User outreach', 2, 104, '2024-09-01');

SELECT count(*) FROM employees;
SELECT sum(base_salary) FROM employees;
SELECT avg(allocated_budget) FROM projects;

ALTER TABLE employees ADD COLUMN primary_language VARCHAR(20) DEFAULT 'English';

UPDATE employees SET primary_language = 'Spanish' WHERE emp_id = 104;

DROP ROLE IF EXISTS readonly_role;
CREATE ROLE readonly_role;
GRANT SELECT ON employees TO readonly_role;
GRANT SELECT ON company_units TO readonly_role;
GRANT SELECT ON projects TO readonly_role;

REVOKE ALL ON project_tasks FROM analyst_user;
GRANT SELECT ON project_tasks TO analyst_user;

SELECT * FROM company_units WHERE budget_limit > 500000;
SELECT * FROM employees WHERE base_salary BETWEEN 70000 AND 100000;
SELECT * FROM projects ORDER BY allocated_budget DESC;

INSERT INTO company_units (unit_id, unit_name, location_code, budget_limit) VALUES (7, 'Operations', 'US-OH', 400000);
INSERT INTO employees (emp_id, first_name, last_name, email, base_salary, dept_id, internal_rank) VALUES (108, 'Hank', 'Pym', 'hank.p@example.com', 95000, 7, 4);

UPDATE projects SET status = 'archived' WHERE project_id = 1 AND end_date IS NOT NULL;
UPDATE projects SET completion_percentage = 75 WHERE project_id = 4;

DELETE FROM employees WHERE emp_id = 108;
INSERT INTO employees (emp_id, first_name, last_name, email, base_salary, dept_id, internal_rank) VALUES (108, 'Hank', 'Pym', 'hank.p@example.com', 96000, 7, 4);

ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(100);
UPDATE employees SET emergency_contact = 'Not Provided' WHERE emergency_contact IS NULL;

ALTER TABLE projects ADD COLUMN notes TEXT;
UPDATE projects SET notes = 'Standard project' WHERE notes IS NULL;

SELECT first_name, last_name FROM employees WHERE base_salary > 85000;
SELECT unit_name FROM company_units WHERE location_code = 'US-NY';

INSERT INTO project_tasks (task_id, project_id, task_description, priority, assigned_to, due_date) VALUES (7, 4, 'Testing prototypes', 2, 106, '2025-01-15');

ALTER TABLE projects ADD COLUMN department_id INTEGER;
UPDATE projects SET department_id = 1 WHERE project_id IN (1, 3);
UPDATE projects SET department_id = 2 WHERE project_id = 2;
UPDATE projects SET department_id = 6 WHERE project_id = 4;

SELECT * FROM employees;