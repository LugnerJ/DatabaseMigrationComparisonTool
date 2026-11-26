DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS developer_role;
DROP ROLE IF EXISTS app_user;

CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    location VARCHAR(255),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    budget NUMERIC(15, 2),
    is_active BOOLEAN DEFAULT TRUE,
    manager_name VARCHAR(255)
);

CREATE TABLE employees (
    emp_id INTEGER PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    dept_id INTEGER REFERENCES departments(dept_id),
    hire_date DATE,
    salary INTEGER,
    job_title VARCHAR(100),
    is_full_time BOOLEAN DEFAULT TRUE,
    emergency_contact VARCHAR(255)
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    status VARCHAR(50),
    priority INTEGER,
    dept_id INTEGER REFERENCES departments(dept_id),
    budget_allocated INTEGER,
    lead_id INTEGER REFERENCES employees(emp_id)
);

CREATE TABLE project_members (
    member_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    emp_id INTEGER REFERENCES employees(emp_id),
    role VARCHAR(100),
    assigned_date DATE,
    hours_per_week INTEGER,
    is_lead BOOLEAN DEFAULT FALSE,
    notes TEXT
);

CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    assigned_to INTEGER REFERENCES employees(emp_id),
    task_name VARCHAR(255),
    deadline DATE,
    is_completed BOOLEAN DEFAULT FALSE,
    complexity_score INTEGER,
    priority_level VARCHAR(20),
    remarks TEXT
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
GRANT SELECT ON employees TO developer_role;
GRANT SELECT, UPDATE ON project_tasks TO developer_role;

GRANT manager_role TO app_user;

INSERT INTO departments (dept_id, name, location, budget, manager_name) VALUES (1, 'Engineering', 'Building A', 500000, 'Alice');
INSERT INTO departments (dept_id, name, location, budget, manager_name) VALUES (2, 'HR', 'Building B', 100000, 'Bob');
INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, hire_date, salary, job_title) VALUES (101, 'John', 'Doe', 'john@company.com', 1, '2020-01-01', 90000, 'Developer');
INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, hire_date, salary, job_title) VALUES (102, 'Jane', 'Smith', 'jane@company.com', 1, '2021-02-01', 95000, 'Lead Developer');
INSERT INTO projects (project_id, name, status, priority, dept_id, lead_id) VALUES (501, 'Migration V2', 'Active', 1, 1, 102);
INSERT INTO project_tasks (task_id, project_id, assigned_to, task_name, complexity_score, priority_level) VALUES (1001, 501, 101, 'Database Schema', 8, 'High');
INSERT INTO project_tasks (task_id, project_id, assigned_to, task_name, complexity_score, priority_level) VALUES (1002, 501, 101, 'Data Migration', 7, 'High');
INSERT INTO project_tasks (task_id, project_id, assigned_to, task_name, complexity_score, priority_level) VALUES (1003, 501, 102, 'API Design', 9, 'Critical');
INSERT INTO project_tasks (task_id, project_id, assigned_to, task_name, complexity_score, priority_level) VALUES (1004, 501, 102, 'Testing', 5, 'Medium');
INSERT INTO project_tasks (task_id, project_id, assigned_to, task_name, complexity_score, priority_level) VALUES (1005, 501, 101, 'Docs', 3, 'Low');

ALTER TABLE departments ADD COLUMN internal_code VARCHAR(20);
ALTER TABLE employees ADD COLUMN seniority_level INTEGER;
ALTER TABLE projects ADD COLUMN version_number INTEGER;
ALTER TABLE project_tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE project_members ADD COLUMN availability_percentage INTEGER;

UPDATE departments SET internal_code = 'ENG-01' WHERE dept_id = 1;
UPDATE departments SET internal_code = 'HR-01' WHERE dept_id = 2;
UPDATE employees SET seniority_level = 3 WHERE emp_id = 101;
UPDATE employees SET seniority_level = 5 WHERE emp_id = 102;
UPDATE projects SET version_number = 2 WHERE project_id = 501;
UPDATE project_tasks SET estimated_hours = 40 WHERE task_id = 1001;
UPDATE project_tasks SET estimated_hours = 30 WHERE task_id = 1002;
UPDATE project_tasks SET estimated_hours = 60 WHERE task_id = 1003;
UPDATE project_tasks SET estimated_hours = 20 WHERE task_id = 1004;
UPDATE project_tasks SET estimated_hours = 10 WHERE task_id = 1005;

ALTER TABLE departments ALTER COLUMN is_active SET DEFAULT FALSE;
ALTER TABLE projects ALTER COLUMN priority SET DEFAULT 3;
ALTER TABLE project_tasks ALTER COLUMN priority_level SET DEFAULT 'Medium';
ALTER TABLE employees ALTER COLUMN is_full_time SET DEFAULT FALSE;
ALTER TABLE project_members ALTER COLUMN is_lead SET DEFAULT TRUE;
ALTER TABLE departments ALTER COLUMN location SET DEFAULT 'Remote';
ALTER TABLE projects ALTER COLUMN status SET DEFAULT 'Pending';
ALTER TABLE project_tasks ALTER COLUMN is_completed SET DEFAULT TRUE;
ALTER TABLE employees ALTER COLUMN salary SET DEFAULT 0;
ALTER TABLE project_members ALTER COLUMN hours_per_week SET DEFAULT 40;