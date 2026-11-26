DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS project_analyst;

CREATE TABLE employees (
    employee_id INTEGER PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    hire_date DATE,
    salary NUMERIC(15, 2),
    is_active BOOLEAN DEFAULT TRUE,
    department_code VARCHAR(50),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE departments (
    department_id INTEGER PRIMARY KEY,
    department_name VARCHAR(100),
    location VARCHAR(100),
    manager_id INTEGER
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(200),
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    status VARCHAR(50),
    priority INTEGER,
    owner_id INTEGER
);

CREATE TABLE project_members (
    member_id INTEGER PRIMARY KEY,
    project_id INTEGER,
    employee_id INTEGER,
    role_description VARCHAR(255),
    join_date DATE
);

CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER,
    task_name VARCHAR(255),
    description TEXT,
    assigned_to INTEGER,
    due_date DATE,
    completed BOOLEAN DEFAULT FALSE,
    estimated_hours INTEGER,
    actual_hours INTEGER,
    complexity_level INTEGER
);

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER project_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON employees TO project_manager;
GRANT SELECT, INSERT, UPDATE ON departments TO project_manager;
GRANT SELECT, INSERT, UPDATE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_members TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO project_manager;

GRANT SELECT ON employees TO project_analyst;
GRANT SELECT ON departments TO project_analyst;
GRANT SELECT ON projects TO project_analyst;
GRANT SELECT ON project_tasks TO project_analyst;

ALTER TABLE employees ALTER COLUMN first_name SET DATA TYPE VARCHAR(150);
ALTER TABLE employees ALTER COLUMN last_name SET DATA TYPE VARCHAR(150);
ALTER TABLE projects ALTER COLUMN project_name SET DATA TYPE VARCHAR(250);
ALTER TABLE project_tasks ALTER COLUMN task_name SET DATA TYPE VARCHAR(500);

INSERT INTO departments (department_id, department_name, location, manager_id) VALUES (1, 'Engineering', 'Building A', 101);
INSERT INTO departments (department_id, department_name, location, manager_id) VALUES (2, 'Marketing', 'Building B', 102);
INSERT INTO departments (department_id, department_name, location, manager_id) VALUES (3, 'Human Resources', 'Building C', 103);
INSERT INTO departments (department_id, department_name, location, manager_id) VALUES (4, 'Finance', 'Building D', 104);
INSERT INTO departments (department_id, department_name, location, manager_id) VALUES (5, 'Sales', 'Building E', 105);

INSERT INTO employees (employee_id, first_name, last_name, email, hire_date, salary, department_code) VALUES (101, 'John', 'Doe', 'john.doe@example.com', '2020-01-01', 80000.00, 'ENG');
INSERT INTO employees (employee_id, first_name, last_name, email, hire_date, salary, department_code) VALUES (102, 'Jane', 'Smith', 'jane.smith@example.com', '2020-02-01', 75000.00, 'MKT');
INSERT INTO employees (employee_id, first_name, last_name, email, hire_date, salary, department_code) VALUES (103, 'Alice', 'Johnson', 'alice.j@example.com', '2021-03-01', 70000.00, 'HR');
INSERT INTO employees (employee_id, first_name, last_name, email, hire_date, salary, department_code) VALUES (104, 'Bob', 'Brown', 'bob.b@example.com', '2021-04-01', 85000.00, 'FIN');
INSERT INTO employees (employee_id, first_name, last_name, email, hire_date, salary, department_code) VALUES (105, 'Charlie', 'Davis', 'charlie.d@example.com', '2022-05-01', 65000.00, 'SAL');

INSERT INTO projects (project_id, project_name, budget, start_date, status, priority, owner_id) VALUES (1, 'Cloud Migration', 500000.00, '2023-01-01', 'ACTIVE', 1, 101);
INSERT INTO projects (project_id, project_name, budget, start_date, status, priority, owner_id) VALUES (2, 'New Website', 100000.00, '2023-02-01', 'PLANNING', 2, 102);
INSERT INTO projects (project_id, project_name, budget, start_date, status, priority, owner_id) VALUES (3, 'HR Portal', 50000.00, '2023-03-01', 'ACTIVE', 3, 103);
INSERT INTO projects (project_id, project_name, budget, start_date, status, priority, owner_id) VALUES (4, 'Audit 2024', 20000.00, '2023-04-01', 'HOLD', 1, 104);
INSERT INTO projects (project_id, project_name, budget, start_date, status, priority, owner_id) VALUES (5, 'Q3 Sales Campaign', 300000.00, '2023-05-01', 'ACTIVE', 2, 105);

INSERT INTO project_tasks (task_id, project_id, task_name, description, assigned_to, due_date, estimated_hours, complexity_level) VALUES (1, 1, 'Architecture Review', 'Review AWS cloud architecture', 101, '2023-06-01', 40, 5);
INSERT INTO project_tasks (task_id, project_id, task_name, description, assigned_to, due_date, estimated_hours, complexity_level) VALUES (2, 2, 'Design Mockups', 'Create wireframes for homepage', 102, '2023-07-01', 80, 4);
INSERT INTO project_tasks (task_id, project_id, task_name, description, assigned_to, due_date, estimated_hours, complexity_level) VALUES (3, 3, 'Backend Setup', 'Set up database schema', 103, '2023-08-01', 20, 3);
INSERT INTO project_tasks (task_id, project_id, task_name, description, assigned_to, due_date, estimated_hours, complexity_level) VALUES (4, 4, 'Data Collection', 'Gather financial records', 104, '2023-09-01', 120, 5);
INSERT INTO project_tasks (task_id, project_id, task_name, description, assigned_to, due_date, estimated_hours, complexity_level) VALUES (5, 5, 'Client Outreach', 'Email campaign blast', 105, '2023-10-01', 10, 2);

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN address TEXT;
ALTER TABLE employees ADD COLUMN city VARCHAR(100);
ALTER TABLE employees ADD COLUMN country VARCHAR(100);
ALTER TABLE employees ADD COLUMN zip_code VARCHAR(20);
ALTER TABLE projects ADD COLUMN region VARCHAR(50);
ALTER TABLE projects ADD COLUMN cost_center VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN priority_label VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN is_billable BOOLEAN DEFAULT TRUE;
ALTER TABLE project_tasks ADD COLUMN category VARCHAR(50);