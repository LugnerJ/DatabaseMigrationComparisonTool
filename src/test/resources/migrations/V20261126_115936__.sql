DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS audit_logs;
DROP USER IF EXISTS application_user;
DROP USER IF EXISTS reporting_user;
CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    location VARCHAR(255),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    department_id INTEGER REFERENCES departments(id),
    hire_date DATE DEFAULT CURRENT_DATE,
    salary NUMERIC(15, 2),
    is_active BOOLEAN DEFAULT TRUE,
    job_title VARCHAR(100)
);
CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    budget NUMERIC(15, 2),
    manager_id INTEGER REFERENCES employees(id)
);
CREATE TABLE project_members (
    project_id INTEGER REFERENCES projects(id),
    employee_id INTEGER REFERENCES employees(id),
    role VARCHAR(100),
    assigned_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (project_id, employee_id)
);
CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    title VARCHAR(255) NOT NULL,
    priority INTEGER DEFAULT 1,
    status VARCHAR(50) DEFAULT 'todo',
    deadline TIMESTAMP WITH TIME ZONE,
    estimated_hours INTEGER
);
CREATE TABLE audit_logs (
    id SERIAL PRIMARY KEY,
    action_type VARCHAR(50),
    table_name VARCHAR(100),
    record_id INTEGER,
    performed_by VARCHAR(100),
    executed_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE USER application_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER reporting_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE, DELETE ON departments TO application_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO application_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO application_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_members TO application_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO application_user;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO reporting_user;
INSERT INTO departments (name, location) VALUES ('Engineering', 'Building A');
INSERT INTO departments (name, location) VALUES ('Human Resources', 'Building B');
INSERT INTO employees (first_name, last_name, email, department_id, salary, job_title) 
VALUES ('John', 'Doe', 'john.doe@example.com', 1, 95000.00, 'Senior Developer');
INSERT INTO employees (first_name, last_name, email, department_id, salary, job_title) 
VALUES ('Jane', 'Smith', 'jane.smith@example.com', 2, 85000.00, 'HR Manager');
INSERT INTO projects (title, description, budget, manager_id) 
VALUES ('Cloud Migration', 'Migrating legacy systems to AWS', 50000.00, 1);
INSERT INTO project_tasks (project_id, title, priority, status, estimated_hours) 
VALUES (1, 'Initial Analysis', 3, 'in-progress', 40);
INSERT INTO project_tasks (project_id, title, priority, status, estimated_hours) 
VALUES (1, 'Database Schema Redesign', 5, 'todo', 120);
INSERT INTO audit_logs (action_type, table_name, record_id, performed_by) 
VALUES ('INSERT', 'departments', 1, 'admin');
INSERT INTO audit_logs (action_type, table_name, record_id, performed_by) 
VALUES ('INSERT', 'departments', 2, 'admin');
INSERT INTO audit_logs (action_type, table_name, record_id, performed_by) 
VALUES ('INSERT', 'employees', 1, 'admin');
INSERT INTO audit_logs (action_type, table_name, record_id, performed_by) 
VALUES ('INSERT', 'employees', 2, 'admin');
INSERT INTO audit_logs (action_type, table_name, record_id, performed_by) 
VALUES ('INSERT', 'projects', 1, 'admin');
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN address TEXT;
ALTER TABLE projects ADD COLUMN status VARCHAR(50) DEFAULT 'planned';
ALTER TABLE departments ADD COLUMN budget_limit NUMERIC(15, 2);
ALTER TABLE project_tasks ADD COLUMN description TEXT;
INSERT INTO audit_logs (action_type, table_name, record_id, performed_by) 
VALUES ('UPDATE', 'employees', 1, 'admin');
INSERT INTO audit_logs (action_type, table_name, record_id, performed_by) 
VALUES ('UPDATE', 'employees', 2, 'admin');
INSERT INTO audit_logs (action_type, table_name, record_id, performed_by) 
VALUES ('UPDATE', 'projects', 1, 'admin');
INSERT INTO audit_logs (action_type, table_name, record_id, performed_by) 
VALUES ('UPDATE', 'departments', 1, 'admin');
INSERT INTO audit_logs (action_type, table_name, record_id, performed_by) 
VALUES ('UPDATE', 'project_tasks', 1, 'admin');
INSERT INTO audit_logs (action_type, table_name, record_id, performed_by) 
VALUES ('UPDATE', 'project_tasks', 2, 'admin');
INSERT INTO audit_logs (action_type, table_name, record_id, performed_by) 
VALUES ('INSERT', 'audit_logs', 1, 'system');
INSERT INTO audit_logs (action_type, table_name, record_id, performed_by) 
VALUES ('INSERT', 'audit_logs', 2, 'system');
INSERT INTO audit_logs (action_type, table_name, record_id, performed_by) 
VALUES ('INSERT', 'audit_logs', 3, 'system');
INSERT INTO audit_logs (action_type, table_name, record_id, performed_by) 
VALUES ('INSERT', 'audit_logs', 4, 'system');
INSERT INTO audit_logs (action_type, table_name, record_id, performed_by) 
VALUES ('INSERT', 'audit_logs', 5, 'system');
INSERT INTO audit_logs (action_type, table_name, record_id, performed_by) 
VALUES ('INSERT', 'audit_logs', 6, 'system');
INSERT INTO audit_logs (action_type, table_name, record_id, performed_by) 
VALUES ('INSERT', 'audit_logs', 7, 'system');
INSERT INTO audit_logs (action_type, table_name, record_id, performed_by) 
VALUES ('INSERT', 'audit_logs', 8, 'system');
INSERT INTO audit_logs (action_type, table_name, record_id, performed_by) 
VALUES ('INSERT', 'audit_logs', 9, 'system');
INSERT INTO audit_logs (action_type, table_name, record_id, performed_by) 
VALUES ('INSERT', 'audit_logs', 10, 'system');
INSERT INTO audit_logs (action_type, table_name, record_id, performed_by) 
VALUES ('INSERT', 'audit_logs', 11, 'system');
INSERT INTO audit_logs (action_type, table_name, record_id, performed_by) 
VALUES ('INSERT', 'audit_logs', 12, 'system');
INSERT INTO audit_logs (action_type, table_name, record_id, performed_by) 
VALUES ('INSERT', 'audit_logs', 13, 'system');
INSERT INTO audit_logs (action_type, table_name, record_id, performed_by) 
VALUES ('INSERT', 'audit_logs', 14, 'system');
INSERT INTO audit_logs (action_type, table_name, record_id, performed_by) 
VALUES ('INSERT', 'audit_logs', 15, 'system');
INSERT INTO audit_logs (action_type, table_name, record_id, performed_by) 
VALUES ('INSERT', 'audit_logs', 16, 'system');
INSERT INTO audit_logs (action_type, table_name, record_id, performed_by) 
VALUES ('INSERT', 'audit_logs', 17, 'system');
INSERT INTO audit_logs (action_type, table_name, record_id, performed_by) 
VALUES ('INSERT', 'audit_logs', 18, 'system');
INSERT INTO audit_logs (action_type, table_name, record_id, performed_by) 
VALUES ('INSERT', 'audit_logs', 19, 'system');
INSERT INTO audit_logs (action_type, table_name, record_id, performed_by) 
VALUES ('INSERT', 'audit_logs', 20, 'system');