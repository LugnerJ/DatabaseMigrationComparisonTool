DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS audit_logs;
DROP USER IF EXISTS application_user;
DROP USER IF EXISTS reporting_user;
CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE
);
CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    department_id INTEGER REFERENCES departments(id),
    hire_date DATE,
    salary INTEGER,
    role_name VARCHAR(50)
);
CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    manager_id INTEGER REFERENCES employees(id),
    status VARCHAR(50)
);
CREATE TABLE project_members (
    project_id INTEGER REFERENCES projects(id),
    employee_id INTEGER REFERENCES employees(id),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    role VARCHAR(50),
    PRIMARY KEY (project_id, employee_id)
);
CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    title VARCHAR(255),
    priority INTEGER,
    estimated_hours INTEGER,
    assigned_to INTEGER REFERENCES employees(id),
    deadline DATE
);
CREATE TABLE audit_logs (
    id SERIAL PRIMARY KEY,
    action_type VARCHAR(50),
    table_name VARCHAR(100),
    row_id INTEGER,
    changed_by VARCHAR(100),
    change_timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE USER application_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER reporting_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE ON departments TO application_user;
GRANT SELECT, INSERT, UPDATE ON employees TO application_user;
GRANT SELECT, INSERT, UPDATE ON projects TO application_user;
GRANT SELECT, INSERT, UPDATE ON project_members TO application_user;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO application_user;
GRANT INSERT ON audit_logs TO application_user;
GRANT SELECT ON departments TO reporting_user;
GRANT SELECT ON employees TO reporting_user;
GRANT SELECT ON projects TO reporting_user;
GRANT SELECT ON project_members TO reporting_user;
GRANT SELECT ON project_tasks TO reporting_user;
GRANT SELECT ON audit_logs TO reporting_user;
INSERT INTO departments (name, budget) VALUES ('Engineering', 500000.00);
INSERT INTO departments (name, budget) VALUES ('Human Resources', 150000.00);
INSERT INTO employees (first_name, last_name, email, department_id, hire_date, salary, role_name) VALUES ('Alice', 'Smith', 'alice@company.com', 1, '2022-01-15', 95000, 'Lead Engineer');
INSERT INTO employees (first_name, last_name, email, department_id, hire_date, salary, role_name) VALUES ('Bob', 'Jones', 'bob@company.com', 1, '2022-02-20', 85000, 'Developer');
INSERT INTO projects (title, description, start_date, manager_id, status) VALUES ('Migration Alpha', 'System database migration project', '2023-01-01', 1, 'In Progress');
INSERT INTO project_tasks (project_id, title, priority, estimated_hours, assigned_to, deadline) VALUES (1, 'Setup Schema', 1, 40, 1, '2023-02-01');
INSERT INTO project_tasks (project_id, title, priority, estimated_hours, assigned_to, deadline) VALUES (1, 'Data Validation', 2, 20, 2, '2023-02-15');
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN address TEXT;
ALTER TABLE departments ADD COLUMN location VARCHAR(100);
ALTER TABLE projects ADD COLUMN priority_level INTEGER DEFAULT 1;
ALTER TABLE project_tasks ADD COLUMN notes TEXT;
INSERT INTO audit_logs (action_type, table_name, row_id, changed_by) VALUES ('INSERT', 'departments', 1, 'admin');
INSERT INTO audit_logs (action_type, table_name, row_id, changed_by) VALUES ('INSERT', 'departments', 2, 'admin');
INSERT INTO audit_logs (action_type, table_name, row_id, changed_by) VALUES ('INSERT', 'employees', 1, 'admin');
INSERT INTO audit_logs (action_type, table_name, row_id, changed_by) VALUES ('INSERT', 'employees', 2, 'admin');
INSERT INTO audit_logs (action_type, table_name, row_id, changed_by) VALUES ('INSERT', 'projects', 1, 'admin');
INSERT INTO audit_logs (action_type, table_name, row_id, changed_by) VALUES ('INSERT', 'project_tasks', 1, 'admin');
INSERT INTO audit_logs (action_type, table_name, row_id, changed_by) VALUES ('INSERT', 'project_tasks', 2, 'admin');
UPDATE employees SET salary = salary + 5000 WHERE role_name = 'Lead Engineer';
UPDATE projects SET status = 'Completed' WHERE status = 'Closed';
UPDATE departments SET budget = budget * 1.10 WHERE name = 'Engineering';
INSERT INTO project_members (project_id, employee_id, role) VALUES (1, 1, 'Manager');
INSERT INTO project_members (project_id, employee_id, role) VALUES (1, 2, 'Developer');
UPDATE project_tasks SET priority = 0 WHERE project_id = 1 AND title = 'Setup Schema';
ALTER TABLE departments ALTER COLUMN name SET DATA TYPE VARCHAR(300);
ALTER TABLE employees ALTER COLUMN first_name SET DATA TYPE VARCHAR(150);
ALTER TABLE projects ALTER COLUMN title SET DATA TYPE VARCHAR(500);
UPDATE departments SET location = 'Building A' WHERE id = 1;
UPDATE departments SET location = 'Building B' WHERE id = 2;
INSERT INTO audit_logs (action_type, table_name, row_id, changed_by) VALUES ('UPDATE', 'employees', 1, 'admin');
INSERT INTO audit_logs (action_type, table_name, row_id, changed_by) VALUES ('UPDATE', 'departments', 1, 'admin');
INSERT INTO audit_logs (action_type, table_name, row_id, changed_by) VALUES ('UPDATE', 'project_tasks', 1, 'admin');
INSERT INTO audit_logs (action_type, table_name, row_id, changed_by) VALUES ('INSERT', 'project_members', 1, 'admin');
INSERT INTO audit_logs (action_type, table_name, row_id, changed_by) VALUES ('INSERT', 'project_members', 2, 'admin');