DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS office_locations;
DROP TABLE IF EXISTS audit_logs;
DROP USER IF EXISTS application_user;
DROP USER IF EXISTS reporting_user;
CREATE TABLE office_locations (
    location_id INT PRIMARY KEY,
    location_name TEXT NOT NULL,
    city TEXT NOT NULL,
    country TEXT NOT NULL,
    capacity INT
);
CREATE TABLE departments (
    department_id INT PRIMARY KEY,
    dept_name TEXT NOT NULL,
    floor_number INT,
    location_id INT REFERENCES office_locations(location_id)
);
CREATE TABLE employees (
    employee_id INT PRIMARY KEY,
    first_name TEXT NOT NULL,
    last_name TEXT NOT NULL,
    email TEXT UNIQUE NOT NULL,
    department_id INT REFERENCES departments(department_id),
    hire_date DATE DEFAULT CURRENT_DATE,
    salary NUMERIC(12, 2)
);
CREATE TABLE projects (
    project_id INT PRIMARY KEY,
    project_name TEXT NOT NULL,
    budget NUMERIC(15, 2),
    deadline DATE,
    lead_employee_id INT REFERENCES employees(employee_id)
);
CREATE TABLE project_tasks (
    task_id INT PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    task_description TEXT,
    priority INT,
    due_date DATE
);
CREATE TABLE task_comments (
    comment_id INT PRIMARY KEY,
    task_id INT REFERENCES project_tasks(task_id),
    comment_body TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_assignments (
    assignment_id INT PRIMARY KEY,
    employee_id INT REFERENCES employees(employee_id),
    project_id INT REFERENCES projects(project_id),
    role_description TEXT
);
CREATE TABLE audit_logs (
    log_id SERIAL PRIMARY KEY,
    event_type TEXT,
    log_timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    user_name TEXT,
    details TEXT
);
CREATE USER application_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER reporting_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO application_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO application_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO application_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON task_comments TO application_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_assignments TO application_user;
GRANT SELECT ON office_locations TO application_user;
GRANT SELECT ON departments TO application_user;
GRANT SELECT ON audit_logs TO reporting_user;
GRANT SELECT ON employees TO reporting_user;
GRANT SELECT ON projects TO reporting_user;
GRANT SELECT ON project_tasks TO reporting_user;
GRANT SELECT ON project_assignments TO reporting_user;
INSERT INTO office_locations (location_id, location_name, city, country, capacity) VALUES (1, 'HQ', 'Berlin', 'Germany', 500);
INSERT INTO office_locations (location_id, location_name, city, country, capacity) VALUES (2, 'Branch', 'Paris', 'France', 200);
INSERT INTO departments (department_id, dept_name, floor_number, location_id) VALUES (1, 'Engineering', 3, 1);
INSERT INTO departments (department_id, dept_name, floor_number, location_id) VALUES (2, 'Sales', 1, 2);
INSERT INTO employees (employee_id, first_name, last_name, email, department_id, salary) VALUES (101, 'John', 'Doe', 'j.doe@company.com', 1, 85000.00);
INSERT INTO employees (employee_id, first_name, last_name, email, department_id, salary) VALUES (102, 'Jane', 'Smith', 'j.smith@company.com', 1, 92000.00);
INSERT INTO projects (project_id, project_name, budget, deadline, lead_employee_id) VALUES (5001, 'Migration', 50000.00, '2025-12-31', 101);
INSERT INTO project_tasks (task_id, project_id, task_description, priority, due_date) VALUES (9001, 5001, 'Define Schema', 1, '2024-06-01');
INSERT INTO task_comments (comment_id, task_id, comment_body) VALUES (1, 9001, 'Started migration planning');
INSERT INTO project_assignments (assignment_id, employee_id, project_id, role_description) VALUES (1, 102, 5001, 'Lead Architect');
ALTER TABLE employees ALTER COLUMN salary SET DEFAULT 0;
ALTER TABLE projects ALTER COLUMN budget SET DEFAULT 0;
ALTER TABLE office_locations ALTER COLUMN capacity SET DEFAULT 0;
INSERT INTO audit_logs (event_type, user_name, details) VALUES ('INITIALIZATION', 'admin', 'Tables created and basic data inserted');
INSERT INTO audit_logs (event_type, user_name, details) VALUES ('PERMISSION_GRANT', 'admin', 'Permissions assigned to app and report users');
INSERT INTO audit_logs (event_type, user_name, details) VALUES ('CONFIG', 'admin', 'Default values set for salary and budget columns');
INSERT INTO audit_logs (event_type, user_name, details) VALUES ('SETUP', 'admin', 'Complex migration complete');