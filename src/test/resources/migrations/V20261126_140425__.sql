DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS roles;
DROP TABLE IF EXISTS system_logs;
DROP USER IF EXISTS migration_admin;
DROP USER IF EXISTS read_only_user;
CREATE USER migration_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER read_only_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    location VARCHAR(255),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE roles (
    role_id SERIAL PRIMARY KEY,
    role_name VARCHAR(100) NOT NULL,
    access_level INTEGER DEFAULT 1,
    description TEXT
);
CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    department_id INTEGER REFERENCES departments(department_id),
    role_id INTEGER REFERENCES roles(role_id),
    hire_date DATE,
    is_active BOOLEAN DEFAULT TRUE,
    performance_rating INTEGER DEFAULT 0
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    budget_allocated NUMERIC(15, 2),
    manager_id INTEGER REFERENCES employees(employee_id)
);
CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_name VARCHAR(255),
    due_date DATE,
    priority INTEGER DEFAULT 1,
    is_completed BOOLEAN DEFAULT FALSE
);
CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    employee_id INTEGER REFERENCES employees(employee_id),
    project_id INTEGER REFERENCES projects(project_id),
    hours_allocated INTEGER,
    assignment_date DATE DEFAULT CURRENT_DATE
);
CREATE TABLE system_logs (
    log_id SERIAL PRIMARY KEY,
    event_type VARCHAR(50),
    log_message TEXT,
    created_by VARCHAR(100),
    log_timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
INSERT INTO roles (role_name, access_level, description) VALUES ('Administrator', 10, 'Full system access');
INSERT INTO roles (role_name, access_level, description) VALUES ('Manager', 5, 'Department and project oversight');
INSERT INTO roles (role_name, access_level, description) VALUES ('Developer', 2, 'Task execution and documentation');
INSERT INTO departments (name, location, budget) VALUES ('Engineering', 'Building A', 500000.00);
INSERT INTO departments (name, location, budget) VALUES ('Human Resources', 'Building B', 100000.00);
INSERT INTO departments (name, location, budget) VALUES ('Marketing', 'Building C', 250000.00);
INSERT INTO employees (first_name, last_name, email, department_id, role_id, hire_date) VALUES ('John', 'Doe', 'john.doe@example.com', 1, 1, '2020-01-15');
INSERT INTO employees (first_name, last_name, email, department_id, role_id, hire_date) VALUES ('Jane', 'Smith', 'jane.smith@example.com', 1, 2, '2021-03-22');
INSERT INTO employees (first_name, last_name, email, department_id, role_id, hire_date) VALUES ('Bob', 'Johnson', 'bob.johnson@example.com', 2, 3, '2022-07-10');
INSERT INTO projects (project_name, start_date, end_date, budget_allocated, manager_id) VALUES ('Database Migration', '2023-01-01', '2023-12-31', 50000.00, 1);
INSERT INTO projects (project_name, start_date, end_date, budget_allocated, manager_id) VALUES ('Cloud Infrastructure', '2023-06-01', '2024-06-01', 75000.00, 2);
INSERT INTO project_tasks (project_id, task_name, due_date, priority) VALUES (1, 'Schema Design', '2023-02-01', 3);
INSERT INTO project_tasks (project_id, task_name, due_date, priority) VALUES (1, 'Data Loading', '2023-03-01', 2);
INSERT INTO project_tasks (project_id, task_name, due_date, priority) VALUES (2, 'Networking Setup', '2023-07-01', 1);
INSERT INTO project_assignments (employee_id, project_id, hours_allocated) VALUES (1, 1, 120);
INSERT INTO project_assignments (employee_id, project_id, hours_allocated) VALUES (2, 1, 80);
INSERT INTO project_assignments (employee_id, project_id, hours_allocated) VALUES (3, 2, 160);
INSERT INTO system_logs (event_type, log_message, created_by) VALUES ('INFO', 'System initialized by migration script', 'admin_bot');
INSERT INTO system_logs (event_type, log_message, created_by) VALUES ('INFO', 'Departments created', 'admin_bot');
INSERT INTO system_logs (event_type, log_message, created_by) VALUES ('INFO', 'Roles created', 'admin_bot');
INSERT INTO system_logs (event_type, log_message, created_by) VALUES ('INFO', 'Employees populated', 'admin_bot');
INSERT INTO system_logs (event_type, log_message, created_by) VALUES ('INFO', 'Projects populated', 'admin_bot');
INSERT INTO system_logs (event_type, log_message, created_by) VALUES ('INFO', 'Tasks added', 'admin_bot');
INSERT INTO system_logs (event_type, log_message, created_by) VALUES ('INFO', 'Assignments finalized', 'admin_bot');
GRANT SELECT ON ALL TABLES IN SCHEMA public TO read_only_user;
GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA public TO migration_admin;
GRANT ALL PRIVILEGES ON ALL SEQUENCES IN SCHEMA public TO migration_admin;
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN address VARCHAR(500);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE projects ADD COLUMN priority_level INTEGER DEFAULT 1;
ALTER TABLE projects ADD COLUMN is_confidential BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN contact_email VARCHAR(255);
ALTER TABLE departments ADD COLUMN manager_name VARCHAR(255);
ALTER TABLE system_logs ADD COLUMN severity_level VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN description TEXT;
ALTER TABLE project_tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE employees ALTER COLUMN performance_rating SET DEFAULT 1;
ALTER TABLE departments ALTER COLUMN budget SET DEFAULT 0.00;
ALTER TABLE roles ALTER COLUMN access_level SET DEFAULT 0;
ALTER TABLE project_tasks ALTER COLUMN priority SET DEFAULT 0;
ALTER TABLE projects ALTER COLUMN budget_allocated SET DEFAULT 0.00;
ALTER TABLE project_assignments ALTER COLUMN hours_allocated SET DEFAULT 0;
ALTER TABLE system_logs ALTER COLUMN event_type SET DEFAULT 'DEBUG';