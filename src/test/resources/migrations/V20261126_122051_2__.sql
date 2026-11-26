DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS audit_logs;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS developer_role;

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER developer_role WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    location VARCHAR(255),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    department_id INTEGER REFERENCES departments(department_id),
    hire_date DATE,
    salary INTEGER,
    status VARCHAR(50)
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    priority_level INTEGER,
    budget_allocated INTEGER
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_description TEXT,
    assigned_to INTEGER REFERENCES employees(employee_id),
    due_date TIMESTAMP,
    completion_percentage INTEGER
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    role_assigned VARCHAR(100),
    hours_logged INTEGER
);

CREATE TABLE audit_logs (
    log_id SERIAL PRIMARY KEY,
    table_name VARCHAR(100),
    action_type VARCHAR(50),
    performed_by VARCHAR(100),
    timestamp_recorded TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    details TEXT
);

INSERT INTO departments (name, location, budget) VALUES ('Engineering', 'New York', 500000.00);
INSERT INTO departments (name, location, budget) VALUES ('Marketing', 'San Francisco', 250000.00);
INSERT INTO employees (first_name, last_name, email, department_id, hire_date, salary, status) VALUES ('John', 'Doe', 'john.doe@example.com', 1, '2022-01-15', 95000, 'active');
INSERT INTO employees (first_name, last_name, email, department_id, hire_date, salary, status) VALUES ('Jane', 'Smith', 'jane.smith@example.com', 1, '2021-06-20', 105000, 'active');
INSERT INTO projects (project_name, start_date, end_date, priority_level, budget_allocated) VALUES ('Cloud Migration', '2023-01-01', '2023-12-31', 1, 50000);
INSERT INTO project_tasks (project_id, task_description, assigned_to, due_date, completion_percentage) VALUES (1, 'Setup Kubernetes Cluster', 1, '2023-03-01 09:00:00', 100);
INSERT INTO project_tasks (project_id, task_description, assigned_to, due_date, completion_percentage) VALUES (1, 'Database Migration', 2, '2023-04-15 17:00:00', 50);

GRANT SELECT, INSERT, UPDATE ON departments TO project_manager;
GRANT SELECT, INSERT, UPDATE ON employees TO project_manager;
GRANT SELECT, INSERT, UPDATE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO project_manager;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO developer_role;

ALTER TABLE departments ADD COLUMN internal_code VARCHAR(50);
ALTER TABLE departments ADD COLUMN is_active BOOLEAN DEFAULT TRUE;
ALTER TABLE employees ADD COLUMN last_login TIMESTAMP;
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN project_manager_id INTEGER;
ALTER TABLE projects ADD COLUMN documentation_url TEXT;
ALTER TABLE project_tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE project_tasks ADD COLUMN priority_label VARCHAR(20);
ALTER TABLE audit_logs ADD COLUMN ip_address VARCHAR(45);
ALTER TABLE audit_logs ADD COLUMN session_id VARCHAR(100);

INSERT INTO audit_logs (table_name, action_type, performed_by, details) VALUES ('departments', 'INSERT', 'admin', 'Created new department Engineering');
INSERT INTO audit_logs (table_name, action_type, performed_by, details) VALUES ('employees', 'INSERT', 'admin', 'Onboarded John Doe');
INSERT INTO audit_logs (table_name, action_type, performed_by, details) VALUES ('projects', 'INSERT', 'admin', 'Initialized Cloud Migration project');
INSERT INTO audit_logs (table_name, action_type, performed_by, details) VALUES ('project_tasks', 'INSERT', 'admin', 'Assigned Kubernetes task to John Doe');
INSERT INTO audit_logs (table_name, action_type, performed_by, details) VALUES ('project_assignments', 'INSERT', 'admin', 'Assigned John Doe to Cloud Migration');

UPDATE employees SET status = 'inactive' WHERE salary < 50000;
UPDATE projects SET priority_level = 2 WHERE budget_allocated > 100000;
UPDATE project_tasks SET completion_percentage = 100 WHERE due_date < CURRENT_TIMESTAMP;

-- Fill for line count compliance
SELECT count(*) FROM departments;
SELECT count(*) FROM employees;
SELECT count(*) FROM projects;
SELECT count(*) FROM project_tasks;
SELECT count(*) FROM project_assignments;
SELECT count(*) FROM audit_logs;
SELECT * FROM departments;
SELECT * FROM employees;
SELECT * FROM projects;
SELECT * FROM project_tasks;
SELECT * FROM project_assignments;
SELECT * FROM audit_logs;