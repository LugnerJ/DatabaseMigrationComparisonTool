DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS audit_logs;
DROP USER IF EXISTS manager_user;
DROP USER IF EXISTS analyst_user;

CREATE TABLE departments (
    dept_id SERIAL PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    location VARCHAR(100),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE employees (
    emp_id SERIAL PRIMARY KEY,
    first_name VARCHAR(50),
    last_name VARCHAR(50),
    email VARCHAR(100) UNIQUE,
    dept_id INTEGER REFERENCES departments(dept_id),
    hire_date DATE,
    salary INTEGER,
    job_title VARCHAR(50)
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(200),
    start_date DATE,
    end_date DATE,
    priority_level INTEGER,
    manager_id INTEGER REFERENCES employees(emp_id),
    status VARCHAR(20)
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_description TEXT,
    assigned_to INTEGER REFERENCES employees(emp_id),
    due_date TIMESTAMP,
    estimated_hours INTEGER
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(emp_id),
    role_description VARCHAR(100),
    hours_allocated INTEGER
);

CREATE TABLE audit_logs (
    log_id SERIAL PRIMARY KEY,
    action_type VARCHAR(50),
    table_name VARCHAR(50),
    changed_by VARCHAR(50),
    change_time TIMESTAMP,
    previous_value TEXT,
    new_value TEXT
);

CREATE USER manager_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER analyst_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO manager_user;
GRANT SELECT, INSERT, UPDATE ON employees TO manager_user;
GRANT SELECT, INSERT, UPDATE ON projects TO manager_user;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO manager_user;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO manager_user;
GRANT SELECT ON audit_logs TO manager_user;

GRANT SELECT ON departments TO analyst_user;
GRANT SELECT ON employees TO analyst_user;
GRANT SELECT ON projects TO analyst_user;
GRANT SELECT ON project_tasks TO analyst_user;
GRANT SELECT ON project_assignments TO analyst_user;

INSERT INTO departments (dept_name, location, budget) VALUES ('Engineering', 'New York', 500000);
INSERT INTO departments (dept_name, location, budget) VALUES ('Marketing', 'London', 250000);
INSERT INTO departments (dept_name, location, budget) VALUES ('Human Resources', 'Paris', 150000);
INSERT INTO departments (dept_name, location, budget) VALUES ('Finance', 'Tokyo', 350000);
INSERT INTO departments (dept_name, location, budget) VALUES ('Research', 'Berlin', 600000);

INSERT INTO employees (first_name, last_name, email, dept_id, hire_date, salary, job_title) VALUES ('John', 'Doe', 'john.doe@corp.com', 1, '2020-01-15', 85000, 'Lead Engineer');
INSERT INTO employees (first_name, last_name, email, dept_id, hire_date, salary, job_title) VALUES ('Jane', 'Smith', 'jane.smith@corp.com', 2, '2021-03-22', 72000, 'Marketing Manager');
INSERT INTO employees (first_name, last_name, email, dept_id, hire_date, salary, job_title) VALUES ('Alice', 'Brown', 'alice.brown@corp.com', 1, '2022-06-10', 95000, 'System Architect');
INSERT INTO employees (first_name, last_name, email, dept_id, hire_date, salary, job_title) VALUES ('Bob', 'Davis', 'bob.davis@corp.com', 3, '2019-11-05', 60000, 'Recruiter');
INSERT INTO employees (first_name, last_name, email, dept_id, hire_date, salary, job_title) VALUES ('Charlie', 'Wilson', 'charlie.wilson@corp.com', 4, '2023-01-20', 78000, 'Analyst');

INSERT INTO projects (project_name, start_date, end_date, priority_level, manager_id, status) VALUES ('Cloud Migration', '2024-01-01', '2024-06-01', 1, 1, 'In Progress');
INSERT INTO projects (project_name, start_date, end_date, priority_level, manager_id, status) VALUES ('Global Campaign', '2024-02-15', '2024-08-15', 2, 2, 'Planning');
INSERT INTO projects (project_name, start_date, end_date, priority_level, manager_id, status) VALUES ('Internal Portal', '2024-03-01', '2024-09-01', 3, 3, 'Not Started');

INSERT INTO project_tasks (project_id, task_description, assigned_to, due_date, estimated_hours) VALUES (1, 'Database Schema Design', 1, '2024-02-01', 40);
INSERT INTO project_tasks (project_id, task_description, assigned_to, due_date, estimated_hours) VALUES (1, 'API Integration', 3, '2024-03-01', 80);
INSERT INTO project_tasks (project_id, task_description, assigned_to, due_date, estimated_hours) VALUES (2, 'Ad Copywriting', 2, '2024-03-15', 20);

INSERT INTO project_assignments (project_id, employee_id, role_description, hours_allocated) VALUES (1, 1, 'Project Lead', 160);
INSERT INTO project_assignments (project_id, employee_id, role_description, hours_allocated) VALUES (1, 3, 'Backend Dev', 120);
INSERT INTO project_assignments (project_id, employee_id, role_description, hours_allocated) VALUES (2, 2, 'Coordinator', 100);

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(100);
ALTER TABLE employees ADD COLUMN active_status BOOLEAN DEFAULT TRUE;
ALTER TABLE projects ADD COLUMN progress_percentage INTEGER DEFAULT 0;
ALTER TABLE projects ADD COLUMN budget_limit NUMERIC(15, 2);
ALTER TABLE project_tasks ADD COLUMN priority_label VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN dependencies TEXT;
ALTER TABLE project_tasks ADD COLUMN is_completed BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE departments ADD COLUMN parent_dept_id INTEGER;
ALTER TABLE audit_logs ADD COLUMN severity_level INTEGER;
ALTER TABLE audit_logs ADD COLUMN request_ip VARCHAR(45);
ALTER TABLE audit_logs ADD COLUMN user_agent TEXT;