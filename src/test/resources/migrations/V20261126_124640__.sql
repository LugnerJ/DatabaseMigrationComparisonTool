DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS service_app;
CREATE USER service_app WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    location VARCHAR(255),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE employees (
    emp_id INTEGER PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    dept_id INTEGER REFERENCES departments(dept_id),
    hire_date DATE,
    salary NUMERIC(12, 2),
    is_active BOOLEAN DEFAULT TRUE
);
CREATE TABLE projects (
    proj_id INTEGER PRIMARY KEY,
    title VARCHAR(255),
    start_date DATE,
    end_date DATE,
    status VARCHAR(50),
    managed_by INTEGER REFERENCES employees(emp_id)
);
CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    proj_id INTEGER REFERENCES projects(proj_id),
    emp_id INTEGER REFERENCES employees(emp_id),
    role VARCHAR(100),
    joined_at DATE
);
CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    proj_id INTEGER REFERENCES projects(proj_id),
    task_name VARCHAR(255),
    assigned_to INTEGER REFERENCES employees(emp_id),
    priority INTEGER,
    deadline TIMESTAMP,
    is_completed BOOLEAN DEFAULT FALSE,
    description TEXT
);
GRANT SELECT, INSERT, UPDATE ON departments TO service_app;
GRANT SELECT, INSERT, UPDATE ON employees TO service_app;
GRANT SELECT, INSERT, UPDATE ON projects TO service_app;
GRANT SELECT, INSERT, UPDATE ON project_members TO service_app;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO service_app;
INSERT INTO departments (dept_id, name, location, budget) VALUES (1, 'Engineering', 'New York', 500000.00);
INSERT INTO departments (dept_id, name, location, budget) VALUES (2, 'HR', 'San Francisco', 200000.00);
INSERT INTO departments (dept_id, name, location, budget) VALUES (3, 'Sales', 'Chicago', 300000.00);
INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, hire_date, salary) VALUES (101, 'Alice', 'Smith', 'alice@company.com', 1, '2020-01-15', 95000.00);
INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, hire_date, salary) VALUES (102, 'Bob', 'Jones', 'bob@company.com', 1, '2021-03-22', 88000.00);
INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, hire_date, salary) VALUES (103, 'Charlie', 'Davis', 'charlie@company.com', 2, '2019-11-05', 75000.00);
INSERT INTO projects (proj_id, title, start_date, end_date, status, managed_by) VALUES (5001, 'Migration Alpha', '2023-01-01', '2024-01-01', 'In Progress', 101);
INSERT INTO projects (proj_id, title, start_date, end_date, status, managed_by) VALUES (5002, 'Security Audit', '2023-06-01', '2023-12-31', 'Planned', 102);
INSERT INTO project_tasks (proj_id, task_name, assigned_to, priority, deadline, description) VALUES (5001, 'Initial Setup', 101, 1, '2023-02-01 09:00:00', 'Setting up infrastructure');
INSERT INTO project_tasks (proj_id, task_name, assigned_to, priority, deadline, description) VALUES (5001, 'Data Scrubbing', 102, 2, '2023-03-01 17:00:00', 'Clean legacy database entries');
INSERT INTO project_tasks (proj_id, task_name, assigned_to, priority, deadline, description) VALUES (5002, 'Access Review', 103, 1, '2023-07-01 12:00:00', 'Review all user permissions');
INSERT INTO project_tasks (proj_id, task_name, assigned_to, priority, deadline, description) VALUES (5002, 'Patch Management', 101, 3, '2023-08-15 10:00:00', 'Apply security patches');
INSERT INTO project_tasks (proj_id, task_name, assigned_to, priority, deadline, description) VALUES (5001, 'Integration', 102, 2, '2023-09-01 08:00:00', 'Connect legacy system to API');
INSERT INTO project_tasks (proj_id, task_name, assigned_to, priority, deadline, description) VALUES (5001, 'Testing', 101, 1, '2023-10-01 16:00:00', 'Unit and integration tests');
INSERT INTO project_tasks (proj_id, task_name, assigned_to, priority, deadline, description) VALUES (5002, 'Report Generation', 103, 3, '2023-11-01 09:00:00', 'Compile final audit report');
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(20);
ALTER TABLE employees ADD COLUMN seniority_level INTEGER DEFAULT 1;
ALTER TABLE projects ADD COLUMN priority_score INTEGER DEFAULT 0;
UPDATE departments SET internal_code = 'ENG-01' WHERE dept_id = 1;
UPDATE departments SET internal_code = 'HR-01' WHERE dept_id = 2;
UPDATE departments SET internal_code = 'SLS-01' WHERE dept_id = 3;
UPDATE employees SET seniority_level = 3 WHERE emp_id = 101;
UPDATE employees SET seniority_level = 2 WHERE emp_id = 102;
UPDATE employees SET seniority_level = 1 WHERE emp_id = 103;
UPDATE projects SET priority_score = 10 WHERE proj_id = 5001;
UPDATE projects SET priority_score = 5 WHERE proj_id = 5002;
COMMIT;