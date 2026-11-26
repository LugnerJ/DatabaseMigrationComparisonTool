DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS intern_user;

CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    office_location VARCHAR(100),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    emp_id INTEGER PRIMARY KEY,
    dept_id INTEGER REFERENCES departments(dept_id),
    first_name VARCHAR(50),
    last_name VARCHAR(50),
    email VARCHAR(100) UNIQUE,
    hire_date DATE,
    salary INTEGER,
    status VARCHAR(20)
);

CREATE TABLE projects (
    proj_id INTEGER PRIMARY KEY,
    project_name VARCHAR(100),
    start_date DATE,
    deadline DATE,
    priority_level INTEGER
);

CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    proj_id INTEGER REFERENCES projects(proj_id),
    task_description TEXT,
    assigned_to INTEGER REFERENCES employees(emp_id),
    due_date DATE
);

CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    proj_id INTEGER REFERENCES projects(proj_id),
    emp_id INTEGER REFERENCES employees(emp_id),
    role_description VARCHAR(100),
    hours_allocated INTEGER
);

CREATE ROLE manager_role;
CREATE ROLE intern_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO manager_role;
GRANT SELECT, INSERT, UPDATE ON employees TO manager_role;
GRANT SELECT, INSERT, UPDATE ON projects TO manager_role;
GRANT SELECT ON departments TO intern_user;
GRANT SELECT ON employees TO intern_user;

INSERT INTO departments (dept_id, dept_name, office_location, budget) VALUES (1, 'Engineering', 'Building A', 500000);
INSERT INTO departments (dept_id, dept_name, office_location, budget) VALUES (2, 'Marketing', 'Building B', 200000);
INSERT INTO departments (dept_id, dept_name, office_location, budget) VALUES (3, 'Human Resources', 'Building C', 100000);
INSERT INTO departments (dept_id, dept_name, office_location, budget) VALUES (4, 'Sales', 'Building D', 300000);
INSERT INTO departments (dept_id, dept_name, office_location, budget) VALUES (5, 'Finance', 'Building E', 150000);

INSERT INTO employees (emp_id, dept_id, first_name, last_name, email, hire_date, salary, status) VALUES (101, 1, 'Alice', 'Smith', 'alice@company.com', '2020-01-15', 85000, 'Active');
INSERT INTO employees (emp_id, dept_id, first_name, last_name, email, hire_date, salary, status) VALUES (102, 1, 'Bob', 'Jones', 'bob@company.com', '2021-03-22', 78000, 'Active');
INSERT INTO employees (emp_id, dept_id, first_name, last_name, email, hire_date, salary, status) VALUES (103, 2, 'Charlie', 'Brown', 'charlie@company.com', '2019-11-05', 65000, 'Active');
INSERT INTO employees (emp_id, dept_id, first_name, last_name, email, hire_date, salary, status) VALUES (104, 3, 'Diana', 'Prince', 'diana@company.com', '2022-07-19', 70000, 'Active');
INSERT INTO employees (emp_id, dept_id, first_name, last_name, email, hire_date, salary, status) VALUES (105, 4, 'Evan', 'Wright', 'evan@company.com', '2023-01-10', 62000, 'Active');

INSERT INTO projects (proj_id, project_name, start_date, deadline, priority_level) VALUES (501, 'Cloud Migration', '2023-06-01', '2024-06-01', 1);
INSERT INTO projects (proj_id, project_name, start_date, deadline, priority_level) VALUES (502, 'Brand Refresh', '2023-09-01', '2024-03-01', 2);
INSERT INTO projects (proj_id, project_name, start_date, deadline, priority_level) VALUES (503, 'Internal Portal', '2023-08-15', '2024-02-15', 3);

INSERT INTO project_tasks (task_id, proj_id, task_description, assigned_to, due_date) VALUES (1001, 501, 'Setup Kubernetes', 101, '2023-12-01');
INSERT INTO project_tasks (task_id, proj_id, task_description, assigned_to, due_date) VALUES (1002, 501, 'Migrate Databases', 102, '2024-01-15');
INSERT INTO project_tasks (task_id, proj_id, task_description, assigned_to, due_date) VALUES (1003, 502, 'Design Logo', 103, '2023-12-20');

INSERT INTO project_assignments (assignment_id, proj_id, emp_id, role_description, hours_allocated) VALUES (1, 501, 101, 'Lead Engineer', 1000);
INSERT INTO project_assignments (assignment_id, proj_id, emp_id, role_description, hours_allocated) VALUES (2, 501, 102, 'Data Specialist', 800);
INSERT INTO project_assignments (assignment_id, proj_id, emp_id, role_description, hours_allocated) VALUES (3, 502, 103, 'Designer', 400);

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN status VARCHAR(20);
ALTER TABLE departments ADD COLUMN manager_id INTEGER;
ALTER TABLE employees ADD COLUMN supervisor_id INTEGER;
ALTER TABLE projects ADD COLUMN budget_estimate INTEGER;
ALTER TABLE project_tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE project_assignments ADD COLUMN start_date DATE;
ALTER TABLE departments ADD COLUMN department_code VARCHAR(10);
ALTER TABLE employees ADD COLUMN address TEXT;
ALTER TABLE projects ADD COLUMN department_owner INTEGER;

UPDATE projects SET status = 'In Progress' WHERE proj_id = 501;
UPDATE projects SET status = 'Planning' WHERE proj_id = 502;
UPDATE projects SET status = 'Completed' WHERE proj_id = 503;

UPDATE departments SET department_code = 'ENG' WHERE dept_id = 1;
UPDATE departments SET department_code = 'MKT' WHERE dept_id = 2;
UPDATE departments SET department_code = 'HR' WHERE dept_id = 3;
UPDATE departments SET department_code = 'SAL' WHERE dept_id = 4;
UPDATE departments SET department_code = 'FIN' WHERE dept_id = 5;

UPDATE projects SET budget_estimate = 50000 WHERE proj_id = 501;
UPDATE projects SET budget_estimate = 25000 WHERE proj_id = 502;
UPDATE projects SET budget_estimate = 15000 WHERE proj_id = 503;

UPDATE project_tasks SET estimated_hours = 120 WHERE task_id = 1001;
UPDATE project_tasks SET estimated_hours = 200 WHERE task_id = 1002;
UPDATE project_tasks SET estimated_hours = 80 WHERE task_id = 1003;

UPDATE project_assignments SET start_date = '2023-06-01' WHERE assignment_id = 1;
UPDATE project_assignments SET start_date = '2023-06-15' WHERE assignment_id = 2;
UPDATE project_assignments SET start_date = '2023-09-01' WHERE assignment_id = 3;

UPDATE employees SET phone_number = '555-0101' WHERE emp_id = 101;
UPDATE employees SET phone_number = '555-0102' WHERE emp_id = 102;
UPDATE employees SET phone_number = '555-0103' WHERE emp_id = 103;
UPDATE employees SET phone_number = '555-0104' WHERE emp_id = 104;
UPDATE employees SET phone_number = '555-0105' WHERE emp_id = 105;

INSERT INTO departments (dept_id, dept_name, office_location, budget, department_code) VALUES (6, 'Operations', 'Building F', 400000, 'OPS');
INSERT INTO employees (emp_id, dept_id, first_name, last_name, email, hire_date, salary, status, phone_number) VALUES (106, 6, 'Frank', 'Castle', 'frank@company.com', '2023-05-01', 90000, 'Active', '555-0106');
INSERT INTO projects (proj_id, project_name, start_date, deadline, priority_level, status, budget_estimate) VALUES (504, 'Security Audit', '2024-01-01', '2024-04-01', 1, 'Planning', 30000);
INSERT INTO project_tasks (task_id, proj_id, task_description, assigned_to, due_date, estimated_hours) VALUES (1004, 504, 'Penetration Test', 106, '2024-03-01', 150);
INSERT INTO project_assignments (assignment_id, proj_id, emp_id, role_description, hours_allocated, start_date) VALUES (4, 504, 106, 'Lead Security', 150, '2024-01-01');

UPDATE departments SET manager_id = 101 WHERE dept_id = 1;
UPDATE departments SET manager_id = 103 WHERE dept_id = 2;
UPDATE departments SET manager_id = 104 WHERE dept_id = 3;
UPDATE departments SET manager_id = 105 WHERE dept_id = 4;
UPDATE departments SET manager_id = 106 WHERE dept_id = 6;

UPDATE employees SET supervisor_id = 101 WHERE emp_id = 102;
UPDATE employees SET supervisor_id = 106 WHERE emp_id = 101;
UPDATE employees SET supervisor_id = 106 WHERE emp_id = 103;

GRANT manager_role TO intern_user;