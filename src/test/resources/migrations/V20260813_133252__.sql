DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS task_assignments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS analyst_user;

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name TEXT NOT NULL,
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    first_name TEXT NOT NULL,
    last_name TEXT NOT NULL,
    email TEXT UNIQUE NOT NULL,
    dept_id INTEGER REFERENCES departments(id),
    hire_date DATE DEFAULT CURRENT_DATE,
    salary INTEGER,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    project_name TEXT NOT NULL,
    start_date DATE,
    end_date DATE,
    lead_id INTEGER REFERENCES employees(id),
    status TEXT DEFAULT 'planned'
);

CREATE TABLE tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    title TEXT NOT NULL,
    priority INTEGER DEFAULT 1,
    estimated_hours INTEGER,
    deadline TIMESTAMP
);

CREATE TABLE task_assignments (
    task_id INTEGER REFERENCES tasks(id),
    employee_id INTEGER REFERENCES employees(id),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    role TEXT
);

CREATE TABLE project_members (
    project_id INTEGER REFERENCES projects(id),
    employee_id INTEGER REFERENCES employees(id),
    joined_date DATE DEFAULT CURRENT_DATE
);

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER analyst_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO project_manager;
GRANT SELECT, INSERT, UPDATE ON employees TO project_manager;
GRANT SELECT, INSERT, UPDATE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE ON tasks TO project_manager;
GRANT SELECT ON departments TO analyst_user;
GRANT SELECT ON employees TO analyst_user;
GRANT SELECT ON tasks TO analyst_user;

INSERT INTO departments (name, budget) VALUES ('Engineering', 500000.00);
INSERT INTO departments (name, budget) VALUES ('Marketing', 250000.00);
INSERT INTO departments (name, budget) VALUES ('Human Resources', 100000.00);

INSERT INTO employees (first_name, last_name, email, dept_id, salary) VALUES ('John', 'Doe', 'john.doe@corp.com', 1, 85000);
INSERT INTO employees (first_name, last_name, email, dept_id, salary) VALUES ('Jane', 'Smith', 'jane.smith@corp.com', 1, 92000);
INSERT INTO employees (first_name, last_name, email, dept_id, salary) VALUES ('Alice', 'Brown', 'alice.brown@corp.com', 2, 75000);

INSERT INTO projects (project_name, lead_id, status) VALUES ('Cloud Migration', 1, 'in-progress');
INSERT INTO projects (project_name, lead_id, status) VALUES ('Brand Refresh', 3, 'planned');

INSERT INTO tasks (project_id, title, priority, estimated_hours) VALUES (1, 'Setup VPC', 1, 20);
INSERT INTO tasks (project_id, title, priority, estimated_hours) VALUES (1, 'Data Sync', 2, 40);
INSERT INTO tasks (project_id, title, priority, estimated_hours) VALUES (2, 'Logo Design', 1, 15);

INSERT INTO task_assignments (task_id, employee_id, role) VALUES (1, 1, 'Architect');
INSERT INTO task_assignments (task_id, employee_id, role) VALUES (2, 2, 'Developer');
INSERT INTO task_assignments (task_id, employee_id, role) VALUES (3, 3, 'Designer');

INSERT INTO project_members (project_id, employee_id) VALUES (1, 1);
INSERT INTO project_members (project_id, employee_id) VALUES (1, 2);
INSERT INTO project_members (project_id, employee_id) VALUES (2, 3);

ALTER TABLE employees ADD COLUMN phone_number TEXT;
ALTER TABLE tasks ADD COLUMN description TEXT;
ALTER TABLE projects ADD COLUMN cost_code TEXT;

UPDATE employees SET salary = salary + 5000 WHERE salary < 80000;
UPDATE tasks SET priority = priority + 1 WHERE estimated_hours > 30;

INSERT INTO departments (name, budget) VALUES ('Sales', 300000.00);
INSERT INTO employees (first_name, last_name, email, dept_id, salary) VALUES ('Bob', 'White', 'bob.white@corp.com', 4, 65000);
INSERT INTO tasks (project_id, title, priority, estimated_hours) VALUES (2, 'Campaign Setup', 2, 25);
INSERT INTO task_assignments (task_id, employee_id, role) VALUES (4, 4, 'Sales Rep');

SELECT COUNT(*), AVG(salary) FROM employees;
SELECT p.project_name, e.first_name, e.last_name FROM projects p JOIN employees e ON p.lead_id = e.id;
SELECT d.name, SUM(e.salary) FROM departments d LEFT JOIN employees e ON d.id = e.dept_id GROUP BY d.name;
SELECT t.title, e.first_name FROM tasks t JOIN task_assignments ta ON t.id = ta.task_id JOIN employees e ON ta.employee_id = e.id;

ALTER TABLE employees ALTER COLUMN phone_number SET DEFAULT '000-000-0000';
ALTER TABLE tasks ALTER COLUMN priority SET DEFAULT 3;
ALTER TABLE projects ALTER COLUMN status SET DEFAULT 'pending';

SELECT * FROM employees WHERE salary > 70000 AND is_active = TRUE;
SELECT * FROM tasks WHERE estimated_hours BETWEEN 10 AND 50;
SELECT * FROM projects ORDER BY start_date DESC NULLS LAST;

CREATE TABLE audit_log (
    id SERIAL PRIMARY KEY,
    event_time TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    event_type TEXT,
    affected_table TEXT
);

INSERT INTO audit_log (event_type, affected_table) VALUES ('INITIAL_LOAD', 'ALL_TABLES');
DELETE FROM audit_log WHERE id = -1;

SELECT * FROM audit_log;
SELECT DISTINCT role FROM task_assignments;
SELECT MAX(budget) FROM departments;
SELECT MIN(hire_date) FROM employees;

ALTER TABLE employees ADD COLUMN last_login TIMESTAMP;
UPDATE employees SET last_login = CURRENT_TIMESTAMP WHERE id = 1;
SELECT last_login FROM employees WHERE id = 1;

DROP TABLE IF EXISTS legacy_data;
CREATE TABLE legacy_data (id INTEGER, content TEXT);
DROP TABLE legacy_data;

SELECT * FROM employees WHERE first_name LIKE 'J%';
SELECT * FROM departments WHERE budget > 200000;
SELECT project_name FROM projects WHERE lead_id IS NOT NULL;
SELECT title FROM tasks WHERE project_id IN (SELECT id FROM projects WHERE status = 'in-progress');

ALTER TABLE task_assignments ADD COLUMN completion_status TEXT DEFAULT 'in-progress';
UPDATE task_assignments SET completion_status = 'complete' WHERE task_id = 1;
SELECT * FROM task_assignments WHERE completion_status = 'complete';

SELECT current_user;
SELECT version();
SELECT now();