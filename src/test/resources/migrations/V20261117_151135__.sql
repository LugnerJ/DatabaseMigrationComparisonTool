DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS service_user;
DROP USER IF EXISTS auditor_user;

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2) DEFAULT 0.00,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    location_code VARCHAR(10)
);

CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    salary INTEGER DEFAULT 0,
    hire_date DATE DEFAULT CURRENT_DATE,
    department_id INTEGER REFERENCES departments(id)
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    priority SMALLINT DEFAULT 1,
    budget_allocated NUMERIC(15, 2),
    manager_id INTEGER REFERENCES employees(id)
);

CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER NOT NULL REFERENCES projects(id),
    task_name VARCHAR(255) NOT NULL,
    status VARCHAR(50) DEFAULT 'pending',
    due_date TIMESTAMP WITH TIME ZONE,
    estimated_hours INTEGER
);

CREATE TABLE project_members (
    project_id INTEGER NOT NULL REFERENCES projects(id),
    employee_id INTEGER NOT NULL REFERENCES employees(id),
    role_name VARCHAR(100),
    joined_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (project_id, employee_id)
);

CREATE USER service_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER auditor_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO service_user;
GRANT SELECT, INSERT, UPDATE ON employees TO service_user;
GRANT SELECT, INSERT, UPDATE ON projects TO service_user;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO service_user;
GRANT SELECT, INSERT, UPDATE ON project_members TO service_user;

GRANT SELECT ON departments TO auditor_user;
GRANT SELECT ON employees TO auditor_user;
GRANT SELECT ON projects TO auditor_user;
GRANT SELECT ON project_tasks TO auditor_user;
GRANT SELECT ON project_members TO auditor_user;

INSERT INTO departments (name, budget, location_code) VALUES ('Engineering', 500000.00, 'US-NY');
INSERT INTO departments (name, budget, location_code) VALUES ('Human Resources', 150000.00, 'US-CA');
INSERT INTO departments (name, budget, location_code) VALUES ('Marketing', 250000.00, 'UK-LDN');
INSERT INTO departments (name, budget, location_code) VALUES ('Sales', 300000.00, 'DE-BER');
INSERT INTO departments (name, budget, location_code) VALUES ('Finance', 200000.00, 'FR-PAR');

INSERT INTO employees (first_name, last_name, email, salary, department_id) VALUES ('John', 'Doe', 'john.doe@corp.com', 85000, 1);
INSERT INTO employees (first_name, last_name, email, salary, department_id) VALUES ('Jane', 'Smith', 'jane.smith@corp.com', 92000, 1);
INSERT INTO employees (first_name, last_name, email, salary, department_id) VALUES ('Alice', 'Brown', 'alice.brown@corp.com', 75000, 2);
INSERT INTO employees (first_name, last_name, email, salary, department_id) VALUES ('Bob', 'Wilson', 'bob.wilson@corp.com', 68000, 3);
INSERT INTO employees (first_name, last_name, email, salary, department_id) VALUES ('Charlie', 'Davis', 'charlie.davis@corp.com', 95000, 1);

INSERT INTO projects (title, description, start_date, budget_allocated, manager_id) VALUES ('Cloud Migration', 'Migrate on-prem to AWS', '2023-01-01', 100000.00, 1);
INSERT INTO projects (title, description, start_date, budget_allocated, manager_id) VALUES ('HR Portal', 'New employee onboarding system', '2023-03-15', 50000.00, 3);
INSERT INTO projects (title, description, start_date, budget_allocated, manager_id) VALUES ('Sales App', 'Mobile app for sales team', '2023-06-01', 75000.00, 4);

INSERT INTO project_tasks (project_id, task_name, status, estimated_hours) VALUES (1, 'Requirement Analysis', 'completed', 40);
INSERT INTO project_tasks (project_id, task_name, status, estimated_hours) VALUES (1, 'Infrastructure Setup', 'in-progress', 80);
INSERT INTO project_tasks (project_id, task_name, status, estimated_hours) VALUES (2, 'Database Design', 'pending', 60);
INSERT INTO project_tasks (project_id, task_name, status, estimated_hours) VALUES (3, 'UI Prototype', 'pending', 30);
INSERT INTO project_tasks (project_id, task_name, status, estimated_hours) VALUES (1, 'Data Migration', 'pending', 120);

INSERT INTO project_members (project_id, employee_id, role_name) VALUES (1, 1, 'Lead Architect');
INSERT INTO project_members (project_id, employee_id, role_name) VALUES (1, 2, 'Senior Developer');
INSERT INTO project_members (project_id, employee_id, role_name) VALUES (2, 3, 'HR Consultant');
INSERT INTO project_members (project_id, employee_id, role_name) VALUES (3, 4, 'Sales Liaison');
INSERT INTO project_members (project_id, employee_id, role_name) VALUES (1, 5, 'Security Specialist');

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(50);
ALTER TABLE employees ADD COLUMN personal_phone VARCHAR(20);
ALTER TABLE employees ADD COLUMN remote_work_eligibility BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN department_head_id INTEGER;
ALTER TABLE departments ADD COLUMN internal_mail_code VARCHAR(20);
ALTER TABLE projects ADD COLUMN is_confidential BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN risk_level VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN priority_level INTEGER;
ALTER TABLE project_tasks ADD COLUMN assigned_to_employee_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN completion_percentage NUMERIC(5, 2);