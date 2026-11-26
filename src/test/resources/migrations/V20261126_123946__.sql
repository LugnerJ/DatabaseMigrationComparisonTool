DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS analyst_role;
DROP USER IF EXISTS alice_user;
DROP USER IF EXISTS bob_user;

CREATE ROLE manager_role;
CREATE ROLE analyst_role;

CREATE USER alice_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER bob_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT manager_role TO alice_user;
GRANT analyst_role TO bob_user;

CREATE TABLE departments (
    department_id INT PRIMARY KEY,
    department_name VARCHAR(100) NOT NULL,
    location VARCHAR(100),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    employee_id INT PRIMARY KEY,
    first_name VARCHAR(50),
    last_name VARCHAR(50),
    email VARCHAR(100) UNIQUE,
    hire_date DATE,
    salary NUMERIC(12, 2),
    department_id INT REFERENCES departments(department_id),
    job_title VARCHAR(50),
    is_active BOOLEAN DEFAULT TRUE,
    rating FLOAT
);

CREATE TABLE projects (
    project_id INT PRIMARY KEY,
    project_name VARCHAR(150),
    start_date DATE,
    end_date DATE,
    department_id INT REFERENCES departments(department_id),
    status VARCHAR(20),
    priority INT,
    manager_id INT REFERENCES employees(employee_id),
    total_hours_estimated INT,
    budget_allocated NUMERIC(15, 2)
);

CREATE TABLE project_tasks (
    task_id INT PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    task_name VARCHAR(200),
    description TEXT,
    assigned_to INT REFERENCES employees(employee_id),
    due_date DATE,
    is_completed BOOLEAN DEFAULT FALSE,
    complexity_level INT
);

CREATE TABLE project_assignments (
    assignment_id INT PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    employee_id INT REFERENCES employees(employee_id),
    role_description VARCHAR(100),
    hours_worked INT,
    start_date DATE,
    notes TEXT
);

GRANT SELECT, INSERT, UPDATE ON departments TO manager_role;
GRANT SELECT, INSERT, UPDATE ON employees TO manager_role;
GRANT SELECT, INSERT, UPDATE ON projects TO manager_role;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO manager_role;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO manager_role;
GRANT SELECT ON departments TO analyst_role;
GRANT SELECT ON employees TO analyst_role;
GRANT SELECT ON projects TO analyst_role;
GRANT SELECT ON project_tasks TO analyst_role;
GRANT SELECT ON project_assignments TO analyst_role;

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN office_number VARCHAR(10);
ALTER TABLE employees ADD COLUMN supervisor_id INT;
ALTER TABLE projects ADD COLUMN project_code VARCHAR(10);
ALTER TABLE projects ADD COLUMN client_name VARCHAR(100);
ALTER TABLE projects ADD COLUMN phase VARCHAR(20);
ALTER TABLE projects ADD COLUMN last_audit_date TIMESTAMP;
ALTER TABLE project_tasks ADD COLUMN priority_score FLOAT;
ALTER TABLE project_tasks ADD COLUMN resource_dependency TEXT;
ALTER TABLE project_tasks ADD COLUMN milestone_flag BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(5);
ALTER TABLE departments ADD COLUMN head_of_department INT;
ALTER TABLE departments ADD COLUMN active_flag BOOLEAN DEFAULT TRUE;

INSERT INTO departments VALUES (1, 'Engineering', 'Building A', 500000.00, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP, 'ENG', 101, TRUE);
INSERT INTO departments VALUES (2, 'Sales', 'Building B', 250000.00, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP, 'SAL', 201, TRUE);
INSERT INTO employees VALUES (101, 'John', 'Doe', 'jdoe@example.com', '2020-01-01', 85000.00, 1, 'Manager', TRUE, 4.5, '555-0101', 'A101', NULL);
INSERT INTO employees VALUES (102, 'Jane', 'Smith', 'jsmith@example.com', '2021-05-15', 75000.00, 1, 'Developer', TRUE, 4.8, '555-0102', 'A102', 101);
INSERT INTO projects VALUES (5001, 'System Migration', '2023-01-01', '2023-12-31', 1, 'Active', 1, 101, 1000, 50000.00, 'MIG-01', 'Acme Corp', 'Planning', CURRENT_TIMESTAMP);
INSERT INTO project_tasks VALUES (1001, 5001, 'Setup Database', 'Install PG16', 102, '2023-02-01', FALSE, 5, 8.5, 'None', FALSE);
INSERT INTO project_assignments VALUES (9001, 5001, 102, 'Lead Dev', 120, '2023-01-10', 'Primary assigned developer');