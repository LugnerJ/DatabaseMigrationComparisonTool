DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS developer_role;
DROP ROLE IF EXISTS worker_user;

CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    location VARCHAR(100),
    budget_allocation DECIMAL(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    emp_id INTEGER PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    dept_id INTEGER REFERENCES departments(dept_id),
    hire_date DATE,
    salary NUMERIC(12, 2),
    is_active BOOLEAN DEFAULT TRUE,
    internal_notes TEXT
);

CREATE TABLE projects (
    proj_id INTEGER PRIMARY KEY,
    proj_name VARCHAR(200) NOT NULL,
    start_date DATE,
    end_date DATE,
    status VARCHAR(20),
    priority_level INTEGER
);

CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    proj_id INTEGER REFERENCES projects(proj_id),
    task_description TEXT,
    assigned_to INTEGER REFERENCES employees(emp_id),
    due_date DATE,
    is_completed BOOLEAN DEFAULT FALSE
);

CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    emp_id INTEGER REFERENCES employees(emp_id),
    proj_id INTEGER REFERENCES projects(proj_id),
    role_name VARCHAR(50),
    hours_allocated NUMERIC(10, 2)
);

CREATE ROLE manager_role;
CREATE ROLE developer_role;
CREATE ROLE worker_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO manager_role;
GRANT SELECT, INSERT, UPDATE ON employees TO manager_role;
GRANT SELECT, INSERT, UPDATE ON projects TO manager_role;
GRANT SELECT ON departments TO developer_role;
GRANT SELECT, INSERT ON project_tasks TO developer_role;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO developer_role;
GRANT developer_role TO worker_user;

INSERT INTO departments VALUES (1, 'Engineering', 'Building A', 500000.00, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);
INSERT INTO departments VALUES (2, 'Human Resources', 'Building B', 100000.00, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);
INSERT INTO departments VALUES (3, 'Marketing', 'Building C', 250000.00, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

INSERT INTO employees VALUES (101, 'Alice', 'Smith', 'alice.s@company.com', 1, '2020-01-15', 95000.00, TRUE, 'Senior Lead');
INSERT INTO employees VALUES (102, 'Bob', 'Jones', 'bob.j@company.com', 1, '2021-03-22', 80000.00, TRUE, 'Junior Dev');
INSERT INTO employees VALUES (103, 'Charlie', 'Davis', 'charlie.d@company.com', 2, '2019-07-10', 75000.00, TRUE, 'HR Manager');

INSERT INTO projects VALUES (5001, 'Cloud Migration', '2023-01-01', '2023-12-31', 'IN_PROGRESS', 1);
INSERT INTO projects VALUES (5002, 'Database Optimization', '2023-06-01', '2023-09-01', 'PLANNING', 2);

INSERT INTO project_tasks VALUES (9001, 5001, 'Set up AWS VPC', 101, '2023-02-01', TRUE);
INSERT INTO project_tasks VALUES (9002, 5001, 'Migrate RDS Instance', 102, '2023-03-01', FALSE);
INSERT INTO project_tasks VALUES (9003, 5002, 'Query Performance Review', 101, '2023-07-01', FALSE);

INSERT INTO project_assignments VALUES (10001, 101, 5001, 'Lead Architect', 40.00);
INSERT INTO project_assignments VALUES (10002, 102, 5001, 'Developer', 40.00);
INSERT INTO project_assignments VALUES (10003, 101, 5002, 'Consultant', 10.00);

ALTER TABLE employees ADD COLUMN seniority_years INTEGER DEFAULT 0;
ALTER TABLE projects ADD COLUMN budget_total NUMERIC(15, 2) DEFAULT 0.00;
ALTER TABLE departments ADD COLUMN contact_person VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN priority_label VARCHAR(20);
ALTER TABLE project_assignments ADD COLUMN created_by VARCHAR(50) DEFAULT 'system';
ALTER TABLE employees ALTER COLUMN salary SET DEFAULT 50000.00;
ALTER TABLE projects ALTER COLUMN status SET DEFAULT 'PLANNED';
ALTER TABLE departments ALTER COLUMN dept_name SET NOT NULL;
ALTER TABLE project_tasks ALTER COLUMN task_description SET NOT NULL;
ALTER TABLE project_assignments ALTER COLUMN role_name SET NOT NULL;

UPDATE employees SET seniority_years = 3 WHERE hire_date < '2021-01-01';
UPDATE employees SET seniority_years = 1 WHERE hire_date >= '2021-01-01';
UPDATE projects SET budget_total = 100000.00 WHERE status = 'IN_PROGRESS';
UPDATE departments SET contact_person = 'John Doe' WHERE dept_id = 1;
UPDATE project_tasks SET priority_label = 'HIGH' WHERE task_id = 9001;
UPDATE project_tasks SET priority_label = 'MEDIUM' WHERE task_id = 9002;
UPDATE project_tasks SET priority_label = 'LOW' WHERE task_id = 9003;

CREATE TABLE audit_log (
    log_id SERIAL PRIMARY KEY,
    event_name VARCHAR(50),
    affected_table VARCHAR(50),
    log_timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

INSERT INTO audit_log (event_name, affected_table) VALUES ('INITIAL_SETUP', 'ALL_TABLES');
INSERT INTO audit_log (event_name, affected_table) VALUES ('SCHEMA_UPDATE', 'employees');
INSERT INTO audit_log (event_name, affected_table) VALUES ('SCHEMA_UPDATE', 'projects');
INSERT INTO audit_log (event_name, affected_table) VALUES ('SCHEMA_UPDATE', 'departments');
INSERT INTO audit_log (event_name, affected_table) VALUES ('SCHEMA_UPDATE', 'project_tasks');
INSERT INTO audit_log (event_name, affected_table) VALUES ('SCHEMA_UPDATE', 'project_assignments');

SELECT * FROM employees WHERE salary > 70000;
SELECT * FROM projects WHERE status = 'IN_PROGRESS';
SELECT * FROM project_tasks WHERE is_completed = FALSE;
SELECT * FROM departments ORDER BY dept_name ASC;
SELECT count(*) FROM employees;
SELECT sum(budget_total) FROM projects;
SELECT avg(salary) FROM employees;
SELECT min(due_date) FROM project_tasks;
SELECT max(salary) FROM employees;
SELECT * FROM project_assignments JOIN employees ON project_assignments.emp_id = employees.emp_id;
SELECT * FROM project_tasks LEFT JOIN projects ON project_tasks.proj_id = projects.proj_id;
SELECT emp_id, count(*) FROM project_assignments GROUP BY emp_id;
SELECT dept_id, avg(salary) FROM employees GROUP BY dept_id;
SELECT * FROM employees WHERE email LIKE '%@company.com';
SELECT DISTINCT role_name FROM project_assignments;
SELECT * FROM departments WHERE location IS NOT NULL;
SELECT * FROM project_tasks WHERE task_description ILIKE '%migrate%';
SELECT * FROM employees LIMIT 5 OFFSET 0;
SELECT * FROM projects WHERE priority_level IN (1, 2);
SELECT * FROM project_tasks WHERE due_date BETWEEN '2023-01-01' AND '2023-12-31';
SELECT * FROM audit_log ORDER BY log_timestamp DESC;