DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS office_locations;
DROP TABLE IF EXISTS company_metadata;
DROP TABLE IF EXISTS audit_logs;
DROP TABLE IF EXISTS client_profiles;
DROP TABLE IF EXISTS financial_records;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS analyst_user;

CREATE TABLE office_locations (
    location_id INT PRIMARY KEY,
    location_name TEXT NOT NULL,
    city TEXT NOT NULL,
    country TEXT NOT NULL,
    floor_count INT
);

CREATE TABLE departments (
    dept_id INT PRIMARY KEY,
    dept_name TEXT NOT NULL,
    office_id INT REFERENCES office_locations(location_id),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    emp_id INT PRIMARY KEY,
    first_name TEXT NOT NULL,
    last_name TEXT NOT NULL,
    email TEXT UNIQUE NOT NULL,
    dept_id INT REFERENCES departments(dept_id),
    hire_date DATE,
    salary NUMERIC(15, 2),
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE projects (
    project_id INT PRIMARY KEY,
    project_name TEXT NOT NULL,
    manager_id INT REFERENCES employees(emp_id),
    start_date DATE,
    deadline DATE,
    status TEXT DEFAULT 'planned'
);

CREATE TABLE project_members (
    assignment_id INT PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    emp_id INT REFERENCES employees(emp_id),
    role_description TEXT,
    hours_allocated INT
);

CREATE TABLE project_tasks (
    task_id INT PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    title TEXT NOT NULL,
    priority INT,
    description TEXT,
    assigned_to INT REFERENCES employees(emp_id)
);

CREATE TABLE company_metadata (
    key_name TEXT PRIMARY KEY,
    value_text TEXT,
    last_updated TIMESTAMP
);

CREATE TABLE audit_logs (
    log_id SERIAL PRIMARY KEY,
    event_type TEXT,
    performed_by TEXT,
    event_timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    details TEXT
);

CREATE TABLE client_profiles (
    client_id INT PRIMARY KEY,
    company_name TEXT,
    contact_person TEXT,
    region TEXT,
    rating INT
);

CREATE TABLE financial_records (
    record_id INT PRIMARY KEY,
    client_id INT REFERENCES client_profiles(client_id),
    amount_due NUMERIC(15, 2),
    payment_status TEXT,
    due_date DATE
);

CREATE ROLE manager_role;
CREATE ROLE analyst_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON employees TO manager_role;
GRANT SELECT, INSERT, UPDATE ON projects TO manager_role;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO manager_role;
GRANT SELECT ON departments TO analyst_user;
GRANT SELECT ON office_locations TO analyst_user;
GRANT SELECT ON client_profiles TO analyst_user;
GRANT SELECT ON financial_records TO analyst_user;

INSERT INTO office_locations VALUES (1, 'HQ', 'New York', 'USA', 50);
INSERT INTO office_locations VALUES (2, 'Branch', 'London', 'UK', 10);
INSERT INTO departments VALUES (101, 'Engineering', 1, 500000.00, CURRENT_TIMESTAMP);
INSERT INTO departments VALUES (102, 'Sales', 2, 200000.00, CURRENT_TIMESTAMP);
INSERT INTO employees VALUES (1, 'John', 'Doe', 'john.doe@company.com', 101, '2020-01-01', 95000.00, TRUE);
INSERT INTO employees VALUES (2, 'Jane', 'Smith', 'jane.smith@company.com', 102, '2021-05-15', 80000.00, TRUE);
INSERT INTO projects VALUES (500, 'Cloud Migration', 1, '2023-01-01', '2024-01-01', 'active');
INSERT INTO project_tasks VALUES (1000, 500, 'Design Phase', 1, 'Architectural review', 1);
INSERT INTO company_metadata VALUES ('fiscal_year', '2024', CURRENT_TIMESTAMP);
INSERT INTO company_metadata VALUES ('tax_rate', '0.15', CURRENT_TIMESTAMP);
INSERT INTO client_profiles VALUES (10, 'TechCorp', 'Alice', 'North America', 5);
INSERT INTO financial_records VALUES (900, 10, 15000.00, 'pending', '2024-12-31');
INSERT INTO audit_logs (event_type, performed_by, details) VALUES ('INITIALIZATION', 'SYSTEM', 'Database migration completed');
INSERT INTO audit_logs (event_type, performed_by, details) VALUES ('USER_CREATION', 'ADMIN', 'Created analyst_user');
INSERT INTO audit_logs (event_type, performed_by, details) VALUES ('ROLE_ASSIGNMENT', 'ADMIN', 'Granted permissions to manager_role');
INSERT INTO audit_logs (event_type, performed_by, details) VALUES ('DATA_LOAD', 'SYSTEM', 'Inserted initial seed data');
INSERT INTO audit_logs (event_type, performed_by, details) VALUES ('CONFIG_SET', 'SYSTEM', 'Initialized metadata values');
INSERT INTO audit_logs (event_type, performed_by, details) VALUES ('COMPLETED', 'SYSTEM', 'Migration 1.0 Finalized');
ALTER TABLE employees ADD COLUMN middle_name TEXT;
ALTER TABLE projects ADD COLUMN budget_limit NUMERIC(15,2);
ALTER TABLE departments ADD COLUMN internal_code TEXT;
ALTER TABLE office_locations ADD COLUMN zip_code TEXT;
ALTER TABLE client_profiles ADD COLUMN website TEXT;
ALTER TABLE financial_records ADD COLUMN invoice_number TEXT;
ALTER TABLE company_metadata ADD COLUMN category TEXT;
ALTER TABLE project_tasks ADD COLUMN estimated_hours INT;
ALTER TABLE project_members ADD COLUMN joined_date DATE;
ALTER TABLE audit_logs ADD COLUMN severity_level INT;