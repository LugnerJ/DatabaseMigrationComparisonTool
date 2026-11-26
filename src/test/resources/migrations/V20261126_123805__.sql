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
    name VARCHAR(100) NOT NULL,
    location VARCHAR(100)
);
CREATE TABLE employees (
    emp_id INTEGER PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    dept_id INTEGER REFERENCES departments(dept_id),
    salary NUMERIC(15, 2),
    hire_date DATE DEFAULT CURRENT_DATE
);
CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    title VARCHAR(200) NOT NULL,
    budget NUMERIC(20, 2),
    start_date DATE,
    end_date DATE
);
CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    description TEXT,
    priority INTEGER,
    assigned_to INTEGER REFERENCES employees(emp_id)
);
CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    emp_id INTEGER REFERENCES employees(emp_id),
    role_name VARCHAR(50)
);
CREATE ROLE manager_role;
CREATE ROLE developer_role;
CREATE USER intern_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT ON departments TO intern_user;
GRANT SELECT ON employees TO intern_user;
GRANT SELECT ON projects TO intern_user;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO developer_role;
GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA public TO manager_role;
GRANT manager_role TO intern_user;
INSERT INTO departments (dept_id, name, location) VALUES (1, 'Engineering', 'Building A');
INSERT INTO departments (dept_id, name, location) VALUES (2, 'HR', 'Building B');
INSERT INTO departments (dept_id, name, location) VALUES (3, 'Finance', 'Building C');
INSERT INTO employees (emp_id, name, email, dept_id, salary) VALUES (101, 'Alice Smith', 'alice@company.com', 1, 95000.00);
INSERT INTO employees (emp_id, name, email, dept_id, salary) VALUES (102, 'Bob Jones', 'bob@company.com', 1, 85000.00);
INSERT INTO employees (emp_id, name, email, dept_id, salary) VALUES (103, 'Charlie Day', 'charlie@company.com', 2, 70000.00);
INSERT INTO projects (project_id, title, budget, start_date, end_date) VALUES (501, 'Database Migration', 50000.00, '2023-01-01', '2023-12-31');
INSERT INTO projects (project_id, title, budget, start_date, end_date) VALUES (502, 'UI Refactor', 30000.00, '2023-06-01', '2023-09-01');
INSERT INTO project_tasks (task_id, project_id, description, priority, assigned_to) VALUES (1001, 501, 'Setup Schema', 1, 101);
INSERT INTO project_tasks (task_id, project_id, description, priority, assigned_to) VALUES (1002, 501, 'Data Validation', 2, 102);
INSERT INTO project_tasks (task_id, project_id, description, priority, assigned_to) VALUES (1003, 502, 'Design Mockups', 1, 101);
INSERT INTO project_assignments (assignment_id, project_id, emp_id, role_name) VALUES (1, 501, 101, 'Lead');
INSERT INTO project_assignments (assignment_id, project_id, emp_id, role_name) VALUES (2, 501, 102, 'Developer');
INSERT INTO project_assignments (assignment_id, project_id, emp_id, role_name) VALUES (3, 502, 101, 'Architect');
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN status VARCHAR(20);
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE project_tasks ADD COLUMN due_date DATE;
ALTER TABLE project_assignments ADD COLUMN hours_allocated INTEGER;
UPDATE projects SET status = 'ACTIVE' WHERE project_id = 501;
UPDATE projects SET status = 'COMPLETED' WHERE project_id = 502;
UPDATE employees SET phone_number = '555-0101' WHERE emp_id = 101;
UPDATE employees SET phone_number = '555-0102' WHERE emp_id = 102;
UPDATE employees SET phone_number = '555-0103' WHERE emp_id = 103;
UPDATE departments SET internal_code = 'ENG' WHERE dept_id = 1;
UPDATE departments SET internal_code = 'HR' WHERE dept_id = 2;
UPDATE departments SET internal_code = 'FIN' WHERE dept_id = 3;
UPDATE project_tasks SET due_date = '2023-12-01' WHERE task_id = 1001;
UPDATE project_tasks SET due_date = '2023-11-15' WHERE task_id = 1002;
UPDATE project_tasks SET due_date = '2023-08-01' WHERE task_id = 1003;
UPDATE project_assignments SET hours_allocated = 120 WHERE assignment_id = 1;
UPDATE project_assignments SET hours_allocated = 80 WHERE assignment_id = 2;
UPDATE project_assignments SET hours_allocated = 40 WHERE assignment_id = 3;
ANALYZE departments;
ANALYZE employees;
ANALYZE projects;
ANALYZE project_tasks;
ANALYZE project_assignments;