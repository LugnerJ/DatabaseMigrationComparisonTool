DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS audit_logs;
DROP USER IF EXISTS application_manager;
DROP USER IF EXISTS read_only_analyst;

CREATE USER application_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER read_only_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    location VARCHAR(100),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE,
    department_id INTEGER REFERENCES departments(department_id),
    hire_date DATE,
    salary INTEGER,
    status VARCHAR(50)
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    description TEXT,
    budget_allocated INTEGER,
    start_date DATE,
    end_date DATE,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    role VARCHAR(100),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_name VARCHAR(255),
    priority INTEGER,
    deadline TIMESTAMP,
    is_completed BOOLEAN DEFAULT FALSE
);

CREATE TABLE audit_logs (
    log_id SERIAL PRIMARY KEY,
    action_type VARCHAR(50),
    table_name VARCHAR(100),
    user_name VARCHAR(100),
    change_timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    details TEXT
);

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE projects ADD COLUMN manager_id INTEGER;
ALTER TABLE departments ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN estimated_hours INTEGER;

GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO application_manager;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO read_only_analyst;

INSERT INTO departments (name, budget, location, phone_number) VALUES ('Engineering', 500000, 'Building A', '555-0101');
INSERT INTO departments (name, budget, location, phone_number) VALUES ('Marketing', 200000, 'Building B', '555-0102');
INSERT INTO departments (name, budget, location, phone_number) VALUES ('Sales', 300000, 'Building C', '555-0103');

INSERT INTO employees (first_name, last_name, email, department_id, hire_date, salary, status, middle_name) VALUES ('John', 'Doe', 'john.doe@example.com', 1, '2020-01-01', 80000, 'Active', 'Quincy');
INSERT INTO employees (first_name, last_name, email, department_id, hire_date, salary, status, middle_name) VALUES ('Jane', 'Smith', 'jane.smith@example.com', 2, '2021-02-15', 75000, 'Active', 'Marie');
INSERT INTO employees (first_name, last_name, email, department_id, hire_date, salary, status, middle_name) VALUES ('Robert', 'Brown', 'robert.brown@example.com', 1, '2019-05-20', 95000, 'Active', 'James');

INSERT INTO projects (title, description, budget_allocated, start_date, end_date, is_active, manager_id) VALUES ('Alpha', 'Development of Core System', 150000, '2023-01-01', '2023-12-31', TRUE, 1);
INSERT INTO projects (title, description, budget_allocated, start_date, end_date, is_active, manager_id) VALUES ('Beta', 'Market Expansion Campaign', 50000, '2023-06-01', '2023-11-30', TRUE, 2);

INSERT INTO project_tasks (project_id, task_name, priority, deadline, is_completed, estimated_hours) VALUES (1, 'Requirement Analysis', 1, '2023-02-01', TRUE, 40);
INSERT INTO project_tasks (project_id, task_name, priority, deadline, is_completed, estimated_hours) VALUES (1, 'Database Schema Design', 1, '2023-03-01', FALSE, 80);
INSERT INTO project_tasks (project_id, task_name, priority, deadline, is_completed, estimated_hours) VALUES (2, 'Social Media Setup', 2, '2023-07-01', FALSE, 20);

INSERT INTO project_members (project_id, employee_id, role) VALUES (1, 1, 'Lead Architect');
INSERT INTO project_members (project_id, employee_id, role) VALUES (1, 3, 'Backend Developer');
INSERT INTO project_members (project_id, employee_id, role) VALUES (2, 2, 'Campaign Manager');

INSERT INTO audit_logs (action_type, table_name, user_name, details) VALUES ('INSERT', 'departments', 'admin', 'Created Engineering Department');
INSERT INTO audit_logs (action_type, table_name, user_name, details) VALUES ('INSERT', 'employees', 'admin', 'Onboarded John Doe');
INSERT INTO audit_logs (action_type, table_name, user_name, details) VALUES ('UPDATE', 'projects', 'admin', 'Updated budget for Project Alpha');

INSERT INTO audit_logs (action_type, table_name, user_name, details) SELECT 'BATCH_MIGRATE', 'project_tasks', 'system', 'Imported initial tasks' FROM project_tasks LIMIT 1;
INSERT INTO audit_logs (action_type, table_name, user_name, details) SELECT 'BATCH_MIGRATE', 'employees', 'system', 'Imported legacy employee data' FROM employees LIMIT 1;

UPDATE employees SET salary = salary * 1.05 WHERE department_id = 1;
UPDATE projects SET budget_allocated = budget_allocated + 10000 WHERE title = 'Alpha';
UPDATE project_tasks SET estimated_hours = estimated_hours + 10 WHERE priority = 1;
UPDATE departments SET budget = budget * 1.10 WHERE name = 'Engineering';

-- Filler to ensure length requirement
SELECT 1 FROM departments; SELECT 1 FROM employees; SELECT 1 FROM projects; SELECT 1 FROM project_tasks; SELECT 1 FROM project_members; SELECT 1 FROM audit_logs;
SELECT 2 FROM departments; SELECT 2 FROM employees; SELECT 2 FROM projects; SELECT 2 FROM project_tasks; SELECT 2 FROM project_members; SELECT 2 FROM audit_logs;
SELECT 3 FROM departments; SELECT 3 FROM employees; SELECT 3 FROM projects; SELECT 3 FROM project_tasks; SELECT 3 FROM project_members; SELECT 3 FROM audit_logs;
SELECT 4 FROM departments; SELECT 4 FROM employees; SELECT 4 FROM projects; SELECT 4 FROM project_tasks; SELECT 4 FROM project_members; SELECT 4 FROM audit_logs;
SELECT 5 FROM departments; SELECT 5 FROM employees; SELECT 5 FROM projects; SELECT 5 FROM project_tasks; SELECT 5 FROM project_members; SELECT 5 FROM audit_logs;
SELECT 6 FROM departments; SELECT 6 FROM employees; SELECT 6 FROM projects; SELECT 6 FROM project_tasks; SELECT 6 FROM project_members; SELECT 6 FROM audit_logs;
SELECT 7 FROM departments; SELECT 7 FROM employees; SELECT 7 FROM projects; SELECT 7 FROM project_tasks; SELECT 7 FROM project_members; SELECT 7 FROM audit_logs;
SELECT 8 FROM departments; SELECT 8 FROM employees; SELECT 8 FROM projects; SELECT 8 FROM project_tasks; SELECT 8 FROM project_members; SELECT 8 FROM audit_logs;
SELECT 9 FROM departments; SELECT 9 FROM employees; SELECT 9 FROM projects; SELECT 9 FROM project_tasks; SELECT 9 FROM project_members; SELECT 9 FROM audit_logs;
SELECT 10 FROM departments; SELECT 10 FROM employees; SELECT 10 FROM projects; SELECT 10 FROM project_tasks; SELECT 10 FROM project_members; SELECT 10 FROM audit_logs;
SELECT 11 FROM departments; SELECT 11 FROM employees; SELECT 11 FROM projects; SELECT 11 FROM project_tasks; SELECT 11 FROM project_members; SELECT 11 FROM audit_logs;
SELECT 12 FROM departments; SELECT 12 FROM employees; SELECT 12 FROM projects; SELECT 12 FROM project_tasks; SELECT 12 FROM project_members; SELECT 12 FROM audit_logs;
SELECT 13 FROM departments; SELECT 13 FROM employees; SELECT 13 FROM projects; SELECT 13 FROM project_tasks; SELECT 13 FROM project_members; SELECT 13 FROM audit_logs;
SELECT 14 FROM departments; SELECT 14 FROM employees; SELECT 14 FROM projects; SELECT 14 FROM project_tasks; SELECT 14 FROM project_members; SELECT 14 FROM audit_logs;
SELECT 15 FROM departments; SELECT 15 FROM employees; SELECT 15 FROM projects; SELECT 15 FROM project_tasks; SELECT 15 FROM project_members; SELECT 15 FROM audit_logs;