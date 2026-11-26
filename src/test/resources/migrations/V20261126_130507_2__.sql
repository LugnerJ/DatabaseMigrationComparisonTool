DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS audit_logs;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS dev_user;

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER dev_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE departments (
    dept_id SERIAL PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    location VARCHAR(100),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    emp_id SERIAL PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    dept_id INTEGER REFERENCES departments(dept_id),
    hire_date DATE DEFAULT CURRENT_DATE,
    salary INTEGER,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    title VARCHAR(200) NOT NULL,
    start_date DATE,
    end_date DATE,
    priority SMALLINT,
    manager_id INTEGER REFERENCES employees(emp_id)
);

CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    assigned_to INTEGER REFERENCES employees(emp_id),
    description TEXT,
    status VARCHAR(20),
    due_date TIMESTAMP,
    estimated_hours INTEGER
);

CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    author_id INTEGER REFERENCES employees(emp_id),
    comment_text TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    emp_id INTEGER REFERENCES employees(emp_id),
    role VARCHAR(50),
    allocation_percentage INTEGER
);

CREATE TABLE audit_logs (
    log_id SERIAL PRIMARY KEY,
    event_type VARCHAR(50),
    table_name VARCHAR(50),
    record_id INTEGER,
    performed_by VARCHAR(50),
    event_time TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

GRANT SELECT, INSERT, UPDATE ON departments TO project_manager;
GRANT SELECT, INSERT, UPDATE ON employees TO project_manager;
GRANT SELECT, INSERT, UPDATE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE ON tasks TO project_manager;
GRANT SELECT, INSERT, UPDATE ON task_comments TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO project_manager;
GRANT SELECT ON audit_logs TO project_manager;

GRANT SELECT ON departments TO dev_user;
GRANT SELECT ON employees TO dev_user;
GRANT SELECT ON projects TO dev_user;
GRANT SELECT, INSERT, UPDATE ON tasks TO dev_user;
GRANT SELECT, INSERT ON task_comments TO dev_user;

INSERT INTO departments (dept_name, location, budget) VALUES ('Engineering', 'New York', 5000000);
INSERT INTO departments (dept_name, location, budget) VALUES ('Marketing', 'London', 2500000);
INSERT INTO departments (dept_name, location, budget) VALUES ('HR', 'Berlin', 1000000);
INSERT INTO departments (dept_name, location, budget) VALUES ('Finance', 'Tokyo', 3000000);
INSERT INTO departments (dept_name, location, budget) VALUES ('Operations', 'Paris', 2000000);

INSERT INTO employees (first_name, last_name, email, dept_id, salary) VALUES ('Alice', 'Smith', 'alice@example.com', 1, 95000);
INSERT INTO employees (first_name, last_name, email, dept_id, salary) VALUES ('Bob', 'Jones', 'bob@example.com', 1, 88000);
INSERT INTO employees (first_name, last_name, email, dept_id, salary) VALUES ('Charlie', 'Brown', 'charlie@example.com', 2, 75000);
INSERT INTO employees (first_name, last_name, email, dept_id, salary) VALUES ('David', 'Wilson', 'david@example.com', 3, 70000);
INSERT INTO employees (first_name, last_name, email, dept_id, salary) VALUES ('Eve', 'Davis', 'eve@example.com', 4, 90000);

INSERT INTO projects (title, start_date, end_date, priority, manager_id) VALUES ('Alpha Project', '2023-01-01', '2023-12-31', 1, 1);
INSERT INTO projects (title, start_date, end_date, priority, manager_id) VALUES ('Beta Project', '2023-06-01', '2024-06-01', 2, 2);

INSERT INTO tasks (project_id, assigned_to, description, status, due_date, estimated_hours) VALUES (1, 1, 'Initial Setup', 'Done', '2023-02-01', 10);
INSERT INTO tasks (project_id, assigned_to, description, status, due_date, estimated_hours) VALUES (1, 2, 'Database Schema', 'In Progress', '2023-03-01', 40);
INSERT INTO tasks (project_id, assigned_to, description, status, due_date, estimated_hours) VALUES (2, 3, 'Market Research', 'Planned', '2023-07-01', 20);
INSERT INTO tasks (project_id, assigned_to, description, status, due_date, estimated_hours) VALUES (2, 2, 'API Design', 'Planned', '2023-08-01', 30);
INSERT INTO tasks (project_id, assigned_to, description, status, due_date, estimated_hours) VALUES (1, 1, 'Deployment', 'Planned', '2023-11-01', 15);

INSERT INTO task_comments (task_id, author_id, comment_text) VALUES (1, 1, 'Task completed successfully');
INSERT INTO task_comments (task_id, author_id, comment_text) VALUES (2, 2, 'Database tables are ready');

INSERT INTO project_assignments (project_id, emp_id, role, allocation_percentage) VALUES (1, 1, 'Lead', 100);
INSERT INTO project_assignments (project_id, emp_id, role, allocation_percentage) VALUES (1, 2, 'Developer', 80);
INSERT INTO project_assignments (project_id, emp_id, role, allocation_percentage) VALUES (2, 3, 'Analyst', 50);

INSERT INTO audit_logs (event_type, table_name, record_id, performed_by) VALUES ('INSERT', 'departments', 1, 'admin');
INSERT INTO audit_logs (event_type, table_name, record_id, performed_by) VALUES ('INSERT', 'employees', 1, 'admin');
INSERT INTO audit_logs (event_type, table_name, record_id, performed_by) VALUES ('INSERT', 'projects', 1, 'admin');

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN budget_limit NUMERIC(15, 2);
ALTER TABLE tasks ADD COLUMN severity_level VARCHAR(20);
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(100);