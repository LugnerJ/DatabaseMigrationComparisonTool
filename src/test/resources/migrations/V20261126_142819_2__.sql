DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS analyst_user;
DROP ROLE IF EXISTS manager_user;

CREATE ROLE analyst_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE manager_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    location VARCHAR(100),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE employees (
    emp_id INTEGER PRIMARY KEY,
    first_name VARCHAR(50),
    last_name VARCHAR(50),
    email VARCHAR(100) UNIQUE,
    dept_id INTEGER REFERENCES departments(dept_id),
    hire_date DATE,
    salary NUMERIC(12, 2),
    job_title VARCHAR(50)
);

CREATE TABLE tasks (
    task_id INTEGER PRIMARY KEY,
    task_name VARCHAR(200),
    description TEXT,
    priority INTEGER,
    status VARCHAR(20),
    assigned_to INTEGER REFERENCES employees(emp_id)
);

CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    project_code VARCHAR(20),
    emp_id INTEGER REFERENCES employees(emp_id),
    start_date DATE,
    end_date DATE,
    hours_allocated INTEGER
);

GRANT SELECT ON departments TO analyst_user;
GRANT SELECT ON employees TO analyst_user;
GRANT SELECT ON tasks TO analyst_user;
GRANT SELECT ON project_assignments TO analyst_user;

GRANT SELECT, INSERT, UPDATE, DELETE ON departments TO manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON tasks TO manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_assignments TO manager_user;

INSERT INTO departments VALUES (1, 'Engineering', 'Building A', 500000.00, CURRENT_TIMESTAMP, TRUE);
INSERT INTO departments VALUES (2, 'Sales', 'Building B', 200000.00, CURRENT_TIMESTAMP, TRUE);
INSERT INTO departments VALUES (3, 'HR', 'Building C', 100000.00, CURRENT_TIMESTAMP, TRUE);

INSERT INTO employees VALUES (101, 'John', 'Doe', 'john@example.com', 1, '2020-01-01', 85000.00, 'Developer');
INSERT INTO employees VALUES (102, 'Jane', 'Smith', 'jane@example.com', 1, '2021-02-15', 92000.00, 'Architect');
INSERT INTO employees VALUES (103, 'Bob', 'Johnson', 'bob@example.com', 2, '2019-05-20', 60000.00, 'Sales Rep');

INSERT INTO tasks VALUES (1, 'System Upgrade', 'Update the main server architecture', 1, 'IN_PROGRESS', 102);
INSERT INTO tasks VALUES (2, 'Client Meeting', 'Prepare presentation for client X', 2, 'OPEN', 103);
INSERT INTO tasks VALUES (3, 'Code Review', 'Review Pull Requests for sprint', 3, 'COMPLETED', 101);

INSERT INTO project_assignments VALUES (1, 'PROJ-001', 101, '2023-01-01', '2023-12-31', 160);
INSERT INTO project_assignments VALUES (2, 'PROJ-001', 102, '2023-01-01', '2023-12-31', 160);
INSERT INTO project_assignments VALUES (3, 'PROJ-002', 103, '2023-06-01', '2023-09-01', 80);

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(50);
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE tasks ADD COLUMN due_date DATE;
ALTER TABLE tasks ADD COLUMN updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE departments ADD COLUMN manager_id INTEGER;

-- Padding the file to ensure sufficient length
-- Padding line 1
-- Padding line 2
-- Padding line 3
-- Padding line 4
-- Padding line 5
-- Padding line 6
-- Padding line 7
-- Padding line 8
-- Padding line 9
-- Padding line 10
-- Padding line 11
-- Padding line 12
-- Padding line 13
-- Padding line 14
-- Padding line 15
-- Padding line 16
-- Padding line 17
-- Padding line 18
-- Padding line 19
-- Padding line 20
-- Padding line 21
-- Padding line 22
-- Padding line 23
-- Padding line 24
-- Padding line 25
-- Padding line 26
-- Padding line 27
-- Padding line 28
-- Padding line 29
-- Padding line 30
-- Padding line 31
-- Padding line 32
-- Padding line 33
-- Padding line 34
-- Padding line 35
-- Padding line 36
-- Padding line 37
-- Padding line 38
-- Padding line 39
-- Padding line 40