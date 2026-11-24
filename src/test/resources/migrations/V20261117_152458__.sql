DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS audit_logs;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS data_analyst;

CREATE TABLE departments (
    department_id INT PRIMARY KEY,
    department_name VARCHAR(100) NOT NULL,
    location VARCHAR(100),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    employee_id INT PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE,
    department_id INT REFERENCES departments(department_id),
    hire_date DATE,
    salary NUMERIC(12, 2),
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE projects (
    project_id INT PRIMARY KEY,
    project_name VARCHAR(150) NOT NULL,
    start_date DATE,
    end_date DATE,
    manager_id INT REFERENCES employees(employee_id),
    priority_level INT,
    status VARCHAR(20) DEFAULT 'planned'
);

CREATE TABLE project_members (
    member_id INT PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    employee_id INT REFERENCES employees(employee_id),
    role VARCHAR(50),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_tasks (
    task_id INT PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    task_description TEXT,
    assigned_to INT REFERENCES employees(employee_id),
    due_date DATE,
    is_completed BOOLEAN DEFAULT FALSE,
    estimated_hours NUMERIC(5, 1)
);

CREATE TABLE audit_logs (
    log_id SERIAL PRIMARY KEY,
    table_name VARCHAR(50),
    operation_type VARCHAR(10),
    executed_by VARCHAR(50),
    log_timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    details TEXT
);

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER data_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO project_manager;
GRANT SELECT, INSERT, UPDATE ON employees TO project_manager;
GRANT SELECT, INSERT, UPDATE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_members TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO project_manager;

GRANT SELECT ON departments TO data_analyst;
GRANT SELECT ON employees TO data_analyst;
GRANT SELECT ON projects TO data_analyst;
GRANT SELECT ON project_members TO data_analyst;
GRANT SELECT ON project_tasks TO data_analyst;
GRANT SELECT ON audit_logs TO data_analyst;

INSERT INTO departments (department_id, department_name, location, budget) VALUES (1, 'Engineering', 'Building A', 500000.00);
INSERT INTO departments (department_id, department_name, location, budget) VALUES (2, 'Marketing', 'Building B', 250000.00);
INSERT INTO employees (employee_id, first_name, last_name, email, department_id, hire_date, salary) VALUES (101, 'Alice', 'Smith', 'alice@company.com', 1, '2020-01-15', 85000.00);
INSERT INTO employees (employee_id, first_name, last_name, email, department_id, hire_date, salary) VALUES (102, 'Bob', 'Jones', 'bob@company.com', 1, '2021-03-22', 72000.00);
INSERT INTO projects (project_id, project_name, start_date, end_date, manager_id, priority_level) VALUES (1, 'Cloud Migration', '2023-01-01', '2023-12-31', 101, 1);
INSERT INTO project_members (member_id, project_id, employee_id, role) VALUES (1, 1, 102, 'Lead Developer');
INSERT INTO project_tasks (task_id, project_id, task_description, assigned_to, due_date, estimated_hours) VALUES (1, 1, 'Setup AWS environment', 102, '2023-02-15', 40.5);
INSERT INTO project_tasks (task_id, project_id, task_description, assigned_to, due_date, estimated_hours) VALUES (2, 1, 'Database Schema Design', 101, '2023-02-28', 35.0);
INSERT INTO audit_logs (table_name, operation_type, executed_by, details) VALUES ('projects', 'INSERT', 'admin', 'Created initial cloud project');
INSERT INTO audit_logs (table_name, operation_type, executed_by, details) VALUES ('employees', 'INSERT', 'admin', 'Onboarded Alice');
INSERT INTO audit_logs (table_name, operation_type, executed_by, details) VALUES ('employees', 'INSERT', 'admin', 'Onboarded Bob');
INSERT INTO audit_logs (table_name, operation_type, executed_by, details) VALUES ('departments', 'INSERT', 'admin', 'Created Engineering');
INSERT INTO audit_logs (table_name, operation_type, executed_by, details) VALUES ('departments', 'INSERT', 'admin', 'Created Marketing');
INSERT INTO audit_logs (table_name, operation_type, executed_by, details) VALUES ('project_tasks', 'INSERT', 'admin', 'Task 1 created');
INSERT INTO audit_logs (table_name, operation_type, executed_by, details) VALUES ('project_tasks', 'INSERT', 'admin', 'Task 2 created');
INSERT INTO audit_logs (table_name, operation_type, executed_by, details) VALUES ('project_members', 'INSERT', 'admin', 'Added Bob to project');

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN description TEXT;
ALTER TABLE departments ADD COLUMN manager_name VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN priority_score INT;
ALTER TABLE employees ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE projects ADD COLUMN budget_estimate NUMERIC(15, 2);
ALTER TABLE project_members ADD COLUMN hours_worked NUMERIC(6, 2);
ALTER TABLE audit_logs ADD COLUMN severity_level VARCHAR(10);
ALTER TABLE departments ADD COLUMN region VARCHAR(50);
ALTER TABLE employees ADD COLUMN certifications TEXT;
ALTER TABLE projects ADD COLUMN target_market VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN dependency_task_id INT;
ALTER TABLE employees ADD COLUMN office_building VARCHAR(50);
ALTER TABLE projects ADD COLUMN stakeholder_email VARCHAR(100);
ALTER TABLE departments ADD COLUMN head_count_target INT;
ALTER TABLE audit_logs ADD COLUMN request_id VARCHAR(50);
ALTER TABLE employees ADD COLUMN last_review_date DATE;
ALTER TABLE projects ADD COLUMN compliance_flag BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN is_billable BOOLEAN;
ALTER TABLE departments ADD COLUMN cost_center VARCHAR(20);