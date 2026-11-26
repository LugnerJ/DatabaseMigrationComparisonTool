DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS employee_tasks;
DROP TABLE IF EXISTS department_resources;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS project_metadata;
DROP TABLE IF EXISTS office_locations;
DROP TABLE IF EXISTS security_logs;
DROP USER IF EXISTS admin_user;
DROP USER IF EXISTS analyst_user;
CREATE TABLE office_locations (
    location_id INTEGER PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    city VARCHAR(100),
    floor_number INTEGER,
    capacity INTEGER
);
CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    manager_id INTEGER,
    office_id INTEGER REFERENCES office_locations(location_id),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE employees (
    emp_id INTEGER PRIMARY KEY,
    first_name VARCHAR(50),
    last_name VARCHAR(50),
    email VARCHAR(150) UNIQUE,
    dept_id INTEGER REFERENCES departments(dept_id),
    hire_date DATE,
    salary INTEGER,
    job_title VARCHAR(100),
    is_active BOOLEAN DEFAULT TRUE
);
CREATE TABLE project_metadata (
    project_code VARCHAR(20) PRIMARY KEY,
    project_name TEXT,
    priority_level INTEGER,
    start_date DATE,
    end_date DATE,
    status VARCHAR(50)
);
CREATE TABLE employee_tasks (
    task_id INTEGER PRIMARY KEY,
    emp_id INTEGER REFERENCES employees(emp_id),
    project_code VARCHAR(20) REFERENCES project_metadata(project_code),
    task_description TEXT,
    hours_allocated INTEGER,
    due_date TIMESTAMP
);
CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    emp_id INTEGER REFERENCES employees(emp_id),
    project_code VARCHAR(20) REFERENCES project_metadata(project_code),
    role_assignment VARCHAR(50),
    allocation_percentage INTEGER
);
CREATE TABLE department_resources (
    resource_id INTEGER PRIMARY KEY,
    dept_id INTEGER REFERENCES departments(dept_id),
    resource_name VARCHAR(100),
    quantity INTEGER,
    last_maintained DATE
);
CREATE TABLE security_logs (
    log_id INTEGER PRIMARY KEY,
    event_type VARCHAR(100),
    log_time TIMESTAMP,
    user_identity VARCHAR(100),
    severity_rank INTEGER
);
CREATE USER admin_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER analyst_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO admin_user;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO analyst_user;
INSERT INTO office_locations (location_id, name, city, floor_number, capacity) VALUES (1, 'North Wing', 'New York', 1, 50);
INSERT INTO office_locations (location_id, name, city, floor_number, capacity) VALUES (2, 'South Wing', 'New York', 2, 60);
INSERT INTO departments (dept_id, dept_name, manager_id, office_id, budget) VALUES (10, 'Engineering', 101, 1, 500000.00);
INSERT INTO departments (dept_id, dept_name, manager_id, office_id, budget) VALUES (20, 'Human Resources', 102, 2, 200000.00);
INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, hire_date, salary, job_title) VALUES (101, 'John', 'Doe', 'jdoe@corp.com', 10, '2020-01-01', 95000, 'Lead Dev');
INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, hire_date, salary, job_title) VALUES (102, 'Jane', 'Smith', 'jsmith@corp.com', 20, '2021-05-15', 85000, 'HR Manager');
INSERT INTO project_metadata (project_code, project_name, priority_level, start_date, status) VALUES ('P001', 'Cloud Migration', 1, '2023-01-01', 'In Progress');
INSERT INTO project_metadata (project_code, project_name, priority_level, start_date, status) VALUES ('P002', 'System Audit', 2, '2023-06-01', 'Planned');
INSERT INTO employee_tasks (task_id, emp_id, project_code, task_description, hours_allocated) VALUES (1, 101, 'P001', 'Server Setup', 40);
INSERT INTO employee_tasks (task_id, emp_id, project_code, task_description, hours_allocated) VALUES (2, 101, 'P001', 'Data Transfer', 80);
INSERT INTO project_assignments (assignment_id, emp_id, project_code, role_assignment, allocation_percentage) VALUES (1, 101, 'P001', 'Lead', 100);
INSERT INTO department_resources (resource_id, dept_id, resource_name, quantity, last_maintained) VALUES (501, 10, 'Server Rack A', 2, '2023-02-01');
INSERT INTO security_logs (log_id, event_type, log_time, user_identity, severity_rank) VALUES (1, 'LOGIN', CURRENT_TIMESTAMP, 'admin_user', 1);
INSERT INTO security_logs (log_id, event_type, log_time, user_identity, severity_rank) VALUES (2, 'READ', CURRENT_TIMESTAMP, 'analyst_user', 2);
ALTER TABLE employees ADD COLUMN middle_name VARCHAR(50);
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE office_locations ADD COLUMN building_code VARCHAR(10);
ALTER TABLE project_metadata ADD COLUMN budget_estimate INTEGER;
ALTER TABLE employee_tasks ADD COLUMN priority_value INTEGER;
ALTER TABLE project_assignments ADD COLUMN start_date DATE;
ALTER TABLE department_resources ADD COLUMN asset_tag VARCHAR(50);
ALTER TABLE security_logs ADD COLUMN ip_address VARCHAR(45);
ALTER TABLE security_logs ADD COLUMN session_id VARCHAR(100);
INSERT INTO security_logs (log_id, event_type, log_time, user_identity, severity_rank) VALUES (3, 'UPDATE', CURRENT_TIMESTAMP, 'admin_user', 3);
INSERT INTO security_logs (log_id, event_type, log_time, user_identity, severity_rank) VALUES (4, 'READ', CURRENT_TIMESTAMP, 'analyst_user', 1);
INSERT INTO security_logs (log_id, event_type, log_time, user_identity, severity_rank) VALUES (5, 'LOGIN', CURRENT_TIMESTAMP, 'admin_user', 1);
INSERT INTO security_logs (log_id, event_type, log_time, user_identity, severity_rank) VALUES (6, 'READ', CURRENT_TIMESTAMP, 'analyst_user', 2);
INSERT INTO security_logs (log_id, event_type, log_time, user_identity, severity_rank) VALUES (7, 'UPDATE', CURRENT_TIMESTAMP, 'admin_user', 3);
INSERT INTO security_logs (log_id, event_type, log_time, user_identity, severity_rank) VALUES (8, 'READ', CURRENT_TIMESTAMP, 'analyst_user', 1);
INSERT INTO security_logs (log_id, event_type, log_time, user_identity, severity_rank) VALUES (9, 'LOGIN', CURRENT_TIMESTAMP, 'admin_user', 1);
INSERT INTO security_logs (log_id, event_type, log_time, user_identity, severity_rank) VALUES (10, 'READ', CURRENT_TIMESTAMP, 'analyst_user', 2);
INSERT INTO security_logs (log_id, event_type, log_time, user_identity, severity_rank) VALUES (11, 'UPDATE', CURRENT_TIMESTAMP, 'admin_user', 3);
INSERT INTO security_logs (log_id, event_type, log_time, user_identity, severity_rank) VALUES (12, 'READ', CURRENT_TIMESTAMP, 'analyst_user', 1);
INSERT INTO security_logs (log_id, event_type, log_time, user_identity, severity_rank) VALUES (13, 'LOGIN', CURRENT_TIMESTAMP, 'admin_user', 1);
INSERT INTO security_logs (log_id, event_type, log_time, user_identity, severity_rank) VALUES (14, 'READ', CURRENT_TIMESTAMP, 'analyst_user', 2);
INSERT INTO security_logs (log_id, event_type, log_time, user_identity, severity_rank) VALUES (15, 'UPDATE', CURRENT_TIMESTAMP, 'admin_user', 3);
INSERT INTO security_logs (log_id, event_type, log_time, user_identity, severity_rank) VALUES (16, 'READ', CURRENT_TIMESTAMP, 'analyst_user', 1);
INSERT INTO security_logs (log_id, event_type, log_time, user_identity, severity_rank) VALUES (17, 'LOGIN', CURRENT_TIMESTAMP, 'admin_user', 1);
INSERT INTO security_logs (log_id, event_type, log_time, user_identity, severity_rank) VALUES (18, 'READ', CURRENT_TIMESTAMP, 'analyst_user', 2);
INSERT INTO security_logs (log_id, event_type, log_time, user_identity, severity_rank) VALUES (19, 'UPDATE', CURRENT_TIMESTAMP, 'admin_user', 3);
INSERT INTO security_logs (log_id, event_type, log_time, user_identity, severity_rank) VALUES (20, 'READ', CURRENT_TIMESTAMP, 'analyst_user', 1);