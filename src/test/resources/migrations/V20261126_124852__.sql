DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS viewer_role;
DROP ROLE IF EXISTS manager_user;

CREATE TABLE departments (
    department_id INTEGER PRIMARY KEY,
    department_name VARCHAR(255) NOT NULL,
    location_code VARCHAR(100),
    budget_allocation NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    employee_id INTEGER PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    department_id INTEGER REFERENCES departments(department_id),
    hire_date DATE,
    salary INTEGER,
    job_title VARCHAR(100)
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(255),
    start_date DATE,
    end_date DATE,
    is_active BOOLEAN DEFAULT TRUE,
    priority_level INTEGER
);

CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_description TEXT,
    estimated_hours INTEGER,
    status VARCHAR(50)
);

CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    employee_id INTEGER REFERENCES employees(employee_id),
    task_id INTEGER REFERENCES project_tasks(task_id),
    assigned_date DATE,
    role_description TEXT
);

CREATE ROLE manager_role;
CREATE ROLE viewer_role;

CREATE USER manager_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON departments TO manager_role;
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO manager_role;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO manager_role;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO manager_role;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_assignments TO manager_role;

GRANT SELECT ON departments TO viewer_role;
GRANT SELECT ON employees TO viewer_role;
GRANT SELECT ON projects TO viewer_role;
GRANT SELECT ON project_tasks TO viewer_role;
GRANT SELECT ON project_assignments TO viewer_role;

GRANT manager_role TO manager_user;

INSERT INTO departments VALUES (1, 'Engineering', 'US-NY-01', 500000.00, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);
INSERT INTO departments VALUES (2, 'Human Resources', 'US-CA-02', 150000.00, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);
INSERT INTO departments VALUES (3, 'Marketing', 'UK-LON-03', 250000.00, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);
INSERT INTO departments VALUES (4, 'Sales', 'DE-BER-04', 300000.00, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);
INSERT INTO departments VALUES (5, 'Research', 'JP-TOK-05', 750000.00, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

INSERT INTO employees VALUES (101, 'Alice', 'Smith', 'alice.smith@corp.com', 1, '2020-01-15', 95000, 'Senior Engineer');
INSERT INTO employees VALUES (102, 'Bob', 'Johnson', 'bob.johnson@corp.com', 1, '2021-03-22', 85000, 'Developer');
INSERT INTO employees VALUES (103, 'Charlie', 'Davis', 'charlie.davis@corp.com', 2, '2019-11-05', 70000, 'HR Manager');
INSERT INTO employees VALUES (104, 'Diana', 'Prince', 'diana.prince@corp.com', 3, '2022-06-12', 80000, 'Marketing Lead');
INSERT INTO employees VALUES (105, 'Edward', 'Norton', 'edward.norton@corp.com', 5, '2018-08-30', 110000, 'Lead Researcher');

INSERT INTO projects VALUES (5001, 'Cloud Migration', '2023-01-01', '2023-12-31', TRUE, 1);
INSERT INTO projects VALUES (5002, 'Data Analytics', '2023-02-01', '2024-02-01', TRUE, 2);
INSERT INTO projects VALUES (5003, 'Global Expansion', '2023-03-01', '2025-03-01', TRUE, 3);

INSERT INTO project_tasks VALUES (9001, 5001, 'Infrastructure Setup', 120, 'In Progress');
INSERT INTO project_tasks VALUES (9002, 5001, 'Testing Phase', 80, 'Pending');
INSERT INTO project_tasks VALUES (9003, 5002, 'Database Design', 200, 'Completed');
INSERT INTO project_tasks VALUES (9004, 5002, 'Dashboard Build', 150, 'In Progress');
INSERT INTO project_tasks VALUES (9005, 5003, 'Regulatory Analysis', 300, 'Pending');

INSERT INTO project_assignments VALUES (1, 101, 9001, '2023-01-10', 'Lead Architect');
INSERT INTO project_assignments VALUES (2, 102, 9002, '2023-02-15', 'Backend Support');
INSERT INTO project_assignments VALUES (3, 105, 9003, '2023-03-01', 'Data Scientist');
INSERT INTO project_assignments VALUES (4, 105, 9004, '2023-04-01', 'Data Analyst');
INSERT INTO project_assignments VALUES (5, 104, 9005, '2023-05-01', 'Project Coordinator');

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN address TEXT;
ALTER TABLE projects ADD COLUMN budget_estimate INTEGER;
ALTER TABLE projects ADD COLUMN manager_id INTEGER REFERENCES employees(employee_id);
ALTER TABLE project_tasks ADD COLUMN priority_rank INTEGER;
ALTER TABLE project_tasks ADD COLUMN deadline_date DATE;
ALTER TABLE departments ADD COLUMN internal_code CHAR(5);
ALTER TABLE departments ADD COLUMN parent_dept_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN completion_percentage INTEGER;