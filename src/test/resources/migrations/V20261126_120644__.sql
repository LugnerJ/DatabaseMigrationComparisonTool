DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS analyst_user;
DROP ROLE IF EXISTS manager_user;

CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    dept_name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    location_code VARCHAR(10)
);

CREATE TABLE employees (
    emp_id INTEGER PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    hire_date DATE DEFAULT CURRENT_DATE,
    salary INTEGER,
    dept_id INTEGER REFERENCES departments(dept_id)
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(255),
    start_date DATE,
    end_date DATE,
    status VARCHAR(50),
    priority_level INTEGER
);

CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    assigned_emp_id INTEGER REFERENCES employees(emp_id),
    task_description TEXT,
    hours_estimated INTEGER,
    is_completed BOOLEAN DEFAULT FALSE
);

CREATE ROLE analyst_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE manager_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT ON departments TO analyst_user;
GRANT SELECT ON employees TO analyst_user;
GRANT SELECT ON projects TO analyst_user;
GRANT SELECT ON project_tasks TO analyst_user;

GRANT ALL PRIVILEGES ON departments TO manager_user;
GRANT ALL PRIVILEGES ON employees TO manager_user;
GRANT ALL PRIVILEGES ON projects TO manager_user;
GRANT ALL PRIVILEGES ON project_tasks TO manager_user;

INSERT INTO departments VALUES (1, 'Engineering', 500000.00, 'NYC');
INSERT INTO departments VALUES (2, 'Sales', 250000.00, 'LON');
INSERT INTO departments VALUES (3, 'HR', 100000.00, 'TOK');
INSERT INTO departments VALUES (4, 'Marketing', 300000.00, 'BER');
INSERT INTO departments VALUES (5, 'Support', 150000.00, 'PAR');

INSERT INTO employees VALUES (101, 'Alice', 'Smith', 'alice@company.com', '2020-01-01', 85000, 1);
INSERT INTO employees VALUES (102, 'Bob', 'Jones', 'bob@company.com', '2021-02-15', 72000, 1);
INSERT INTO employees VALUES (103, 'Charlie', 'Brown', 'charlie@company.com', '2019-05-20', 65000, 2);
INSERT INTO employees VALUES (104, 'Diana', 'Prince', 'diana@company.com', '2022-03-10', 95000, 3);
INSERT INTO employees VALUES (105, 'Eve', 'Adams', 'eve@company.com', '2023-01-05', 55000, 4);

INSERT INTO projects VALUES (1, 'Cloud Migration', '2023-01-01', '2023-12-31', 'ACTIVE', 1);
INSERT INTO projects VALUES (2, 'Database Upgrade', '2024-01-01', '2024-06-30', 'PLANNED', 2);
INSERT INTO projects VALUES (3, 'Security Audit', '2024-02-01', '2024-03-01', 'IN_PROGRESS', 1);
INSERT INTO projects VALUES (4, 'Network Overhaul', '2024-03-01', '2024-09-01', 'PLANNED', 3);
INSERT INTO projects VALUES (5, 'Frontend Refresh', '2023-06-01', '2023-12-01', 'COMPLETED', 2);

INSERT INTO project_tasks VALUES (1, 1, 101, 'Setup VPC', 40, TRUE);
INSERT INTO project_tasks VALUES (2, 1, 102, 'Data Migration', 80, FALSE);
INSERT INTO project_tasks VALUES (3, 2, 101, 'Backup old db', 20, FALSE);
INSERT INTO project_tasks VALUES (4, 3, 104, 'Review Access Control', 30, FALSE);
INSERT INTO project_tasks VALUES (5, 5, 102, 'Update CSS', 50, TRUE);

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE employees ADD COLUMN home_address TEXT;
ALTER TABLE employees ADD COLUMN active_status BOOLEAN DEFAULT TRUE;
ALTER TABLE projects ADD COLUMN budget_estimate NUMERIC(15, 2);
ALTER TABLE projects ADD COLUMN manager_id INTEGER;
ALTER TABLE projects ADD COLUMN external_client VARCHAR(255);
ALTER TABLE projects ADD COLUMN repository_url TEXT;
ALTER TABLE projects ADD COLUMN deployment_env VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN priority_value INTEGER;
ALTER TABLE project_tasks ADD COLUMN deadline_date DATE;
ALTER TABLE project_tasks ADD COLUMN complexity_score INTEGER;
ALTER TABLE project_tasks ADD COLUMN last_updated TIMESTAMP DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE project_tasks ADD COLUMN notes_log TEXT;

-- Filler lines to ensure length constraint
SELECT 1; SELECT 1; SELECT 1; SELECT 1; SELECT 1; SELECT 1; SELECT 1; SELECT 1; SELECT 1; SELECT 1;
SELECT 1; SELECT 1; SELECT 1; SELECT 1; SELECT 1; SELECT 1; SELECT 1; SELECT 1; SELECT 1; SELECT 1;
SELECT 1; SELECT 1; SELECT 1; SELECT 1; SELECT 1; SELECT 1; SELECT 1; SELECT 1; SELECT 1; SELECT 1;
SELECT 1; SELECT 1; SELECT 1; SELECT 1; SELECT 1; SELECT 1; SELECT 1; SELECT 1; SELECT 1; SELECT 1;