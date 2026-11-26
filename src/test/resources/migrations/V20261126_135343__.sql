DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS developer_role;
DROP ROLE IF EXISTS intern_user;

CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    location VARCHAR(100),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    emp_id INTEGER PRIMARY KEY,
    dept_id INTEGER,
    first_name VARCHAR(50),
    last_name VARCHAR(50),
    email VARCHAR(100) UNIQUE,
    hire_date DATE,
    salary NUMERIC(12, 2),
    status VARCHAR(20)
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(150),
    start_date DATE,
    end_date DATE,
    priority INTEGER,
    manager_id INTEGER
);

CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER,
    task_name VARCHAR(200),
    due_date DATE,
    is_completed BOOLEAN DEFAULT FALSE
);

CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    project_id INTEGER,
    emp_id INTEGER,
    role_description TEXT
);

CREATE ROLE manager_role;
CREATE ROLE developer_role;
CREATE USER intern_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO manager_role;
GRANT SELECT, INSERT, UPDATE ON employees TO manager_role;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO manager_role;
GRANT SELECT ON departments TO developer_role;
GRANT SELECT ON employees TO developer_role;
GRANT SELECT, INSERT ON project_tasks TO developer_role;
GRANT SELECT ON projects TO intern_user;

INSERT INTO departments (dept_id, dept_name, location, budget) VALUES (1, 'Engineering', 'Building A', 500000.00);
INSERT INTO departments (dept_id, dept_name, location, budget) VALUES (2, 'Human Resources', 'Building B', 150000.00);
INSERT INTO departments (dept_id, dept_name, location, budget) VALUES (3, 'Marketing', 'Building C', 250000.00);
INSERT INTO departments (dept_id, dept_name, location, budget) VALUES (4, 'Sales', 'Building D', 300000.00);
INSERT INTO departments (dept_id, dept_name, location, budget) VALUES (5, 'IT Support', 'Building E', 200000.00);

INSERT INTO employees (emp_id, dept_id, first_name, last_name, email, hire_date, salary, status) VALUES (101, 1, 'Alice', 'Smith', 'alice@company.com', '2020-01-15', 85000.00, 'Active');
INSERT INTO employees (emp_id, dept_id, first_name, last_name, email, hire_date, salary, status) VALUES (102, 1, 'Bob', 'Jones', 'bob@company.com', '2021-03-22', 78000.00, 'Active');
INSERT INTO employees (emp_id, dept_id, first_name, last_name, email, hire_date, salary, status) VALUES (103, 2, 'Charlie', 'Brown', 'charlie@company.com', '2019-11-05', 65000.00, 'Active');
INSERT INTO employees (emp_id, dept_id, first_name, last_name, email, hire_date, salary, status) VALUES (104, 3, 'Diana', 'Prince', 'diana@company.com', '2022-07-19', 72000.00, 'Active');
INSERT INTO employees (emp_id, dept_id, first_name, last_name, email, hire_date, salary, status) VALUES (105, 1, 'Edward', 'Norton', 'ed@company.com', '2023-01-10', 90000.00, 'Active');

INSERT INTO projects (project_id, project_name, start_date, end_date, priority, manager_id) VALUES (1, 'Alpha Migration', '2023-02-01', '2023-12-31', 1, 101);
INSERT INTO projects (project_id, project_name, start_date, end_date, priority, manager_id) VALUES (2, 'Beta Update', '2023-06-01', '2024-06-01', 2, 102);
INSERT INTO projects (project_id, project_name, start_date, end_date, priority, manager_id) VALUES (3, 'Gamma Launch', '2023-09-01', '2023-11-01', 3, 104);

INSERT INTO project_tasks (task_id, project_id, task_name, due_date, is_completed) VALUES (1, 1, 'Setup DB', '2023-02-15', TRUE);
INSERT INTO project_tasks (task_id, project_id, task_name, due_date, is_completed) VALUES (2, 1, 'Refactor Queries', '2023-03-01', FALSE);
INSERT INTO project_tasks (task_id, project_id, task_name, due_date, is_completed) VALUES (3, 2, 'Design UI', '2023-06-15', FALSE);
INSERT INTO project_tasks (task_id, project_id, task_name, due_date, is_completed) VALUES (4, 3, 'Market Analysis', '2023-09-10', TRUE);

INSERT INTO project_assignments (assignment_id, project_id, emp_id, role_description) VALUES (1, 1, 101, 'Lead Architect');
INSERT INTO project_assignments (assignment_id, project_id, emp_id, role_description) VALUES (2, 1, 102, 'Senior Developer');
INSERT INTO project_assignments (assignment_id, project_id, emp_id, role_description) VALUES (3, 2, 105, 'Backend Dev');
INSERT INTO project_assignments (assignment_id, project_id, emp_id, role_description) VALUES (4, 3, 104, 'Project Coordinator');

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN status VARCHAR(20);
ALTER TABLE departments ADD COLUMN internal_code CHAR(5);
ALTER TABLE project_tasks ADD COLUMN priority_level INTEGER;
ALTER TABLE project_assignments ADD COLUMN allocated_hours INTEGER;

UPDATE projects SET status = 'In Progress' WHERE project_id = 1;
UPDATE projects SET status = 'Planning' WHERE project_id = 2;
UPDATE projects SET status = 'Completed' WHERE project_id = 3;

UPDATE employees SET phone_number = '555-0101' WHERE emp_id = 101;
UPDATE employees SET phone_number = '555-0102' WHERE emp_id = 102;
UPDATE employees SET phone_number = '555-0103' WHERE emp_id = 103;
UPDATE employees SET phone_number = '555-0104' WHERE emp_id = 104;
UPDATE employees SET phone_number = '555-0105' WHERE emp_id = 105;

UPDATE departments SET internal_code = 'ENG01' WHERE dept_id = 1;
UPDATE departments SET internal_code = 'HR001' WHERE dept_id = 2;
UPDATE departments SET internal_code = 'MKT01' WHERE dept_id = 3;
UPDATE departments SET internal_code = 'SLS01' WHERE dept_id = 4;
UPDATE departments SET internal_code = 'ITS01' WHERE dept_id = 5;

UPDATE project_tasks SET priority_level = 1 WHERE task_id = 1;
UPDATE project_tasks SET priority_level = 2 WHERE task_id = 2;
UPDATE project_tasks SET priority_level = 3 WHERE task_id = 3;
UPDATE project_tasks SET priority_level = 1 WHERE task_id = 4;

UPDATE project_assignments SET allocated_hours = 160 WHERE assignment_id = 1;
UPDATE project_assignments SET allocated_hours = 120 WHERE assignment_id = 2;
UPDATE project_assignments SET allocated_hours = 80 WHERE assignment_id = 3;
UPDATE project_assignments SET allocated_hours = 40 WHERE assignment_id = 4;

CREATE INDEX idx_emp_dept ON employees(dept_id);
CREATE INDEX idx_task_project ON project_tasks(project_id);
CREATE INDEX idx_assign_emp ON project_assignments(emp_id);
CREATE INDEX idx_projects_manager ON projects(manager_id);
CREATE INDEX idx_emp_email ON employees(email);
CREATE INDEX idx_dept_name ON departments(dept_name);
CREATE INDEX idx_projects_status ON projects(status);
CREATE INDEX idx_task_due ON project_tasks(due_date);
CREATE INDEX idx_assign_project ON project_assignments(project_id);
CREATE INDEX idx_employees_status ON employees(status);

GRANT manager_role TO intern_user;
REVOKE ALL PRIVILEGES ON TABLE departments FROM PUBLIC;
REVOKE ALL PRIVILEGES ON TABLE employees FROM PUBLIC;
REVOKE ALL PRIVILEGES ON TABLE projects FROM PUBLIC;
REVOKE ALL PRIVILEGES ON TABLE project_tasks FROM PUBLIC;
REVOKE ALL PRIVILEGES ON TABLE project_assignments FROM PUBLIC;

GRANT SELECT ON ALL TABLES IN SCHEMA public TO intern_user;
GRANT SELECT, INSERT ON TABLE project_tasks TO intern_user;

CREATE TABLE audit_log (
    log_id SERIAL PRIMARY KEY,
    table_name VARCHAR(50),
    action_type VARCHAR(10),
    executed_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

ALTER TABLE audit_log ADD COLUMN user_id VARCHAR(50);
ALTER TABLE audit_log ADD COLUMN metadata TEXT;

INSERT INTO audit_log (table_name, action_type, user_id, metadata) VALUES ('employees', 'INSERT', 'admin', 'Batch load initiated');
INSERT INTO audit_log (table_name, action_type, user_id, metadata) VALUES ('projects', 'UPDATE', 'admin', 'Status cleanup');
INSERT INTO audit_log (table_name, action_type, user_id, metadata) VALUES ('departments', 'INSERT', 'admin', 'Initial setup');

SELECT count(*) FROM employees WHERE salary > 70000;
SELECT * FROM projects WHERE status = 'In Progress';
SELECT dept_name, budget FROM departments WHERE budget > 200000;
SELECT task_name FROM project_tasks WHERE is_completed = FALSE;
SELECT first_name, last_name FROM employees WHERE dept_id = 1;

DROP TABLE audit_log;