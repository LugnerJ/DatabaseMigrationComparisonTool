DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS employee_performance;
DROP TABLE IF EXISTS department_resources;
DROP TABLE IF EXISTS system_audit_logs;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS audit_manager;
DROP USER IF EXISTS data_analyst;

CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    location VARCHAR(100),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    department_id INTEGER REFERENCES departments(department_id),
    hire_date DATE,
    salary INTEGER,
    status VARCHAR(50)
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255),
    start_date DATE,
    end_date DATE,
    manager_id INTEGER REFERENCES employees(employee_id)
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title VARCHAR(255),
    description TEXT,
    priority INTEGER,
    deadline TIMESTAMP
);

CREATE TABLE employee_performance (
    performance_id SERIAL PRIMARY KEY,
    employee_id INTEGER REFERENCES employees(employee_id),
    evaluation_date DATE,
    score INTEGER,
    comments TEXT
);

CREATE TABLE department_resources (
    resource_id SERIAL PRIMARY KEY,
    department_id INTEGER REFERENCES departments(department_id),
    resource_name VARCHAR(255),
    quantity INTEGER,
    last_updated TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    role VARCHAR(100),
    assigned_at TIMESTAMP
);

CREATE TABLE system_audit_logs (
    log_id SERIAL PRIMARY KEY,
    event_type VARCHAR(100),
    user_name VARCHAR(100),
    event_time TIMESTAMP,
    details TEXT
);

CREATE USER audit_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER data_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT ON system_audit_logs TO audit_manager;
GRANT SELECT ON department_resources TO audit_manager;
GRANT SELECT, INSERT ON employees TO data_analyst;
GRANT SELECT ON project_tasks TO data_analyst;
GRANT SELECT ON projects TO data_analyst;

INSERT INTO departments (name, budget, location) VALUES ('Engineering', 5000000, 'New York');
INSERT INTO departments (name, budget, location) VALUES ('Marketing', 2000000, 'London');
INSERT INTO departments (name, budget, location) VALUES ('Finance', 3000000, 'Tokyo');
INSERT INTO departments (name, budget, location) VALUES ('Human Resources', 1000000, 'Berlin');
INSERT INTO departments (name, budget, location) VALUES ('Operations', 4000000, 'Paris');

INSERT INTO employees (first_name, last_name, email, department_id, hire_date, salary, status) VALUES ('Alice', 'Smith', 'alice@company.com', 1, '2020-01-15', 85000, 'Active');
INSERT INTO employees (first_name, last_name, email, department_id, hire_date, salary, status) VALUES ('Bob', 'Jones', 'bob@company.com', 2, '2021-03-22', 70000, 'Active');
INSERT INTO employees (first_name, last_name, email, department_id, hire_date, salary, status) VALUES ('Charlie', 'Brown', 'charlie@company.com', 1, '2022-06-10', 95000, 'Active');
INSERT INTO employees (first_name, last_name, email, department_id, hire_date, salary, status) VALUES ('Diana', 'Prince', 'diana@company.com', 3, '2019-11-05', 105000, 'Active');
INSERT INTO employees (first_name, last_name, email, department_id, hire_date, salary, status) VALUES ('Edward', 'Norton', 'ed@company.com', 5, '2023-01-20', 65000, 'Active');

INSERT INTO projects (project_name, start_date, end_date, manager_id) VALUES ('Cloud Migration', '2023-01-01', '2023-12-31', 1);
INSERT INTO projects (project_name, start_date, end_date, manager_id) VALUES ('Brand Refresh', '2023-02-01', '2023-08-01', 2);
INSERT INTO projects (project_name, start_date, end_date, manager_id) VALUES ('Audit 2023', '2023-03-01', '2023-09-01', 4);

INSERT INTO project_tasks (project_id, title, description, priority, deadline) VALUES (1, 'Setup AWS', 'Configure VPC and subnets', 1, '2023-02-01 17:00:00');
INSERT INTO project_tasks (project_id, title, description, priority, deadline) VALUES (1, 'Data Migration', 'Move legacy DB to RDS', 2, '2023-04-01 17:00:00');
INSERT INTO project_tasks (project_id, title, description, priority, deadline) VALUES (2, 'Logo Design', 'Design new company logo', 1, '2023-03-15 17:00:00');

INSERT INTO employee_performance (employee_id, evaluation_date, score, comments) VALUES (1, '2023-01-10', 95, 'Excellent leadership.');
INSERT INTO employee_performance (employee_id, evaluation_date, score, comments) VALUES (2, '2023-01-12', 88, 'Good progress on marketing.');
INSERT INTO employee_performance (employee_id, evaluation_date, score, comments) VALUES (3, '2023-01-15', 92, 'Strong technical skills.');

INSERT INTO department_resources (department_id, resource_name, quantity, last_updated) VALUES (1, 'Laptops', 50, '2023-01-01 09:00:00');
INSERT INTO department_resources (department_id, resource_name, quantity, last_updated) VALUES (2, 'Design Software Licenses', 10, '2023-01-01 09:00:00');
INSERT INTO department_resources (department_id, resource_name, quantity, last_updated) VALUES (3, 'Accounting Software', 5, '2023-01-01 09:00:00');

INSERT INTO project_assignments (project_id, employee_id, role, assigned_at) VALUES (1, 1, 'Lead', '2023-01-02 08:00:00');
INSERT INTO project_assignments (project_id, employee_id, role, assigned_at) VALUES (1, 3, 'Developer', '2023-01-02 08:00:00');
INSERT INTO project_assignments (project_id, employee_id, role, assigned_at) VALUES (2, 2, 'Coordinator', '2023-02-02 08:00:00');

INSERT INTO system_audit_logs (event_type, user_name, event_time, details) VALUES ('LOGIN', 'admin', '2023-01-01 08:00:00', 'User logged in successfully');
INSERT INTO system_audit_logs (event_type, user_name, event_time, details) VALUES ('DATA_INSERT', 'admin', '2023-01-01 08:05:00', 'Initialized department records');
INSERT INTO system_audit_logs (event_type, user_name, event_time, details) VALUES ('ACCESS', 'audit_manager', '2023-01-02 09:00:00', 'Generated report for department_resources');
INSERT INTO system_audit_logs (event_type, user_name, event_time, details) VALUES ('UPDATE', 'data_analyst', '2023-01-03 10:00:00', 'Updated employee performance scores');

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN address VARCHAR(255);
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE projects ADD COLUMN status VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN assignee_id INTEGER REFERENCES employees(employee_id);
ALTER TABLE project_assignments ADD COLUMN workload_percentage INTEGER;
ALTER TABLE employee_performance ADD COLUMN reviewer_id INTEGER REFERENCES employees(employee_id);
ALTER TABLE department_resources ADD COLUMN manufacturer VARCHAR(100);
ALTER TABLE system_audit_logs ADD COLUMN ip_address VARCHAR(45);
ALTER TABLE departments ADD COLUMN is_active BOOLEAN DEFAULT TRUE;

ALTER TABLE employees ALTER COLUMN status SET DEFAULT 'Active';
ALTER TABLE projects ALTER COLUMN status SET DEFAULT 'Planning';
ALTER TABLE project_tasks ALTER COLUMN priority SET DEFAULT 3;
ALTER TABLE department_resources ALTER COLUMN last_updated SET DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE system_audit_logs ALTER COLUMN event_time SET DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE project_assignments ALTER COLUMN workload_percentage SET DEFAULT 100;
ALTER TABLE employees ALTER COLUMN hire_date SET DEFAULT CURRENT_DATE;
ALTER TABLE departments ALTER COLUMN budget SET DEFAULT 0;
ALTER TABLE projects ALTER COLUMN start_date SET DEFAULT CURRENT_DATE;
ALTER TABLE employee_performance ALTER COLUMN evaluation_date SET DEFAULT CURRENT_DATE;