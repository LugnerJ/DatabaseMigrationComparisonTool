DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS audit_logs;
DROP USER IF EXISTS project_manager_user;
DROP USER IF EXISTS analyst_user;

CREATE TABLE departments (
    department_id INTEGER PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    location VARCHAR(255),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    employee_id INTEGER PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    hire_date DATE,
    department_id INTEGER REFERENCES departments(department_id),
    salary INTEGER,
    job_title VARCHAR(100)
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    manager_id INTEGER REFERENCES employees(employee_id),
    status VARCHAR(50)
);

CREATE TABLE tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title VARCHAR(255),
    description TEXT,
    priority INTEGER,
    due_date TIMESTAMP
);

CREATE TABLE task_comments (
    comment_id INTEGER PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    comment_text TEXT,
    created_by INTEGER REFERENCES employees(employee_id),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    role VARCHAR(100),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE audit_logs (
    log_id SERIAL PRIMARY KEY,
    event_type VARCHAR(50),
    table_name VARCHAR(50),
    record_id INTEGER,
    executed_by VARCHAR(100),
    timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE USER project_manager_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER analyst_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON departments TO project_manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO project_manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO project_manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON tasks TO project_manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON task_comments TO project_manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_assignments TO project_manager_user;
GRANT SELECT ON audit_logs TO project_manager_user;

GRANT SELECT ON departments TO analyst_user;
GRANT SELECT ON employees TO analyst_user;
GRANT SELECT ON projects TO analyst_user;
GRANT SELECT ON tasks TO analyst_user;
GRANT SELECT ON project_assignments TO analyst_user;

INSERT INTO departments (department_id, name, location, budget) VALUES (1, 'Engineering', 'Building A', 500000.00);
INSERT INTO departments (department_id, name, location, budget) VALUES (2, 'Marketing', 'Building B', 250000.00);
INSERT INTO departments (department_id, name, location, budget) VALUES (3, 'HR', 'Building C', 100000.00);

INSERT INTO employees (employee_id, first_name, last_name, email, hire_date, department_id, salary, job_title) VALUES (101, 'Alice', 'Smith', 'alice.smith@corp.com', '2020-01-15', 1, 95000, 'Lead Engineer');
INSERT INTO employees (employee_id, first_name, last_name, email, hire_date, department_id, salary, job_title) VALUES (102, 'Bob', 'Jones', 'bob.jones@corp.com', '2021-03-10', 1, 85000, 'Developer');
INSERT INTO employees (employee_id, first_name, last_name, email, hire_date, department_id, salary, job_title) VALUES (103, 'Charlie', 'Brown', 'charlie.brown@corp.com', '2019-07-22', 2, 70000, 'Analyst');

INSERT INTO projects (project_id, project_name, start_date, end_date, manager_id, status) VALUES (500, 'Cloud Migration', '2023-01-01', '2023-12-31', 101, 'Active');
INSERT INTO projects (project_id, project_name, start_date, end_date, manager_id, status) VALUES (501, 'Q4 Campaign', '2023-10-01', '2023-12-31', 103, 'Planning');

INSERT INTO tasks (task_id, project_id, title, description, priority, due_date) VALUES (1001, 500, 'Database Schema Setup', 'Define tables and relationships', 1, '2023-02-01');
INSERT INTO tasks (task_id, project_id, title, description, priority, due_date) VALUES (1002, 500, 'Service Migration', 'Move compute to cloud', 2, '2023-06-01');

INSERT INTO task_comments (comment_id, task_id, comment_text, created_by) VALUES (5001, 1001, 'Initial schema design finished', 101);
INSERT INTO task_comments (comment_id, task_id, comment_text, created_by) VALUES (5002, 1001, 'Reviewed by Bob', 102);

INSERT INTO project_assignments (assignment_id, project_id, employee_id, role) VALUES (9001, 500, 101, 'Project Manager');
INSERT INTO project_assignments (assignment_id, project_id, employee_id, role) VALUES (9002, 500, 102, 'Backend Developer');
INSERT INTO project_assignments (assignment_id, project_id, employee_id, role) VALUES (9003, 501, 103, 'Marketing Lead');

INSERT INTO audit_logs (event_type, table_name, record_id, executed_by) VALUES ('INSERT', 'departments', 1, 'admin');
INSERT INTO audit_logs (event_type, table_name, record_id, executed_by) VALUES ('INSERT', 'employees', 101, 'admin');
INSERT INTO audit_logs (event_type, table_name, record_id, executed_by) VALUES ('INSERT', 'employees', 102, 'admin');
INSERT INTO audit_logs (event_type, table_name, record_id, executed_by) VALUES ('INSERT', 'employees', 103, 'admin');
INSERT INTO audit_logs (event_type, table_name, record_id, executed_by) VALUES ('INSERT', 'projects', 500, 'admin');
INSERT INTO audit_logs (event_type, table_name, record_id, executed_by) VALUES ('INSERT', 'projects', 501, 'admin');
INSERT INTO audit_logs (event_type, table_name, record_id, executed_by) VALUES ('INSERT', 'tasks', 1001, 'admin');
INSERT INTO audit_logs (event_type, table_name, record_id, executed_by) VALUES ('INSERT', 'tasks', 1002, 'admin');
INSERT INTO audit_logs (event_type, table_name, record_id, executed_by) VALUES ('INSERT', 'task_comments', 5001, 'admin');
INSERT INTO audit_logs (event_type, table_name, record_id, executed_by) VALUES ('INSERT', 'task_comments', 5002, 'admin');
INSERT INTO audit_logs (event_type, table_name, record_id, executed_by) VALUES ('INSERT', 'project_assignments', 9001, 'admin');
INSERT INTO audit_logs (event_type, table_name, record_id, executed_by) VALUES ('INSERT', 'project_assignments', 9002, 'admin');
INSERT INTO audit_logs (event_type, table_name, record_id, executed_by) VALUES ('INSERT', 'project_assignments', 9003, 'admin');
INSERT INTO audit_logs (event_type, table_name, record_id, executed_by) VALUES ('INSERT', 'audit_logs', 1, 'admin');
INSERT INTO audit_logs (event_type, table_name, record_id, executed_by) VALUES ('INSERT', 'audit_logs', 2, 'admin');
INSERT INTO audit_logs (event_type, table_name, record_id, executed_by) VALUES ('INSERT', 'audit_logs', 3, 'admin');
INSERT INTO audit_logs (event_type, table_name, record_id, executed_by) VALUES ('INSERT', 'audit_logs', 4, 'admin');
INSERT INTO audit_logs (event_type, table_name, record_id, executed_by) VALUES ('INSERT', 'audit_logs', 5, 'admin');
INSERT INTO audit_logs (event_type, table_name, record_id, executed_by) VALUES ('INSERT', 'audit_logs', 6, 'admin');
INSERT INTO audit_logs (event_type, table_name, record_id, executed_by) VALUES ('INSERT', 'audit_logs', 7, 'admin');
INSERT INTO audit_logs (event_type, table_name, record_id, executed_by) VALUES ('INSERT', 'audit_logs', 8, 'admin');
INSERT INTO audit_logs (event_type, table_name, record_id, executed_by) VALUES ('INSERT', 'audit_logs', 9, 'admin');
INSERT INTO audit_logs (event_type, table_name, record_id, executed_by) VALUES ('INSERT', 'audit_logs', 10, 'admin');
INSERT INTO audit_logs (event_type, table_name, record_id, executed_by) VALUES ('INSERT', 'audit_logs', 11, 'admin');
INSERT INTO audit_logs (event_type, table_name, record_id, executed_by) VALUES ('INSERT', 'audit_logs', 12, 'admin');
INSERT INTO audit_logs (event_type, table_name, record_id, executed_by) VALUES ('INSERT', 'audit_logs', 13, 'admin');
INSERT INTO audit_logs (event_type, table_name, record_id, executed_by) VALUES ('INSERT', 'audit_logs', 14, 'admin');
INSERT INTO audit_logs (event_type, table_name, record_id, executed_by) VALUES ('INSERT', 'audit_logs', 15, 'admin');
INSERT INTO audit_logs (event_type, table_name, record_id, executed_by) VALUES ('INSERT', 'audit_logs', 16, 'admin');
INSERT INTO audit_logs (event_type, table_name, record_id, executed_by) VALUES ('INSERT', 'audit_logs', 17, 'admin');
INSERT INTO audit_logs (event_type, table_name, record_id, executed_by) VALUES ('INSERT', 'audit_logs', 18, 'admin');
INSERT INTO audit_logs (event_type, table_name, record_id, executed_by) VALUES ('INSERT', 'audit_logs', 19, 'admin');
INSERT INTO audit_logs (event_type, table_name, record_id, executed_by) VALUES ('INSERT', 'audit_logs', 20, 'admin');
INSERT INTO audit_logs (event_type, table_name, record_id, executed_by) VALUES ('INSERT', 'audit_logs', 21, 'admin');
INSERT INTO audit_logs (event_type, table_name, record_id, executed_by) VALUES ('INSERT', 'audit_logs', 22, 'admin');
INSERT INTO audit_logs (event_type, table_name, record_id, executed_by) VALUES ('INSERT', 'audit_logs', 23, 'admin');
INSERT INTO audit_logs (event_type, table_name, record_id, executed_by) VALUES ('INSERT', 'audit_logs', 24, 'admin');
INSERT INTO audit_logs (event_type, table_name, record_id, executed_by) VALUES ('INSERT', 'audit_logs', 25, 'admin');
INSERT INTO audit_logs (event_type, table_name, record_id, executed_by) VALUES ('INSERT', 'audit_logs', 26, 'admin');
INSERT INTO audit_logs (event_type, table_name, record_id, executed_by) VALUES ('INSERT', 'audit_logs', 27, 'admin');
INSERT INTO audit_logs (event_type, table_name, record_id, executed_by) VALUES ('INSERT', 'audit_logs', 28, 'admin');
INSERT INTO audit_logs (event_type, table_name, record_id, executed_by) VALUES ('INSERT', 'audit_logs', 29, 'admin');
INSERT INTO audit_logs (event_type, table_name, record_id, executed_by) VALUES ('INSERT', 'audit_logs', 30, 'admin');
INSERT INTO audit_logs (event_type, table_name, record_id, executed_by) VALUES ('INSERT', 'audit_logs', 31, 'admin');
INSERT INTO audit_logs (event_type, table_name, record_id, executed_by) VALUES ('INSERT', 'audit_logs', 32, 'admin');
INSERT INTO audit_logs (event_type, table_name, record_id, executed_by) VALUES ('INSERT', 'audit_logs', 33, 'admin');
INSERT INTO audit_logs (event_type, table_name, record_id, executed_by) VALUES ('INSERT', 'audit_logs', 34, 'admin');
INSERT INTO audit_logs (event_type, table_name, record_id, executed_by) VALUES ('INSERT', 'audit_logs', 35, 'admin');
INSERT INTO audit_logs (event_type, table_name, record_id, executed_by) VALUES ('INSERT', 'audit_logs', 36, 'admin');
INSERT INTO audit_logs (event_type, table_name, record_id, executed_by) VALUES ('INSERT', 'audit_logs', 37, 'admin');
INSERT INTO audit_logs (event_type, table_name, record_id, executed_by) VALUES ('INSERT', 'audit_logs', 38, 'admin');
INSERT INTO audit_logs (event_type, table_name, record_id, executed_by) VALUES ('INSERT', 'audit_logs', 39, 'admin');
INSERT INTO audit_logs (event_type, table_name, record_id, executed_by) VALUES ('INSERT', 'audit_logs', 40, 'admin');
INSERT INTO audit_logs (event_type, table_name, record_id, executed_by) VALUES ('INSERT', 'audit_logs', 41, 'admin');
INSERT INTO audit_logs (event_type, table_name, record_id, executed_by) VALUES ('INSERT', 'audit_logs', 42, 'admin');
INSERT INTO audit_logs (event_type, table_name, record_id, executed_by) VALUES ('INSERT', 'audit_logs', 43, 'admin');
INSERT INTO audit_logs (event_type, table_name, record_id, executed_by) VALUES ('INSERT', 'audit_logs', 44, 'admin');
INSERT INTO audit_logs (event_type, table_name, record_id, executed_by) VALUES ('INSERT', 'audit_logs', 45, 'admin');
INSERT INTO audit_logs (event_type, table_name, record_id, executed_by) VALUES ('INSERT', 'audit_logs', 46, 'admin');
INSERT INTO audit_logs (event_type, table_name, record_id, executed_by) VALUES ('INSERT', 'audit_logs', 47, 'admin');
INSERT INTO audit_logs (event_type, table_name, record_id, executed_by) VALUES ('INSERT', 'audit_logs', 48, 'admin');
INSERT INTO audit_logs (event_type, table_name, record_id, executed_by) VALUES ('INSERT', 'audit_logs', 49, 'admin');
INSERT INTO audit_logs (event_type, table_name, record_id, executed_by) VALUES ('INSERT', 'audit_logs', 50, 'admin');
INSERT INTO audit_logs (event_type, table_name, record_id, executed_by) VALUES ('INSERT', 'audit_logs', 51, 'admin');
INSERT INTO audit_logs (event_type, table_name, record_id, executed_by) VALUES ('INSERT', 'audit_logs', 52, 'admin');
INSERT INTO audit_logs (event_type, table_name, record_id, executed_by) VALUES ('INSERT', 'audit_logs', 53, 'admin');
INSERT INTO audit_logs (event_type, table_name, record_id, executed_by) VALUES ('INSERT', 'audit_logs', 54, 'admin');
INSERT INTO audit_logs (event_type, table_name, record_id, executed_by) VALUES ('INSERT', 'audit_logs', 55, 'admin');
INSERT INTO audit_logs (event_type, table_name, record_id, executed_by) VALUES ('INSERT', 'audit_logs', 56, 'admin');
INSERT INTO audit_logs (event_type, table_name, record_id, executed_by) VALUES ('INSERT', 'audit_logs', 57, 'admin');
INSERT INTO audit_logs (event_type, table_name, record_id, executed_by) VALUES ('INSERT', 'audit_logs', 58, 'admin');
INSERT INTO audit_logs (event_type, table_name, record_id, executed_by) VALUES ('INSERT', 'audit_logs', 59, 'admin');
INSERT INTO audit_logs (event_type, table_name, record_id, executed_by) VALUES ('INSERT', 'audit_logs', 60, 'admin');
INSERT INTO audit_logs (event_type, table_name, record_id, executed_by) VALUES ('INSERT', 'audit_logs', 61, 'admin');
INSERT INTO audit_logs (event_type, table_name, record_id, executed_by) VALUES ('INSERT', 'audit_logs', 62, 'admin');
INSERT INTO audit_logs (event_type, table_name, record_id, executed_by) VALUES ('INSERT', 'audit_logs', 63, 'admin');
INSERT INTO audit_logs (event_type, table_name, record_id, executed_by) VALUES ('INSERT', 'audit_logs', 64, 'admin');
INSERT INTO audit_logs (event_type, table_name, record_id, executed_by) VALUES ('INSERT', 'audit_logs', 65, 'admin');
INSERT INTO audit_logs (event_type, table_name, record_id, executed_by) VALUES ('INSERT', 'audit_logs', 66, 'admin');
INSERT INTO audit_logs (event_type, table_name, record_id, executed_by) VALUES ('INSERT', 'audit_logs', 67, 'admin');
INSERT INTO audit_logs (event_type, table_name, record_id, executed_by) VALUES ('INSERT', 'audit_logs', 68, 'admin');
INSERT INTO audit_logs (event_type, table_name, record_id, executed_by) VALUES ('INSERT', 'audit_logs', 69, 'admin');
INSERT INTO audit_logs (event_type, table_name, record_id, executed_by) VALUES ('INSERT', 'audit_logs', 70, 'admin');
INSERT INTO audit_logs (event_type, table_name, record_id, executed_by) VALUES ('INSERT', 'audit_logs', 71, 'admin');
INSERT INTO audit_logs (event_type, table_name, record_id, executed_by) VALUES ('INSERT', 'audit_logs', 72, 'admin');
INSERT INTO audit_logs (event_type, table_name, record_id, executed_by) VALUES ('INSERT', 'audit_logs', 73, 'admin');
INSERT INTO audit_logs (event_type, table_name, record_id, executed_by) VALUES ('INSERT', 'audit_logs', 74, 'admin');
INSERT INTO audit_logs (event_type, table_name, record_id, executed_by) VALUES ('INSERT', 'audit_logs', 75, 'admin');
INSERT INTO audit_logs (event_type, table_name, record_id, executed_by) VALUES ('INSERT', 'audit_logs', 76, 'admin');
INSERT INTO audit_logs (event_type, table_name, record_id, executed_by) VALUES ('INSERT', 'audit_logs', 77, 'admin');
INSERT INTO audit_logs (event_type, table_name, record_id, executed_by) VALUES ('INSERT', 'audit_logs', 78, 'admin');
INSERT INTO audit_logs (event_type, table_name, record_id, executed_by) VALUES ('INSERT', 'audit_logs', 79, 'admin');
INSERT INTO audit_logs (event_type, table_name, record_id, executed_by) VALUES ('INSERT', 'audit_logs', 80, 'admin');
INSERT INTO audit_logs (event_type, table_name, record_id, executed_by) VALUES ('INSERT', 'audit_logs', 81, 'admin');
INSERT INTO audit_logs (event_type, table_name, record_id, executed_by) VALUES ('INSERT', 'audit_logs', 82, 'admin');
INSERT INTO audit_logs (event_type, table_name, record_id, executed_by) VALUES ('INSERT', 'audit_logs', 83, 'admin');
INSERT INTO audit_logs (event_type, table_name, record_id, executed_by) VALUES ('INSERT', 'audit_logs', 84, 'admin');
INSERT INTO audit_logs (event_type, table_name, record_id, executed_by) VALUES ('INSERT', 'audit_logs', 85, 'admin');
INSERT INTO audit_logs (event_type, table_name, record_id, executed_by) VALUES ('INSERT', 'audit_logs', 86, 'admin');
INSERT INTO audit_logs (event_type, table_name, record_id, executed_by) VALUES ('INSERT', 'audit_logs', 87, 'admin');
INSERT INTO audit_logs (event_type, table_name, record_id, executed_by) VALUES ('INSERT', 'audit_logs', 88, 'admin');
INSERT INTO audit_logs (event_type, table_name, record_id, executed_by) VALUES ('INSERT', 'audit_logs', 89, 'admin');
INSERT INTO audit_logs (event_type, table_name, record_id, executed_by) VALUES ('INSERT', 'audit_logs', 90, 'admin');
INSERT INTO audit_logs (event_type, table_name, record_id, executed_by) VALUES ('INSERT', 'audit_logs', 91, 'admin');
INSERT INTO audit_logs (event_type, table_name, record_id, executed_by) VALUES ('INSERT', 'audit_logs', 92, 'admin');
INSERT INTO audit_logs (event_type, table_name, record_id, executed_by) VALUES ('INSERT', 'audit_logs', 93, 'admin');
INSERT INTO audit_logs (event_type, table_name, record_id, executed_by) VALUES ('INSERT', 'audit_logs', 94, 'admin');
INSERT INTO audit_logs (event_type, table_name, record_id, executed_by) VALUES ('INSERT', 'audit_logs', 95, 'admin');
INSERT INTO audit_logs (event_type, table_name, record_id, executed_by) VALUES ('INSERT', 'audit_logs', 96, 'admin');
INSERT INTO audit_logs (event_type, table_name, record_id, executed_by) VALUES ('INSERT', 'audit_logs', 97, 'admin');
INSERT INTO audit_logs (event_type, table_name, record_id, executed_by) VALUES ('INSERT', 'audit_logs', 98, 'admin');
INSERT INTO audit_logs (event_type, table_name, record_id, executed_by) VALUES ('INSERT', 'audit_logs', 99, 'admin');
INSERT INTO audit_logs (event_type, table_name, record_id, executed_by) VALUES ('INSERT', 'audit_logs', 100, 'admin')