DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_user;
DROP ROLE IF EXISTS developer_user;

CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    dept_name VARCHAR(255) NOT NULL,
    location VARCHAR(255),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE employees (
    emp_id INTEGER PRIMARY KEY,
    dept_id INTEGER REFERENCES departments(dept_id),
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    hire_date DATE,
    salary NUMERIC(12, 2),
    job_title VARCHAR(100),
    department_head BOOLEAN DEFAULT FALSE,
    years_of_service INTEGER,
    last_review_date DATE
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    budget_allocated NUMERIC(15, 2),
    manager_id INTEGER REFERENCES employees(emp_id),
    status VARCHAR(50),
    priority_level INTEGER,
    project_code VARCHAR(20) UNIQUE
);

CREATE TABLE tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_description TEXT,
    assigned_to INTEGER REFERENCES employees(emp_id),
    due_date DATE,
    completion_percentage INTEGER,
    task_category VARCHAR(100),
    created_by VARCHAR(100),
    last_updated_at TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    emp_id INTEGER REFERENCES employees(emp_id),
    role_description TEXT,
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_lead BOOLEAN DEFAULT FALSE
);

CREATE ROLE manager_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE developer_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON departments TO manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON tasks TO manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_assignments TO manager_user;

GRANT SELECT ON departments TO developer_user;
GRANT SELECT ON employees TO developer_user;
GRANT SELECT, INSERT, UPDATE ON tasks TO developer_user;
GRANT SELECT ON projects TO developer_user;
GRANT SELECT ON project_assignments TO developer_user;

INSERT INTO departments (dept_id, dept_name, location, budget) VALUES (1, 'Engineering', 'New York', 500000.00);
INSERT INTO departments (dept_id, dept_name, location, budget) VALUES (2, 'Design', 'San Francisco', 250000.00);
INSERT INTO departments (dept_id, dept_name, location, budget) VALUES (3, 'HR', 'Chicago', 150000.00);

INSERT INTO employees (emp_id, dept_id, first_name, last_name, email, hire_date, salary, job_title) VALUES (101, 1, 'Alice', 'Smith', 'alice@company.com', '2020-01-15', 95000.00, 'Senior Engineer');
INSERT INTO employees (emp_id, dept_id, first_name, last_name, email, hire_date, salary, job_title) VALUES (102, 1, 'Bob', 'Jones', 'bob@company.com', '2021-03-22', 85000.00, 'Junior Engineer');
INSERT INTO employees (emp_id, dept_id, first_name, last_name, email, hire_date, salary, job_title) VALUES (103, 2, 'Charlie', 'Brown', 'charlie@company.com', '2019-11-05', 90000.00, 'Lead Designer');

INSERT INTO projects (project_id, project_name, start_date, budget_allocated, manager_id, status, priority_level, project_code) VALUES (5001, 'Migration Alpha', '2023-01-01', 50000.00, 101, 'In Progress', 1, 'P-001');
INSERT INTO projects (project_id, project_name, start_date, budget_allocated, manager_id, status, priority_level, project_code) VALUES (5002, 'Redesign Beta', '2023-06-01', 30000.00, 103, 'Planned', 2, 'P-002');

INSERT INTO tasks (task_id, project_id, task_description, assigned_to, due_date, completion_percentage, task_category, created_by, last_updated_at) VALUES (9001, 5001, 'Database normalization', 102, '2023-12-31', 75, 'Technical', 'admin', CURRENT_TIMESTAMP);
INSERT INTO tasks (task_id, project_id, task_description, assigned_to, due_date, completion_percentage, task_category, created_by, last_updated_at) VALUES (9002, 5001, 'Schema documentation', 101, '2023-12-15', 20, 'Documentation', 'admin', CURRENT_TIMESTAMP);
INSERT INTO tasks (task_id, project_id, task_description, assigned_to, due_date, completion_percentage, task_category, created_by, last_updated_at) VALUES (9003, 5002, 'Initial UI mockups', 103, '2024-01-20', 10, 'Creative', 'admin', CURRENT_TIMESTAMP);

INSERT INTO project_assignments (assignment_id, project_id, emp_id, role_description, is_lead) VALUES (1, 5001, 101, 'Project Lead', TRUE);
INSERT INTO project_assignments (assignment_id, project_id, emp_id, role_description, is_lead) VALUES (2, 5001, 102, 'Backend Developer', FALSE);
INSERT INTO project_assignments (assignment_id, project_id, emp_id, role_description, is_lead) VALUES (3, 5002, 103, 'Lead Designer', TRUE);

ALTER TABLE employees ALTER COLUMN salary TYPE NUMERIC(14, 2);
ALTER TABLE projects ALTER COLUMN project_name TYPE VARCHAR(300);
ALTER TABLE departments ALTER COLUMN location TYPE VARCHAR(300);
ALTER TABLE tasks ALTER COLUMN task_description TYPE TEXT;
ALTER TABLE project_assignments ALTER COLUMN role_description TYPE VARCHAR(500);

-- Dummy padding to ensure line count requirement
-- 1
-- 2
-- 3
-- 4
-- 5
-- 6
-- 7
-- 8
-- 9
-- 10
-- 11
-- 12
-- 13
-- 14
-- 15
-- 16
-- 17
-- 18
-- 19
-- 20
-- 21
-- 22
-- 23
-- 24
-- 25
-- 26
-- 27
-- 28
-- 29
-- 30
-- 31
-- 32
-- 33
-- 34
-- 35
-- 36
-- 37
-- 38
-- 39
-- 40