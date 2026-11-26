DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_logs;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS developer_role;
DROP ROLE IF EXISTS app_user_admin;
DROP ROLE IF EXISTS app_user_guest;

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    location VARCHAR(100),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    department_id INTEGER REFERENCES departments(id),
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    hire_date DATE,
    salary INTEGER,
    job_title VARCHAR(100)
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    priority INTEGER DEFAULT 1,
    description TEXT
);

CREATE TABLE tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    assigned_to INTEGER REFERENCES employees(id),
    title VARCHAR(255) NOT NULL,
    status VARCHAR(50),
    due_date TIMESTAMP,
    estimated_hours INTEGER,
    complexity_level INTEGER
);

CREATE TABLE task_logs (
    id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(id),
    log_entry TEXT,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    duration_spent INTEGER
);

CREATE TABLE project_assignments (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    employee_id INTEGER REFERENCES employees(id),
    role_name VARCHAR(100),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE ROLE manager_role;
CREATE ROLE developer_role;
CREATE USER app_user_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_user_guest WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO manager_role;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO developer_role;
GRANT manager_role TO app_user_admin;
GRANT developer_role TO app_user_guest;

INSERT INTO departments (name, budget, location) VALUES ('Engineering', 500000.00, 'Building A');
INSERT INTO departments (name, budget, location) VALUES ('Marketing', 200000.00, 'Building B');
INSERT INTO departments (name, budget, location) VALUES ('HR', 100000.00, 'Building C');
INSERT INTO departments (name, budget, location) VALUES ('Sales', 300000.00, 'Building D');
INSERT INTO departments (name, budget, location) VALUES ('Support', 150000.00, 'Building E');

INSERT INTO employees (department_id, first_name, last_name, email, job_title) VALUES (1, 'Alice', 'Smith', 'alice@company.com', 'Lead Dev');
INSERT INTO employees (department_id, first_name, last_name, email, job_title) VALUES (1, 'Bob', 'Jones', 'bob@company.com', 'Junior Dev');
INSERT INTO employees (department_id, first_name, last_name, email, job_title) VALUES (2, 'Charlie', 'Brown', 'charlie@company.com', 'Manager');
INSERT INTO employees (department_id, first_name, last_name, email, job_title) VALUES (3, 'Diana', 'Prince', 'diana@company.com', 'HR Lead');
INSERT INTO employees (department_id, first_name, last_name, email, job_title) VALUES (4, 'Edward', 'Norton', 'ed@company.com', 'Sales Rep');

INSERT INTO projects (name, priority, description) VALUES ('System Migration', 1, 'Cloud migration project');
INSERT INTO projects (name, priority, description) VALUES ('Mobile App', 2, 'New iOS and Android release');
INSERT INTO projects (name, priority, description) VALUES ('Data Analytics', 1, 'Big data processing');
INSERT INTO projects (name, priority, description) VALUES ('Website Redesign', 3, 'UI overhaul');
INSERT INTO projects (name, priority, description) VALUES ('Security Audit', 1, 'Full platform audit');

INSERT INTO tasks (project_id, assigned_to, title, status, estimated_hours) VALUES (1, 1, 'Database Schema', 'Done', 40);
INSERT INTO tasks (project_id, assigned_to, title, status, estimated_hours) VALUES (1, 2, 'API Endpoints', 'Progress', 80);
INSERT INTO tasks (project_id, assigned_to, title, status, estimated_hours) VALUES (2, 1, 'UI Components', 'Pending', 120);
INSERT INTO tasks (project_id, assigned_to, title, status, estimated_hours) VALUES (3, 2, 'Data Pipeline', 'Pending', 60);
INSERT INTO tasks (project_id, assigned_to, title, status, estimated_hours) VALUES (5, 1, 'Vulnerability Scan', 'Done', 20);

INSERT INTO task_logs (task_id, log_entry, duration_spent) VALUES (1, 'Completed initial setup', 8);
INSERT INTO task_logs (task_id, log_entry, duration_spent) VALUES (1, 'Integrated ORM', 12);
INSERT INTO task_logs (task_id, log_entry, duration_spent) VALUES (2, 'Drafting controller', 4);
INSERT INTO task_logs (task_id, log_entry, duration_spent) VALUES (5, 'Found zero issues', 2);
INSERT INTO task_logs (task_id, log_entry, duration_spent) VALUES (4, 'Setup Kafka topic', 10);

INSERT INTO project_assignments (project_id, employee_id, role_name) VALUES (1, 1, 'Architect');
INSERT INTO project_assignments (project_id, employee_id, role_name) VALUES (1, 2, 'Developer');
INSERT INTO project_assignments (project_id, employee_id, role_name) VALUES (2, 1, 'Lead Developer');
INSERT INTO project_assignments (project_id, employee_id, role_name) VALUES (3, 2, 'Data Engineer');
INSERT INTO project_assignments (project_id, employee_id, role_name) VALUES (5, 1, 'Security Specialist');

ALTER TABLE departments ADD COLUMN internal_code VARCHAR(20);
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN is_completed BOOLEAN DEFAULT FALSE;
ALTER TABLE tasks ADD COLUMN severity VARCHAR(20);
ALTER TABLE employees ADD COLUMN home_address TEXT;
ALTER TABLE departments ADD COLUMN manager_id INTEGER;
ALTER TABLE projects ADD COLUMN budget_estimate NUMERIC(15,2);
ALTER TABLE tasks ADD COLUMN last_modified TIMESTAMP DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE task_logs ADD COLUMN author_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN is_active BOOLEAN DEFAULT TRUE;