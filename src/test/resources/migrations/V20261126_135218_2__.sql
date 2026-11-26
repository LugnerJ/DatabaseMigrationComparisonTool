DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS audit_logs;
DROP USER IF EXISTS application_user;
CREATE USER application_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE employees (
    employee_id INTEGER PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    hire_date DATE,
    is_active BOOLEAN DEFAULT TRUE,
    salary INTEGER,
    department_code VARCHAR(10)
);
CREATE TABLE departments (
    department_code VARCHAR(10) PRIMARY KEY,
    department_name VARCHAR(100),
    location_city VARCHAR(100),
    budget INTEGER
);
CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(200),
    start_date DATE,
    end_date DATE,
    manager_id INTEGER REFERENCES employees(employee_id),
    status VARCHAR(50)
);
CREATE TABLE project_members (
    assignment_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    role VARCHAR(50),
    assigned_at TIMESTAMP
);
CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_description TEXT,
    priority INTEGER,
    estimated_hours INTEGER,
    actual_hours INTEGER,
    created_at TIMESTAMP
);
CREATE TABLE audit_logs (
    log_id INTEGER PRIMARY KEY,
    table_name VARCHAR(50),
    action_type VARCHAR(20),
    performed_by VARCHAR(100),
    timestamp TIMESTAMP
);
GRANT SELECT, INSERT, UPDATE ON employees TO application_user;
GRANT SELECT, INSERT, UPDATE ON departments TO application_user;
GRANT SELECT, INSERT, UPDATE ON projects TO application_user;
GRANT SELECT, INSERT, UPDATE ON project_members TO application_user;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO application_user;
GRANT SELECT ON audit_logs TO application_user;
INSERT INTO employees (employee_id, first_name, last_name, email, hire_date, salary, department_code) VALUES (1, 'Alice', 'Smith', 'alice@example.com', '2020-01-10', 80000, 'D01');
INSERT INTO employees (employee_id, first_name, last_name, email, hire_date, salary, department_code) VALUES (2, 'Bob', 'Jones', 'bob@example.com', '2021-03-15', 75000, 'D02');
INSERT INTO departments (department_code, department_name, location_city, budget) VALUES ('D01', 'Engineering', 'New York', 500000);
INSERT INTO departments (department_code, department_name, location_city, budget) VALUES ('D02', 'Marketing', 'San Francisco', 300000);
INSERT INTO projects (project_id, project_name, start_date, manager_id, status) VALUES (101, 'Cloud Migration', '2023-05-01', 1, 'In Progress');
INSERT INTO projects (project_id, project_name, start_date, manager_id, status) VALUES (102, 'Web Redesign', '2023-06-01', 2, 'Planning');
INSERT INTO project_tasks (task_id, project_id, task_description, priority, estimated_hours, actual_hours, created_at) VALUES (1001, 101, 'Data Backup', 1, 40, 35, '2023-05-02 09:00:00');
INSERT INTO project_tasks (task_id, project_id, task_description, priority, estimated_hours, actual_hours, created_at) VALUES (1002, 101, 'API Integration', 2, 80, 0, '2023-05-03 10:00:00');
INSERT INTO audit_logs (log_id, table_name, action_type, performed_by, timestamp) VALUES (1, 'employees', 'INSERT', 'admin', '2024-01-01 12:00:00');
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN office_building VARCHAR(50);
ALTER TABLE projects ADD COLUMN priority_level INTEGER;
ALTER TABLE projects ADD COLUMN client_name VARCHAR(100);
ALTER TABLE departments ADD COLUMN internal_mail_code VARCHAR(10);
ALTER TABLE project_tasks ADD COLUMN due_date DATE;
ALTER TABLE project_tasks ADD COLUMN assigned_to INTEGER;
ALTER TABLE audit_logs ADD COLUMN transaction_id INTEGER;
ALTER TABLE audit_logs ADD COLUMN system_module VARCHAR(50);
ALTER TABLE employees ALTER COLUMN last_name SET DATA TYPE VARCHAR(150);
ALTER TABLE projects ALTER COLUMN project_name SET DATA TYPE VARCHAR(250);
ALTER TABLE project_tasks ALTER COLUMN task_description SET DATA TYPE VARCHAR(500);
ALTER TABLE departments ALTER COLUMN department_name SET DATA TYPE VARCHAR(150);
ALTER TABLE employees RENAME COLUMN salary TO compensation_base;
ALTER TABLE projects RENAME COLUMN status TO workflow_status;
ALTER TABLE project_members RENAME COLUMN role TO job_title;
ALTER TABLE audit_logs RENAME COLUMN table_name TO target_table;
UPDATE employees SET compensation_base = compensation_base * 1.05 WHERE department_code = 'D01';
UPDATE projects SET workflow_status = 'Completed' WHERE project_id = 101 AND start_date < '2024-01-01';
DELETE FROM project_tasks WHERE actual_hours > estimated_hours AND priority = 5;
DELETE FROM audit_logs WHERE timestamp < '2023-01-01';