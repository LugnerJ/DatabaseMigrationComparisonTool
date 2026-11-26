DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS employee_performance;
DROP TABLE IF EXISTS department_resources;
DROP TABLE IF EXISTS audit_logs;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS analyst_user;
DROP ROLE IF EXISTS manager_user;

CREATE ROLE analyst_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE manager_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    department_id INTEGER REFERENCES departments(id),
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    hire_date DATE,
    salary INTEGER,
    active BOOLEAN DEFAULT TRUE
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    department_id INTEGER REFERENCES departments(id),
    title VARCHAR(255),
    start_date DATE,
    end_date DATE,
    priority INTEGER
);

CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    task_description TEXT,
    assigned_to INTEGER REFERENCES employees(id),
    status VARCHAR(50),
    due_date DATE
);

CREATE TABLE employee_performance (
    id SERIAL PRIMARY KEY,
    employee_id INTEGER REFERENCES employees(id),
    evaluation_date DATE,
    rating INTEGER,
    comments TEXT
);

CREATE TABLE department_resources (
    id SERIAL PRIMARY KEY,
    department_id INTEGER REFERENCES departments(id),
    resource_name VARCHAR(255),
    quantity INTEGER,
    last_updated TIMESTAMP
);

CREATE TABLE audit_logs (
    id SERIAL PRIMARY KEY,
    log_time TIMESTAMP,
    user_name VARCHAR(100),
    action_performed TEXT,
    affected_table VARCHAR(100)
);

CREATE TABLE project_assignments (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    employee_id INTEGER REFERENCES employees(id),
    assignment_date DATE
);

GRANT SELECT ON departments, employees, projects, project_tasks TO analyst_user;
GRANT SELECT, INSERT, UPDATE ON projects, project_tasks, audit_logs TO manager_user;
GRANT ALL ON departments, employees, projects, project_tasks, employee_performance, department_resources, audit_logs, project_assignments TO manager_user;

INSERT INTO departments (name, budget) VALUES ('Engineering', 500000.00), ('Marketing', 250000.00), ('Human Resources', 150000.00), ('Sales', 300000.00), ('Research', 450000.00);

INSERT INTO employees (department_id, first_name, last_name, email, hire_date, salary) VALUES 
(1, 'Alice', 'Smith', 'alice@company.com', '2020-01-15', 85000),
(1, 'Bob', 'Johnson', 'bob@company.com', '2021-03-22', 92000),
(2, 'Charlie', 'Brown', 'charlie@company.com', '2019-11-10', 70000),
(3, 'David', 'Davis', 'david@company.com', '2022-05-01', 65000),
(4, 'Eve', 'Evans', 'eve@company.com', '2020-08-12', 78000),
(5, 'Frank', 'Fletcher', 'frank@company.com', '2018-02-20', 95000);

INSERT INTO projects (department_id, title, start_date, end_date, priority) VALUES
(1, 'Database Migration', '2023-01-01', '2023-12-31', 1),
(2, 'Campaign Launch', '2023-02-01', '2023-06-01', 2),
(5, 'AI Research', '2023-03-15', '2024-03-15', 1);

INSERT INTO project_tasks (project_id, task_description, assigned_to, status, due_date) VALUES
(1, 'Setup Schema', 1, 'Completed', '2023-02-01'),
(1, 'Data Import', 2, 'In Progress', '2023-05-01'),
(2, 'Design Banners', 3, 'Pending', '2023-04-01'),
(3, 'Literature Review', 6, 'In Progress', '2023-07-01');

INSERT INTO employee_performance (employee_id, evaluation_date, rating, comments) VALUES
(1, '2022-12-01', 5, 'Excellent performance'),
(2, '2022-12-01', 4, 'Very good'),
(3, '2022-12-01', 3, 'Meets expectations'),
(4, '2022-12-01', 4, 'Reliable'),
(5, '2022-12-01', 5, 'High impact'),
(6, '2022-12-01', 5, 'Top researcher');

INSERT INTO audit_logs (log_time, user_name, action_performed, affected_table) VALUES
(CURRENT_TIMESTAMP, 'admin', 'Initialize database', 'all'),
(CURRENT_TIMESTAMP, 'admin', 'Populate departments', 'departments'),
(CURRENT_TIMESTAMP, 'admin', 'Populate employees', 'employees'),
(CURRENT_TIMESTAMP, 'admin', 'Populate projects', 'projects'),
(CURRENT_TIMESTAMP, 'admin', 'Populate performance', 'employee_performance');

INSERT INTO department_resources (department_id, resource_name, quantity, last_updated) VALUES
(1, 'Servers', 50, CURRENT_TIMESTAMP),
(1, 'Laptops', 20, CURRENT_TIMESTAMP),
(2, 'Licenses', 100, CURRENT_TIMESTAMP),
(3, 'Office Chairs', 15, CURRENT_TIMESTAMP),
(4, 'Tablets', 30, CURRENT_TIMESTAMP),
(5, 'High-Performance GPU', 10, CURRENT_TIMESTAMP);

INSERT INTO project_assignments (project_id, employee_id, assignment_date) VALUES
(1, 1, '2023-01-01'),
(1, 2, '2023-01-01'),
(2, 3, '2023-02-01'),
(3, 6, '2023-03-15');

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN budget_estimate NUMERIC(15, 2);
ALTER TABLE projects ADD COLUMN progress_percentage INTEGER;
ALTER TABLE departments ADD COLUMN location VARCHAR(255);
ALTER TABLE departments ADD COLUMN manager_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN priority_level VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE audit_logs ADD COLUMN ip_address VARCHAR(45);
ALTER TABLE employee_performance ADD COLUMN reviewer_id INTEGER;

UPDATE departments SET location = 'New York' WHERE name = 'Engineering';
UPDATE departments SET location = 'Chicago' WHERE name = 'Marketing';
UPDATE departments SET location = 'San Francisco' WHERE name = 'Research';

ALTER TABLE employees ALTER COLUMN phone_number SET DEFAULT '000-000-0000';
ALTER TABLE projects ALTER COLUMN progress_percentage SET DEFAULT 0;
ALTER TABLE project_tasks ALTER COLUMN priority_level SET DEFAULT 'Medium';
ALTER TABLE audit_logs ALTER COLUMN log_time SET DEFAULT CURRENT_TIMESTAMP;

-- Adding more dummy inserts to increase file size and complexity
INSERT INTO audit_logs (log_time, user_name, action_performed, affected_table, ip_address) VALUES (CURRENT_TIMESTAMP, 'system', 'Data cleanup', 'project_tasks', '127.0.0.1');
INSERT INTO audit_logs (log_time, user_name, action_performed, affected_table, ip_address) VALUES (CURRENT_TIMESTAMP, 'system', 'Backup initiated', 'all', '192.168.1.1');
INSERT INTO audit_logs (log_time, user_name, action_performed, affected_table, ip_address) VALUES (CURRENT_TIMESTAMP, 'manager_user', 'Updated progress', 'projects', '10.0.0.5');
INSERT INTO audit_logs (log_time, user_name, action_performed, affected_table, ip_address) VALUES (CURRENT_TIMESTAMP, 'manager_user', 'Assigned resources', 'department_resources', '10.0.0.5');
INSERT INTO audit_logs (log_time, user_name, action_performed, affected_table, ip_address) VALUES (CURRENT_TIMESTAMP, 'analyst_user', 'Generated report', 'employee_performance', '10.0.0.10');