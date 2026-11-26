DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employee_logs;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS migration_admin;
DROP USER IF EXISTS report_viewer;
CREATE USER migration_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER report_viewer WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    code VARCHAR(10) UNIQUE NOT NULL,
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    department_id INTEGER REFERENCES departments(id),
    hire_date DATE NOT NULL,
    is_active BOOLEAN DEFAULT TRUE,
    salary INTEGER,
    job_title VARCHAR(100)
);
CREATE TABLE employee_logs (
    log_id SERIAL PRIMARY KEY,
    employee_id INTEGER REFERENCES employees(id),
    activity_type VARCHAR(50),
    occurred_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    details TEXT
);
CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    priority INTEGER DEFAULT 1,
    status VARCHAR(50) DEFAULT 'planned'
);
CREATE TABLE project_members (
    project_id INTEGER REFERENCES projects(id),
    employee_id INTEGER REFERENCES employees(id),
    role VARCHAR(50),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (project_id, employee_id)
);
CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    title VARCHAR(255) NOT NULL,
    description TEXT,
    due_date DATE,
    completed BOOLEAN DEFAULT FALSE,
    assigned_to INTEGER REFERENCES employees(id)
);
INSERT INTO departments (name, code, budget) VALUES ('Engineering', 'ENG', 500000.00);
INSERT INTO departments (name, code, budget) VALUES ('Human Resources', 'HR', 150000.00);
INSERT INTO employees (first_name, last_name, email, department_id, hire_date, salary, job_title) VALUES ('Alice', 'Smith', 'alice@company.com', 1, '2020-01-15', 95000, 'Lead Dev');
INSERT INTO employees (first_name, last_name, email, department_id, hire_date, salary, job_title) VALUES ('Bob', 'Jones', 'bob@company.com', 1, '2021-03-22', 80000, 'Developer');
INSERT INTO projects (title, start_date, end_date, priority) VALUES ('Cloud Migration', '2023-06-01', '2024-06-01', 5);
INSERT INTO project_tasks (project_id, title, description, due_date, assigned_to) VALUES (1, 'Initial Analysis', 'Review current infrastructure', '2023-07-01', 1);
INSERT INTO employee_logs (employee_id, activity_type, details) VALUES (1, 'LOGIN', 'User logged into workstation');
INSERT INTO employee_logs (employee_id, activity_type, details) VALUES (2, 'LOGIN', 'User logged into workstation');
INSERT INTO employee_logs (employee_id, activity_type, details) VALUES (1, 'UPDATE', 'Updated project status');
INSERT INTO employee_logs (employee_id, activity_type, details) VALUES (2, 'TASK_COMPLETE', 'Finished initial task');
GRANT SELECT ON departments TO report_viewer;
GRANT SELECT ON employees TO report_viewer;
GRANT SELECT ON projects TO report_viewer;
GRANT SELECT ON project_tasks TO report_viewer;
GRANT SELECT, INSERT, UPDATE ON departments TO migration_admin;
GRANT SELECT, INSERT, UPDATE ON employees TO migration_admin;
GRANT SELECT, INSERT, UPDATE ON projects TO migration_admin;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO migration_admin;
GRANT SELECT, INSERT, UPDATE ON employee_logs TO migration_admin;
GRANT SELECT, INSERT, UPDATE ON project_members TO migration_admin;
ALTER TABLE employees ADD COLUMN middle_name VARCHAR(50);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(100);
ALTER TABLE employees ADD COLUMN office_location VARCHAR(100);
ALTER TABLE employees ADD COLUMN years_of_experience INTEGER;
ALTER TABLE employees ADD COLUMN secondary_email VARCHAR(255);
ALTER TABLE employees ADD COLUMN internal_phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN emergency_phone VARCHAR(20);
ALTER TABLE employees ADD COLUMN profile_summary TEXT;
ALTER TABLE projects ADD COLUMN sponsor_name VARCHAR(255);
ALTER TABLE projects ADD COLUMN documentation_link VARCHAR(500);
ALTER TABLE projects ADD COLUMN team_capacity INTEGER;
ALTER TABLE projects ADD COLUMN risk_level VARCHAR(20);
ALTER TABLE projects ADD COLUMN client_contact VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE project_tasks ADD COLUMN actual_hours INTEGER;
ALTER TABLE project_tasks ADD COLUMN dependencies VARCHAR(500);
ALTER TABLE project_tasks ADD COLUMN approval_required BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN priority_label VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN reviewer_id INTEGER;
ALTER TABLE employee_logs ADD COLUMN ip_address VARCHAR(45);
ALTER TABLE employee_logs ADD COLUMN session_id VARCHAR(100);
ALTER TABLE employee_logs ADD COLUMN browser_info VARCHAR(255);
ALTER TABLE employee_logs ADD COLUMN request_method VARCHAR(10);
ALTER TABLE employee_logs ADD COLUMN response_code INTEGER;
ALTER TABLE departments ADD COLUMN parent_department_id INTEGER;
ALTER TABLE departments ADD COLUMN region VARCHAR(100);
ALTER TABLE departments ADD COLUMN division VARCHAR(100);
ALTER TABLE departments ADD COLUMN accounting_code VARCHAR(50);
ALTER TABLE departments ADD COLUMN is_active BOOLEAN;