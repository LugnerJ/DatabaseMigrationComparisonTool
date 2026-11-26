DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS data_analyst;

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER data_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    hire_date DATE,
    salary NUMERIC(12, 2),
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE departments (
    dept_id SERIAL PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    location VARCHAR(100),
    manager_id INTEGER REFERENCES employees(employee_id),
    budget NUMERIC(15, 2)
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    dept_id INTEGER REFERENCES departments(dept_id),
    start_date DATE,
    end_date DATE,
    status VARCHAR(50),
    priority INTEGER
);

CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    role VARCHAR(100),
    joined_at DATE
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_name VARCHAR(255),
    assigned_to INTEGER REFERENCES employees(employee_id),
    due_date DATE,
    completed BOOLEAN DEFAULT FALSE,
    estimated_hours INTEGER
);

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN office_building VARCHAR(50);
ALTER TABLE employees ADD COLUMN department_id INTEGER;
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE departments ADD COLUMN established_date DATE;
ALTER TABLE projects ADD COLUMN client_name VARCHAR(255);
ALTER TABLE projects ADD COLUMN contract_value NUMERIC(15, 2);
ALTER TABLE project_tasks ADD COLUMN priority_level VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN difficulty_score INTEGER;

GRANT SELECT, INSERT, UPDATE ON employees TO project_manager;
GRANT SELECT, INSERT, UPDATE ON departments TO project_manager;
GRANT SELECT, INSERT, UPDATE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_members TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO project_manager;
GRANT SELECT ON employees TO data_analyst;
GRANT SELECT ON departments TO data_analyst;
GRANT SELECT ON projects TO data_analyst;
GRANT SELECT ON project_members TO data_analyst;
GRANT SELECT ON project_tasks TO data_analyst;

INSERT INTO employees (first_name, last_name, email, hire_date, salary) VALUES ('Alice', 'Smith', 'alice.smith@corp.com', '2020-01-15', 85000.00);
INSERT INTO employees (first_name, last_name, email, hire_date, salary) VALUES ('Bob', 'Jones', 'bob.jones@corp.com', '2019-05-22', 92000.00);
INSERT INTO employees (first_name, last_name, email, hire_date, salary) VALUES ('Charlie', 'Brown', 'charlie.b@corp.com', '2021-03-10', 75000.00);
INSERT INTO employees (first_name, last_name, email, hire_date, salary) VALUES ('Diana', 'Prince', 'diana.p@corp.com', '2018-11-01', 105000.00);
INSERT INTO employees (first_name, last_name, email, hire_date, salary) VALUES ('Edward', 'Norton', 'ed.n@corp.com', '2022-07-19', 68000.00);

INSERT INTO departments (dept_name, location, manager_id, budget) VALUES ('Engineering', 'Building A', 1, 500000.00);
INSERT INTO departments (dept_name, location, manager_id, budget) VALUES ('Marketing', 'Building B', 2, 300000.00);
INSERT INTO departments (dept_name, location, manager_id, budget) VALUES ('Sales', 'Building C', 4, 400000.00);

INSERT INTO projects (project_name, dept_id, start_date, status, priority) VALUES ('Cloud Migration', 1, '2023-01-01', 'Active', 1);
INSERT INTO projects (project_name, dept_id, start_date, status, priority) VALUES ('Brand Refresh', 2, '2023-02-15', 'Planning', 2);
INSERT INTO projects (project_name, dept_id, start_date, status, priority) VALUES ('Client Expansion', 3, '2023-03-01', 'Active', 1);

INSERT INTO project_tasks (project_id, task_name, assigned_to, due_date, estimated_hours) VALUES (1, 'Database Schema Update', 1, '2023-06-01', 40);
INSERT INTO project_tasks (project_id, task_name, assigned_to, due_date, estimated_hours) VALUES (1, 'Load Balancer Config', 3, '2023-06-15', 20);
INSERT INTO project_tasks (project_id, task_name, assigned_to, due_date, estimated_hours) VALUES (2, 'Logo Design', 5, '2023-07-01', 60);

INSERT INTO project_members (project_id, employee_id, role, joined_at) VALUES (1, 1, 'Lead', '2023-01-01');
INSERT INTO project_members (project_id, employee_id, role, joined_at) VALUES (1, 3, 'Support', '2023-01-05');
INSERT INTO project_members (project_id, employee_id, role, joined_at) VALUES (2, 5, 'Designer', '2023-02-15');

ALTER TABLE employees ALTER COLUMN is_active SET DEFAULT true;
ALTER TABLE projects ALTER COLUMN status SET DEFAULT 'Pending';
ALTER TABLE project_tasks ALTER COLUMN completed SET DEFAULT false;

SELECT count(*) FROM employees;
SELECT count(*) FROM projects;
SELECT count(*) FROM project_tasks;
SELECT sum(salary) FROM employees;
SELECT avg(salary) FROM employees;
SELECT dept_name FROM departments;
SELECT project_name FROM projects WHERE status = 'Active';
SELECT task_name FROM project_tasks WHERE estimated_hours > 30;
SELECT first_name, last_name FROM employees WHERE salary > 80000;
SELECT * FROM employees;
SELECT * FROM departments;
SELECT * FROM projects;
SELECT * FROM project_tasks;
SELECT * FROM project_members;