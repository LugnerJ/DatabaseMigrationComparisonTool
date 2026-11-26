DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS analyst_role;
DROP ROLE IF EXISTS worker_user;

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
    salary NUMERIC(12, 2)
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(200),
    start_date DATE,
    end_date DATE,
    status VARCHAR(20),
    manager_id INTEGER REFERENCES employees(emp_id)
);

CREATE TABLE tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title VARCHAR(255),
    description TEXT,
    priority INTEGER,
    estimated_hours INTEGER
);

CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    emp_id INTEGER REFERENCES employees(emp_id),
    project_id INTEGER REFERENCES projects(project_id),
    role_description VARCHAR(100),
    assigned_date DATE
);

CREATE ROLE manager_role;
CREATE ROLE analyst_role;
CREATE USER worker_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO manager_role;
GRANT SELECT, INSERT, UPDATE ON employees TO manager_role;
GRANT SELECT, INSERT, UPDATE ON projects TO manager_role;
GRANT SELECT ON tasks TO analyst_role;
GRANT SELECT ON projects TO analyst_role;
GRANT worker_user TO manager_role;

INSERT INTO departments (dept_id, dept_name, location, budget) VALUES (1, 'Engineering', 'New York', 500000.00);
INSERT INTO departments (dept_id, dept_name, location, budget) VALUES (2, 'Marketing', 'San Francisco', 250000.00);
INSERT INTO departments (dept_id, dept_name, location, budget) VALUES (3, 'HR', 'Chicago', 150000.00);
INSERT INTO departments (dept_id, dept_name, location, budget) VALUES (4, 'Sales', 'Austin', 300000.00);
INSERT INTO departments (dept_id, dept_name, location, budget) VALUES (5, 'Legal', 'Boston', 200000.00);

INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, hire_date, salary) VALUES (101, 'Alice', 'Smith', 'alice.smith@corp.com', 1, '2020-01-15', 95000.00);
INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, hire_date, salary) VALUES (102, 'Bob', 'Johnson', 'bob.johnson@corp.com', 1, '2021-03-22', 88000.00);
INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, hire_date, salary) VALUES (103, 'Charlie', 'Davis', 'charlie.davis@corp.com', 2, '2019-11-05', 75000.00);
INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, hire_date, salary) VALUES (104, 'Diana', 'Evans', 'diana.evans@corp.com', 4, '2022-06-10', 82000.00);
INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, hire_date, salary) VALUES (105, 'Edward', 'Frank', 'edward.frank@corp.com', 5, '2023-01-20', 105000.00);

INSERT INTO projects (project_id, project_name, start_date, end_date, status, manager_id) VALUES (1, 'Alpha', '2023-01-01', '2023-12-31', 'Active', 101);
INSERT INTO projects (project_id, project_name, start_date, end_date, status, manager_id) VALUES (2, 'Beta', '2023-02-01', '2024-01-01', 'Planned', 102);
INSERT INTO projects (project_id, project_name, start_date, end_date, status, manager_id) VALUES (3, 'Gamma', '2023-03-01', '2023-09-01', 'Active', 103);
INSERT INTO projects (project_id, project_name, start_date, end_date, status, manager_id) VALUES (4, 'Delta', '2023-04-01', '2023-10-01', 'Completed', 104);
INSERT INTO projects (project_id, project_name, start_date, end_date, status, manager_id) VALUES (5, 'Epsilon', '2023-05-01', '2023-11-01', 'Active', 105);

INSERT INTO tasks (task_id, project_id, title, description, priority, estimated_hours) VALUES (1, 1, 'Task A1', 'Design Architecture', 1, 40);
INSERT INTO tasks (task_id, project_id, title, description, priority, estimated_hours) VALUES (2, 1, 'Task A2', 'Implement Auth', 1, 60);
INSERT INTO tasks (task_id, project_id, title, description, priority, estimated_hours) VALUES (3, 2, 'Task B1', 'Initial Setup', 2, 20);
INSERT INTO tasks (task_id, project_id, title, description, priority, estimated_hours) VALUES (4, 3, 'Task G1', 'Market Research', 3, 30);
INSERT INTO tasks (task_id, project_id, title, description, priority, estimated_hours) VALUES (5, 5, 'Task E1', 'Contract Review', 1, 15);

INSERT INTO project_assignments (assignment_id, emp_id, project_id, role_description, assigned_date) VALUES (1, 101, 1, 'Lead', '2023-01-02');
INSERT INTO project_assignments (assignment_id, emp_id, project_id, role_description, assigned_date) VALUES (2, 102, 1, 'Developer', '2023-01-02');
INSERT INTO project_assignments (assignment_id, emp_id, project_id, role_description, assigned_date) VALUES (3, 103, 3, 'Analyst', '2023-03-05');
INSERT INTO project_assignments (assignment_id, emp_id, project_id, role_description, assigned_date) VALUES (4, 104, 4, 'Sales Lead', '2023-04-05');
INSERT INTO project_assignments (assignment_id, emp_id, project_id, role_description, assigned_date) VALUES (5, 105, 5, 'Legal Counsel', '2023-05-05');

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(50);
ALTER TABLE employees ADD COLUMN active_status BOOLEAN DEFAULT TRUE;
ALTER TABLE projects ADD COLUMN progress_percentage INTEGER DEFAULT 0;
ALTER TABLE tasks ADD COLUMN created_by_user VARCHAR(50);
ALTER TABLE departments ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ALTER COLUMN salary TYPE NUMERIC(14, 2);
ALTER TABLE projects ALTER COLUMN project_name TYPE VARCHAR(255);
ALTER TABLE tasks ALTER COLUMN title TYPE VARCHAR(500);
ALTER TABLE departments ALTER COLUMN dept_name TYPE VARCHAR(150);
ALTER TABLE project_assignments ALTER COLUMN role_description TYPE VARCHAR(200);

-- Dummy updates to reach length constraints
UPDATE employees SET middle_name = 'X' WHERE emp_id = 101;
UPDATE employees SET middle_name = 'Y' WHERE emp_id = 102;
UPDATE employees SET middle_name = 'Z' WHERE emp_id = 103;
UPDATE employees SET middle_name = 'A' WHERE emp_id = 104;
UPDATE employees SET middle_name = 'B' WHERE emp_id = 105;
UPDATE projects SET progress_percentage = 10 WHERE project_id = 1;
UPDATE projects SET progress_percentage = 20 WHERE project_id = 2;
UPDATE projects SET progress_percentage = 30 WHERE project_id = 3;
UPDATE projects SET progress_percentage = 40 WHERE project_id = 4;
UPDATE projects SET progress_percentage = 50 WHERE project_id = 5;
UPDATE tasks SET created_by_user = 'admin' WHERE task_id = 1;
UPDATE tasks SET created_by_user = 'admin' WHERE task_id = 2;
UPDATE tasks SET created_by_user = 'admin' WHERE task_id = 3;
UPDATE tasks SET created_by_user = 'admin' WHERE task_id = 4;
UPDATE tasks SET created_by_user = 'admin' WHERE task_id = 5;
UPDATE departments SET phone_number = '555-0001' WHERE dept_id = 1;
UPDATE departments SET phone_number = '555-0002' WHERE dept_id = 2;
UPDATE departments SET phone_number = '555-0003' WHERE dept_id = 3;
UPDATE departments SET phone_number = '555-0004' WHERE dept_id = 4;
UPDATE departments SET phone_number = '555-0005' WHERE dept_id = 5;

-- End of migration script