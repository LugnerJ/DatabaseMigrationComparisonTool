DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS audit_logs;
DROP USER IF EXISTS application_user;
CREATE USER application_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    location VARCHAR(255),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    department_id INTEGER REFERENCES departments(department_id),
    salary INTEGER,
    hire_date DATE,
    is_active BOOLEAN DEFAULT TRUE
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    title VARCHAR(500) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    status VARCHAR(50) DEFAULT 'planned',
    manager_id INTEGER REFERENCES employees(employee_id)
);
CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    role VARCHAR(100),
    joined_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title VARCHAR(255) NOT NULL,
    priority INTEGER DEFAULT 1,
    assigned_to INTEGER REFERENCES employees(employee_id),
    deadline DATE,
    completed BOOLEAN DEFAULT FALSE
);
CREATE TABLE audit_logs (
    log_id SERIAL PRIMARY KEY,
    action_type VARCHAR(50),
    table_name VARCHAR(100),
    record_id INTEGER,
    performed_by VARCHAR(100),
    executed_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    details TEXT
);
GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO application_user;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO application_user;
INSERT INTO departments (name, location, budget) VALUES ('Engineering', 'Building A', 500000.00);
INSERT INTO departments (name, location, budget) VALUES ('Human Resources', 'Building B', 150000.00);
INSERT INTO departments (name, location, budget) VALUES ('Marketing', 'Building C', 300000.00);
INSERT INTO employees (first_name, last_name, email, department_id, salary, hire_date) VALUES ('Alice', 'Smith', 'alice@company.com', 1, 95000, '2020-01-15');
INSERT INTO employees (first_name, last_name, email, department_id, salary, hire_date) VALUES ('Bob', 'Jones', 'bob@company.com', 1, 85000, '2021-03-22');
INSERT INTO employees (first_name, last_name, email, department_id, salary, hire_date) VALUES ('Charlie', 'Brown', 'charlie@company.com', 2, 70000, '2019-11-01');
INSERT INTO projects (title, description, start_date, manager_id) VALUES ('Cloud Migration', 'Move servers to cloud', '2023-01-01', 1);
INSERT INTO projects (title, description, start_date, manager_id) VALUES ('Internal Portal', 'Update intranet', '2023-06-01', 2);
INSERT INTO project_tasks (project_id, title, priority, assigned_to, deadline) VALUES (1, 'Initial Setup', 1, 1, '2023-02-01');
INSERT INTO project_tasks (project_id, title, priority, assigned_to, deadline) VALUES (1, 'Database Migration', 2, 2, '2023-03-01');
INSERT INTO project_tasks (project_id, title, priority, assigned_to, deadline) VALUES (2, 'Design Phase', 3, 3, '2023-07-01');
INSERT INTO audit_logs (action_type, table_name, record_id, performed_by, details) VALUES ('INSERT', 'employees', 1, 'admin', 'Created employee Alice');
INSERT INTO audit_logs (action_type, table_name, record_id, performed_by, details) VALUES ('INSERT', 'projects', 1, 'admin', 'Created Cloud Migration project');
INSERT INTO audit_logs (action_type, table_name, record_id, performed_by, details) VALUES ('INSERT', 'project_tasks', 1, 'admin', 'Assigned task to Alice');
ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN priority_level INTEGER;
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE audit_logs ADD COLUMN severity_level VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE employees ALTER COLUMN salary SET DEFAULT 0;
ALTER TABLE projects ALTER COLUMN status SET DEFAULT 'not_started';
ALTER TABLE departments ALTER COLUMN name SET NOT NULL;
ALTER TABLE project_members ALTER COLUMN joined_at SET DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE audit_logs ALTER COLUMN performed_by SET DEFAULT 'system';
ALTER TABLE employees RENAME COLUMN salary TO annual_salary;
ALTER TABLE projects RENAME COLUMN title TO project_name;
ALTER TABLE departments RENAME COLUMN name TO dept_name;
ALTER TABLE project_tasks RENAME COLUMN title TO task_name;
ALTER TABLE audit_logs RENAME COLUMN action_type TO event_type;
ALTER TABLE employees ALTER COLUMN annual_salary TYPE NUMERIC(15, 2);
ALTER TABLE project_tasks ALTER COLUMN estimated_hours TYPE NUMERIC(10, 2);
ALTER TABLE projects ALTER COLUMN priority_level SET DEFAULT 0;
ALTER TABLE departments ALTER COLUMN dept_name TYPE VARCHAR(300);
ALTER TABLE audit_logs ALTER COLUMN details TYPE VARCHAR(1000);
ALTER TABLE project_members ADD COLUMN is_lead BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN office_address TEXT;
ALTER TABLE projects ADD COLUMN budget_estimate NUMERIC(15, 2);
ALTER TABLE departments ADD COLUMN head_employee_id INTEGER REFERENCES employees(employee_id);
ALTER TABLE audit_logs ADD COLUMN client_ip VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN category VARCHAR(50);
ALTER TABLE employees ADD COLUMN employment_type VARCHAR(50);
ALTER TABLE projects ADD COLUMN region VARCHAR(100);
ALTER TABLE departments ADD COLUMN sector VARCHAR(100);
ALTER TABLE audit_logs ADD COLUMN session_id VARCHAR(100);