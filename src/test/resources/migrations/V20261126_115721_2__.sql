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
    office_location VARCHAR(255),
    budget_allocation DECIMAL(15, 2),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE employees (
    employee_id INTEGER PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    salary DECIMAL(12, 2),
    department_id INTEGER,
    hire_date DATE,
    years_of_experience INTEGER,
    job_title VARCHAR(100)
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(255),
    start_date DATE,
    end_date DATE,
    total_budget DECIMAL(15, 2),
    department_id INTEGER
);

CREATE TABLE tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER,
    task_description TEXT,
    priority_level INTEGER,
    deadline TIMESTAMP,
    is_completed BOOLEAN DEFAULT FALSE
);

CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    employee_id INTEGER,
    project_id INTEGER,
    assignment_role VARCHAR(100),
    hours_allocated INTEGER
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

INSERT INTO departments VALUES (1, 'Engineering', 'Building A', 500000.00, CURRENT_TIMESTAMP, TRUE);
INSERT INTO departments VALUES (2, 'Marketing', 'Building B', 200000.00, CURRENT_TIMESTAMP, TRUE);
INSERT INTO departments VALUES (3, 'Human Resources', 'Building C', 150000.00, CURRENT_TIMESTAMP, TRUE);

INSERT INTO employees VALUES (101, 'Alice', 'Smith', 'alice@company.com', 85000.00, 1, '2020-01-15', 5, 'Senior Engineer');
INSERT INTO employees VALUES (102, 'Bob', 'Jones', 'bob@company.com', 75000.00, 1, '2021-03-22', 3, 'Junior Engineer');
INSERT INTO employees VALUES (103, 'Charlie', 'Brown', 'charlie@company.com', 65000.00, 2, '2019-06-10', 4, 'Marketing Specialist');
INSERT INTO employees VALUES (104, 'Diana', 'Prince', 'diana@company.com', 95000.00, 3, '2018-11-01', 6, 'HR Manager');

INSERT INTO projects VALUES (10, 'Cloud Migration', '2023-01-01', '2023-12-31', 100000.00, 1);
INSERT INTO projects VALUES (11, 'Brand Refresh', '2023-02-01', '2023-08-01', 50000.00, 2);

INSERT INTO tasks VALUES (1001, 10, 'Setup VPC', 1, '2023-02-01 17:00:00', TRUE);
INSERT INTO tasks VALUES (1002, 10, 'Database Migration', 1, '2023-06-01 17:00:00', FALSE);
INSERT INTO tasks VALUES (1003, 11, 'Design new logos', 2, '2023-03-15 17:00:00', FALSE);

INSERT INTO project_assignments VALUES (1, 101, 10, 'Lead Developer', 40);
INSERT INTO project_assignments VALUES (2, 102, 10, 'Support Developer', 20);
INSERT INTO project_assignments VALUES (3, 103, 11, 'Project Manager', 30);

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN tax_id VARCHAR(50);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE employees ADD COLUMN status_code INTEGER;
ALTER TABLE projects ADD COLUMN status VARCHAR(50);
ALTER TABLE projects ADD COLUMN priority VARCHAR(20);
ALTER TABLE projects ADD COLUMN owner_id INTEGER;
ALTER TABLE projects ADD COLUMN risk_level VARCHAR(20);
ALTER TABLE tasks ADD COLUMN assigned_to INTEGER;
ALTER TABLE tasks ADD COLUMN created_by INTEGER;
ALTER TABLE tasks ADD COLUMN updated_at TIMESTAMP;
ALTER TABLE tasks ADD COLUMN note TEXT;
ALTER TABLE departments ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE departments ADD COLUMN department_head_id INTEGER;
ALTER TABLE departments ADD COLUMN parent_department_id INTEGER;
ALTER TABLE departments ADD COLUMN floor_number INTEGER;
ALTER TABLE project_assignments ADD COLUMN start_date DATE;
ALTER TABLE project_assignments ADD COLUMN end_date DATE;
ALTER TABLE project_assignments ADD COLUMN hours_worked INTEGER;
ALTER TABLE project_assignments ADD COLUMN status VARCHAR(20);

ALTER TABLE employees ALTER COLUMN first_name SET NOT NULL;
ALTER TABLE employees ALTER COLUMN last_name SET NOT NULL;
ALTER TABLE projects ALTER COLUMN project_name SET NOT NULL;
ALTER TABLE tasks ALTER COLUMN task_description SET NOT NULL;
ALTER TABLE departments ALTER COLUMN department_name SET NOT NULL;

INSERT INTO departments (department_id, department_name, office_location, budget_allocation, created_at, is_active, phone_number, department_head_id, parent_department_id, floor_number) VALUES (4, 'Operations', 'Building D', 300000.00, CURRENT_TIMESTAMP, TRUE, '555-0100', 104, 1, 2);
INSERT INTO departments (department_id, department_name, office_location, budget_allocation, created_at, is_active, phone_number, department_head_id, parent_department_id, floor_number) VALUES (5, 'Legal', 'Building E', 100000.00, CURRENT_TIMESTAMP, TRUE, '555-0101', 104, 3, 3);
INSERT INTO departments (department_id, department_name, office_location, budget_allocation, created_at, is_active, phone_number, department_head_id, parent_department_id, floor_number) VALUES (6, 'Sales', 'Building F', 400000.00, CURRENT_TIMESTAMP, TRUE, '555-0102', 103, 2, 1);
INSERT INTO departments (department_id, department_name, office_location, budget_allocation, created_at, is_active, phone_number, department_head_id, parent_department_id, floor_number) VALUES (7, 'Support', 'Building G', 200000.00, CURRENT_TIMESTAMP, TRUE, '555-0103', 102, 1, 1);
INSERT INTO departments (department_id, department_name, office_location, budget_allocation, created_at, is_active, phone_number, department_head_id, parent_department_id, floor_number) VALUES (8, 'Finance', 'Building H', 250000.00, CURRENT_TIMESTAMP, TRUE, '555-0104', 101, 3, 2);