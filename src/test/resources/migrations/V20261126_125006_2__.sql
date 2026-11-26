DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS department_assets;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS system_logs;
DROP TABLE IF EXISTS employees;
DROP ROLE IF EXISTS admin_user;
DROP ROLE IF EXISTS analyst_user;

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    location_code INT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    hire_date DATE,
    department_id INT REFERENCES departments(id),
    salary INT
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    project_name VARCHAR(255),
    start_date DATE,
    end_date DATE,
    manager_id INT REFERENCES employees(id),
    status VARCHAR(50)
);

CREATE TABLE project_members (
    project_id INT REFERENCES projects(id),
    employee_id INT REFERENCES employees(id),
    role_description TEXT,
    assignment_date TIMESTAMP,
    PRIMARY KEY (project_id, employee_id)
);

CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(id),
    task_description TEXT,
    priority INT,
    is_completed BOOLEAN DEFAULT FALSE,
    estimated_hours INT
);

CREATE TABLE department_assets (
    asset_id SERIAL PRIMARY KEY,
    department_id INT REFERENCES departments(id),
    asset_name VARCHAR(255),
    purchase_value INT,
    purchase_date DATE
);

CREATE TABLE system_logs (
    log_id SERIAL PRIMARY KEY,
    log_level VARCHAR(20),
    message TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    user_context VARCHAR(100)
);

CREATE ROLE admin_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE analyst_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO admin_user;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO analyst_user;

INSERT INTO departments (name, budget, location_code) VALUES ('Engineering', 5000000, 101);
INSERT INTO departments (name, budget, location_code) VALUES ('Marketing', 2000000, 102);
INSERT INTO employees (first_name, last_name, email, hire_date, department_id, salary) VALUES ('John', 'Doe', 'john.doe@company.com', '2020-01-15', 1, 95000);
INSERT INTO employees (first_name, last_name, email, hire_date, department_id, salary) VALUES ('Jane', 'Smith', 'jane.smith@company.com', '2019-05-20', 2, 88000);
INSERT INTO projects (project_name, start_date, end_date, manager_id, status) VALUES ('Cloud Migration', '2023-01-01', '2024-01-01', 1, 'Active');
INSERT INTO project_tasks (project_id, task_description, priority, is_completed, estimated_hours) VALUES (1, 'Server Setup', 1, FALSE, 40);
INSERT INTO project_tasks (project_id, task_description, priority, is_completed, estimated_hours) VALUES (1, 'Database Schema Design', 1, TRUE, 80);
INSERT INTO system_logs (log_level, message, user_context) VALUES ('INFO', 'Database initialization complete', 'admin_user');

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN active_status BOOLEAN DEFAULT TRUE;
ALTER TABLE projects ADD COLUMN description TEXT;
ALTER TABLE projects ADD COLUMN priority_level INT DEFAULT 3;
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(20);
ALTER TABLE departments ADD COLUMN contact_email VARCHAR(255);
ALTER TABLE system_logs ADD COLUMN error_code INT;
ALTER TABLE system_logs ADD COLUMN request_id VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN due_date DATE;
ALTER TABLE project_tasks ADD COLUMN assigned_to INT;

INSERT INTO system_logs (log_level, message, user_context) VALUES ('DEBUG', 'Migration successful', 'admin_user');

INSERT INTO departments (name, budget, location_code) VALUES ('HR', 1000000, 103);
INSERT INTO departments (name, budget, location_code) VALUES ('Sales', 3000000, 104);
INSERT INTO departments (name, budget, location_code) VALUES ('Legal', 500000, 105);
INSERT INTO departments (name, budget, location_code) VALUES ('Finance', 2500000, 106);
INSERT INTO departments (name, budget, location_code) VALUES ('Ops', 1500000, 107);
INSERT INTO departments (name, budget, location_code) VALUES ('R&D', 4000000, 108);

INSERT INTO employees (first_name, last_name, email, hire_date, department_id, salary) VALUES ('Alice', 'Johnson', 'alice@company.com', '2021-02-10', 3, 75000);
INSERT INTO employees (first_name, last_name, email, hire_date, department_id, salary) VALUES ('Bob', 'Brown', 'bob@company.com', '2022-03-15', 4, 82000);
INSERT INTO employees (first_name, last_name, email, hire_date, department_id, salary) VALUES ('Charlie', 'Davis', 'charlie@company.com', '2020-11-01', 5, 90000);
INSERT INTO employees (first_name, last_name, email, hire_date, department_id, salary) VALUES ('Eve', 'Wilson', 'eve@company.com', '2018-08-22', 6, 98000);
INSERT INTO employees (first_name, last_name, email, hire_date, department_id, salary) VALUES ('Frank', 'Miller', 'frank@company.com', '2017-04-12', 7, 72000);
INSERT INTO employees (first_name, last_name, email, hire_date, department_id, salary) VALUES ('Grace', 'Taylor', 'grace@company.com', '2023-01-05', 8, 110000);

INSERT INTO system_logs (log_level, message, user_context) VALUES ('INFO', 'Additional dummy data populated', 'system');
INSERT INTO system_logs (log_level, message, user_context) VALUES ('INFO', 'Finalizing configuration', 'system');