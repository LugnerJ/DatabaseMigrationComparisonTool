DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS time_entries;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS service_app;
DROP USER IF EXISTS report_viewer;
CREATE USER service_app WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER report_viewer WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    office_location VARCHAR(255),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    hire_date DATE NOT NULL,
    department_id INTEGER REFERENCES departments(id),
    is_active BOOLEAN DEFAULT TRUE
);
CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    client_name VARCHAR(255),
    start_date DATE,
    end_date DATE,
    status VARCHAR(50) DEFAULT 'planned'
);
CREATE TABLE tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    title VARCHAR(255) NOT NULL,
    description TEXT,
    priority INTEGER DEFAULT 1,
    assigned_to INTEGER REFERENCES employees(id)
);
CREATE TABLE time_entries (
    id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(id),
    employee_id INTEGER REFERENCES employees(id),
    hours_worked NUMERIC(5, 2),
    entry_date DATE DEFAULT CURRENT_DATE
);
CREATE TABLE project_assignments (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    employee_id INTEGER REFERENCES employees(id),
    role VARCHAR(100),
    assigned_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO service_app;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO report_viewer;
INSERT INTO departments (name, office_location, budget) VALUES ('Engineering', 'Building A', 500000.00);
INSERT INTO departments (name, office_location, budget) VALUES ('HR', 'Building B', 100000.00);
INSERT INTO employees (first_name, last_name, email, hire_date, department_id) VALUES ('John', 'Doe', 'john.doe@example.com', '2020-01-10', 1);
INSERT INTO employees (first_name, last_name, email, hire_date, department_id) VALUES ('Jane', 'Smith', 'jane.smith@example.com', '2021-03-15', 1);
INSERT INTO projects (title, client_name, start_date, end_date, status) VALUES ('Database Migration', 'Global Corp', '2023-01-01', '2023-12-31', 'active');
INSERT INTO tasks (project_id, title, description, priority, assigned_to) VALUES (1, 'Schema Design', 'Define tables and relationships', 3, 1);
INSERT INTO tasks (project_id, title, description, priority, assigned_to) VALUES (1, 'User Management', 'Implement auth', 2, 2);
INSERT INTO time_entries (task_id, employee_id, hours_worked) VALUES (1, 1, 8.5);
INSERT INTO time_entries (task_id, employee_id, hours_worked) VALUES (2, 2, 7.0);
INSERT INTO project_assignments (project_id, employee_id, role) VALUES (1, 1, 'Lead Developer');
INSERT INTO project_assignments (project_id, employee_id, role) VALUES (1, 2, 'Backend Developer');
INSERT INTO departments (name, office_location, budget) VALUES ('Sales', 'Building C', 250000.00);
INSERT INTO departments (name, office_location, budget) VALUES ('Marketing', 'Building D', 150000.00);
INSERT INTO departments (name, office_location, budget) VALUES ('Logistics', 'Building E', 300000.00);
INSERT INTO projects (title, client_name, start_date, end_date, status) VALUES ('Marketing Campaign', 'Local Business', '2023-05-01', '2023-08-01', 'active');
INSERT INTO projects (title, client_name, start_date, end_date, status) VALUES ('Logistics Optimization', 'City Transit', '2023-06-01', '2024-06-01', 'active');
INSERT INTO tasks (project_id, title, description, priority, assigned_to) VALUES (2, 'Ad Copy', 'Write marketing copy', 1, 1);
INSERT INTO tasks (project_id, title, description, priority, assigned_to) VALUES (3, 'Fleet Routing', 'Optimize paths', 3, 2);
INSERT INTO time_entries (task_id, employee_id, hours_worked) VALUES (3, 1, 4.0);
INSERT INTO time_entries (task_id, employee_id, hours_worked) VALUES (4, 2, 10.0);
INSERT INTO employees (first_name, last_name, email, hire_date, department_id) VALUES ('Alice', 'Johnson', 'alice.j@example.com', '2022-05-20', 3);
INSERT INTO employees (first_name, last_name, email, hire_date, department_id) VALUES ('Bob', 'Brown', 'bob.b@example.com', '2022-06-10', 4);
INSERT INTO project_assignments (project_id, employee_id, role) VALUES (2, 1, 'Consultant');
INSERT INTO project_assignments (project_id, employee_id, role) VALUES (3, 2, 'Analyst');
INSERT INTO departments (name, office_location, budget) VALUES ('Finance', 'Building F', 400000.00);
INSERT INTO departments (name, office_location, budget) VALUES ('Legal', 'Building G', 200000.00);
INSERT INTO departments (name, office_location, budget) VALUES ('Support', 'Building H', 120000.00);
INSERT INTO employees (first_name, last_name, email, hire_date, department_id) VALUES ('Charlie', 'Davis', 'charlie.d@example.com', '2023-02-01', 5);
INSERT INTO employees (first_name, last_name, email, hire_date, department_id) VALUES ('Diana', 'Evans', 'diana.e@example.com', '2023-02-15', 6);
INSERT INTO employees (first_name, last_name, email, hire_date, department_id) VALUES ('Edward', 'Franklin', 'edward.f@example.com', '2023-03-01', 7);
INSERT INTO projects (title, client_name, start_date, end_date, status) VALUES ('Auditing', 'Bank of America', '2023-09-01', '2024-03-01', 'planned');
INSERT INTO projects (title, client_name, start_date, end_date, status) VALUES ('Compliance Check', 'Regulatory Board', '2023-10-01', '2024-01-01', 'active');
INSERT INTO tasks (project_id, title, description, priority, assigned_to) VALUES (4, 'Tax Report', 'Prepare filings', 3, 3);
INSERT INTO tasks (project_id, title, description, priority, assigned_to) VALUES (5, 'Code Review', 'Check for security', 2, 4);
INSERT INTO time_entries (task_id, employee_id, hours_worked) VALUES (5, 3, 6.0);
INSERT INTO time_entries (task_id, employee_id, hours_worked) VALUES (6, 4, 5.0);
INSERT INTO project_assignments (project_id, employee_id, role) VALUES (4, 3, 'Auditor');
INSERT INTO project_assignments (project_id, employee_id, role) VALUES (5, 4, 'Compliance Officer');
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN street_address VARCHAR(255);
ALTER TABLE employees ADD COLUMN city VARCHAR(100);
ALTER TABLE employees ADD COLUMN postal_code VARCHAR(20);
ALTER TABLE projects ADD COLUMN manager_id INTEGER;
ALTER TABLE projects ADD COLUMN budget_estimate NUMERIC(15, 2);
ALTER TABLE projects ADD COLUMN priority_level VARCHAR(20);
ALTER TABLE tasks ADD COLUMN due_date DATE;
ALTER TABLE tasks ADD COLUMN estimated_hours NUMERIC(5, 2);
ALTER TABLE tasks ADD COLUMN status VARCHAR(50);
ALTER TABLE time_entries ADD COLUMN description TEXT;
ALTER TABLE time_entries ADD COLUMN approved BOOLEAN DEFAULT FALSE;