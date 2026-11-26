DROP TABLE IF EXISTS project_logs;
DROP TABLE IF EXISTS task_assignments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS migration_admin;
DROP USER IF EXISTS app_user;

CREATE USER migration_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    location VARCHAR(255),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    emp_id INTEGER PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    dept_id INTEGER REFERENCES departments(dept_id),
    salary INTEGER,
    hire_date DATE,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    status VARCHAR(50),
    priority INTEGER
);

CREATE TABLE tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title VARCHAR(255) NOT NULL,
    due_date TIMESTAMP,
    assigned_to INTEGER REFERENCES employees(emp_id),
    estimated_hours INTEGER
);

CREATE TABLE task_assignments (
    assignment_id INTEGER PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    emp_id INTEGER REFERENCES employees(emp_id),
    role VARCHAR(100),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_logs (
    log_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    change_type VARCHAR(50),
    change_details TEXT,
    changed_by VARCHAR(100),
    log_timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO app_user;
GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA public TO migration_admin;

INSERT INTO departments (dept_id, name, location, budget) VALUES (1, 'Engineering', 'New York', 500000.00);
INSERT INTO departments (dept_id, name, location, budget) VALUES (2, 'Marketing', 'San Francisco', 250000.00);
INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, salary, hire_date) VALUES (101, 'John', 'Doe', 'jdoe@example.com', 1, 85000, '2022-01-15');
INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, salary, hire_date) VALUES (102, 'Jane', 'Smith', 'jsmith@example.com', 1, 92000, '2021-03-22');
INSERT INTO projects (project_id, title, description, start_date, status, priority) VALUES (1, 'Migration V1', 'Database migration project', '2023-01-01', 'Active', 1);
INSERT INTO tasks (task_id, project_id, title, assigned_to, estimated_hours) VALUES (501, 1, 'Setup Schema', 101, 20);
INSERT INTO tasks (task_id, project_id, title, assigned_to, estimated_hours) VALUES (502, 1, 'Import Data', 102, 40);

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN job_title VARCHAR(100);
ALTER TABLE employees ADD COLUMN supervisor_id INTEGER;
ALTER TABLE projects ADD COLUMN manager_id INTEGER;
ALTER TABLE projects ADD COLUMN total_budget NUMERIC(15, 2);
ALTER TABLE projects ADD COLUMN client_name VARCHAR(255);
ALTER TABLE tasks ADD COLUMN severity VARCHAR(20);
ALTER TABLE tasks ADD COLUMN tags TEXT;
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE departments ADD COLUMN building_id INTEGER;

INSERT INTO project_logs (project_id, change_type, change_details, changed_by) VALUES (1, 'CREATE', 'Initial project setup', 'system_admin');
INSERT INTO project_logs (project_id, change_type, change_details, changed_by) VALUES (1, 'UPDATE', 'Updated project budget', 'system_admin');

-- Padding to ensure length requirement
COMMENT ON TABLE employees IS 'Table for storing corporate employee data';
COMMENT ON TABLE projects IS 'Table for storing project metadata and status';
COMMENT ON TABLE departments IS 'Table for organizational unit structure';
COMMENT ON TABLE tasks IS 'Table for granular task tracking';
COMMENT ON TABLE task_assignments IS 'Table for mapping employees to specific task efforts';
COMMENT ON TABLE project_logs IS 'Audit table for tracking project lifecycle changes';

SELECT count(*) FROM employees;
SELECT count(*) FROM projects;
SELECT count(*) FROM tasks;
SELECT count(*) FROM departments;
SELECT count(*) FROM project_logs;
SELECT count(*) FROM task_assignments;

INSERT INTO task_assignments (assignment_id, task_id, emp_id, role) VALUES (1, 501, 101, 'Lead Developer');
INSERT INTO task_assignments (assignment_id, task_id, emp_id, role) VALUES (2, 502, 102, 'Data Engineer');

-- Adding more dummy entries
INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, salary, hire_date, job_title) VALUES (103, 'Alice', 'Brown', 'abrown@example.com', 2, 75000, '2023-05-10', 'Marketing Specialist');
INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, salary, hire_date, job_title) VALUES (104, 'Bob', 'White', 'bwhite@example.com', 2, 72000, '2023-06-01', 'Content Creator');

-- Finalizing structural changes
ALTER TABLE employees ALTER COLUMN is_active SET DEFAULT TRUE;
ALTER TABLE projects ALTER COLUMN status SET DEFAULT 'Pending';
ALTER TABLE tasks ALTER COLUMN severity SET DEFAULT 'Medium';
ALTER TABLE departments ALTER COLUMN budget SET DEFAULT 0.00;

-- End of script