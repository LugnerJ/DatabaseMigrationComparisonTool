DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employee_logs;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS junior_developer;
CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    code VARCHAR(10) UNIQUE NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE
);
CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    salary NUMERIC(12, 2) DEFAULT 0,
    department_id INTEGER REFERENCES departments(id),
    hired_date DATE DEFAULT CURRENT_DATE
);
CREATE TABLE employee_logs (
    log_id SERIAL PRIMARY KEY,
    employee_id INTEGER REFERENCES employees(id),
    action_type VARCHAR(50),
    log_time TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    manager_id INTEGER REFERENCES employees(id)
);
CREATE TABLE project_members (
    project_id INTEGER REFERENCES projects(id),
    employee_id INTEGER REFERENCES employees(id),
    role VARCHAR(50),
    PRIMARY KEY (project_id, employee_id)
);
CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    task_name VARCHAR(255) NOT NULL,
    status VARCHAR(50) DEFAULT 'PENDING',
    priority INTEGER DEFAULT 1,
    description TEXT
);
CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER junior_developer WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE ON employees TO project_manager;
GRANT SELECT, INSERT, UPDATE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO project_manager;
GRANT SELECT ON departments TO junior_developer;
GRANT SELECT ON projects TO junior_developer;
GRANT SELECT, INSERT ON project_tasks TO junior_developer;
INSERT INTO departments (name, code) VALUES ('Engineering', 'ENG');
INSERT INTO departments (name, code) VALUES ('Human Resources', 'HR');
INSERT INTO departments (name, code) VALUES ('Marketing', 'MKT');
INSERT INTO departments (name, code) VALUES ('Finance', 'FIN');
INSERT INTO departments (name, code) VALUES ('Operations', 'OPS');
INSERT INTO employees (first_name, last_name, email, salary, department_id) VALUES ('Alice', 'Smith', 'alice@company.com', 85000, 1);
INSERT INTO employees (first_name, last_name, email, salary, department_id) VALUES ('Bob', 'Jones', 'bob@company.com', 75000, 1);
INSERT INTO employees (first_name, last_name, email, salary, department_id) VALUES ('Charlie', 'Brown', 'charlie@company.com', 65000, 2);
INSERT INTO employees (first_name, last_name, email, salary, department_id) VALUES ('David', 'Davis', 'david@company.com', 95000, 3);
INSERT INTO employees (first_name, last_name, email, salary, department_id) VALUES ('Eve', 'Evans', 'eve@company.com', 55000, 4);
INSERT INTO projects (title, budget, start_date, end_date, manager_id) VALUES ('Apollo', 500000, '2023-01-01', '2023-12-31', 1);
INSERT INTO projects (title, budget, start_date, end_date, manager_id) VALUES ('Zeus', 750000, '2023-06-01', '2024-06-01', 4);
INSERT INTO project_tasks (project_id, task_name, status, priority, description) VALUES (1, 'Database Schema', 'DONE', 1, 'Design the main tables');
INSERT INTO project_tasks (project_id, task_name, status, priority, description) VALUES (1, 'API Setup', 'IN_PROGRESS', 2, 'Setup REST endpoints');
INSERT INTO project_tasks (project_id, task_name, status, priority, description) VALUES (2, 'Branding', 'PENDING', 1, 'Create logo and style guide');
INSERT INTO project_tasks (project_id, task_name, status, priority, description) VALUES (2, 'Market Research', 'PENDING', 3, 'Survey the competitors');
ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN priority_level INTEGER;
ALTER TABLE projects ADD COLUMN category VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE project_tasks ADD COLUMN actual_hours INTEGER;
ALTER TABLE departments ADD COLUMN budget_limit NUMERIC(15,2);
ALTER TABLE departments ADD COLUMN office_location VARCHAR(100);
INSERT INTO employee_logs (employee_id, action_type) VALUES (1, 'HIRED');
INSERT INTO employee_logs (employee_id, action_type) VALUES (2, 'HIRED');
INSERT INTO employee_logs (employee_id, action_type) VALUES (3, 'PROMOTED');
INSERT INTO employee_logs (employee_id, action_type) VALUES (4, 'HIRED');
INSERT INTO employee_logs (employee_id, action_type) VALUES (5, 'HIRED');
INSERT INTO project_members (project_id, employee_id, role) VALUES (1, 1, 'Lead');
INSERT INTO project_members (project_id, employee_id, role) VALUES (1, 2, 'Developer');
INSERT INTO project_members (project_id, employee_id, role) VALUES (2, 4, 'Manager');