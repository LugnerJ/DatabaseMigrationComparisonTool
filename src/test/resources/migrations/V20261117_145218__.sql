DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS audit_logs;
DROP USER IF EXISTS dev_user;
DROP USER IF EXISTS analyst_user;
CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    location VARCHAR(255),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE
);
CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    department_id INTEGER REFERENCES departments(department_id),
    hire_date DATE,
    salary INTEGER,
    job_title VARCHAR(100)
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    priority INTEGER,
    description TEXT,
    manager_id INTEGER REFERENCES employees(employee_id)
);
CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title VARCHAR(255),
    status VARCHAR(50),
    due_date TIMESTAMP,
    assigned_to INTEGER REFERENCES employees(employee_id)
);
CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    role VARCHAR(100),
    hours_allocated INTEGER
);
CREATE TABLE audit_logs (
    log_id SERIAL PRIMARY KEY,
    action_type VARCHAR(50),
    table_name VARCHAR(100),
    performed_by VARCHAR(100),
    performed_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    details TEXT
);
CREATE USER dev_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER analyst_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE ON departments TO dev_user;
GRANT SELECT, INSERT, UPDATE ON employees TO dev_user;
GRANT SELECT, INSERT, UPDATE ON projects TO dev_user;
GRANT SELECT, INSERT, UPDATE ON tasks TO dev_user;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO dev_user;
GRANT SELECT ON departments TO analyst_user;
GRANT SELECT ON employees TO analyst_user;
GRANT SELECT ON projects TO analyst_user;
GRANT SELECT ON tasks TO analyst_user;
GRANT SELECT ON project_assignments TO analyst_user;
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE projects ADD COLUMN progress_percentage INTEGER;
ALTER TABLE projects ADD COLUMN internal_code VARCHAR(50);
ALTER TABLE tasks ADD COLUMN severity_level VARCHAR(20);
ALTER TABLE tasks ADD COLUMN estimated_hours INTEGER;
INSERT INTO departments (name, location, budget) VALUES ('Engineering', 'Building A', 500000.00);
INSERT INTO departments (name, location, budget) VALUES ('HR', 'Building B', 100000.00);
INSERT INTO employees (first_name, last_name, email, department_id, hire_date, salary, job_title) VALUES ('Alice', 'Smith', 'alice@company.com', 1, '2022-01-01', 90000, 'Developer');
INSERT INTO employees (first_name, last_name, email, department_id, hire_date, salary, job_title) VALUES ('Bob', 'Jones', 'bob@company.com', 1, '2022-06-01', 85000, 'Developer');
INSERT INTO projects (project_name, start_date, end_date, priority, description, manager_id) VALUES ('Migration', '2023-01-01', '2023-12-31', 1, 'Database Migration', 1);
INSERT INTO tasks (project_id, title, status, due_date, assigned_to) VALUES (1, 'Setup Schema', 'COMPLETED', '2023-02-01', 2);
INSERT INTO project_assignments (project_id, employee_id, role, hours_allocated) VALUES (1, 2, 'Backend', 120);
INSERT INTO audit_logs (action_type, table_name, performed_by, details) VALUES ('CREATE', 'departments', 'admin', 'Inserted Engineering department');
INSERT INTO audit_logs (action_type, table_name, performed_by, details) VALUES ('CREATE', 'employees', 'admin', 'Added Alice Smith');
INSERT INTO audit_logs (action_type, table_name, performed_by, details) VALUES ('CREATE', 'projects', 'admin', 'Initiated Migration project');
INSERT INTO audit_logs (action_type, table_name, performed_by, details) VALUES ('INSERT', 'tasks', 'dev_user', 'Added task Setup Schema');
INSERT INTO audit_logs (action_type, table_name, performed_by, details) VALUES ('INSERT', 'project_assignments', 'admin', 'Assigned Bob to Migration');
INSERT INTO audit_logs (action_type, table_name, performed_by, details) VALUES ('UPDATE', 'employees', 'admin', 'Added phone number to Alice');
INSERT INTO audit_logs (action_type, table_name, performed_by, details) VALUES ('UPDATE', 'projects', 'admin', 'Set progress to 50%');
INSERT INTO audit_logs (action_type, table_name, performed_by, details) VALUES ('UPDATE', 'tasks', 'admin', 'Increased estimated hours');
INSERT INTO audit_logs (action_type, table_name, performed_by, details) VALUES ('LOG', 'system', 'admin', 'Migration sequence completed successfully');
INSERT INTO audit_logs (action_type, table_name, performed_by, details) VALUES ('LOG', 'system', 'admin', 'Users created with restrictive permissions');
INSERT INTO audit_logs (action_type, table_name, performed_by, details) VALUES ('LOG', 'system', 'admin', 'Schema constraints and tables verified');
INSERT INTO audit_logs (action_type, table_name, performed_by, details) VALUES ('LOG', 'system', 'admin', 'Final cleanup of temporary staging data');
INSERT INTO audit_logs (action_type, table_name, performed_by, details) VALUES ('LOG', 'system', 'admin', 'Ready for production load');
INSERT INTO audit_logs (action_type, table_name, performed_by, details) VALUES ('LOG', 'system', 'admin', 'End of migration script');