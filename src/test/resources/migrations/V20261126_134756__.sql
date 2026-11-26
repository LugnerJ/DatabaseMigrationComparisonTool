DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS audit_logs;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS developer_user;
CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    location VARCHAR(255),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    department_id INTEGER REFERENCES departments(id),
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    hire_date DATE,
    salary INTEGER,
    active BOOLEAN DEFAULT TRUE,
    job_title VARCHAR(100),
    phone_number VARCHAR(20)
);
CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    status VARCHAR(50),
    lead_employee_id INTEGER REFERENCES employees(id),
    priority INTEGER,
    is_public BOOLEAN DEFAULT FALSE
);
CREATE TABLE tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    title VARCHAR(255) NOT NULL,
    description TEXT,
    assigned_to INTEGER REFERENCES employees(id),
    due_date TIMESTAMP,
    status VARCHAR(50),
    complexity INTEGER,
    estimated_hours INTEGER
);
CREATE TABLE task_comments (
    id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(id),
    employee_id INTEGER REFERENCES employees(id),
    comment_text TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_assignments (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    employee_id INTEGER REFERENCES employees(id),
    role VARCHAR(100),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE audit_logs (
    id SERIAL PRIMARY KEY,
    action_type VARCHAR(50),
    table_name VARCHAR(100),
    record_id INTEGER,
    performed_by VARCHAR(100),
    performed_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    details TEXT
);
CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER developer_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE ON ALL TABLES IN SCHEMA public TO project_manager;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO developer_user;
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(20);
ALTER TABLE departments ADD COLUMN region VARCHAR(50);
ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE projects ADD COLUMN budget_allocated NUMERIC(12, 2);
ALTER TABLE projects ADD COLUMN currency_type VARCHAR(10);
ALTER TABLE tasks ADD COLUMN blocker_task_id INTEGER;
ALTER TABLE tasks ADD COLUMN verification_required BOOLEAN;
ALTER TABLE task_comments ADD COLUMN is_flagged BOOLEAN;
ALTER TABLE task_comments ADD COLUMN importance_level INTEGER;
ALTER TABLE project_assignments ADD COLUMN efficiency_rating INTEGER;
ALTER TABLE project_assignments ADD COLUMN remote_access BOOLEAN;
ALTER TABLE audit_logs ADD COLUMN ip_address VARCHAR(45);
ALTER TABLE audit_logs ADD COLUMN request_id UUID;
INSERT INTO departments (name, location, budget, internal_code, region) VALUES ('IT', 'New York', 500000, 'IT01', 'North');
INSERT INTO departments (name, location, budget, internal_code, region) VALUES ('HR', 'London', 200000, 'HR01', 'Europe');
INSERT INTO employees (department_id, first_name, last_name, email, hire_date, salary, job_title) VALUES (1, 'Alice', 'Smith', 'alice@company.com', '2020-01-01', 90000, 'Senior Dev');
INSERT INTO employees (department_id, first_name, last_name, email, hire_date, salary, job_title) VALUES (1, 'Bob', 'Jones', 'bob@company.com', '2021-05-15', 75000, 'Junior Dev');
INSERT INTO projects (name, description, status, priority, budget_allocated) VALUES ('Web Portal', 'Internal company portal', 'active', 1, 50000);
INSERT INTO tasks (project_id, title, status, complexity) VALUES (1, 'Database Schema Design', 'in_progress', 5);
INSERT INTO task_comments (task_id, employee_id, comment_text, is_flagged) VALUES (1, 1, 'Initial design complete', FALSE);
INSERT INTO project_assignments (project_id, employee_id, role) VALUES (1, 1, 'Lead Architect');
INSERT INTO audit_logs (action_type, table_name, record_id, performed_by) VALUES ('INSERT', 'projects', 1, 'system_admin');
INSERT INTO audit_logs (action_type, table_name, record_id, performed_by) VALUES ('INSERT', 'tasks', 1, 'system_admin');
INSERT INTO audit_logs (action_type, table_name, record_id, performed_by) VALUES ('INSERT', 'employees', 1, 'system_admin');
INSERT INTO audit_logs (action_type, table_name, record_id, performed_by) VALUES ('INSERT', 'departments', 1, 'system_admin');
INSERT INTO audit_logs (action_type, table_name, record_id, performed_by) VALUES ('INSERT', 'departments', 2, 'system_admin');
INSERT INTO audit_logs (action_type, table_name, record_id, performed_by) VALUES ('UPDATE', 'projects', 1, 'system_admin');
INSERT INTO audit_logs (action_type, table_name, record_id, performed_by) VALUES ('UPDATE', 'tasks', 1, 'system_admin');
INSERT INTO audit_logs (action_type, table_name, record_id, performed_by) VALUES ('UPDATE', 'employees', 1, 'system_admin');
INSERT INTO audit_logs (action_type, table_name, record_id, performed_by) VALUES ('UPDATE', 'departments', 1, 'system_admin');
INSERT INTO audit_logs (action_type, table_name, record_id, performed_by) VALUES ('UPDATE', 'departments', 2, 'system_admin');
INSERT INTO audit_logs (action_type, table_name, record_id, performed_by) VALUES ('DELETE', 'projects', 1, 'system_admin');
INSERT INTO audit_logs (action_type, table_name, record_id, performed_by) VALUES ('DELETE', 'tasks', 1, 'system_admin');
INSERT INTO audit_logs (action_type, table_name, record_id, performed_by) VALUES ('DELETE', 'employees', 1, 'system_admin');
INSERT INTO audit_logs (action_type, table_name, record_id, performed_by) VALUES ('DELETE', 'departments', 1, 'system_admin');
INSERT INTO audit_logs (action_type, table_name, record_id, performed_by) VALUES ('DELETE', 'departments', 2, 'system_admin')