DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_user;
DROP ROLE IF EXISTS analyst_user;

CREATE TABLE departments (
    department_id INTEGER PRIMARY KEY,
    department_name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    location VARCHAR(100),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    employee_id INTEGER PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    department_id INTEGER REFERENCES departments(department_id),
    hire_date DATE,
    salary INTEGER,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(255),
    start_date DATE,
    end_date DATE,
    department_id INTEGER REFERENCES departments(department_id),
    status VARCHAR(50)
);

CREATE TABLE tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_description TEXT,
    priority INTEGER,
    due_date DATE,
    completed BOOLEAN DEFAULT FALSE
);

CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    employee_id INTEGER REFERENCES employees(employee_id),
    project_id INTEGER REFERENCES projects(project_id),
    role_name VARCHAR(100),
    assigned_date DATE
);

CREATE ROLE manager_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE analyst_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO manager_user;
GRANT SELECT, INSERT, UPDATE ON employees TO manager_user;
GRANT SELECT, INSERT, UPDATE ON projects TO manager_user;
GRANT SELECT, INSERT, UPDATE ON tasks TO manager_user;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO manager_user;

GRANT SELECT ON departments TO analyst_user;
GRANT SELECT ON employees TO analyst_user;
GRANT SELECT ON projects TO analyst_user;
GRANT SELECT ON tasks TO analyst_user;
GRANT SELECT ON project_assignments TO analyst_user;

ALTER TABLE departments ADD COLUMN internal_code VARCHAR(50);
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN estimated_hours INTEGER;
ALTER TABLE tasks ADD COLUMN created_by VARCHAR(100);
ALTER TABLE project_assignments ADD COLUMN efficiency_rating INTEGER;

INSERT INTO departments (department_id, department_name, budget, location, internal_code) VALUES (1, 'Engineering', 500000.00, 'Building A', 'ENG-001');
INSERT INTO departments (department_id, department_name, budget, location, internal_code) VALUES (2, 'Marketing', 250000.00, 'Building B', 'MKT-001');
INSERT INTO departments (department_id, department_name, budget, location, internal_code) VALUES (3, 'HR', 100000.00, 'Building C', 'HR-001');

INSERT INTO employees (employee_id, first_name, last_name, email, department_id, hire_date, salary, is_active, phone_number) VALUES (101, 'Alice', 'Smith', 'alice@company.com', 1, '2020-01-15', 85000, TRUE, '555-0101');
INSERT INTO employees (employee_id, first_name, last_name, email, department_id, hire_date, salary, is_active, phone_number) VALUES (102, 'Bob', 'Jones', 'bob@company.com', 2, '2021-03-22', 70000, TRUE, '555-0102');
INSERT INTO employees (employee_id, first_name, last_name, email, department_id, hire_date, salary, is_active, phone_number) VALUES (103, 'Charlie', 'Brown', 'charlie@company.com', 1, '2022-06-10', 95000, TRUE, '555-0103');

INSERT INTO projects (project_id, project_name, start_date, end_date, department_id, status, estimated_hours) VALUES (1, 'Alpha', '2023-01-01', '2023-12-31', 1, 'Active', 1000);
INSERT INTO projects (project_id, project_name, start_date, end_date, department_id, status, estimated_hours) VALUES (2, 'Beta', '2023-02-01', '2024-02-01', 2, 'Planning', 500);

INSERT INTO tasks (task_id, project_id, task_description, priority, due_date, completed, created_by) VALUES (1, 1, 'Architecture Design', 1, '2023-03-01', FALSE, 'Manager');
INSERT INTO tasks (task_id, project_id, task_description, priority, due_date, completed, created_by) VALUES (2, 1, 'Database Schema', 1, '2023-04-01', FALSE, 'Manager');
INSERT INTO tasks (task_id, project_id, task_description, priority, due_date, completed, created_by) VALUES (3, 2, 'Content Creation', 2, '2023-05-01', FALSE, 'Supervisor');

INSERT INTO project_assignments (assignment_id, employee_id, project_id, role_name, assigned_date, efficiency_rating) VALUES (1, 101, 1, 'Lead Dev', '2023-01-05', 9);
INSERT INTO project_assignments (assignment_id, employee_id, project_id, role_name, assigned_date, efficiency_rating) VALUES (2, 103, 1, 'Senior Dev', '2023-01-05', 8);
INSERT INTO project_assignments (assignment_id, employee_id, project_id, role_name, assigned_date, efficiency_rating) VALUES (3, 102, 2, 'Coordinator', '2023-02-05', 7);

ALTER TABLE departments ALTER COLUMN location SET DEFAULT 'TBD';
ALTER TABLE employees ALTER COLUMN is_active SET DEFAULT TRUE;
ALTER TABLE projects ALTER COLUMN status SET DEFAULT 'Not Started';
ALTER TABLE tasks ALTER COLUMN completed SET DEFAULT FALSE;
ALTER TABLE project_assignments ALTER COLUMN assigned_date SET DEFAULT CURRENT_DATE;