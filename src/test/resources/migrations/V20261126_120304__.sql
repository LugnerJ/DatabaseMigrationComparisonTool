DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS audit_logs;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS developer_role;
DROP ROLE IF EXISTS app_user_admin;
CREATE ROLE manager_role;
CREATE ROLE developer_role;
CREATE ROLE app_user_admin WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE departments (
    department_id INTEGER PRIMARY KEY,
    department_name VARCHAR(100) NOT NULL,
    location_code VARCHAR(10),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE employees (
    employee_id INTEGER PRIMARY KEY,
    first_name VARCHAR(50),
    last_name VARCHAR(50),
    email VARCHAR(100) UNIQUE,
    hire_date DATE,
    salary INTEGER,
    department_id INTEGER REFERENCES departments(department_id)
);
CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(100),
    start_date DATE,
    end_date DATE,
    priority_level INTEGER
);
CREATE TABLE tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    assigned_to INTEGER REFERENCES employees(employee_id),
    title VARCHAR(200),
    description TEXT,
    status VARCHAR(20),
    estimated_hours INTEGER
);
CREATE TABLE task_comments (
    comment_id INTEGER PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    content TEXT,
    created_by INTEGER REFERENCES employees(employee_id),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE audit_logs (
    log_id INTEGER PRIMARY KEY,
    table_name VARCHAR(50),
    action_type VARCHAR(20),
    executed_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    user_identifier VARCHAR(100)
);
CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    role_name VARCHAR(50),
    assigned_at DATE
);
GRANT SELECT, INSERT, UPDATE ON departments TO manager_role;
GRANT SELECT, INSERT, UPDATE ON employees TO manager_role;
GRANT SELECT, INSERT, UPDATE ON projects TO manager_role;
GRANT SELECT, INSERT, UPDATE ON tasks TO manager_role;
GRANT SELECT, INSERT ON task_comments TO manager_role;
GRANT SELECT ON audit_logs TO manager_role;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO manager_role;
GRANT SELECT ON departments TO developer_role;
GRANT SELECT ON employees TO developer_role;
GRANT SELECT, UPDATE ON tasks TO developer_role;
GRANT SELECT, INSERT ON task_comments TO developer_role;
GRANT SELECT, INSERT ON audit_logs TO developer_role;
GRANT SELECT ON project_assignments TO developer_role;
GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA public TO app_user_admin;
INSERT INTO departments VALUES (1, 'Engineering', 'US-NY', 500000);
INSERT INTO departments VALUES (2, 'Design', 'US-CA', 250000);
INSERT INTO departments VALUES (3, 'HR', 'US-TX', 150000);
INSERT INTO departments VALUES (4, 'Sales', 'UK-LD', 300000);
INSERT INTO departments VALUES (5, 'Marketing', 'US-FL', 200000);
INSERT INTO employees VALUES (101, 'Alice', 'Smith', 'alice@company.com', '2020-01-15', 85000, 1);
INSERT INTO employees VALUES (102, 'Bob', 'Jones', 'bob@company.com', '2021-03-22', 72000, 1);
INSERT INTO employees VALUES (103, 'Charlie', 'Brown', 'charlie@company.com', '2019-11-05', 65000, 2);
INSERT INTO employees VALUES (104, 'David', 'Wilson', 'david@company.com', '2022-06-12', 90000, 1);
INSERT INTO projects VALUES (10, 'Cloud Migration', '2023-01-01', '2023-12-31', 1);
INSERT INTO projects VALUES (11, 'UI Refresh', '2023-02-01', '2023-08-01', 2);
INSERT INTO projects VALUES (12, 'Security Audit', '2023-03-01', '2023-06-01', 1);
INSERT INTO tasks VALUES (1001, 10, 101, 'Setup VPC', 'Configure private networks', 'Pending', 40);
INSERT INTO tasks VALUES (1002, 10, 102, 'Deploy Database', 'Migrate production data', 'Pending', 80);
INSERT INTO tasks VALUES (1003, 11, 103, 'Logo Update', 'Redesign header logo', 'InProgress', 10);
INSERT INTO tasks VALUES (1004, 12, 101, 'Scan Ports', 'Run security tools', 'Done', 20);
INSERT INTO task_comments VALUES (5001, 1001, 'Starting VPC configuration.', 101, CURRENT_TIMESTAMP);
INSERT INTO task_comments VALUES (5002, 1003, 'Design approved by team.', 103, CURRENT_TIMESTAMP);
INSERT INTO task_comments VALUES (5003, 1004, 'No critical vulnerabilities found.', 101, CURRENT_TIMESTAMP);
INSERT INTO audit_logs VALUES (1, 'tasks', 'UPDATE', CURRENT_TIMESTAMP, 'admin');
INSERT INTO audit_logs VALUES (2, 'task_comments', 'INSERT', CURRENT_TIMESTAMP, 'alice');
INSERT INTO project_assignments VALUES (1, 10, 101, 'Lead', '2023-01-01');
INSERT INTO project_assignments VALUES (2, 10, 102, 'Support', '2023-01-05');
INSERT INTO project_assignments VALUES (3, 11, 103, 'Designer', '2023-02-01');
ALTER TABLE employees ADD COLUMN middle_name VARCHAR(50);
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN budget_cap INTEGER;
ALTER TABLE projects ADD COLUMN manager_id INTEGER;
ALTER TABLE tasks ADD COLUMN severity_level VARCHAR(10);
ALTER TABLE tasks ADD COLUMN priority_weight INTEGER;
ALTER TABLE audit_logs ADD COLUMN ip_address VARCHAR(45);
ALTER TABLE audit_logs ADD COLUMN session_id VARCHAR(50);
ALTER TABLE departments ADD COLUMN internal_code CHAR(5);
ALTER TABLE departments ADD COLUMN region_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN workload_percentage INTEGER;
ALTER TABLE project_assignments ADD COLUMN notes TEXT;
ALTER TABLE employees ALTER COLUMN salary TYPE NUMERIC(18,2);
ALTER TABLE projects ALTER COLUMN project_name SET DATA TYPE VARCHAR(150);
ALTER TABLE tasks ALTER COLUMN status SET DATA TYPE VARCHAR(30);
ALTER TABLE tasks RENAME COLUMN title TO task_name;
ALTER TABLE departments RENAME TO company_departments;
ALTER TABLE company_departments RENAME TO departments;
ALTER TABLE projects ADD COLUMN project_type VARCHAR(30);
ALTER TABLE projects ADD COLUMN is_active BOOLEAN;
ALTER TABLE employees ADD COLUMN active_status BOOLEAN;
ALTER TABLE tasks ADD COLUMN due_date DATE;
ALTER TABLE task_comments ADD COLUMN is_read BOOLEAN;
ALTER TABLE audit_logs ADD COLUMN details TEXT;
ALTER TABLE projects ADD COLUMN client_name VARCHAR(100);
ALTER TABLE departments ADD COLUMN director_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN certifications TEXT;
ALTER TABLE tasks ADD COLUMN tags VARCHAR(255);
ALTER TABLE project_assignments ADD COLUMN approval_date DATE;