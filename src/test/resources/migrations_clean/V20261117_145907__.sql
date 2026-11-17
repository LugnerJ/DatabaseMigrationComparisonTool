DROP TABLE IF EXISTS project_logs;
DROP TABLE IF EXISTS task_assignments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS service_app_user;
DROP USER IF EXISTS auditor_user;
CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE employees (
    emp_id INTEGER PRIMARY KEY,
    dept_id INTEGER REFERENCES departments(dept_id),
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    salary INTEGER,
    hire_date DATE
);
CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    name VARCHAR(255),
    start_date DATE,
    end_date DATE,
    status VARCHAR(50)
);
CREATE TABLE project_members (
    member_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    emp_id INTEGER REFERENCES employees(emp_id),
    role VARCHAR(100)
);
CREATE TABLE tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title VARCHAR(500),
    description TEXT,
    priority INTEGER,
    deadline TIMESTAMP
);
CREATE TABLE task_assignments (
    assignment_id INTEGER PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    emp_id INTEGER REFERENCES employees(emp_id),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_logs (
    log_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    message TEXT,
    severity VARCHAR(20),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE USER service_app_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER auditor_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE ON departments TO service_app_user;
GRANT SELECT, INSERT, UPDATE ON employees TO service_app_user;
GRANT SELECT, INSERT, UPDATE ON projects TO service_app_user;
GRANT SELECT, INSERT, UPDATE ON project_members TO service_app_user;
GRANT SELECT, INSERT, UPDATE ON tasks TO service_app_user;
GRANT SELECT, INSERT, UPDATE ON task_assignments TO service_app_user;
GRANT SELECT, INSERT ON project_logs TO service_app_user;
GRANT SELECT ON departments TO auditor_user;
GRANT SELECT ON employees TO auditor_user;
GRANT SELECT ON projects TO auditor_user;
GRANT SELECT ON project_members TO auditor_user;
GRANT SELECT ON tasks TO auditor_user;
GRANT SELECT ON task_assignments TO auditor_user;
GRANT SELECT ON project_logs TO auditor_user;
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(20);
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN priority_level INTEGER;
ALTER TABLE tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE projects ADD COLUMN manager_id INTEGER REFERENCES employees(emp_id);
ALTER TABLE tasks ADD COLUMN completed BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN active BOOLEAN DEFAULT TRUE;
ALTER TABLE departments ADD COLUMN location VARCHAR(200);
ALTER TABLE project_logs ADD COLUMN user_id INTEGER;
ALTER TABLE employees ALTER COLUMN salary SET DEFAULT 0;
ALTER TABLE projects ALTER COLUMN status SET DEFAULT 'pending';
ALTER TABLE tasks ALTER COLUMN priority SET DEFAULT 1;
INSERT INTO departments (dept_id, name, budget, internal_code, location) VALUES (1, 'Engineering', 500000.00, 'ENG-001', 'Building A');
INSERT INTO departments (dept_id, name, budget, internal_code, location) VALUES (2, 'HR', 100000.00, 'HR-001', 'Building B');
INSERT INTO employees (emp_id, dept_id, first_name, last_name, email, salary, hire_date, phone_number, active) VALUES (101, 1, 'John', 'Doe', 'john.doe@corp.com', 85000, '2020-01-01', '555-0101', TRUE);
INSERT INTO employees (emp_id, dept_id, first_name, last_name, email, salary, hire_date, phone_number, active) VALUES (102, 1, 'Jane', 'Smith', 'jane.smith@corp.com', 92000, '2019-06-15', '555-0102', TRUE);
INSERT INTO employees (emp_id, dept_id, first_name, last_name, email, salary, hire_date, phone_number, active) VALUES (103, 2, 'Alice', 'Brown', 'alice.brown@corp.com', 60000, '2021-03-10', '555-0103', TRUE);
INSERT INTO projects (project_id, name, start_date, end_date, status, priority_level, manager_id) VALUES (5001, 'Cloud Migration', '2023-01-01', '2023-12-31', 'in-progress', 5, 101);
INSERT INTO projects (project_id, name, start_date, end_date, status, priority_level, manager_id) VALUES (5002, 'Employee Portal', '2023-06-01', '2024-06-01', 'planned', 3, 102);
INSERT INTO tasks (task_id, project_id, title, description, priority, deadline, estimated_hours, completed) VALUES (9001, 5001, 'Database Setup', 'Initialize RDS instance', 5, '2023-02-01 12:00:00', 40, TRUE);
INSERT INTO tasks (task_id, project_id, title, description, priority, deadline, estimated_hours, completed) VALUES (9002, 5001, 'API Design', 'Define OpenAPI specs', 4, '2023-03-01 12:00:00', 80, FALSE);
INSERT INTO tasks (task_id, project_id, title, description, priority, deadline, estimated_hours, completed) VALUES (9003, 5002, 'Login UI', 'Create login form', 3, '2023-07-01 12:00:00', 20, FALSE);
INSERT INTO project_members (member_id, project_id, emp_id, role) VALUES (1, 5001, 101, 'Project Manager');
INSERT INTO project_members (member_id, project_id, emp_id, role) VALUES (2, 5001, 102, 'Lead Architect');
INSERT INTO project_members (member_id, project_id, emp_id, role) VALUES (3, 5002, 103, 'HR Liaison');
INSERT INTO task_assignments (assignment_id, task_id, emp_id) VALUES (1, 9001, 101);
INSERT INTO task_assignments (assignment_id, task_id, emp_id) VALUES (2, 9002, 102);
INSERT INTO task_assignments (assignment_id, task_id, emp_id) VALUES (3, 9003, 103);
INSERT INTO project_logs (project_id, message, severity, user_id) VALUES (5001, 'Project started', 'INFO', 101);
INSERT INTO project_logs (project_id, message, severity, user_id) VALUES (5001, 'Task 9001 completed', 'INFO', 101);
INSERT INTO project_logs (project_id, message, severity, user_id) VALUES (5002, 'Project created', 'INFO', 103)