DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS developer_role;
DROP ROLE IF EXISTS analyst_user;
CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    dept_name VARCHAR(255) NOT NULL,
    office_location VARCHAR(255),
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
    salary NUMERIC(12, 2)
);
CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(255),
    deadline DATE,
    status VARCHAR(50),
    manager_id INTEGER REFERENCES employees(emp_id)
);
CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_description TEXT,
    priority INTEGER,
    estimated_hours INTEGER
);
CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    emp_id INTEGER REFERENCES employees(emp_id),
    task_id INTEGER REFERENCES project_tasks(task_id),
    role_assigned VARCHAR(100),
    start_date DATE
);
CREATE ROLE manager_role;
CREATE ROLE developer_role;
CREATE USER analyst_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT ON ALL TABLES IN SCHEMA public TO analyst_user;
GRANT SELECT, INSERT, UPDATE ON departments TO manager_role;
GRANT SELECT, INSERT ON employees TO manager_role;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO manager_role;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO developer_role;
GRANT SELECT ON projects TO developer_role;
GRANT manager_role TO analyst_user;
INSERT INTO departments (dept_id, dept_name, office_location, budget) VALUES (1, 'Engineering', 'New York', 500000.00);
INSERT INTO departments (dept_id, dept_name, office_location, budget) VALUES (2, 'Marketing', 'San Francisco', 250000.00);
INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, hire_date, salary) VALUES (101, 'Alice', 'Smith', 'alice@company.com', 1, '2020-01-15', 95000.00);
INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, hire_date, salary) VALUES (102, 'Bob', 'Jones', 'bob@company.com', 1, '2021-03-22', 85000.00);
INSERT INTO projects (project_id, project_name, deadline, status, manager_id) VALUES (501, 'Cloud Migration', '2025-12-31', 'Active', 101);
INSERT INTO projects (project_id, project_name, deadline, status, manager_id) VALUES (502, 'Data Warehouse', '2026-06-30', 'Planned', 101);
INSERT INTO project_tasks (task_id, project_id, task_description, priority, estimated_hours) VALUES (1001, 501, 'Database Schema Design', 1, 40);
INSERT INTO project_tasks (task_id, project_id, task_description, priority, estimated_hours) VALUES (1002, 501, 'API Integration', 2, 80);
INSERT INTO project_tasks (task_id, project_id, task_description, priority, estimated_hours) VALUES (1003, 502, 'ETL Pipeline Setup', 1, 120);
INSERT INTO project_assignments (assignment_id, emp_id, task_id, role_assigned, start_date) VALUES (5001, 101, 1001, 'Architect', '2024-01-01');
INSERT INTO project_assignments (assignment_id, emp_id, task_id, role_assigned, start_date) VALUES (5002, 102, 1002, 'Developer', '2024-01-10');
INSERT INTO project_assignments (assignment_id, emp_id, task_id, role_assigned, start_date) VALUES (5003, 102, 1003, 'Lead', '2024-02-01');
ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN personal_phone VARCHAR(20);
ALTER TABLE projects ADD COLUMN priority_level INTEGER;
ALTER TABLE projects ADD COLUMN risk_score INTEGER;
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE project_tasks ADD COLUMN due_date DATE;
ALTER TABLE project_tasks ADD COLUMN assigned_by INTEGER;
ALTER TABLE project_assignments ADD COLUMN completion_date DATE;
ALTER TABLE project_assignments ADD COLUMN efficiency_rating NUMERIC(3, 2);
UPDATE employees SET salary = salary * 1.05 WHERE dept_id = 1;
UPDATE projects SET status = 'Completed' WHERE deadline < '2024-01-01';
DELETE FROM project_assignments WHERE efficiency_rating < 1.0;
INSERT INTO departments (dept_id, dept_name, office_location, budget) VALUES (3, 'Sales', 'Chicago', 150000.00);
INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, hire_date, salary) VALUES (103, 'Charlie', 'Brown', 'charlie@company.com', 3, '2023-05-10', 70000.00);
INSERT INTO project_tasks (task_id, project_id, task_description, priority, estimated_hours) VALUES (1004, 502, 'Validation Logic', 2, 30);
INSERT INTO project_assignments (assignment_id, emp_id, task_id, role_assigned, start_date) VALUES (5004, 103, 1004, 'Analyst', '2024-03-01');
UPDATE departments SET internal_code = 'ENG-01' WHERE dept_id = 1;
UPDATE departments SET internal_code = 'MKT-01' WHERE dept_id = 2;
UPDATE departments SET internal_code = 'SLS-01' WHERE dept_id = 3;
UPDATE employees SET middle_name = 'J' WHERE emp_id = 101;
UPDATE projects SET priority_level = 1, risk_score = 5 WHERE project_id = 501;
UPDATE projects SET priority_level = 2, risk_score = 3 WHERE project_id = 502;
UPDATE project_tasks SET due_date = '2024-04-01' WHERE task_id = 1001;
UPDATE project_tasks SET due_date = '2024-05-01' WHERE task_id = 1002;
UPDATE project_tasks SET due_date = '2024-06-01' WHERE task_id = 1003;
UPDATE project_tasks SET due_date = '2024-07-01' WHERE task_id = 1004;
UPDATE project_assignments SET efficiency_rating = 1.05 WHERE assignment_id = 5001;
UPDATE project_assignments SET efficiency_rating = 0.98 WHERE assignment_id = 5002;
UPDATE project_assignments SET efficiency_rating = 1.10 WHERE assignment_id = 5003;
UPDATE project_assignments SET efficiency_rating = 1.00 WHERE assignment_id = 5004;
ALTER TABLE projects RENAME COLUMN deadline TO end_date;
ALTER TABLE project_tasks RENAME COLUMN task_description TO title;
ALTER TABLE employees RENAME COLUMN personal_phone TO contact_number;
ALTER TABLE project_assignments RENAME COLUMN role_assigned TO job_title;
CREATE INDEX idx_emp_dept ON employees(dept_id);
CREATE INDEX idx_project_mgr ON projects(manager_id);
CREATE INDEX idx_task_proj ON project_tasks(project_id);
CREATE INDEX idx_assignment_emp ON project_assignments(emp_id);
CREATE INDEX idx_assignment_task ON project_assignments(task_id);
INSERT INTO project_tasks (task_id, project_id, title, priority, estimated_hours, due_date) VALUES (1005, 501, 'Deployment', 3, 20, '2024-08-01');
INSERT INTO project_tasks (task_id, project_id, title, priority, estimated_hours, due_date) VALUES (1006, 502, 'Reporting', 2, 25, '2024-09-01');
ALTER TABLE departments ADD COLUMN is_active BOOLEAN DEFAULT TRUE;
ALTER TABLE employees ADD COLUMN active_status BOOLEAN DEFAULT TRUE;
UPDATE departments SET is_active = TRUE;
UPDATE employees SET active_status = TRUE;
INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, hire_date, salary) VALUES (104, 'David', 'Miller', 'david@company.com', 2, '2024-01-01', 65000.00);
INSERT INTO projects (project_id, project_name, end_date, status, manager_id, priority_level, risk_score) VALUES (503, 'Internal Audit', '2024-12-01', 'Active', 103, 3, 2);
UPDATE projects SET risk_score = 1 WHERE project_id = 503;
COMMIT;