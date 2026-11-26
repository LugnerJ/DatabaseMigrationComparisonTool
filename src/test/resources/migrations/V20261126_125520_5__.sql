DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS employee_performance;
DROP TABLE IF EXISTS department_resources;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS system_logs;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS projects;
DROP USER IF EXISTS admin_user;
DROP USER IF EXISTS reporting_user;
CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    dept_name VARCHAR(255) NOT NULL,
    office_location VARCHAR(255),
    budget_allocation NUMERIC(15, 2),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE employees (
    emp_id INTEGER PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    dept_id INTEGER REFERENCES departments(dept_id),
    email_address VARCHAR(255) UNIQUE,
    salary INTEGER,
    hire_date DATE,
    is_active BOOLEAN DEFAULT TRUE
);
CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(255),
    start_date DATE,
    end_date DATE,
    priority_level INTEGER
);
CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_description TEXT,
    estimated_hours INTEGER,
    assigned_to INTEGER REFERENCES employees(emp_id),
    due_date DATE
);
CREATE TABLE department_resources (
    resource_id INTEGER PRIMARY KEY,
    dept_id INTEGER REFERENCES departments(dept_id),
    resource_name VARCHAR(255),
    acquisition_date DATE,
    maintenance_interval_days INTEGER
);
CREATE TABLE employee_performance (
    review_id INTEGER PRIMARY KEY,
    emp_id INTEGER REFERENCES employees(emp_id),
    review_date DATE,
    performance_score INTEGER,
    reviewer_notes TEXT
);
CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    emp_id INTEGER REFERENCES employees(emp_id),
    project_id INTEGER REFERENCES projects(project_id),
    role_title VARCHAR(100),
    assignment_date DATE
);
CREATE TABLE system_logs (
    log_id SERIAL PRIMARY KEY,
    log_level VARCHAR(20),
    event_message TEXT,
    event_time TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    affected_table VARCHAR(100)
);
CREATE USER admin_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER reporting_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE, DELETE ON departments TO admin_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO admin_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO admin_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO admin_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON department_resources TO admin_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON employee_performance TO admin_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_assignments TO admin_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON system_logs TO admin_user;
GRANT SELECT ON departments TO reporting_user;
GRANT SELECT ON employees TO reporting_user;
GRANT SELECT ON projects TO reporting_user;
GRANT SELECT ON project_tasks TO reporting_user;
GRANT SELECT ON department_resources TO reporting_user;
GRANT SELECT ON employee_performance TO reporting_user;
GRANT SELECT ON project_assignments TO reporting_user;
GRANT SELECT ON system_logs TO reporting_user;
INSERT INTO departments (dept_id, dept_name, office_location, budget_allocation) VALUES (1, 'Engineering', 'Building A', 500000.00);
INSERT INTO departments (dept_id, dept_name, office_location, budget_allocation) VALUES (2, 'HR', 'Building B', 150000.00);
INSERT INTO employees (emp_id, first_name, last_name, dept_id, email_address, salary, hire_date) VALUES (101, 'John', 'Doe', 1, 'john.doe@corp.com', 85000, '2022-01-15');
INSERT INTO employees (emp_id, first_name, last_name, dept_id, email_address, salary, hire_date) VALUES (102, 'Jane', 'Smith', 1, 'jane.smith@corp.com', 92000, '2021-03-22');
INSERT INTO projects (project_id, project_name, start_date, end_date, priority_level) VALUES (500, 'Cloud Migration', '2023-05-01', '2024-05-01', 1);
INSERT INTO projects (project_id, project_name, start_date, end_date, priority_level) VALUES (501, 'Internal Portal', '2023-06-01', '2023-12-01', 2);
INSERT INTO project_tasks (task_id, project_id, task_description, estimated_hours, assigned_to, due_date) VALUES (1001, 500, 'Database Schema Design', 40, 101, '2023-06-15');
INSERT INTO project_tasks (task_id, project_id, task_description, estimated_hours, assigned_to, due_date) VALUES (1002, 500, 'API Integration', 80, 102, '2023-07-20');
INSERT INTO department_resources (resource_id, dept_id, resource_name, acquisition_date, maintenance_interval_days) VALUES (2001, 1, 'Server Rack 01', '2022-02-01', 90);
INSERT INTO employee_performance (review_id, emp_id, review_date, performance_score, reviewer_notes) VALUES (3001, 101, '2023-01-10', 9, 'Exceeds expectations');
INSERT INTO project_assignments (assignment_id, emp_id, project_id, role_title, assignment_date) VALUES (4001, 101, 500, 'Senior Developer', '2023-05-01');
INSERT INTO system_logs (log_level, event_message, affected_table) VALUES ('INFO', 'Initial migration completed', 'all');
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN department_head_id INTEGER;
ALTER TABLE projects ADD COLUMN status VARCHAR(50);
ALTER TABLE departments ADD COLUMN is_active BOOLEAN DEFAULT TRUE;
ALTER TABLE project_tasks ADD COLUMN priority VARCHAR(20);
ALTER TABLE employee_performance ADD COLUMN review_type VARCHAR(50);
ALTER TABLE departments RENAME COLUMN office_location TO campus_wing;
ALTER TABLE projects RENAME COLUMN priority_level TO urgency_score;
ALTER TABLE employees ALTER COLUMN salary TYPE NUMERIC(18,2);
ALTER TABLE project_tasks ALTER COLUMN task_description TYPE VARCHAR(1000);
ALTER TABLE system_logs ALTER COLUMN log_level TYPE VARCHAR(50);
INSERT INTO system_logs (log_level, event_message, affected_table) VALUES ('INFO', 'Post-migration schema changes applied', 'all');