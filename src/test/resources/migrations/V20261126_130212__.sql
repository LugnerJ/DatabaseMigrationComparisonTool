DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS analyst_role;
DROP ROLE IF EXISTS dev_user;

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
    hire_date DATE,
    dept_id INTEGER REFERENCES departments(dept_id),
    salary INTEGER,
    active BOOLEAN DEFAULT TRUE
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(150),
    start_date DATE,
    end_date DATE,
    budget_allocated INTEGER,
    status VARCHAR(20)
);

CREATE TABLE project_members (
    assignment_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    emp_id INTEGER REFERENCES employees(emp_id),
    role_description VARCHAR(100),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    assigned_to INTEGER REFERENCES employees(emp_id),
    task_name VARCHAR(200),
    priority INTEGER,
    deadline TIMESTAMP,
    is_completed BOOLEAN DEFAULT FALSE,
    estimated_hours INTEGER
);

CREATE ROLE manager_role;
CREATE ROLE analyst_role;

CREATE USER dev_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO manager_role;
GRANT SELECT, INSERT, UPDATE ON employees TO manager_role;
GRANT SELECT, INSERT, UPDATE ON projects TO manager_role;
GRANT SELECT, INSERT, UPDATE ON project_members TO manager_role;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO manager_role;

GRANT SELECT ON departments TO analyst_role;
GRANT SELECT ON employees TO analyst_role;
GRANT SELECT ON projects TO analyst_role;
GRANT SELECT ON project_tasks TO analyst_role;

GRANT manager_role TO dev_user;

INSERT INTO departments (dept_id, dept_name, location, budget) VALUES (1, 'Engineering', 'New York', 500000.00);
INSERT INTO departments (dept_id, dept_name, location, budget) VALUES (2, 'Marketing', 'San Francisco', 250000.00);
INSERT INTO departments (dept_id, dept_name, location, budget) VALUES (3, 'Human Resources', 'Chicago', 150000.00);
INSERT INTO departments (dept_id, dept_name, location, budget) VALUES (4, 'Sales', 'Austin', 300000.00);
INSERT INTO departments (dept_id, dept_name, location, budget) VALUES (5, 'Legal', 'Washington DC', 200000.00);

INSERT INTO employees (emp_id, first_name, last_name, email, hire_date, dept_id, salary) VALUES (101, 'Alice', 'Smith', 'alice@company.com', '2020-01-15', 1, 95000);
INSERT INTO employees (emp_id, first_name, last_name, email, hire_date, dept_id, salary) VALUES (102, 'Bob', 'Jones', 'bob@company.com', '2021-03-22', 1, 88000);
INSERT INTO employees (emp_id, first_name, last_name, email, hire_date, dept_id, salary) VALUES (103, 'Charlie', 'Brown', 'charlie@company.com', '2019-11-10', 2, 72000);
INSERT INTO employees (emp_id, first_name, last_name, email, hire_date, dept_id, salary) VALUES (104, 'Diana', 'Prince', 'diana@company.com', '2022-06-01', 3, 65000);
INSERT INTO employees (emp_id, first_name, last_name, email, hire_date, dept_id, salary) VALUES (105, 'Evan', 'Wright', 'evan@company.com', '2018-09-30', 4, 82000);

INSERT INTO projects (project_id, project_name, start_date, end_date, budget_allocated, status) VALUES (1, 'Cloud Migration', '2023-01-01', '2023-12-31', 100000, 'ACTIVE');
INSERT INTO projects (project_id, project_name, start_date, end_date, budget_allocated, status) VALUES (2, 'Brand Refresh', '2023-02-01', '2023-08-30', 50000, 'IN-PROGRESS');
INSERT INTO projects (project_id, project_name, start_date, end_date, budget_allocated, status) VALUES (3, 'Compliance Audit', '2023-04-01', '2023-09-01', 75000, 'PLANNING');

INSERT INTO project_members (assignment_id, project_id, emp_id, role_description) VALUES (1, 1, 101, 'Lead Architect');
INSERT INTO project_members (assignment_id, project_id, emp_id, role_description) VALUES (2, 1, 102, 'Developer');
INSERT INTO project_members (assignment_id, project_id, emp_id, role_description) VALUES (3, 2, 103, 'Designer');
INSERT INTO project_members (assignment_id, project_id, emp_id, role_description) VALUES (4, 3, 105, 'Analyst');

INSERT INTO project_tasks (task_id, project_id, assigned_to, task_name, priority, deadline, estimated_hours) VALUES (1, 1, 101, 'Setup AWS environment', 1, '2023-02-01', 40);
INSERT INTO project_tasks (task_id, project_id, assigned_to, task_name, priority, deadline, estimated_hours) VALUES (2, 1, 102, 'Migrate databases', 2, '2023-03-01', 80);
INSERT INTO project_tasks (task_id, project_id, assigned_to, task_name, priority, deadline, estimated_hours) VALUES (3, 2, 103, 'Design new logos', 1, '2023-04-15', 30);
INSERT INTO project_tasks (task_id, project_id, assigned_to, task_name, priority, deadline, estimated_hours) VALUES (4, 3, 105, 'Document legal risks', 3, '2023-05-20', 20);

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN address VARCHAR(255);
ALTER TABLE projects ADD COLUMN description TEXT;
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE project_tasks ADD COLUMN notes TEXT;

UPDATE employees SET phone_number = '555-0101', address = '123 Maple St' WHERE emp_id = 101;
UPDATE employees SET phone_number = '555-0102', address = '456 Oak Ave' WHERE emp_id = 102;
UPDATE employees SET phone_number = '555-0103', address = '789 Pine Rd' WHERE emp_id = 103;
UPDATE employees SET phone_number = '555-0104', address = '321 Elm St' WHERE emp_id = 104;
UPDATE employees SET phone_number = '555-0105', address = '654 Birch Ln' WHERE emp_id = 105;

UPDATE projects SET description = 'Moving on-prem infrastructure to cloud' WHERE project_id = 1;
UPDATE projects SET description = 'Rebranding all marketing materials' WHERE project_id = 2;
UPDATE projects SET description = 'Annual company compliance check' WHERE project_id = 3;

UPDATE departments SET internal_code = 'ENG01' WHERE dept_id = 1;
UPDATE departments SET internal_code = 'MKT01' WHERE dept_id = 2;
UPDATE departments SET internal_code = 'HR01' WHERE dept_id = 3;
UPDATE departments SET internal_code = 'SAL01' WHERE dept_id = 4;
UPDATE departments SET internal_code = 'LEG01' WHERE dept_id = 5;

UPDATE project_tasks SET notes = 'Critical priority task' WHERE task_id = 1;
UPDATE project_tasks SET notes = 'High complexity' WHERE task_id = 2;
UPDATE project_tasks SET notes = 'Creative phase' WHERE task_id = 3;
UPDATE project_tasks SET notes = 'Review with legal team' WHERE task_id = 4;

ALTER TABLE employees RENAME COLUMN phone_number TO contact_number;
ALTER TABLE projects RENAME COLUMN description TO details;
ALTER TABLE departments RENAME COLUMN location TO building_address;