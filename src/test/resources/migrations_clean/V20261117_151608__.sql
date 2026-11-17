DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS app_user_read;
DROP USER IF EXISTS app_user_write;

CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    hire_date DATE DEFAULT CURRENT_DATE,
    salary INTEGER,
    active BOOLEAN DEFAULT TRUE,
    job_title VARCHAR(100)
);

CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    name VARCHAR(100) UNIQUE NOT NULL,
    budget INTEGER,
    location VARCHAR(100),
    manager_id INTEGER
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    name VARCHAR(200) NOT NULL,
    start_date DATE,
    end_date DATE,
    department_id INTEGER REFERENCES departments(department_id),
    status VARCHAR(50),
    priority INTEGER,
    budget_allocated INTEGER,
    description TEXT
);

CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    role VARCHAR(50),
    joined_date DATE DEFAULT CURRENT_DATE,
    is_lead BOOLEAN DEFAULT FALSE
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title VARCHAR(255) NOT NULL,
    description TEXT,
    assigned_to INTEGER REFERENCES employees(employee_id),
    due_date DATE,
    completed BOOLEAN DEFAULT FALSE,
    estimated_hours INTEGER,
    actual_hours INTEGER,
    priority_level INTEGER,
    dependency_task_id INTEGER
);

CREATE USER app_user_read WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_user_write WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT ON ALL TABLES IN SCHEMA public TO app_user_read;
GRANT SELECT, INSERT, UPDATE ON ALL TABLES IN SCHEMA public TO app_user_write;

INSERT INTO employees (first_name, last_name, email, salary, job_title) VALUES 
('Alice', 'Smith', 'alice.smith@corp.com', 85000, 'Developer'),
('Bob', 'Jones', 'bob.jones@corp.com', 92000, 'Architect'),
('Charlie', 'Brown', 'charlie.brown@corp.com', 75000, 'Designer'),
('David', 'Miller', 'david.miller@corp.com', 98000, 'Manager'),
('Eve', 'Davis', 'eve.davis@corp.com', 88000, 'Analyst');

INSERT INTO departments (name, budget, location, manager_id) VALUES 
('Engineering', 500000, 'Building A', 4),
('Design', 200000, 'Building B', 3),
('Analytics', 300000, 'Building C', 5);

INSERT INTO projects (name, department_id, status, priority, budget_allocated) VALUES 
('Cloud Migration', 1, 'In Progress', 1, 150000),
('UI Overhaul', 2, 'Planning', 2, 80000),
('Data Warehouse', 3, 'Active', 1, 200000);

INSERT INTO project_members (project_id, employee_id, role, is_lead) VALUES 
(1, 1, 'Backend Dev', TRUE),
(1, 2, 'Systems Architect', FALSE),
(2, 3, 'Lead Designer', TRUE),
(3, 5, 'Data Lead', TRUE);

INSERT INTO project_tasks (project_id, title, assigned_to, due_date, estimated_hours, priority_level) VALUES 
(1, 'Database Schema Design', 1, '2024-12-01', 40, 1),
(1, 'Kubernetes Setup', 2, '2024-12-15', 60, 2),
(2, 'Wireframe Creation', 3, '2024-11-20', 20, 1),
(3, 'ETL Pipeline Dev', 5, '2024-12-10', 80, 1),
(1, 'API Documentation', 1, '2024-12-20', 15, 3),
(3, 'Dashboard Reporting', 5, '2024-12-25', 50, 2);

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(200);
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(20);
ALTER TABLE projects ADD COLUMN version_number INTEGER DEFAULT 1;
ALTER TABLE projects ADD COLUMN visibility_level VARCHAR(20);
ALTER TABLE projects ADD COLUMN owner_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN approval_date DATE;
ALTER TABLE project_tasks ADD COLUMN reviewer_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN is_flagged BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN tags TEXT;
ALTER TABLE project_tasks ADD COLUMN audit_log TEXT;
ALTER TABLE project_tasks ADD COLUMN complexity_score INTEGER;
ALTER TABLE project_tasks ADD COLUMN resolution_notes TEXT;
ALTER TABLE project_tasks ADD COLUMN milestone_name VARCHAR(100);