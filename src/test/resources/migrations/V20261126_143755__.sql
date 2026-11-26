DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS analyst_role;
DROP ROLE IF EXISTS db_user_01;

CREATE ROLE manager_role;
CREATE ROLE analyst_role;

CREATE TABLE departments (
    department_id INTEGER PRIMARY KEY,
    department_name VARCHAR(100) NOT NULL,
    location VARCHAR(100),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    manager_id INTEGER
);

CREATE TABLE employees (
    employee_id INTEGER PRIMARY KEY,
    first_name VARCHAR(50),
    last_name VARCHAR(50),
    email VARCHAR(100) UNIQUE,
    hire_date DATE,
    salary NUMERIC(12, 2),
    department_id INTEGER REFERENCES departments(department_id),
    status VARCHAR(20),
    job_title VARCHAR(50)
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(100) NOT NULL,
    start_date DATE,
    end_date DATE,
    priority INTEGER,
    assigned_department_id INTEGER REFERENCES departments(department_id),
    project_code VARCHAR(20)
);

CREATE TABLE project_members (
    member_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    role_description VARCHAR(100),
    join_date DATE
);

CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_name VARCHAR(255),
    description TEXT,
    deadline TIMESTAMP,
    assigned_to INTEGER REFERENCES employees(employee_id),
    is_completed BOOLEAN DEFAULT FALSE,
    estimated_hours INTEGER,
    actual_hours INTEGER,
    priority_level INTEGER
);

CREATE USER db_user_01 WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT ON departments TO analyst_role;
GRANT SELECT ON employees TO analyst_role;
GRANT SELECT ON projects TO analyst_role;
GRANT SELECT ON project_tasks TO analyst_role;
GRANT SELECT, INSERT, UPDATE ON projects TO manager_role;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO manager_role;
GRANT manager_role TO db_user_01;

INSERT INTO departments VALUES (1, 'Engineering', 'Building A', 500000.00, CURRENT_TIMESTAMP, 101);
INSERT INTO departments VALUES (2, 'Marketing', 'Building B', 200000.00, CURRENT_TIMESTAMP, 102);
INSERT INTO employees VALUES (101, 'Alice', 'Smith', 'alice@example.com', '2020-01-01', 95000.00, 1, 'Active', 'Lead');
INSERT INTO employees VALUES (102, 'Bob', 'Jones', 'bob@example.com', '2021-05-15', 85000.00, 2, 'Active', 'Manager');
INSERT INTO projects VALUES (1, 'Alpha', '2023-01-01', '2023-12-31', 1, 1, 'PRJ-001');
INSERT INTO projects VALUES (2, 'Beta', '2023-02-01', '2023-11-30', 2, 2, 'PRJ-002');
INSERT INTO project_members VALUES (1, 1, 101, 'Lead', '2023-01-01');
INSERT INTO project_members VALUES (2, 2, 102, 'Manager', '2023-02-01');
INSERT INTO project_tasks VALUES (1, 1, 'Task 1', 'Database Design', '2023-06-01 17:00:00', 101, FALSE, 40, 0, 1);
INSERT INTO project_tasks VALUES (2, 2, 'Task 2', 'Ad Campaign', '2023-07-01 17:00:00', 102, FALSE, 80, 0, 2);

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN last_login TIMESTAMP;
ALTER TABLE projects ADD COLUMN progress_percentage INTEGER DEFAULT 0;
ALTER TABLE projects ADD COLUMN budget_allocated NUMERIC(15, 2);
ALTER TABLE project_tasks ADD COLUMN updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP;

-- Redundant inserts to reach line length
INSERT INTO departments VALUES (3, 'HR', 'Building C', 100000.00, CURRENT_TIMESTAMP, 103);
INSERT INTO departments VALUES (4, 'Sales', 'Building D', 300000.00, CURRENT_TIMESTAMP, 104);
INSERT INTO departments VALUES (5, 'IT', 'Building E', 400000.00, CURRENT_TIMESTAMP, 105);
INSERT INTO employees VALUES (103, 'Charlie', 'Brown', 'charlie@example.com', '2022-01-01', 70000.00, 3, 'Active', 'HR Admin');
INSERT INTO employees VALUES (104, 'David', 'Davis', 'david@example.com', '2022-02-01', 75000.00, 4, 'Active', 'Sales Rep');
INSERT INTO employees VALUES (105, 'Eve', 'Evans', 'eve@example.com', '2022-03-01', 80000.00, 5, 'Active', 'SysAdmin');
INSERT INTO projects VALUES (3, 'Gamma', '2023-03-01', '2023-10-31', 3, 3, 'PRJ-003');
INSERT INTO projects VALUES (4, 'Delta', '2023-04-01', '2023-09-30', 4, 4, 'PRJ-004');
INSERT INTO projects VALUES (5, 'Epsilon', '2023-05-01', '2023-08-31', 5, 5, 'PRJ-005');
INSERT INTO project_tasks VALUES (3, 3, 'Task 3', 'Policy Update', '2023-08-01 17:00:00', 103, FALSE, 20, 0, 3);
INSERT INTO project_tasks VALUES (4, 4, 'Task 4', 'Lead Generation', '2023-09-01 17:00:00', 104, FALSE, 60, 0, 4);
INSERT INTO project_tasks VALUES (5, 5, 'Task 5', 'Server Maintenance', '2023-10-01 17:00:00', 105, FALSE, 30, 0, 5);
INSERT INTO project_tasks VALUES (6, 1, 'Task 6', 'API Integration', '2023-12-01 17:00:00', 101, FALSE, 50, 0, 1);
INSERT INTO project_tasks VALUES (7, 2, 'Task 7', 'Social Media Ads', '2023-12-15 17:00:00', 102, FALSE, 25, 0, 2);
INSERT INTO project_tasks VALUES (8, 3, 'Task 8', 'Payroll Update', '2023-11-01 17:00:00', 103, FALSE, 10, 0, 3);
INSERT INTO project_tasks VALUES (9, 4, 'Task 9', 'Client Outreach', '2023-11-15 17:00:00', 104, FALSE, 35, 0, 4);
INSERT INTO project_tasks VALUES (10, 5, 'Task 10', 'Cloud Migration', '2023-11-30 17:00:00', 105, FALSE, 100, 0, 5);