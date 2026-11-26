DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS audit_logs;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS junior_developer;
CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER junior_developer WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    location VARCHAR(255),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE employees (
    emp_id INTEGER PRIMARY KEY,
    dept_id INTEGER REFERENCES departments(dept_id),
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE,
    hire_date DATE DEFAULT CURRENT_DATE,
    salary NUMERIC(12, 2)
);
CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    name VARCHAR(200) NOT NULL,
    start_date DATE,
    end_date DATE,
    status VARCHAR(50),
    manager_id INTEGER REFERENCES employees(emp_id)
);
CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title VARCHAR(255) NOT NULL,
    description TEXT,
    assigned_to INTEGER REFERENCES employees(emp_id),
    priority INTEGER,
    deadline TIMESTAMP
);
CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    emp_id INTEGER REFERENCES employees(emp_id),
    role VARCHAR(100),
    hours_allocated INTEGER
);
CREATE TABLE audit_logs (
    log_id SERIAL PRIMARY KEY,
    action_type VARCHAR(50),
    table_name VARCHAR(50),
    affected_id INTEGER,
    user_performed VARCHAR(50),
    log_timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
INSERT INTO departments (dept_id, name, location, budget) VALUES (1, 'Engineering', 'Building A', 500000.00);
INSERT INTO departments (dept_id, name, location, budget) VALUES (2, 'Marketing', 'Building B', 250000.00);
INSERT INTO employees (emp_id, dept_id, first_name, last_name, email, salary) VALUES (101, 1, 'Alice', 'Smith', 'alice@company.com', 85000.00);
INSERT INTO employees (emp_id, dept_id, first_name, last_name, email, salary) VALUES (102, 1, 'Bob', 'Jones', 'bob@company.com', 75000.00);
INSERT INTO projects (project_id, name, start_date, end_date, status, manager_id) VALUES (500, 'Cloud Migration', '2023-01-01', '2023-12-31', 'Active', 101);
INSERT INTO projects (project_id, name, start_date, end_date, status, manager_id) VALUES (501, 'Brand Refresh', '2023-06-01', '2023-11-30', 'Planning', 102);
INSERT INTO project_tasks (task_id, project_id, title, description, assigned_to, priority, deadline) VALUES (1000, 500, 'Define Arch', 'Draft initial architecture', 101, 1, '2023-02-01 17:00:00');
INSERT INTO project_tasks (task_id, project_id, title, description, assigned_to, priority, deadline) VALUES (1001, 500, 'Setup VPC', 'Create networking stack', 102, 2, '2023-03-01 17:00:00');
INSERT INTO project_tasks (task_id, project_id, title, description, assigned_to, priority, deadline) VALUES (1002, 501, 'Market Research', 'Competitor analysis', 102, 3, '2023-07-01 17:00:00');
INSERT INTO project_assignments (assignment_id, project_id, emp_id, role, hours_allocated) VALUES (5000, 500, 101, 'Lead', 160);
INSERT INTO project_assignments (assignment_id, project_id, emp_id, role, hours_allocated) VALUES (5001, 500, 102, 'Developer', 120);
INSERT INTO audit_logs (action_type, table_name, affected_id, user_performed) VALUES ('INSERT', 'departments', 1, 'system_admin');
INSERT INTO audit_logs (action_type, table_name, affected_id, user_performed) VALUES ('INSERT', 'employees', 101, 'system_admin');
INSERT INTO audit_logs (action_type, table_name, affected_id, user_performed) VALUES ('INSERT', 'projects', 500, 'system_admin');
GRANT SELECT, INSERT, UPDATE ON departments TO project_manager;
GRANT SELECT, INSERT, UPDATE ON employees TO project_manager;
GRANT SELECT, INSERT, UPDATE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO project_manager;
GRANT SELECT ON departments TO junior_developer;
GRANT SELECT ON employees TO junior_developer;
GRANT SELECT ON projects TO junior_developer;
GRANT SELECT ON project_tasks TO junior_developer;
GRANT SELECT ON project_assignments TO junior_developer;
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN address VARCHAR(255);
ALTER TABLE employees ADD COLUMN is_active BOOLEAN DEFAULT TRUE;
ALTER TABLE projects ADD COLUMN category VARCHAR(100);
ALTER TABLE projects ADD COLUMN priority_level INTEGER DEFAULT 1;
ALTER TABLE projects ADD COLUMN progress_pct INTEGER DEFAULT 0;
ALTER TABLE project_tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE project_tasks ADD COLUMN actual_hours INTEGER;
ALTER TABLE project_tasks ADD COLUMN complexity_score INTEGER;
ALTER TABLE audit_logs ADD COLUMN ip_address VARCHAR(45);
ALTER TABLE audit_logs ADD COLUMN session_id VARCHAR(100);
ALTER TABLE audit_logs ADD COLUMN request_id VARCHAR(100);
UPDATE employees SET phone_number = '555-0101' WHERE emp_id = 101;
UPDATE employees SET phone_number = '555-0102' WHERE emp_id = 102;
UPDATE projects SET category = 'Infrastructure' WHERE project_id = 500;
UPDATE projects SET category = 'Marketing' WHERE project_id = 501;
UPDATE project_tasks SET estimated_hours = 40 WHERE task_id = 1000;
UPDATE project_tasks SET estimated_hours = 80 WHERE task_id = 1001;
UPDATE project_tasks SET estimated_hours = 20 WHERE task_id = 1002;
INSERT INTO audit_logs (action_type, table_name, affected_id, user_performed) VALUES ('UPDATE', 'employees', 101, 'system_admin');
INSERT INTO audit_logs (action_type, table_name, affected_id, user_performed) VALUES ('UPDATE', 'projects', 500, 'system_admin');
INSERT INTO audit_logs (action_type, table_name, affected_id, user_performed) VALUES ('UPDATE', 'project_tasks', 1000, 'system_admin');
INSERT INTO audit_logs (action_type, table_name, affected_id, user_performed) VALUES ('UPDATE', 'project_tasks', 1001, 'system_admin');
INSERT INTO audit_logs (action_type, table_name, affected_id, user_performed) VALUES ('UPDATE', 'project_tasks', 1002, 'system_admin');
INSERT INTO audit_logs (action_type, table_name, affected_id, user_performed) VALUES ('UPDATE', 'employees', 102, 'system_admin');
INSERT INTO audit_logs (action_type, table_name, affected_id, user_performed) VALUES ('UPDATE', 'projects', 501, 'system_admin');
INSERT INTO audit_logs (action_type, table_name, affected_id, user_performed) VALUES ('INSERT', 'audit_logs', 1, 'system_admin');
INSERT INTO audit_logs (action_type, table_name, affected_id, user_performed) VALUES ('INSERT', 'audit_logs', 2, 'system_admin');
INSERT INTO audit_logs (action_type, table_name, affected_id, user_performed) VALUES ('INSERT', 'audit_logs', 3, 'system_admin');
INSERT INTO audit_logs (action_type, table_name, affected_id, user_performed) VALUES ('INSERT', 'audit_logs', 4, 'system_admin');
INSERT INTO audit_logs (action_type, table_name, affected_id, user_performed) VALUES ('INSERT', 'audit_logs', 5, 'system_admin');
INSERT INTO audit_logs (action_type, table_name, affected_id, user_performed) VALUES ('INSERT', 'audit_logs', 6, 'system_admin');
INSERT INTO audit_logs (action_type, table_name, affected_id, user_performed) VALUES ('INSERT', 'audit_logs', 7, 'system_admin');
INSERT INTO audit_logs (action_type, table_name, affected_id, user_performed) VALUES ('INSERT', 'audit_logs', 8, 'system_admin');
INSERT INTO audit_logs (action_type, table_name, affected_id, user_performed) VALUES ('INSERT', 'audit_logs', 9, 'system_admin');
INSERT INTO audit_logs (action_type, table_name, affected_id, user_performed) VALUES ('INSERT', 'audit_logs', 10, 'system_admin');
INSERT INTO audit_logs (action_type, table_name, affected_id, user_performed) VALUES ('INSERT', 'audit_logs', 11, 'system_admin');
INSERT INTO audit_logs (action_type, table_name, affected_id, user_performed) VALUES ('INSERT', 'audit_logs', 12, 'system_admin');
INSERT INTO audit_logs (action_type, table_name, affected_id, user_performed) VALUES ('INSERT', 'audit_logs', 13, 'system_admin');
INSERT INTO audit_logs (action_type, table_name, affected_id, user_performed) VALUES ('INSERT', 'audit_logs', 14, 'system_admin');
INSERT INTO audit_logs (action_type, table_name, affected_id, user_performed) VALUES ('INSERT', 'audit_logs', 15, 'system_admin');
INSERT INTO audit_logs (action_type, table_name, affected_id, user_performed) VALUES ('INSERT', 'audit_logs', 16, 'system_admin');
INSERT INTO audit_logs (action_type, table_name, affected_id, user_performed) VALUES ('INSERT', 'audit_logs', 17, 'system_admin');
INSERT INTO audit_logs (action_type, table_name, affected_id, user_performed) VALUES ('INSERT', 'audit_logs', 18, 'system_admin');
INSERT INTO audit_logs (action_type, table_name, affected_id, user_performed) VALUES ('INSERT', 'audit_logs', 19, 'system_admin');
INSERT INTO audit_logs (action_type, table_name, affected_id, user_performed) VALUES ('INSERT', 'audit_logs', 20, 'system_admin');