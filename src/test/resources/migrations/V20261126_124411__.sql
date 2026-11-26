DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS data_analyst;

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER data_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE employees (
    employee_id INTEGER PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    hire_date DATE,
    salary NUMERIC(12, 2),
    is_active BOOLEAN DEFAULT TRUE,
    department_code VARCHAR(10),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    dept_name VARCHAR(100),
    manager_id INTEGER,
    budget NUMERIC(15, 2),
    location_city VARCHAR(100)
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(255),
    start_date DATE,
    end_date DATE,
    status VARCHAR(50),
    budget_allocated NUMERIC(15, 2),
    manager_id INTEGER,
    description TEXT
);

CREATE TABLE project_members (
    member_id INTEGER PRIMARY KEY,
    project_id INTEGER,
    employee_id INTEGER,
    role_title VARCHAR(100),
    assigned_date DATE,
    participation_percentage INTEGER
);

CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER,
    task_name VARCHAR(255),
    assigned_to INTEGER,
    priority INTEGER,
    deadline TIMESTAMP,
    completion_status VARCHAR(50),
    notes TEXT,
    hours_spent NUMERIC(8, 2),
    is_billable BOOLEAN
);

GRANT SELECT, INSERT, UPDATE ON employees TO project_manager;
GRANT SELECT, INSERT, UPDATE ON departments TO project_manager;
GRANT SELECT, INSERT, UPDATE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_members TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO project_manager;

GRANT SELECT ON employees TO data_analyst;
GRANT SELECT ON departments TO data_analyst;
GRANT SELECT ON projects TO data_analyst;
GRANT SELECT ON project_tasks TO data_analyst;

INSERT INTO employees VALUES (1, 'John', 'Doe', 'john.doe@corp.com', '2020-01-15', 75000.00, TRUE, 'D01', CURRENT_TIMESTAMP);
INSERT INTO employees VALUES (2, 'Jane', 'Smith', 'jane.smith@corp.com', '2021-03-22', 82000.00, TRUE, 'D02', CURRENT_TIMESTAMP);
INSERT INTO employees VALUES (3, 'Alice', 'Brown', 'alice.brown@corp.com', '2019-11-05', 68000.00, TRUE, 'D01', CURRENT_TIMESTAMP);
INSERT INTO employees VALUES (4, 'Bob', 'Wilson', 'bob.wilson@corp.com', '2022-07-10', 95000.00, TRUE, 'D03', CURRENT_TIMESTAMP);
INSERT INTO employees VALUES (5, 'Charlie', 'Davis', 'charlie.davis@corp.com', '2023-01-20', 60000.00, TRUE, 'D02', CURRENT_TIMESTAMP);

INSERT INTO departments VALUES (101, 'Engineering', 1, 500000.00, 'New York');
INSERT INTO departments VALUES (102, 'Marketing', 2, 250000.00, 'San Francisco');
INSERT INTO departments VALUES (103, 'Finance', 4, 300000.00, 'Chicago');

INSERT INTO projects VALUES (1, 'Cloud Migration', '2023-02-01', '2023-12-31', 'In Progress', 150000.00, 1, 'Migrating on-prem servers to cloud');
INSERT INTO projects VALUES (2, 'Brand Refresh', '2023-04-01', '2023-09-30', 'Planned', 80000.00, 2, 'Updating corporate brand identity');

INSERT INTO project_members VALUES (1, 1, 1, 'Lead Architect', '2023-02-01', 100);
INSERT INTO project_members VALUES (2, 1, 3, 'Backend Developer', '2023-02-15', 80);
INSERT INTO project_members VALUES (3, 2, 5, 'Graphic Designer', '2023-04-05', 100);

INSERT INTO project_tasks VALUES (1, 1, 'Architecture Design', 1, 1, '2023-03-01 17:00:00', 'Completed', 'Initial design done', 40.00, TRUE);
INSERT INTO project_tasks VALUES (2, 1, 'Database Schema', 3, 2, '2023-04-15 17:00:00', 'In Progress', 'Building tables', 25.50, TRUE);
INSERT INTO project_tasks VALUES (3, 2, 'Logo Design', 5, 1, '2023-05-20 17:00:00', 'Pending', 'Creating new logo variants', 15.00, TRUE);

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(5);
ALTER TABLE projects ADD COLUMN priority_level INTEGER;
ALTER TABLE project_tasks ADD COLUMN estimated_hours NUMERIC(8, 2);
ALTER TABLE project_tasks ADD COLUMN actual_hours NUMERIC(8, 2);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE projects ADD COLUMN department_id INTEGER;
ALTER TABLE departments ADD COLUMN head_office_address TEXT;
ALTER TABLE project_members ADD COLUMN role_description TEXT;