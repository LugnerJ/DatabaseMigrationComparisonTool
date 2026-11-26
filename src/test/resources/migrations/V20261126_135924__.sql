DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS auditor_role;
DROP ROLE IF EXISTS project_manager_user;

CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    budget NUMERIC(15, 2),
    location VARCHAR(100),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP
);

CREATE TABLE employees (
    emp_id INTEGER PRIMARY KEY,
    first_name VARCHAR(50),
    last_name VARCHAR(50),
    dept_id INTEGER REFERENCES departments(dept_id),
    email VARCHAR(100) UNIQUE,
    hire_date DATE,
    salary NUMERIC(12, 2)
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(150),
    start_date DATE,
    end_date DATE,
    status VARCHAR(20)
);

CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_description TEXT,
    priority INTEGER,
    assigned_to INTEGER REFERENCES employees(emp_id)
);

CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    emp_id INTEGER REFERENCES employees(emp_id),
    role_description VARCHAR(100),
    assigned_date DATE
);

CREATE ROLE manager_role;
CREATE ROLE auditor_role;
CREATE USER project_manager_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT ON ALL TABLES IN SCHEMA public TO auditor_role;
GRANT SELECT, INSERT, UPDATE ON projects, project_tasks, project_assignments TO manager_role;
GRANT manager_role TO project_manager_user;

INSERT INTO departments VALUES (1, 'Engineering', 500000.00, 'Building A', CURRENT_TIMESTAMP, NULL);
INSERT INTO departments VALUES (2, 'Human Resources', 150000.00, 'Building B', CURRENT_TIMESTAMP, NULL);
INSERT INTO departments VALUES (3, 'Marketing', 200000.00, 'Building C', CURRENT_TIMESTAMP, NULL);
INSERT INTO departments VALUES (4, 'Finance', 300000.00, 'Building A', CURRENT_TIMESTAMP, NULL);
INSERT INTO departments VALUES (5, 'Operations', 450000.00, 'Building D', CURRENT_TIMESTAMP, NULL);

INSERT INTO employees VALUES (101, 'Alice', 'Smith', 1, 'alice@company.com', '2020-01-10', 85000.00);
INSERT INTO employees VALUES (102, 'Bob', 'Jones', 1, 'bob@company.com', '2021-03-15', 78000.00);
INSERT INTO employees VALUES (103, 'Charlie', 'Brown', 2, 'charlie@company.com', '2019-11-20', 65000.00);
INSERT INTO employees VALUES (104, 'Diana', 'Prince', 3, 'diana@company.com', '2022-05-01', 72000.00);
INSERT INTO employees VALUES (105, 'Edward', 'Norton', 4, 'edward@company.com', '2020-08-12', 95000.00);

INSERT INTO projects VALUES (10, 'Cloud Migration', '2023-01-01', '2023-12-31', 'Active');
INSERT INTO projects VALUES (11, 'Security Audit', '2023-02-01', '2023-06-01', 'Completed');
INSERT INTO projects VALUES (12, 'Mobile App', '2023-03-15', '2024-03-15', 'Active');
INSERT INTO projects VALUES (13, 'Network Upgrade', '2023-04-01', '2023-09-30', 'Active');
INSERT INTO projects VALUES (14, 'Database Refactor', '2023-05-01', '2023-11-01', 'Planning');

INSERT INTO project_tasks VALUES (1, 10, 'Define architecture', 1, 101);
INSERT INTO project_tasks VALUES (2, 10, 'Deploy instances', 2, 102);
INSERT INTO project_tasks VALUES (3, 11, 'Review access logs', 1, 105);
INSERT INTO project_tasks VALUES (4, 12, 'UI wireframes', 3, 104);
INSERT INTO project_tasks VALUES (5, 13, 'Cabling', 2, 101);

INSERT INTO project_assignments VALUES (1, 10, 101, 'Lead Architect', '2023-01-01');
INSERT INTO project_assignments VALUES (2, 10, 102, 'Developer', '2023-01-01');
INSERT INTO project_assignments VALUES (3, 11, 105, 'Auditor', '2023-02-01');
INSERT INTO project_assignments VALUES (4, 12, 104, 'UI Designer', '2023-03-15');
INSERT INTO project_assignments VALUES (5, 13, 101, 'Technical Advisor', '2023-04-01');

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN active_status BOOLEAN DEFAULT TRUE;
ALTER TABLE projects ADD COLUMN priority_level INTEGER DEFAULT 1;
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE project_tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE project_tasks ADD COLUMN actual_hours INTEGER;
ALTER TABLE employees ALTER COLUMN last_name SET NOT NULL;
ALTER TABLE projects ALTER COLUMN project_name SET NOT NULL;
ALTER TABLE project_assignments ADD COLUMN is_remote BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ALTER COLUMN dept_name SET DEFAULT 'Unknown';
ALTER TABLE projects ALTER COLUMN status SET DEFAULT 'Not Started';
ALTER TABLE employees ALTER COLUMN salary SET DEFAULT 0.00;
ALTER TABLE projects ADD COLUMN budget_estimate NUMERIC(12,2);
ALTER TABLE departments ADD COLUMN head_of_dept INTEGER;
ALTER TABLE employees ADD COLUMN middle_name VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN deadline DATE;
ALTER TABLE projects ADD COLUMN sponsor_id INTEGER;
ALTER TABLE departments ADD COLUMN region VARCHAR(50);
ALTER TABLE employees ADD COLUMN office_number VARCHAR(10);
ALTER TABLE project_assignments ADD COLUMN hours_allocated INTEGER;
ALTER TABLE projects ADD COLUMN project_type VARCHAR(50);
ALTER TABLE departments ADD COLUMN created_by_user VARCHAR(50);
ALTER TABLE employees ADD COLUMN secondary_email VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN is_billable BOOLEAN DEFAULT TRUE;
ALTER TABLE projects ADD COLUMN department_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN assigned_by INTEGER;
ALTER TABLE departments ADD COLUMN fiscal_year INTEGER;
ALTER TABLE employees ADD COLUMN job_title VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN completion_date DATE;
ALTER TABLE projects ADD COLUMN total_milestones INTEGER;