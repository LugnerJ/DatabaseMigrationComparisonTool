DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS analyst_user;

CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    location_code VARCHAR(10)
);

CREATE TABLE employees (
    emp_id INTEGER PRIMARY KEY,
    first_name VARCHAR(50),
    last_name VARCHAR(50),
    dept_id INTEGER REFERENCES departments(dept_id),
    salary NUMERIC(12, 2),
    hire_date DATE
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(200),
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    lead_id INTEGER REFERENCES employees(emp_id)
);

CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_description TEXT,
    priority_level INTEGER,
    assigned_to INTEGER REFERENCES employees(emp_id)
);

CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    emp_id INTEGER REFERENCES employees(emp_id),
    hours_allocated NUMERIC(5, 2)
);

CREATE ROLE manager_role;
CREATE ROLE analyst_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO manager_role;
GRANT SELECT, INSERT, UPDATE ON employees TO manager_role;
GRANT SELECT, INSERT, UPDATE ON projects TO manager_role;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO manager_role;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO manager_role;

GRANT SELECT ON departments TO analyst_user;
GRANT SELECT ON employees TO analyst_user;
GRANT SELECT ON projects TO analyst_user;

INSERT INTO departments VALUES (1, 'Engineering', 'US-NY');
INSERT INTO departments VALUES (2, 'Marketing', 'US-CA');
INSERT INTO departments VALUES (3, 'HR', 'US-TX');
INSERT INTO departments VALUES (4, 'Sales', 'US-FL');
INSERT INTO departments VALUES (5, 'Legal', 'US-DC');

INSERT INTO employees VALUES (101, 'Alice', 'Smith', 1, 95000, '2020-01-15');
INSERT INTO employees VALUES (102, 'Bob', 'Jones', 1, 88000, '2021-03-22');
INSERT INTO employees VALUES (103, 'Charlie', 'Davis', 2, 75000, '2022-05-10');
INSERT INTO employees VALUES (104, 'Diana', 'Evans', 3, 72000, '2019-11-01');
INSERT INTO employees VALUES (105, 'Edward', 'Frank', 4, 82000, '2023-02-14');

INSERT INTO projects VALUES (1, 'Data Migration', 50000.00, '2023-01-01', '2023-12-31', 101);
INSERT INTO projects VALUES (2, 'UI Refresh', 30000.00, '2023-06-01', '2024-06-01', 102);
INSERT INTO projects VALUES (3, 'Global Expansion', 150000.00, '2024-01-01', '2025-01-01', 103);
INSERT INTO projects VALUES (4, 'Security Audit', 25000.00, '2023-09-01', '2023-12-01', 101);
INSERT INTO projects VALUES (5, 'Customer Retention', 45000.00, '2023-10-01', '2024-04-01', 105);

INSERT INTO project_tasks VALUES (1, 1, 'Analyze legacy schema', 1, 101);
INSERT INTO project_tasks VALUES (2, 1, 'Draft new ETL pipeline', 2, 102);
INSERT INTO project_tasks VALUES (3, 2, 'Design mockups', 1, 102);
INSERT INTO project_tasks VALUES (4, 3, 'Market research', 3, 103);
INSERT INTO project_tasks VALUES (5, 4, 'Penetration testing', 1, 101);
INSERT INTO project_tasks VALUES (6, 5, 'Client survey analysis', 2, 105);
INSERT INTO project_tasks VALUES (7, 1, 'Validation scripts', 2, 102);
INSERT INTO project_tasks VALUES (8, 2, 'User testing', 3, 101);
INSERT INTO project_tasks VALUES (9, 3, 'Regulatory compliance', 1, 103);
INSERT INTO project_tasks VALUES (10, 5, 'Email campaign', 2, 105);

INSERT INTO project_assignments VALUES (1, 1, 101, 40.0);
INSERT INTO project_assignments VALUES (2, 1, 102, 35.5);
INSERT INTO project_assignments VALUES (3, 2, 102, 20.0);
INSERT INTO project_assignments VALUES (4, 3, 103, 100.0);
INSERT INTO project_assignments VALUES (5, 4, 101, 15.0);
INSERT INTO project_assignments VALUES (6, 5, 105, 50.0);
INSERT INTO project_assignments VALUES (7, 1, 102, 10.0);
INSERT INTO project_assignments VALUES (8, 2, 101, 5.0);
INSERT INTO project_assignments VALUES (9, 3, 103, 40.0);
INSERT INTO project_assignments VALUES (10, 5, 105, 10.0);
INSERT INTO project_assignments VALUES (11, 4, 101, 5.0);
INSERT INTO project_assignments VALUES (12, 1, 101, 5.0);
INSERT INTO project_assignments VALUES (13, 2, 102, 5.0);
INSERT INTO project_assignments VALUES (14, 3, 103, 5.0);
INSERT INTO project_assignments VALUES (15, 5, 105, 5.0);
INSERT INTO project_assignments VALUES (16, 1, 101, 2.0);
INSERT INTO project_assignments VALUES (17, 1, 102, 2.0);
INSERT INTO project_assignments VALUES (18, 2, 102, 2.0);
INSERT INTO project_assignments VALUES (19, 3, 103, 2.0);
INSERT INTO project_assignments VALUES (20, 5, 105, 2.0);
INSERT INTO project_assignments VALUES (21, 4, 101, 1.0);
INSERT INTO project_assignments VALUES (22, 1, 101, 1.0);
INSERT INTO project_assignments VALUES (23, 1, 102, 1.0);
INSERT INTO project_assignments VALUES (24, 2, 102, 1.0);
INSERT INTO project_assignments VALUES (25, 3, 103, 1.0);
INSERT INTO project_assignments VALUES (26, 5, 105, 1.0);
INSERT INTO project_assignments VALUES (27, 4, 101, 1.0);
INSERT INTO project_assignments VALUES (28, 1, 101, 1.0);
INSERT INTO project_assignments VALUES (29, 1, 102, 1.0);
INSERT INTO project_assignments VALUES (30, 2, 102, 1.0);
INSERT INTO project_assignments VALUES (31, 3, 103, 1.0);
INSERT INTO project_assignments VALUES (32, 5, 105, 1.0);
INSERT INTO project_assignments VALUES (33, 4, 101, 1.0);
INSERT INTO project_assignments VALUES (34, 1, 101, 1.0);
INSERT INTO project_assignments VALUES (35, 1, 102, 1.0);
INSERT INTO project_assignments VALUES (36, 2, 102, 1.0);
INSERT INTO project_assignments VALUES (37, 3, 103, 1.0);
INSERT INTO project_assignments VALUES (38, 5, 105, 1.0);
INSERT INTO project_assignments VALUES (39, 4, 101, 1.0);
INSERT INTO project_assignments VALUES (40, 1, 101, 1.0);
INSERT INTO project_assignments VALUES (41, 1, 102, 1.0);
INSERT INTO project_assignments VALUES (42, 2, 102, 1.0);
INSERT INTO project_assignments VALUES (43, 3, 103, 1.0);
INSERT INTO project_assignments VALUES (44, 5, 105, 1.0);
INSERT INTO project_assignments VALUES (45, 4, 101, 1.0);
INSERT INTO project_assignments VALUES (46, 1, 101, 1.0);
INSERT INTO project_assignments VALUES (47, 1, 102, 1.0);
INSERT INTO project_assignments VALUES (48, 2, 102, 1.0);
INSERT INTO project_assignments VALUES (49, 3, 103, 1.0);
INSERT INTO project_assignments VALUES (50, 5, 105, 1.0)