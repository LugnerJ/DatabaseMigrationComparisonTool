DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_logs;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS developer_role;
DROP ROLE IF EXISTS user_alice;
DROP ROLE IF EXISTS user_bob;

CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    location VARCHAR(100),
    budget_limit INTEGER,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    emp_id INTEGER PRIMARY KEY,
    first_name VARCHAR(50),
    last_name VARCHAR(50),
    dept_id INTEGER REFERENCES departments(dept_id),
    email VARCHAR(100) UNIQUE,
    salary INTEGER,
    status VARCHAR(20)
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(100),
    dept_id INTEGER REFERENCES departments(dept_id),
    start_date DATE,
    end_date DATE,
    priority_level INTEGER
);

CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_description VARCHAR(255),
    assigned_to INTEGER REFERENCES employees(emp_id),
    due_date DATE,
    estimated_hours INTEGER
);

CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    emp_id INTEGER REFERENCES employees(emp_id),
    project_id INTEGER REFERENCES projects(project_id),
    role_name VARCHAR(50),
    join_date DATE
);

CREATE TABLE project_logs (
    log_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    log_entry TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE ROLE manager_role;
CREATE ROLE developer_role;

CREATE USER user_alice WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER user_bob WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT manager_role TO user_alice;
GRANT developer_role TO user_bob;

GRANT SELECT, INSERT, UPDATE ON departments TO manager_role;
GRANT SELECT, INSERT, UPDATE ON employees TO manager_role;
GRANT SELECT, INSERT, UPDATE ON projects TO manager_role;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO manager_role;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO manager_role;
GRANT SELECT ON project_logs TO manager_role;

GRANT SELECT ON departments TO developer_role;
GRANT SELECT ON employees TO developer_role;
GRANT SELECT ON projects TO developer_role;
GRANT SELECT, UPDATE ON project_tasks TO developer_role;
GRANT SELECT ON project_assignments TO developer_role;

INSERT INTO departments VALUES (1, 'Engineering', 'Building A', 500000, CURRENT_TIMESTAMP);
INSERT INTO departments VALUES (2, 'Marketing', 'Building B', 250000, CURRENT_TIMESTAMP);
INSERT INTO departments VALUES (3, 'HR', 'Building C', 150000, CURRENT_TIMESTAMP);
INSERT INTO employees VALUES (101, 'John', 'Doe', 1, 'jdoe@corp.com', 80000, 'Active');
INSERT INTO employees VALUES (102, 'Jane', 'Smith', 1, 'jsmith@corp.com', 85000, 'Active');
INSERT INTO employees VALUES (103, 'Mike', 'Brown', 2, 'mbrown@corp.com', 60000, 'Active');
INSERT INTO projects VALUES (5001, 'Cloud Migration', 1, '2023-01-01', '2023-12-31', 1);
INSERT INTO projects VALUES (5002, 'Brand Refresh', 2, '2023-06-01', '2023-09-01', 2);
INSERT INTO project_tasks VALUES (9001, 5001, 'Setup environment', 101, '2023-02-01', 40);
INSERT INTO project_tasks VALUES (9002, 5001, 'Migrate DB', 102, '2023-03-01', 120);
INSERT INTO project_tasks VALUES (9003, 5002, 'Create graphics', 103, '2023-07-01', 60);
INSERT INTO project_assignments VALUES (10001, 101, 5001, 'Lead', '2023-01-01');
INSERT INTO project_assignments VALUES (10002, 102, 5001, 'Dev', '2023-01-01');
INSERT INTO project_assignments VALUES (10003, 103, 5002, 'Designer', '2023-06-01');
INSERT INTO project_logs (project_id, log_entry) VALUES (5001, 'Project init');
INSERT INTO project_logs (project_id, log_entry) VALUES (5001, 'Environment setup complete');
INSERT INTO project_logs (project_id, log_entry) VALUES (5002, 'Design phase started');

ALTER TABLE employees ADD COLUMN hire_date DATE DEFAULT CURRENT_DATE;
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE projects ADD COLUMN status VARCHAR(20) DEFAULT 'Planned';
ALTER TABLE project_tasks ADD COLUMN priority VARCHAR(10);
ALTER TABLE project_assignments ADD COLUMN active BOOLEAN DEFAULT TRUE;

UPDATE departments SET internal_code = 'ENG-01' WHERE dept_id = 1;
UPDATE departments SET internal_code = 'MKT-01' WHERE dept_id = 2;
UPDATE departments SET internal_code = 'HR-01' WHERE dept_id = 3;

INSERT INTO project_logs (project_id, log_entry) VALUES (5001, 'Adding new column for tracking');
INSERT INTO project_logs (project_id, log_entry) VALUES (5002, 'Project status updated to In Progress');

SELECT count(*) FROM employees WHERE salary > 70000;
SELECT dept_name, budget_limit FROM departments ORDER BY budget_limit DESC;
SELECT project_name, start_date FROM projects WHERE priority_level = 1;
SELECT emp_id, first_name, last_name FROM employees WHERE dept_id = 1;
SELECT task_description, due_date FROM project_tasks WHERE estimated_hours > 50;
SELECT assignment_id, role_name FROM project_assignments WHERE active = TRUE;
SELECT log_entry FROM project_logs ORDER BY created_at DESC;
SELECT * FROM employees JOIN departments ON employees.dept_id = departments.dept_id;
SELECT project_name, COUNT(task_id) FROM projects JOIN project_tasks ON projects.project_id = project_tasks.project_id GROUP BY project_name;
SELECT AVG(salary) FROM employees WHERE dept_id = 1;
SELECT MIN(budget_limit) FROM departments;
SELECT MAX(estimated_hours) FROM project_tasks;
SELECT SUM(salary) FROM employees;
SELECT DISTINCT location FROM departments;
SELECT first_name || ' ' || last_name AS full_name FROM employees;
SELECT * FROM projects WHERE end_date > CURRENT_DATE;
SELECT * FROM project_tasks WHERE due_date < CURRENT_DATE;
SELECT * FROM employees WHERE email LIKE '%@corp.com';
SELECT * FROM projects WHERE project_name ILIKE '%cloud%';
SELECT count(*) FROM project_logs WHERE project_id = 5001;
SELECT * FROM employees WHERE status = 'Active';
SELECT * FROM departments WHERE budget_limit BETWEEN 100000 AND 600000;
SELECT project_name FROM projects WHERE dept_id IN (1, 2);
SELECT * FROM employees ORDER BY last_name ASC, first_name ASC;
SELECT * FROM projects LIMIT 5;
SELECT * FROM project_tasks OFFSET 2;
SELECT COUNT(*) AS total_tasks FROM project_tasks;
SELECT AVG(estimated_hours) FROM project_tasks;
SELECT * FROM departments ORDER BY dept_name;
SELECT * FROM employees WHERE salary IS NOT NULL;
SELECT * FROM project_assignments WHERE join_date > '2023-01-01';
SELECT * FROM project_logs WHERE log_entry LIKE '%complete%';
SELECT * FROM employees WHERE dept_id = (SELECT dept_id FROM departments WHERE dept_name = 'Engineering');
SELECT * FROM projects WHERE project_id = ANY(SELECT project_id FROM project_tasks WHERE estimated_hours > 100);
SELECT dept_name FROM departments WHERE dept_id = 1;
SELECT project_name FROM projects WHERE priority_level = 2;
SELECT emp_id FROM employees WHERE salary > 75000;
SELECT task_id FROM project_tasks WHERE assigned_to = 101;
SELECT assignment_id FROM project_assignments WHERE role_name = 'Lead';
SELECT log_id FROM project_logs WHERE project_id = 5001;
SELECT dept_id FROM departments WHERE location = 'Building A';
SELECT emp_id FROM employees WHERE first_name = 'John';
SELECT project_id FROM projects WHERE status = 'Planned';
SELECT task_id FROM project_tasks WHERE priority = 'High';
SELECT assignment_id FROM project_assignments WHERE active = TRUE;
SELECT log_id FROM project_logs WHERE created_at > '2023-01-01';
SELECT dept_name FROM departments WHERE budget_limit > 200000;
SELECT first_name FROM employees WHERE dept_id = 1;
SELECT project_name FROM projects WHERE end_date < '2024-01-01';
SELECT task_description FROM project_tasks WHERE estimated_hours < 50;
SELECT role_name FROM project_assignments WHERE emp_id = 102;
SELECT log_entry FROM project_logs WHERE project_id = 5002;