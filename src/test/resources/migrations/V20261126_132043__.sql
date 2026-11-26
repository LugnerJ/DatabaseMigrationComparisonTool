DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS employee_role;
DROP ROLE IF EXISTS app_user;

CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    location VARCHAR(100),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    department_id INTEGER REFERENCES departments(department_id),
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    hire_date DATE DEFAULT CURRENT_DATE,
    salary INTEGER,
    status VARCHAR(20) DEFAULT 'active'
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(200) NOT NULL,
    department_id INTEGER REFERENCES departments(department_id),
    start_date DATE NOT NULL,
    end_date DATE,
    priority INTEGER DEFAULT 1
);

CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    role VARCHAR(50),
    assigned_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title VARCHAR(255) NOT NULL,
    description TEXT,
    assigned_to INTEGER REFERENCES employees(employee_id),
    deadline DATE,
    is_completed BOOLEAN DEFAULT FALSE
);

CREATE ROLE manager_role;
CREATE ROLE employee_role;
CREATE USER app_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO manager_role;
GRANT SELECT, INSERT, UPDATE ON employees TO manager_role;
GRANT SELECT, INSERT, UPDATE ON projects TO manager_role;
GRANT SELECT, INSERT, UPDATE ON project_members TO manager_role;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO manager_role;

GRANT SELECT ON departments TO employee_role;
GRANT SELECT ON employees TO employee_role;
GRANT SELECT ON projects TO employee_role;
GRANT SELECT ON project_members TO employee_role;
GRANT SELECT, UPDATE ON project_tasks TO employee_role;

GRANT manager_role TO app_user;

INSERT INTO departments (name, location, budget) VALUES ('Engineering', 'New York', 500000.00);
INSERT INTO departments (name, location, budget) VALUES ('HR', 'Chicago', 150000.00);
INSERT INTO departments (name, location, budget) VALUES ('Sales', 'San Francisco', 300000.00);
INSERT INTO departments (name, location, budget) VALUES ('Operations', 'Austin', 250000.00);
INSERT INTO departments (name, location, budget) VALUES ('Marketing', 'Boston', 200000.00);

INSERT INTO employees (department_id, first_name, last_name, email, salary) VALUES (1, 'Alice', 'Smith', 'alice.smith@company.com', 95000);
INSERT INTO employees (department_id, first_name, last_name, email, salary) VALUES (1, 'Bob', 'Jones', 'bob.jones@company.com', 88000);
INSERT INTO employees (department_id, first_name, last_name, email, salary) VALUES (2, 'Charlie', 'Brown', 'charlie.brown@company.com', 75000);
INSERT INTO employees (department_id, first_name, last_name, email, salary) VALUES (3, 'David', 'Wilson', 'david.wilson@company.com', 92000);
INSERT INTO employees (department_id, first_name, last_name, email, salary) VALUES (4, 'Eve', 'Davis', 'eve.davis@company.com', 82000);

INSERT INTO projects (project_name, department_id, start_date, priority) VALUES ('Alpha', 1, '2023-01-01', 1);
INSERT INTO projects (project_name, department_id, start_date, priority) VALUES ('Beta', 1, '2023-02-15', 2);
INSERT INTO projects (project_name, department_id, start_date, priority) VALUES ('Gamma', 3, '2023-03-10', 3);
INSERT INTO projects (project_name, department_id, start_date, priority) VALUES ('Delta', 4, '2023-04-05', 1);
INSERT INTO projects (project_name, department_id, start_date, priority) VALUES ('Epsilon', 2, '2023-05-20', 2);

INSERT INTO project_tasks (project_id, title, description, assigned_to, deadline, is_completed) VALUES (1, 'Setup DB', 'Initialize postgres cluster', 1, '2023-02-01', TRUE);
INSERT INTO project_tasks (project_id, title, description, assigned_to, deadline, is_completed) VALUES (1, 'API Design', 'Define endpoints', 2, '2023-02-15', FALSE);
INSERT INTO project_tasks (project_id, title, description, assigned_to, deadline, is_completed) VALUES (2, 'UI Layout', 'Create mockup', 1, '2023-03-01', FALSE);
INSERT INTO project_tasks (project_id, title, description, assigned_to, deadline, is_completed) VALUES (3, 'Sales Funnel', 'Review data', 4, '2023-04-15', FALSE);
INSERT INTO project_tasks (project_id, title, description, assigned_to, deadline, is_completed) VALUES (4, 'Inventory', 'Track assets', 5, '2023-05-01', FALSE);

INSERT INTO project_members (project_id, employee_id, role) VALUES (1, 1, 'Lead');
INSERT INTO project_members (project_id, employee_id, role) VALUES (1, 2, 'Developer');
INSERT INTO project_members (project_id, employee_id, role) VALUES (2, 1, 'Architect');
INSERT INTO project_members (project_id, employee_id, role) VALUES (3, 4, 'Analyst');
INSERT INTO project_members (project_id, employee_id, role) VALUES (4, 5, 'Manager');

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE project_tasks ADD COLUMN priority_level INTEGER DEFAULT 5;
ALTER TABLE projects ADD COLUMN is_active BOOLEAN DEFAULT TRUE;
ALTER TABLE project_members ADD COLUMN hours_allocated INTEGER DEFAULT 0;

UPDATE employees SET phone_number = '555-0101' WHERE employee_id = 1;
UPDATE employees SET phone_number = '555-0102' WHERE employee_id = 2;
UPDATE employees SET phone_number = '555-0103' WHERE employee_id = 3;
UPDATE employees SET phone_number = '555-0104' WHERE employee_id = 4;
UPDATE employees SET phone_number = '555-0105' WHERE employee_id = 5;

UPDATE departments SET internal_code = 'ENG-01' WHERE department_id = 1;
UPDATE departments SET internal_code = 'HR-01' WHERE department_id = 2;
UPDATE departments SET internal_code = 'SAL-01' WHERE department_id = 3;
UPDATE departments SET internal_code = 'OPS-01' WHERE department_id = 4;
UPDATE departments SET internal_code = 'MKT-01' WHERE department_id = 5;

UPDATE project_tasks SET priority_level = 1 WHERE project_id = 1;
UPDATE project_tasks SET priority_level = 2 WHERE project_id = 2;
UPDATE project_tasks SET priority_level = 3 WHERE project_id = 3;
UPDATE project_tasks SET priority_level = 1 WHERE project_id = 4;
UPDATE project_tasks SET priority_level = 2 WHERE project_id = 5;

UPDATE project_members SET hours_allocated = 40 WHERE member_id = 1;
UPDATE project_members SET hours_allocated = 30 WHERE member_id = 2;
UPDATE project_members SET hours_allocated = 20 WHERE member_id = 3;
UPDATE project_members SET hours_allocated = 25 WHERE member_id = 4;
UPDATE project_members SET hours_allocated = 35 WHERE member_id = 5;

ALTER TABLE employees RENAME COLUMN salary TO base_salary;
ALTER TABLE departments RENAME COLUMN name TO dept_name;
ALTER TABLE projects RENAME COLUMN project_name TO title;
ALTER TABLE project_tasks RENAME COLUMN title TO task_name;
ALTER TABLE project_members RENAME COLUMN role TO job_title;