DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS audit_logs;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS data_analyst;

CREATE TABLE departments (
    dept_id SERIAL PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    location VARCHAR(100),
    budget_code INT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE employees (
    emp_id SERIAL PRIMARY KEY,
    dept_id INT REFERENCES departments(dept_id),
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE,
    salary INT,
    hire_date DATE,
    role_level INT
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    dept_id INT REFERENCES departments(dept_id),
    project_name VARCHAR(200) NOT NULL,
    start_date DATE,
    deadline DATE,
    status VARCHAR(20),
    priority_rank INT
);

CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    emp_id INT REFERENCES employees(emp_id),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    role_description VARCHAR(255)
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    task_name VARCHAR(200),
    duration_hours INT,
    completed BOOLEAN DEFAULT FALSE,
    estimated_cost INT
);

CREATE TABLE audit_logs (
    log_id SERIAL PRIMARY KEY,
    table_name VARCHAR(50),
    action_type VARCHAR(10),
    performed_by VARCHAR(50),
    change_timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER data_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO project_manager;
GRANT SELECT, INSERT, UPDATE ON employees TO project_manager;
GRANT SELECT, INSERT, UPDATE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_members TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO project_manager;
GRANT SELECT ON departments TO data_analyst;
GRANT SELECT ON employees TO data_analyst;
GRANT SELECT ON projects TO data_analyst;
GRANT SELECT ON project_tasks TO data_analyst;

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(50);
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(100);
ALTER TABLE employees ADD COLUMN office_building VARCHAR(50);
ALTER TABLE employees ADD COLUMN desk_number INT;
ALTER TABLE employees ADD COLUMN supervisor_id INT;
ALTER TABLE departments ADD COLUMN description TEXT;
ALTER TABLE departments ADD COLUMN manager_id INT;
ALTER TABLE projects ADD COLUMN description TEXT;
ALTER TABLE projects ADD COLUMN category VARCHAR(50);
ALTER TABLE projects ADD COLUMN risk_level INT;
ALTER TABLE project_tasks ADD COLUMN priority_level INT;
ALTER TABLE project_tasks ADD COLUMN reviewer_emp_id INT;
ALTER TABLE project_tasks ADD COLUMN completion_date DATE;

INSERT INTO departments (dept_name, location) VALUES ('Engineering', 'Building A');
INSERT INTO departments (dept_name, location) VALUES ('Human Resources', 'Building B');
INSERT INTO departments (dept_name, location) VALUES ('Marketing', 'Building C');
INSERT INTO departments (dept_name, location) VALUES ('Finance', 'Building D');
INSERT INTO departments (dept_name, location) VALUES ('Sales', 'Building E');

INSERT INTO employees (dept_id, first_name, last_name, email, salary) VALUES (1, 'Alice', 'Smith', 'alice@company.com', 80000);
INSERT INTO employees (dept_id, first_name, last_name, email, salary) VALUES (1, 'Bob', 'Jones', 'bob@company.com', 85000);
INSERT INTO employees (dept_id, first_name, last_name, email, salary) VALUES (2, 'Charlie', 'Brown', 'charlie@company.com', 60000);
INSERT INTO employees (dept_id, first_name, last_name, email, salary) VALUES (3, 'Diana', 'Prince', 'diana@company.com', 75000);
INSERT INTO employees (dept_id, first_name, last_name, email, salary) VALUES (4, 'Edward', 'Norton', 'edward@company.com', 90000);

INSERT INTO projects (dept_id, project_name, status) VALUES (1, 'Cloud Migration', 'Active');
INSERT INTO projects (dept_id, project_name, status) VALUES (1, 'API Refactoring', 'Active');
INSERT INTO projects (dept_id, project_name, status) VALUES (2, 'Employee Portal', 'Pending');
INSERT INTO projects (dept_id, project_name, status) VALUES (3, 'Campaign Launch', 'Active');
INSERT INTO projects (dept_id, project_name, status) VALUES (4, 'Q4 Audit', 'Planning');

INSERT INTO project_tasks (project_id, task_name, duration_hours) VALUES (1, 'Database Schema Setup', 20);
INSERT INTO project_tasks (project_id, task_name, duration_hours) VALUES (1, 'Network Configuration', 40);
INSERT INTO project_tasks (project_id, task_name, duration_hours) VALUES (2, 'Endpoint Documentation', 10);
INSERT INTO project_tasks (project_id, task_name, duration_hours) VALUES (3, 'Security Review', 15);
INSERT INTO project_tasks (project_id, task_name, duration_hours) VALUES (4, 'Ad Design', 30);
INSERT INTO project_tasks (project_id, task_name, duration_hours) VALUES (5, 'Financial Reporting', 50);
INSERT INTO project_tasks (project_id, task_name, duration_hours) VALUES (5, 'Asset Reconciliation', 25);
INSERT INTO project_tasks (project_id, task_name, duration_hours) VALUES (2, 'Load Balancing', 15);
INSERT INTO project_tasks (project_id, task_name, duration_hours) VALUES (1, 'Unit Testing', 20);
INSERT INTO project_tasks (project_id, task_name, duration_hours) VALUES (3, 'Feedback Loop', 5);
INSERT INTO project_tasks (project_id, task_name, duration_hours) VALUES (4, 'Copywriting', 10);
INSERT INTO project_tasks (project_id, task_name, duration_hours) VALUES (4, 'Social Media Setup', 10);
INSERT INTO project_tasks (project_id, task_name, duration_hours) VALUES (5, 'Budget Auditing', 40);
INSERT INTO project_tasks (project_id, task_name, duration_hours) VALUES (2, 'Cache Optimization', 10);
INSERT INTO project_tasks (project_id, task_name, duration_hours) VALUES (1, 'Monitoring Setup', 5);
INSERT INTO project_tasks (project_id, task_name, duration_hours) VALUES (5, 'Report Export', 2);
INSERT INTO project_tasks (project_id, task_name, duration_hours) VALUES (2, 'Auth Middleware', 25);
INSERT INTO project_tasks (project_id, task_name, duration_hours) VALUES (3, 'User Testing', 20);
INSERT INTO project_tasks (project_id, task_name, duration_hours) VALUES (4, 'Market Analysis', 15);
INSERT INTO project_tasks (project_id, task_name, duration_hours) VALUES (1, 'Deployment', 5)