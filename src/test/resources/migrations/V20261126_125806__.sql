DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS audit_logs;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS developer_role;
DROP ROLE IF EXISTS intern_user;
CREATE TABLE departments (
    department_id INTEGER PRIMARY KEY,
    department_name VARCHAR(100) NOT NULL,
    location_code VARCHAR(10)
);
CREATE TABLE employees (
    employee_id INTEGER PRIMARY KEY,
    first_name VARCHAR(50),
    last_name VARCHAR(50),
    email VARCHAR(100) UNIQUE,
    hire_date DATE DEFAULT CURRENT_DATE,
    salary INTEGER,
    dept_id INTEGER REFERENCES departments(department_id)
);
CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(200),
    budget NUMERIC(15, 2),
    start_date DATE
);
CREATE TABLE tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title VARCHAR(255),
    priority INTEGER,
    is_active BOOLEAN DEFAULT TRUE
);
CREATE TABLE task_comments (
    comment_id INTEGER PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    comment_text TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE audit_logs (
    log_id SERIAL PRIMARY KEY,
    table_name VARCHAR(50),
    operation_type VARCHAR(20),
    executed_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    user_name VARCHAR(100)
);
CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    role_description VARCHAR(100)
);
CREATE ROLE manager_role;
CREATE ROLE developer_role;
CREATE USER intern_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT ON departments TO developer_role;
GRANT SELECT ON employees TO developer_role;
GRANT SELECT ON projects TO developer_role;
GRANT SELECT ON tasks TO developer_role;
GRANT SELECT, INSERT ON task_comments TO developer_role;
GRANT ALL PRIVILEGES ON TABLE projects TO manager_role;
GRANT ALL PRIVILEGES ON TABLE tasks TO manager_role;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO intern_user;
ALTER TABLE employees ADD COLUMN middle_name VARCHAR(50);
ALTER TABLE employees ADD COLUMN active_status BOOLEAN DEFAULT TRUE;
ALTER TABLE projects ADD COLUMN deadline DATE;
ALTER TABLE projects ADD COLUMN category VARCHAR(50);
ALTER TABLE tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE tasks ADD COLUMN completed_at TIMESTAMP;
ALTER TABLE task_comments ADD COLUMN author_id INTEGER;
ALTER TABLE audit_logs ADD COLUMN status_code INTEGER;
ALTER TABLE departments ADD COLUMN manager_id INTEGER;
ALTER TABLE projects ADD COLUMN client_name VARCHAR(100);
INSERT INTO departments VALUES (1, 'Engineering', 'US-NY-01');
INSERT INTO departments VALUES (2, 'Marketing', 'US-CA-02');
INSERT INTO departments VALUES (3, 'Human Resources', 'UK-LN-01');
INSERT INTO employees (employee_id, first_name, last_name, email, salary, dept_id) VALUES (101, 'Alice', 'Smith', 'alice@example.com', 95000, 1);
INSERT INTO employees (employee_id, first_name, last_name, email, salary, dept_id) VALUES (102, 'Bob', 'Jones', 'bob@example.com', 85000, 1);
INSERT INTO employees (employee_id, first_name, last_name, email, salary, dept_id) VALUES (103, 'Charlie', 'Brown', 'charlie@example.com', 75000, 2);
INSERT INTO projects (project_id, project_name, budget, start_date, deadline) VALUES (1, 'Cloud Migration', 500000.00, '2023-01-01', '2024-12-31');
INSERT INTO projects (project_id, project_name, budget, start_date, deadline) VALUES (2, 'UI Overhaul', 200000.00, '2023-06-01', '2023-12-01');
INSERT INTO tasks (task_id, project_id, title, priority, estimated_hours) VALUES (1, 1, 'Setup DB', 1, 40);
INSERT INTO tasks (task_id, project_id, title, priority, estimated_hours) VALUES (2, 1, 'Write API', 2, 120);
INSERT INTO tasks (task_id, project_id, title, priority, estimated_hours) VALUES (3, 2, 'Redesign CSS', 1, 80);
INSERT INTO task_comments (comment_id, task_id, comment_text, author_id) VALUES (1, 1, 'Initial setup complete', 101);
INSERT INTO task_comments (comment_id, task_id, comment_text, author_id) VALUES (2, 2, 'Pending external review', 102);
INSERT INTO audit_logs (log_id, table_name, operation_type, status_code) VALUES (1, 'projects', 'INSERT', 201);
INSERT INTO audit_logs (log_id, table_name, operation_type, status_code) VALUES (2, 'tasks', 'UPDATE', 200);
INSERT INTO project_assignments (assignment_id, project_id, employee_id, role_description) VALUES (1, 1, 101, 'Lead Architect');
INSERT INTO project_assignments (assignment_id, project_id, employee_id, role_description) VALUES (2, 1, 102, 'Backend Dev');
INSERT INTO project_assignments (assignment_id, project_id, employee_id, role_description) VALUES (3, 2, 103, 'UI Designer');
UPDATE employees SET salary = salary * 1.05 WHERE dept_id = 1;
UPDATE projects SET budget = budget + 50000 WHERE project_id = 1;
UPDATE tasks SET is_active = FALSE WHERE priority > 5;
UPDATE task_comments SET comment_text = 'Urgent update required' WHERE comment_id = 1;
UPDATE audit_logs SET user_name = 'admin_system' WHERE log_id = 1;
UPDATE departments SET location_code = 'US-NY-99' WHERE department_id = 1;
ALTER TABLE projects ADD COLUMN priority_level INTEGER;
ALTER TABLE employees ADD COLUMN remote_enabled BOOLEAN DEFAULT FALSE;
ALTER TABLE tasks ADD COLUMN dependency_task_id INTEGER;
ALTER TABLE departments ADD COLUMN budget_limit NUMERIC(15, 2);
ALTER TABLE project_assignments ADD COLUMN assigned_date DATE DEFAULT CURRENT_DATE;
ALTER TABLE tasks ADD COLUMN description TEXT;
ALTER TABLE projects ADD COLUMN is_confidential BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE task_comments ADD COLUMN is_public BOOLEAN DEFAULT TRUE;
ALTER TABLE audit_logs ADD COLUMN severity_level VARCHAR(10);