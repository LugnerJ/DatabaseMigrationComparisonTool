DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_user;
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
    email VARCHAR(100) UNIQUE NOT NULL,
    dept_id INTEGER REFERENCES departments(dept_id),
    hire_date DATE NOT NULL,
    salary NUMERIC(12, 2),
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(150) NOT NULL,
    start_date DATE NOT NULL,
    end_date DATE,
    priority_level INTEGER,
    status VARCHAR(20)
);

CREATE TABLE tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_description TEXT,
    due_date DATE,
    estimated_hours INTEGER
);

CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    emp_id INTEGER REFERENCES employees(emp_id),
    project_id INTEGER REFERENCES projects(project_id),
    role_name VARCHAR(50),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE ROLE manager_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE analyst_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON departments TO manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON tasks TO manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_assignments TO manager_user;

GRANT SELECT ON departments TO analyst_user;
GRANT SELECT ON employees TO analyst_user;
GRANT SELECT ON projects TO analyst_user;
GRANT SELECT ON tasks TO analyst_user;
GRANT SELECT ON project_assignments TO analyst_user;

INSERT INTO departments (dept_id, dept_name, location, budget) VALUES (1, 'Engineering', 'Building A', 500000.00);
INSERT INTO departments (dept_id, dept_name, location, budget) VALUES (2, 'Human Resources', 'Building B', 150000.00);
INSERT INTO departments (dept_id, dept_name, location, budget) VALUES (3, 'Sales', 'Building C', 300000.00);
INSERT INTO departments (dept_id, dept_name, location, budget) VALUES (4, 'Marketing', 'Building D', 250000.00);
INSERT INTO departments (dept_id, dept_name, location, budget) VALUES (5, 'Finance', 'Building E', 400000.00);

INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, hire_date, salary) VALUES (101, 'Alice', 'Smith', 'alice@company.com', 1, '2020-01-15', 85000.00);
INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, hire_date, salary) VALUES (102, 'Bob', 'Johnson', 'bob@company.com', 1, '2021-03-22', 92000.00);
INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, hire_date, salary) VALUES (103, 'Charlie', 'Davis', 'charlie@company.com', 3, '2019-11-05', 70000.00);
INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, hire_date, salary) VALUES (104, 'Diana', 'Evans', 'diana@company.com', 4, '2022-07-10', 65000.00);
INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, hire_date, salary) VALUES (105, 'Edward', 'Foster', 'edward@company.com', 2, '2018-05-12', 60000.00);

INSERT INTO projects (project_id, project_name, start_date, end_date, priority_level, status) VALUES (1, 'Cloud Migration', '2023-01-01', '2023-12-31', 1, 'Active');
INSERT INTO projects (project_id, project_name, start_date, end_date, priority_level, status) VALUES (2, 'Data Warehouse', '2023-02-01', '2024-06-30', 2, 'Active');
INSERT INTO projects (project_id, project_name, start_date, end_date, priority_level, status) VALUES (3, 'Internal Portal', '2023-05-01', '2023-10-31', 3, 'Planned');
INSERT INTO projects (project_id, project_name, start_date, end_date, priority_level, status) VALUES (4, 'Sales Optimization', '2023-06-01', '2024-01-31', 1, 'Active');
INSERT INTO projects (project_id, project_name, start_date, end_date, priority_level, status) VALUES (5, 'HR System Update', '2023-08-01', '2023-12-15', 4, 'Planned');

INSERT INTO tasks (task_id, project_id, task_description, due_date, estimated_hours) VALUES (1, 1, 'Assessment phase', '2023-02-15', 40);
INSERT INTO tasks (task_id, project_id, task_description, due_date, estimated_hours) VALUES (2, 1, 'Refactoring code', '2023-04-20', 120);
INSERT INTO tasks (task_id, project_id, task_description, due_date, estimated_hours) VALUES (3, 2, 'Data modeling', '2023-03-30', 80);
INSERT INTO tasks (task_id, project_id, task_description, due_date, estimated_hours) VALUES (4, 4, 'Pipeline build', '2023-07-15', 60);
INSERT INTO tasks (task_id, project_id, task_description, due_date, estimated_hours) VALUES (5, 5, 'Security review', '2023-09-01', 30);

INSERT INTO project_assignments (assignment_id, emp_id, project_id, role_name) VALUES (1, 101, 1, 'Lead Developer');
INSERT INTO project_assignments (assignment_id, emp_id, project_id, role_name) VALUES (2, 102, 1, 'Cloud Architect');
INSERT INTO project_assignments (assignment_id, emp_id, project_id, role_name) VALUES (3, 103, 4, 'Analyst');
INSERT INTO project_assignments (assignment_id, emp_id, project_id, role_name) VALUES (4, 104, 3, 'Marketing Lead');
INSERT INTO project_assignments (assignment_id, emp_id, project_id, role_name) VALUES (5, 105, 5, 'Admin Liaison');

ALTER TABLE departments ADD COLUMN last_updated_by VARCHAR(50);
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN manager_id INTEGER;
ALTER TABLE tasks ADD COLUMN assigned_to INTEGER;
ALTER TABLE project_assignments ADD COLUMN project_phase VARCHAR(20);

UPDATE departments SET last_updated_by = 'System Admin' WHERE dept_id = 1;
UPDATE departments SET last_updated_by = 'System Admin' WHERE dept_id = 2;
UPDATE departments SET last_updated_by = 'System Admin' WHERE dept_id = 3;
UPDATE departments SET last_updated_by = 'System Admin' WHERE dept_id = 4;
UPDATE departments SET last_updated_by = 'System Admin' WHERE dept_id = 5;

UPDATE employees SET phone_number = '555-0101' WHERE emp_id = 101;
UPDATE employees SET phone_number = '555-0102' WHERE emp_id = 102;
UPDATE employees SET phone_number = '555-0103' WHERE emp_id = 103;
UPDATE employees SET phone_number = '555-0104' WHERE emp_id = 104;
UPDATE employees SET phone_number = '555-0105' WHERE emp_id = 105;

UPDATE projects SET manager_id = 101 WHERE project_id = 1;
UPDATE projects SET manager_id = 102 WHERE project_id = 2;
UPDATE projects SET manager_id = 103 WHERE project_id = 3;
UPDATE projects SET manager_id = 104 WHERE project_id = 4;
UPDATE projects SET manager_id = 105 WHERE project_id = 5;

UPDATE tasks SET assigned_to = 101 WHERE task_id = 1;
UPDATE tasks SET assigned_to = 102 WHERE task_id = 2;
UPDATE tasks SET assigned_to = 103 WHERE task_id = 3;
UPDATE tasks SET assigned_to = 104 WHERE task_id = 4;
UPDATE tasks SET assigned_to = 105 WHERE task_id = 5;

UPDATE project_assignments SET project_phase = 'Design' WHERE assignment_id = 1;
UPDATE project_assignments SET project_phase = 'Build' WHERE assignment_id = 2;
UPDATE project_assignments SET project_phase = 'Discovery' WHERE assignment_id = 3;
UPDATE project_assignments SET project_phase = 'Development' WHERE assignment_id = 4;
UPDATE project_assignments SET project_phase = 'Planning' WHERE assignment_id = 5;

SELECT dept_name, budget FROM departments WHERE budget > 200000;
SELECT first_name, last_name, salary FROM employees WHERE salary > 75000;
SELECT project_name, status FROM projects WHERE status = 'Active';
SELECT task_description FROM tasks WHERE estimated_hours > 50;
SELECT role_name FROM project_assignments WHERE project_phase = 'Design';

INSERT INTO departments (dept_id, dept_name, location, budget) VALUES (6, 'Research', 'Building F', 600000.00);
INSERT INTO departments (dept_id, dept_name, location, budget) VALUES (7, 'Operations', 'Building G', 350000.00);
INSERT INTO departments (dept_id, dept_name, location, budget) VALUES (8, 'Legal', 'Building H', 200000.00);
INSERT INTO departments (dept_id, dept_name, location, budget) VALUES (9, 'Public Relations', 'Building I', 150000.00);
INSERT INTO departments (dept_id, dept_name, location, budget) VALUES (10, 'Supply Chain', 'Building J', 450000.00);

INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, hire_date, salary) VALUES (106, 'Frank', 'Green', 'frank@company.com', 6, '2021-09-01', 95000.00);
INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, hire_date, salary) VALUES (107, 'Grace', 'Hall', 'grace@company.com', 7, '2022-01-20', 75000.00);
INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, hire_date, salary) VALUES (108, 'Hank', 'Irving', 'hank@company.com', 8, '2020-11-15', 80000.00);
INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, hire_date, salary) VALUES (109, 'Ivy', 'Jones', 'ivy@company.com', 9, '2023-02-10', 65000.00);
INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, hire_date, salary) VALUES (110, 'Jack', 'King', 'jack@company.com', 10, '2019-08-05', 72000.00);

DELETE FROM project_assignments WHERE assignment_id = 5;
DELETE FROM tasks WHERE task_id = 5;
DELETE FROM projects WHERE project_id = 5;
DELETE FROM employees WHERE emp_id = 110;
DELETE FROM departments WHERE dept_id = 10;