DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_user;
DROP ROLE IF EXISTS analyst_user;
CREATE ROLE manager_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE analyst_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    location VARCHAR(100),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE employees (
    emp_id INTEGER PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    hire_date DATE DEFAULT CURRENT_DATE,
    salary NUMERIC(12, 2),
    dept_id INTEGER REFERENCES departments(dept_id)
);
CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(200) NOT NULL,
    start_date DATE,
    end_date DATE,
    status VARCHAR(20) DEFAULT 'planned',
    manager_id INTEGER REFERENCES employees(emp_id)
);
CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_name VARCHAR(200),
    description TEXT,
    priority INTEGER,
    estimated_hours INTEGER
);
CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    emp_id INTEGER REFERENCES employees(emp_id),
    task_id INTEGER REFERENCES project_tasks(task_id),
    assigned_date DATE DEFAULT CURRENT_DATE,
    role VARCHAR(50)
);
INSERT INTO departments (dept_id, dept_name, location, budget) VALUES (1, 'Engineering', 'Building A', 500000.00);
INSERT INTO departments (dept_id, dept_name, location, budget) VALUES (2, 'Marketing', 'Building B', 250000.00);
INSERT INTO employees (emp_id, first_name, last_name, email, salary, dept_id) VALUES (101, 'John', 'Doe', 'jdoe@corp.com', 85000.00, 1);
INSERT INTO employees (emp_id, first_name, last_name, email, salary, dept_id) VALUES (102, 'Jane', 'Smith', 'jsmith@corp.com', 92000.00, 1);
INSERT INTO employees (emp_id, first_name, last_name, email, salary, dept_id) VALUES (103, 'Alice', 'Brown', 'abrown@corp.com', 75000.00, 2);
INSERT INTO projects (project_id, project_name, status, manager_id) VALUES (5001, 'System Migration', 'active', 102);
INSERT INTO projects (project_id, project_name, status, manager_id) VALUES (5002, 'Campaign Launch', 'planned', 103);
INSERT INTO project_tasks (task_id, project_id, task_name, priority, estimated_hours) VALUES (9001, 5001, 'Database Schema Design', 1, 40);
INSERT INTO project_tasks (task_id, project_id, task_name, priority, estimated_hours) VALUES (9002, 5001, 'Backup Strategy', 2, 20);
INSERT INTO project_tasks (task_id, project_id, task_name, priority, estimated_hours) VALUES (9003, 5002, 'Market Analysis', 1, 60);
INSERT INTO project_assignments (assignment_id, emp_id, task_id, role) VALUES (10001, 101, 9001, 'Developer');
INSERT INTO project_assignments (assignment_id, emp_id, task_id, role) VALUES (10002, 102, 9002, 'Lead Engineer');
INSERT INTO project_assignments (assignment_id, emp_id, task_id, role) VALUES (10003, 103, 9003, 'Analyst');
GRANT SELECT, INSERT, UPDATE ON departments TO manager_user;
GRANT SELECT, INSERT, UPDATE ON employees TO manager_user;
GRANT SELECT, INSERT, UPDATE ON projects TO manager_user;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO manager_user;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO manager_user;
GRANT SELECT ON departments TO analyst_user;
GRANT SELECT ON employees TO analyst_user;
GRANT SELECT ON projects TO analyst_user;
GRANT SELECT ON project_tasks TO analyst_user;
GRANT SELECT ON project_assignments TO analyst_user;
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN priority_level INTEGER;
ALTER TABLE project_tasks ADD COLUMN due_date DATE;
ALTER TABLE departments ADD COLUMN description TEXT;
ALTER TABLE project_assignments ADD COLUMN is_active BOOLEAN DEFAULT TRUE;
ALTER TABLE employees ALTER COLUMN salary SET DEFAULT 0;
ALTER TABLE projects ALTER COLUMN status SET DEFAULT 'new';
ALTER TABLE project_tasks ALTER COLUMN priority SET DEFAULT 3;
ALTER TABLE departments ALTER COLUMN dept_name SET NOT NULL;
ALTER TABLE employees ALTER COLUMN email SET NOT NULL;
ALTER TABLE projects ALTER COLUMN project_name SET NOT NULL;
ALTER TABLE project_tasks ALTER COLUMN task_name SET NOT NULL;
ALTER TABLE project_assignments ALTER COLUMN assignment_id SET NOT NULL;
ALTER TABLE departments RENAME COLUMN dept_name TO department_label;
ALTER TABLE employees RENAME COLUMN first_name TO given_name;
ALTER TABLE projects RENAME COLUMN status TO project_status;
ALTER TABLE project_tasks RENAME COLUMN estimated_hours TO time_budget;
ALTER TABLE project_assignments RENAME COLUMN role TO job_function;
ALTER TABLE employees ALTER COLUMN last_name TYPE VARCHAR(100);
ALTER TABLE projects ALTER COLUMN project_name TYPE VARCHAR(255);
ALTER TABLE project_tasks ALTER COLUMN task_name TYPE VARCHAR(255);
ALTER TABLE departments ALTER COLUMN location TYPE VARCHAR(200);
ALTER TABLE project_assignments ALTER COLUMN job_function TYPE VARCHAR(100);
ALTER TABLE employees ALTER COLUMN phone_number TYPE VARCHAR(30);
ALTER TABLE projects ALTER COLUMN priority_level TYPE INTEGER;
ALTER TABLE project_tasks ALTER COLUMN due_date TYPE DATE;
ALTER TABLE departments ALTER COLUMN description TYPE TEXT;
ALTER TABLE project_assignments ALTER COLUMN is_active TYPE BOOLEAN;
ALTER TABLE employees ALTER COLUMN salary TYPE NUMERIC(15, 2);
ALTER TABLE projects ALTER COLUMN priority_level SET DEFAULT 0;
ALTER TABLE project_tasks ALTER COLUMN time_budget SET DEFAULT 0;
ALTER TABLE departments ALTER COLUMN department_label SET DEFAULT 'General';
ALTER TABLE employees ALTER COLUMN given_name SET DEFAULT 'Unknown';
ALTER TABLE projects ALTER COLUMN project_status SET DEFAULT 'pending';
ALTER TABLE project_assignments ALTER COLUMN job_function SET DEFAULT 'Staff';
ALTER TABLE employees ALTER COLUMN hire_date SET DEFAULT CURRENT_DATE;
ALTER TABLE projects ALTER COLUMN start_date SET DEFAULT CURRENT_DATE;
ALTER TABLE project_tasks ALTER COLUMN due_date SET DEFAULT CURRENT_DATE;
ALTER TABLE departments ALTER COLUMN created_at SET DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE project_assignments ALTER COLUMN assigned_date SET DEFAULT CURRENT_DATE;
ALTER TABLE employees RENAME TO staff_directory;
ALTER TABLE departments RENAME TO company_departments;
ALTER TABLE projects RENAME TO initiative_list;
ALTER TABLE project_tasks RENAME TO task_registry;
ALTER TABLE project_assignments RENAME TO assignment_map;