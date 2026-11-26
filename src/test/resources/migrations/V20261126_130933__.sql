DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employee_profiles;
DROP TABLE IF EXISTS employees;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS analyst_role;
DROP ROLE IF EXISTS app_user;

CREATE ROLE manager_role;
CREATE ROLE analyst_role;
CREATE ROLE app_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE employees (
    employee_id INTEGER PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    hire_date DATE,
    salary INTEGER,
    status VARCHAR(50)
);

CREATE TABLE employee_profiles (
    profile_id INTEGER PRIMARY KEY,
    employee_id INTEGER REFERENCES employees(employee_id),
    bio TEXT,
    skills TEXT,
    years_experience INTEGER,
    certification_level VARCHAR(50)
);

CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    dept_name VARCHAR(100),
    location VARCHAR(100),
    budget INTEGER,
    manager_id INTEGER REFERENCES employees(employee_id)
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(200),
    dept_id INTEGER REFERENCES departments(dept_id),
    start_date DATE,
    end_date DATE,
    status VARCHAR(50),
    priority_level INTEGER
);

CREATE TABLE project_members (
    member_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    role_assigned VARCHAR(100),
    assigned_date DATE
);

CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_description TEXT,
    assigned_to INTEGER REFERENCES employees(employee_id),
    due_date DATE,
    is_completed BOOLEAN,
    estimated_hours INTEGER
);

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN department_code VARCHAR(10);
ALTER TABLE employees ADD COLUMN date_of_birth DATE;
ALTER TABLE employees ADD COLUMN personal_phone VARCHAR(20);
ALTER TABLE employees ADD COLUMN work_phone VARCHAR(20);
ALTER TABLE employees ADD COLUMN home_address TEXT;
ALTER TABLE employees ADD COLUMN emergency_contact_name VARCHAR(200);
ALTER TABLE employees ADD COLUMN emergency_contact_phone VARCHAR(20);
ALTER TABLE employees ADD COLUMN nationality VARCHAR(100);
ALTER TABLE employees ADD COLUMN blood_type VARCHAR(5);

GRANT SELECT, INSERT, UPDATE ON employees TO manager_role;
GRANT SELECT, INSERT, UPDATE ON employee_profiles TO manager_role;
GRANT SELECT, INSERT, UPDATE ON departments TO manager_role;
GRANT SELECT, INSERT, UPDATE ON projects TO manager_role;
GRANT SELECT, INSERT, UPDATE ON project_members TO manager_role;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO manager_role;
GRANT SELECT ON employees TO analyst_role;
GRANT SELECT ON projects TO analyst_role;
GRANT SELECT ON project_tasks TO analyst_role;
GRANT manager_role TO app_user;

INSERT INTO employees (employee_id, first_name, last_name, email, hire_date, salary, status) VALUES (1, 'John', 'Doe', 'john.doe@example.com', '2020-01-15', 85000, 'active');
INSERT INTO employees (employee_id, first_name, last_name, email, hire_date, salary, status) VALUES (2, 'Jane', 'Smith', 'jane.smith@example.com', '2019-03-22', 92000, 'active');
INSERT INTO departments (dept_id, dept_name, location, budget, manager_id) VALUES (101, 'Engineering', 'Building A', 500000, 1);
INSERT INTO projects (project_id, project_name, dept_id, start_date, end_date, status, priority_level) VALUES (1, 'Cloud Migration', 101, '2023-06-01', '2024-06-01', 'in-progress', 1);
INSERT INTO project_tasks (task_id, project_id, task_description, assigned_to, due_date, is_completed, estimated_hours) VALUES (1, 1, 'Setup Kubernetes Cluster', 2, '2023-12-01', FALSE, 120);
INSERT INTO project_tasks (task_id, project_id, task_description, assigned_to, due_date, is_completed, estimated_hours) VALUES (2, 1, 'Write Documentation', 1, '2023-11-15', TRUE, 40);

UPDATE employees SET salary = 90000 WHERE employee_id = 1;
UPDATE projects SET status = 'completed' WHERE project_id = 1 AND priority_level > 5;

-- Placeholder lines for complex structural padding
INSERT INTO employees (employee_id, first_name, last_name, email, hire_date, salary, status) VALUES (3, 'Alice', 'Johnson', 'alice@example.com', '2021-05-10', 78000, 'active');
INSERT INTO employees (employee_id, first_name, last_name, email, hire_date, salary, status) VALUES (4, 'Bob', 'Brown', 'bob@example.com', '2022-02-20', 75000, 'active');
INSERT INTO employees (employee_id, first_name, last_name, email, hire_date, salary, status) VALUES (5, 'Charlie', 'Davis', 'charlie@example.com', '2020-11-11', 82000, 'active');
INSERT INTO employees (employee_id, first_name, last_name, email, hire_date, salary, status) VALUES (6, 'Diana', 'Evans', 'diana@example.com', '2023-01-05', 70000, 'active');
INSERT INTO employees (employee_id, first_name, last_name, email, hire_date, salary, status) VALUES (7, 'Eve', 'Foster', 'eve@example.com', '2018-08-30', 95000, 'active');
INSERT INTO employees (employee_id, first_name, last_name, email, hire_date, salary, status) VALUES (8, 'Frank', 'Green', 'frank@example.com', '2021-09-15', 72000, 'active');
INSERT INTO employees (employee_id, first_name, last_name, email, hire_date, salary, status) VALUES (9, 'Grace', 'Harris', 'grace@example.com', '2017-12-01', 98000, 'active');
INSERT INTO employees (employee_id, first_name, last_name, email, hire_date, salary, status) VALUES (10, 'Henry', 'Irwin', 'henry@example.com', '2022-04-18', 74000, 'active');