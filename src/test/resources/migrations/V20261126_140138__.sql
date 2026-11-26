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
    location VARCHAR(255),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    employee_id INTEGER PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    department_id INTEGER REFERENCES departments(department_id),
    hire_date DATE,
    salary NUMERIC(12, 2)
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    status VARCHAR(50),
    manager_id INTEGER REFERENCES employees(employee_id)
);

CREATE TABLE tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_description TEXT,
    priority INTEGER,
    deadline TIMESTAMP,
    is_completed BOOLEAN DEFAULT FALSE
);

CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    employee_id INTEGER REFERENCES employees(employee_id),
    project_id INTEGER REFERENCES projects(project_id),
    hours_allocated NUMERIC(5, 2),
    role VARCHAR(100)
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
ALTER TABLE departments ADD COLUMN region_id INTEGER;
ALTER TABLE departments ADD COLUMN manager_email VARCHAR(255);
ALTER TABLE departments ADD COLUMN floor_number INTEGER;
ALTER TABLE departments ADD COLUMN building_code VARCHAR(10);

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN active_status BOOLEAN DEFAULT TRUE;
ALTER TABLE employees ADD COLUMN home_address TEXT;
ALTER TABLE employees ADD COLUMN emergency_contact_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN emergency_contact_phone VARCHAR(20);

ALTER TABLE projects ADD COLUMN priority_level INTEGER;
ALTER TABLE projects ADD COLUMN estimated_cost NUMERIC(15, 2);
ALTER TABLE projects ADD COLUMN actual_cost NUMERIC(15, 2);
ALTER TABLE projects ADD COLUMN progress_percentage NUMERIC(5, 2);
ALTER TABLE projects ADD COLUMN client_name VARCHAR(255);

ALTER TABLE tasks ADD COLUMN created_by_user VARCHAR(100);
ALTER TABLE tasks ADD COLUMN last_modified_date TIMESTAMP;
ALTER TABLE tasks ADD COLUMN notes TEXT;
ALTER TABLE tasks ADD COLUMN dependencies_id INTEGER;
ALTER TABLE tasks ADD COLUMN effort_estimate_hours NUMERIC(5, 2);

ALTER TABLE project_assignments ADD COLUMN start_date DATE;
ALTER TABLE project_assignments ADD COLUMN end_date DATE;
ALTER TABLE project_assignments ADD COLUMN cost_center VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN reporting_manager VARCHAR(100);
ALTER TABLE project_assignments ADD COLUMN comments TEXT;

INSERT INTO departments (department_id, department_name, location, budget) VALUES (1, 'Engineering', 'Building A', 500000.00);
INSERT INTO departments (department_id, department_name, location, budget) VALUES (2, 'Marketing', 'Building B', 250000.00);
INSERT INTO departments (department_id, department_name, location, budget) VALUES (3, 'HR', 'Building A', 100000.00);
INSERT INTO departments (department_id, department_name, location, budget) VALUES (4, 'Finance', 'Building C', 300000.00);
INSERT INTO departments (department_id, department_name, location, budget) VALUES (5, 'Sales', 'Building B', 400000.00);

INSERT INTO employees (employee_id, first_name, last_name, email, department_id, salary) VALUES (101, 'John', 'Doe', 'john.doe@corp.com', 1, 85000.00);
INSERT INTO employees (employee_id, first_name, last_name, email, department_id, salary) VALUES (102, 'Jane', 'Smith', 'jane.smith@corp.com', 1, 95000.00);
INSERT INTO employees (employee_id, first_name, last_name, email, department_id, salary) VALUES (103, 'Alice', 'Johnson', 'alice.j@corp.com', 2, 70000.00);
INSERT INTO employees (employee_id, first_name, last_name, email, department_id, salary) VALUES (104, 'Bob', 'Brown', 'bob.b@corp.com', 4, 75000.00);
INSERT INTO employees (employee_id, first_name, last_name, email, department_id, salary) VALUES (105, 'Charlie', 'Davis', 'charlie.d@corp.com', 5, 80000.00);

INSERT INTO projects (project_id, project_name, status, manager_id) VALUES (1001, 'Cloud Migration', 'Active', 101);
INSERT INTO projects (project_id, project_name, status, manager_id) VALUES (1002, 'Q4 Campaign', 'Planning', 103);
INSERT INTO projects (project_id, project_name, status, manager_id) VALUES (1003, 'Audit 2024', 'Active', 104);

INSERT INTO tasks (task_id, project_id, task_description, priority) VALUES (5001, 1001, 'Design Architecture', 1);
INSERT INTO tasks (task_id, project_id, task_description, priority) VALUES (5002, 1001, 'Database Schema', 1);
INSERT INTO tasks (task_id, project_id, task_description, priority) VALUES (5003, 1002, 'Market Research', 2);
INSERT INTO tasks (task_id, project_id, task_description, priority) VALUES (5004, 1003, 'Document Review', 3);
INSERT INTO tasks (task_id, project_id, task_description, priority) VALUES (5005, 1002, 'Social Media Setup', 2);

INSERT INTO project_assignments (assignment_id, employee_id, project_id, role) VALUES (9001, 101, 1001, 'Lead Architect');
INSERT INTO project_assignments (assignment_id, employee_id, project_id, role) VALUES (9002, 102, 1001, 'Developer');
INSERT INTO project_assignments (assignment_id, employee_id, project_id, role) VALUES (9003, 103, 1002, 'Coordinator');
INSERT INTO project_assignments (assignment_id, employee_id, project_id, role) VALUES (9004, 104, 1003, 'Analyst');
INSERT INTO project_assignments (assignment_id, employee_id, project_id, role) VALUES (9005, 105, 1002, 'Support');