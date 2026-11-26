DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS audit_logs;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS data_analyst;

CREATE TABLE departments (
    department_id INTEGER PRIMARY KEY,
    department_name VARCHAR(100) NOT NULL,
    budget NUMERIC(15, 2),
    location_code VARCHAR(10)
);

CREATE TABLE employees (
    employee_id INTEGER PRIMARY KEY,
    first_name VARCHAR(50),
    last_name VARCHAR(50),
    email VARCHAR(100) UNIQUE,
    hire_date DATE DEFAULT CURRENT_DATE,
    department_id INTEGER REFERENCES departments(department_id),
    salary INTEGER,
    job_title VARCHAR(50)
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(100) NOT NULL,
    start_date DATE,
    end_date DATE,
    department_id INTEGER REFERENCES departments(department_id),
    status VARCHAR(20)
);

CREATE TABLE tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    assigned_to INTEGER REFERENCES employees(employee_id),
    task_description TEXT,
    priority INTEGER,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE task_comments (
    comment_id INTEGER PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    comment_text TEXT,
    author_id INTEGER REFERENCES employees(employee_id),
    timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    role_description VARCHAR(100)
);

CREATE TABLE audit_logs (
    log_id INTEGER PRIMARY KEY,
    event_type VARCHAR(50),
    entity_name VARCHAR(50),
    affected_id INTEGER,
    log_timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER data_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON departments TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON tasks TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON task_comments TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_assignments TO project_manager;

GRANT SELECT ON departments TO data_analyst;
GRANT SELECT ON employees TO data_analyst;
GRANT SELECT ON projects TO data_analyst;
GRANT SELECT ON tasks TO data_analyst;
GRANT SELECT ON task_comments TO data_analyst;
GRANT SELECT ON project_assignments TO data_analyst;
GRANT SELECT ON audit_logs TO data_analyst;

INSERT INTO departments VALUES (1, 'Engineering', 500000, 'NYC');
INSERT INTO departments VALUES (2, 'Marketing', 250000, 'LON');
INSERT INTO employees VALUES (101, 'Alice', 'Smith', 'alice@company.com', '2020-01-10', 1, 95000, 'Lead Dev');
INSERT INTO employees VALUES (102, 'Bob', 'Jones', 'bob@company.com', '2021-03-15', 1, 85000, 'Developer');
INSERT INTO projects VALUES (500, 'Cloud Migration', '2023-01-01', '2023-12-31', 1, 'Active');
INSERT INTO tasks VALUES (1000, 500, 101, 'Setup cloud environment', 1, CURRENT_TIMESTAMP);
INSERT INTO task_comments VALUES (5000, 1000, 'Waiting for credentials', 101, CURRENT_TIMESTAMP);
INSERT INTO project_assignments VALUES (9000, 500, 101, 'Technical Lead');
INSERT INTO audit_logs VALUES (1, 'INSERT', 'projects', 500, CURRENT_TIMESTAMP);

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(50);
ALTER TABLE projects ADD COLUMN priority_level INTEGER;
ALTER TABLE tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE departments ADD COLUMN parent_dept_id INTEGER;
ALTER TABLE employees ADD COLUMN active_status BOOLEAN DEFAULT TRUE;
ALTER TABLE projects ADD COLUMN budget_estimate NUMERIC(12, 2);
ALTER TABLE tasks ADD COLUMN due_date DATE;
ALTER TABLE task_comments ADD COLUMN is_flagged BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN allocation_percentage INTEGER;
ALTER TABLE audit_logs ADD COLUMN user_performed VARCHAR(50);

INSERT INTO departments (department_id, department_name, budget, location_code, parent_dept_id) VALUES (3, 'HR', 150000, 'NYC', 1);
INSERT INTO employees (employee_id, first_name, last_name, email, department_id, salary, job_title, middle_name, active_status) VALUES (103, 'Charlie', 'Brown', 'charlie@company.com', 3, 70000, 'HR Manager', 'M', TRUE);
INSERT INTO projects (project_id, project_name, start_date, end_date, department_id, status, priority_level, budget_estimate) VALUES (501, 'Recruitment Drive', '2023-06-01', '2023-09-01', 3, 'Pending', 2, 50000);
INSERT INTO tasks (task_id, project_id, assigned_to, task_description, priority, created_at, estimated_hours, due_date) VALUES (1001, 501, 103, 'Post job ads', 2, CURRENT_TIMESTAMP, 20, '2023-07-01');
INSERT INTO task_comments (comment_id, task_id, comment_text, author_id, timestamp, is_flagged) VALUES (5001, 1001, 'Draft ready', 103, CURRENT_TIMESTAMP, FALSE);
INSERT INTO project_assignments (assignment_id, project_id, employee_id, role_description, allocation_percentage) VALUES (9001, 501, 103, 'Owner', 100);
INSERT INTO audit_logs (log_id, event_type, entity_name, affected_id, log_timestamp, user_performed) VALUES (2, 'INSERT', 'employees', 103, CURRENT_TIMESTAMP, 'System Admin');

UPDATE employees SET salary = salary * 1.05 WHERE department_id = 1;
UPDATE projects SET status = 'Completed' WHERE end_date < CURRENT_DATE;
UPDATE tasks SET priority = 3 WHERE priority = 1;
UPDATE departments SET budget = budget * 1.10 WHERE department_name = 'Marketing';
UPDATE employees SET active_status = FALSE WHERE employee_id = 101;
UPDATE projects SET priority_level = 1 WHERE project_id = 500;
UPDATE tasks SET estimated_hours = 40 WHERE task_id = 1000;
UPDATE task_comments SET is_flagged = TRUE WHERE comment_text LIKE '%urgent%';
UPDATE project_assignments SET allocation_percentage = 50 WHERE assignment_id = 9000;
UPDATE audit_logs SET user_performed = 'DBA' WHERE log_id = 1;

DELETE FROM task_comments WHERE comment_id = 5000;
DELETE FROM project_assignments WHERE assignment_id = 9000;
DELETE FROM tasks WHERE task_id = 1000;
DELETE FROM projects WHERE project_id = 500;
DELETE FROM employees WHERE employee_id = 102;
DELETE FROM departments WHERE department_id = 2;
DELETE FROM audit_logs WHERE log_id = 1;
DELETE FROM task_comments WHERE comment_id = 5001;
DELETE FROM project_assignments WHERE assignment_id = 9001;
DELETE FROM tasks WHERE task_id = 1001;
DELETE FROM projects WHERE project_id = 501;
DELETE FROM employees WHERE employee_id = 103;
DELETE FROM departments WHERE department_id = 3;
DELETE FROM audit_logs WHERE log_id = 2;

SELECT * FROM employees;
SELECT * FROM departments;
SELECT * FROM projects;
SELECT * FROM tasks;
SELECT * FROM task_comments;
SELECT * FROM project_assignments;
SELECT * FROM audit_logs;
SELECT COUNT(*) FROM employees;
SELECT AVG(salary) FROM employees;
SELECT MAX(budget) FROM departments;
SELECT MIN(priority) FROM tasks;
SELECT sum(allocation_percentage) FROM project_assignments;
SELECT count(comment_id) FROM task_comments;
SELECT DISTINCT job_title FROM employees;
SELECT first_name || ' ' || last_name AS full_name FROM employees;
SELECT department_name FROM departments ORDER BY budget DESC;
SELECT project_name FROM projects WHERE status = 'Active';
SELECT task_description FROM tasks WHERE due_date > '2023-12-31';
SELECT comment_text FROM task_comments WHERE is_flagged = TRUE;
SELECT entity_name FROM audit_logs WHERE event_type = 'INSERT';
SELECT email FROM employees WHERE salary > 80000;
SELECT location_code FROM departments WHERE budget < 300000;
SELECT project_id FROM projects WHERE priority_level = 1;
SELECT assigned_to FROM tasks WHERE estimated_hours > 30;
SELECT author_id FROM task_comments ORDER BY timestamp DESC;
SELECT assignment_id FROM project_assignments WHERE allocation_percentage < 20;
SELECT log_id FROM audit_logs ORDER BY log_timestamp ASC;
SELECT first_name FROM employees WHERE hire_date BETWEEN '2020-01-01' AND '2022-01-01';
SELECT department_name FROM departments WHERE department_name ILIKE 'Eng%';
SELECT status FROM projects WHERE project_name LIKE 'Cloud%';