DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS developer_role;
DROP ROLE IF EXISTS app_user;

CREATE TABLE departments (
    department_id INTEGER PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    location VARCHAR(100),
    budget NUMERIC(15, 2),
    established_date DATE
);

CREATE TABLE employees (
    employee_id INTEGER PRIMARY KEY,
    first_name VARCHAR(50),
    last_name VARCHAR(50),
    email VARCHAR(100) UNIQUE,
    department_id INTEGER REFERENCES departments(department_id),
    hire_date DATE,
    salary INTEGER,
    active BOOLEAN DEFAULT TRUE
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(100),
    start_date DATE,
    end_date DATE,
    department_id INTEGER REFERENCES departments(department_id),
    status VARCHAR(20)
);

CREATE TABLE project_members (
    member_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    role VARCHAR(50),
    assigned_date DATE
);

CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    task_description TEXT,
    priority INTEGER,
    is_completed BOOLEAN
);

CREATE ROLE manager_role;
CREATE ROLE developer_role;
CREATE USER app_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO manager_role;
GRANT SELECT, INSERT, UPDATE ON employees TO manager_role;
GRANT SELECT, INSERT, UPDATE ON projects TO manager_role;
GRANT SELECT, INSERT, UPDATE ON project_members TO manager_role;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO manager_role;

GRANT SELECT ON departments TO developer_role;
GRANT SELECT, UPDATE ON project_tasks TO developer_role;

GRANT manager_role TO app_user;

INSERT INTO departments VALUES (1, 'Engineering', 'Building A', 500000.00, '2020-01-01');
INSERT INTO departments VALUES (2, 'Marketing', 'Building B', 200000.00, '2020-02-01');
INSERT INTO departments VALUES (3, 'HR', 'Building C', 100000.00, '2020-03-01');
INSERT INTO departments VALUES (4, 'Sales', 'Building D', 300000.00, '2020-04-01');
INSERT INTO departments VALUES (5, 'Finance', 'Building E', 400000.00, '2020-05-01');

INSERT INTO employees VALUES (101, 'John', 'Doe', 'jdoe@corp.com', 1, '2021-01-10', 80000, TRUE);
INSERT INTO employees VALUES (102, 'Jane', 'Smith', 'jsmith@corp.com', 1, '2021-02-15', 85000, TRUE);
INSERT INTO employees VALUES (103, 'Bob', 'Brown', 'bbrown@corp.com', 2, '2021-03-20', 60000, TRUE);
INSERT INTO employees VALUES (104, 'Alice', 'White', 'awhite@corp.com', 3, '2021-04-25', 55000, TRUE);
INSERT INTO employees VALUES (105, 'Charlie', 'Black', 'cblack@corp.com', 4, '2021-05-30', 70000, TRUE);

INSERT INTO projects VALUES (1001, 'Platform Upgrade', '2023-01-01', '2023-12-31', 1, 'In Progress');
INSERT INTO projects VALUES (1002, 'Brand Refresh', '2023-02-01', '2023-06-30', 2, 'Completed');
INSERT INTO projects VALUES (1003, 'Hiring Drive', '2023-03-01', '2023-09-30', 3, 'In Progress');
INSERT INTO projects VALUES (1004, 'Quarterly Sales', '2023-04-01', '2023-12-31', 4, 'In Progress');
INSERT INTO projects VALUES (1005, 'Audit Report', '2023-05-01', '2023-08-31', 5, 'Planned');

INSERT INTO project_tasks VALUES (1, 1001, 101, 'Update server configuration', 1, FALSE);
INSERT INTO project_tasks VALUES (2, 1001, 102, 'Database migration script', 1, FALSE);
INSERT INTO project_tasks VALUES (3, 1002, 103, 'Logo redesign', 2, TRUE);
INSERT INTO project_tasks VALUES (4, 1003, 104, 'Screening candidates', 3, FALSE);
INSERT INTO project_tasks VALUES (5, 1004, 105, 'Client outreach', 2, FALSE);

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN priority_level INTEGER;
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE project_tasks ADD COLUMN due_date DATE;
ALTER TABLE project_members ADD COLUMN hours_allocated INTEGER;