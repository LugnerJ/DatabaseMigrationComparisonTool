DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS audit_logs;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS developer_role;
DROP ROLE IF EXISTS reporting_user;
CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    code VARCHAR(10) UNIQUE NOT NULL,
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    department_id INTEGER REFERENCES departments(id),
    hire_date DATE,
    salary INTEGER,
    status VARCHAR(50),
    job_title VARCHAR(100)
);
CREATE TABLE tasks (
    id SERIAL PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    description TEXT,
    priority INTEGER,
    estimated_hours INTEGER,
    due_date TIMESTAMP,
    assigned_to INTEGER REFERENCES employees(id),
    status VARCHAR(50)
);
CREATE TABLE project_assignments (
    id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    employee_id INTEGER REFERENCES employees(id),
    task_id INTEGER REFERENCES tasks(id),
    role_assigned VARCHAR(100),
    start_date DATE,
    end_date DATE
);
CREATE TABLE audit_logs (
    id SERIAL PRIMARY KEY,
    event_type VARCHAR(50),
    table_name VARCHAR(50),
    record_id INTEGER,
    performed_by VARCHAR(100),
    event_time TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    additional_info TEXT
);
CREATE ROLE manager_role;
CREATE ROLE developer_role;
CREATE USER reporting_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT ON departments TO reporting_user;
GRANT SELECT ON employees TO reporting_user;
GRANT SELECT ON tasks TO reporting_user;
GRANT SELECT ON project_assignments TO reporting_user;
GRANT SELECT, INSERT, UPDATE ON tasks TO manager_role;
GRANT SELECT, INSERT ON audit_logs TO manager_role;
GRANT SELECT ON departments TO developer_role;
GRANT SELECT, UPDATE ON tasks TO developer_role;
GRANT SELECT ON employees TO developer_role;
INSERT INTO departments (name, code, budget) VALUES ('Engineering', 'ENG', 500000.00);
INSERT INTO departments (name, code, budget) VALUES ('Human Resources', 'HR', 150000.00);
INSERT INTO departments (name, code, budget) VALUES ('Marketing', 'MKT', 250000.00);
INSERT INTO departments (name, code, budget) VALUES ('Finance', 'FIN', 300000.00);
INSERT INTO departments (name, code, budget) VALUES ('Operations', 'OPS', 400000.00);
INSERT INTO employees (first_name, last_name, email, department_id, salary, job_title) VALUES ('Alice', 'Smith', 'alice@company.com', 1, 95000, 'Senior Engineer');
INSERT INTO employees (first_name, last_name, email, department_id, salary, job_title) VALUES ('Bob', 'Johnson', 'bob@company.com', 1, 85000, 'Software Engineer');
INSERT INTO employees (first_name, last_name, email, department_id, salary, job_title) VALUES ('Charlie', 'Brown', 'charlie@company.com', 2, 60000, 'Recruiter');
INSERT INTO employees (first_name, last_name, email, department_id, salary, job_title) VALUES ('Diana', 'Prince', 'diana@company.com', 3, 75000, 'Marketing Specialist');
INSERT INTO employees (first_name, last_name, email, department_id, salary, job_title) VALUES ('Evan', 'Wright', 'evan@company.com', 4, 90000, 'Financial Analyst');
INSERT INTO tasks (title, description, priority, estimated_hours, status) VALUES ('Database Migration', 'Migrate production database', 1, 20, 'In Progress');
INSERT INTO tasks (title, description, priority, estimated_hours, status) VALUES ('API Documentation', 'Write docs for v2', 2, 10, 'Pending');
INSERT INTO tasks (title, description, priority, estimated_hours, status) VALUES ('Server Maintenance', 'Update OS patches', 3, 5, 'Pending');
INSERT INTO tasks (title, description, priority, estimated_hours, status) VALUES ('Q3 Budget Review', 'Review expenses', 1, 15, 'Completed');
INSERT INTO tasks (title, description, priority, estimated_hours, status) VALUES ('Onboarding', 'Hire new staff', 2, 8, 'In Progress');
INSERT INTO project_assignments (project_name, employee_id, task_id, role_assigned) VALUES ('Project Alpha', 1, 1, 'Lead Architect');
INSERT INTO project_assignments (project_name, employee_id, task_id, role_assigned) VALUES ('Project Alpha', 2, 2, 'Developer');
INSERT INTO project_assignments (project_name, employee_id, task_id, role_assigned) VALUES ('Project Beta', 3, 5, 'HR Liaison');
INSERT INTO project_assignments (project_name, employee_id, task_id, role_assigned) VALUES ('Project Gamma', 4, 3, 'Project Manager');
INSERT INTO project_assignments (project_name, employee_id, task_id, role_assigned) VALUES ('Project Delta', 5, 4, 'Finance Lead');
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN address TEXT;
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(100);
ALTER TABLE tasks ADD COLUMN complexity_level INTEGER;
ALTER TABLE tasks ADD COLUMN created_by VARCHAR(100);
ALTER TABLE departments ADD COLUMN office_location VARCHAR(255);
ALTER TABLE project_assignments ADD COLUMN milestone_date DATE;
ALTER TABLE audit_logs ADD COLUMN severity_level VARCHAR(20);
UPDATE employees SET phone_number = '555-0101' WHERE id = 1;
UPDATE employees SET phone_number = '555-0102' WHERE id = 2;
UPDATE employees SET phone_number = '555-0103' WHERE id = 3;
UPDATE employees SET phone_number = '555-0104' WHERE id = 4;
UPDATE employees SET phone_number = '555-0105' WHERE id = 5;
UPDATE tasks SET complexity_level = 5 WHERE id = 1;
UPDATE tasks SET complexity_level = 3 WHERE id = 2;
UPDATE tasks SET complexity_level = 2 WHERE id = 3;
UPDATE tasks SET complexity_level = 4 WHERE id = 4;
UPDATE tasks SET complexity_level = 3 WHERE id = 5;
UPDATE departments SET office_location = 'Building A' WHERE id = 1;
UPDATE departments SET office_location = 'Building B' WHERE id = 2;
UPDATE departments SET office_location = 'Building C' WHERE id = 3;
UPDATE departments SET office_location = 'Building A' WHERE id = 4;
UPDATE departments SET office_location = 'Building D' WHERE id = 5;
INSERT INTO audit_logs (event_type, table_name, record_id, performed_by, severity_level) VALUES ('CREATE', 'employees', 1, 'admin', 'INFO');
INSERT INTO audit_logs (event_type, table_name, record_id, performed_by, severity_level) VALUES ('CREATE', 'employees', 2, 'admin', 'INFO');
INSERT INTO audit_logs (event_type, table_name, record_id, performed_by, severity_level) VALUES ('UPDATE', 'tasks', 1, 'manager', 'WARNING');
INSERT INTO audit_logs (event_type, table_name, record_id, performed_by, severity_level) VALUES ('UPDATE', 'tasks', 4, 'manager', 'INFO');
INSERT INTO audit_logs (event_type, table_name, record_id, performed_by, severity_level) VALUES ('DELETE', 'tasks', 2, 'admin', 'CRITICAL');
INSERT INTO project_assignments (project_name, employee_id, task_id, role_assigned, milestone_date) VALUES ('Alpha Update', 1, 1, 'Lead', '2024-12-01');
INSERT INTO project_assignments (project_name, employee_id, task_id, role_assigned, milestone_date) VALUES ('Beta Update', 2, 2, 'Dev', '2024-12-15');
INSERT INTO project_assignments (project_name, employee_id, task_id, role_assigned, milestone_date) VALUES ('Gamma Update', 3, 3, 'Support', '2025-01-10');
INSERT INTO project_assignments (project_name, employee_id, task_id, role_assigned, milestone_date) VALUES ('Delta Update', 4, 4, 'Manager', '2025-01-20');
INSERT INTO project_assignments (project_name, employee_id, task_id, role_assigned, milestone_date) VALUES ('Epsilon Update', 5, 5, 'Analyst', '2025-02-01');
GRANT manager_role TO reporting_user;
GRANT developer_role TO reporting_user;
REVOKE ALL ON audit_logs FROM developer_role;
GRANT SELECT(id, name, code) ON departments TO developer_role;
GRANT SELECT(title, status, priority) ON tasks TO developer_role;
GRANT SELECT(first_name, last_name, job_title) ON employees TO developer_role;
INSERT INTO audit_logs (event_type, table_name, additional_info, severity_level) VALUES ('SYSTEM', 'auth', 'Permission reconfigured', 'INFO');
INSERT INTO audit_logs (event_type, table_name, additional_info, severity_level) VALUES ('SYSTEM', 'auth', 'Roles assigned to users', 'INFO');
INSERT INTO audit_logs (event_type, table_name, additional_info, severity_level) VALUES ('DATA', 'tasks', 'Batch update complete', 'INFO');
INSERT INTO audit_logs (event_type, table_name, additional_info, severity_level) VALUES ('DATA', 'departments', 'Budget rollover', 'INFO');
INSERT INTO audit_logs (event_type, table_name, additional_info, severity_level) VALUES ('DATA', 'employees', 'Annual performance review processed', 'INFO');
COMMIT;