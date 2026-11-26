DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS audit_logs;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS intern_user;

CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    location VARCHAR(255),
    budget NUMERIC(15, 2),
    established_date DATE,
    manager_name VARCHAR(255),
    is_active BOOLEAN DEFAULT TRUE,
    internal_code CHAR(10),
    description TEXT
);

CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    department_id INTEGER REFERENCES departments(department_id),
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE,
    hire_date DATE DEFAULT CURRENT_DATE,
    salary INTEGER,
    role VARCHAR(50),
    phone_number VARCHAR(20),
    address TEXT,
    date_of_birth DATE,
    is_contractor BOOLEAN DEFAULT FALSE,
    emergency_contact VARCHAR(255)
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    department_id INTEGER REFERENCES departments(department_id),
    project_name VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    status VARCHAR(50),
    priority INTEGER,
    client_name VARCHAR(255),
    total_budget INTEGER,
    phase VARCHAR(50),
    project_lead_id INTEGER REFERENCES employees(employee_id),
    notes TEXT
);

CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title VARCHAR(255) NOT NULL,
    description TEXT,
    assigned_to INTEGER REFERENCES employees(employee_id),
    due_date DATE,
    estimated_hours INTEGER,
    actual_hours INTEGER,
    status VARCHAR(50),
    priority INTEGER,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    role_in_project VARCHAR(100),
    allocation_percentage INTEGER,
    start_date DATE,
    end_date DATE,
    is_primary BOOLEAN DEFAULT FALSE
);

CREATE TABLE audit_logs (
    log_id SERIAL PRIMARY KEY,
    table_name VARCHAR(100),
    action_type VARCHAR(50),
    changed_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    changed_by VARCHAR(100),
    old_value TEXT,
    new_value TEXT,
    ip_address VARCHAR(45)
);

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER intern_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO project_manager;
GRANT SELECT, INSERT, UPDATE ON employees TO project_manager;
GRANT SELECT, INSERT, UPDATE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE ON tasks TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO project_manager;
GRANT SELECT ON audit_logs TO project_manager;

GRANT SELECT ON departments TO intern_user;
GRANT SELECT ON employees TO intern_user;
GRANT SELECT ON projects TO intern_user;
GRANT SELECT ON tasks TO intern_user;

ALTER TABLE departments ADD COLUMN internal_metadata TEXT;
ALTER TABLE employees ADD COLUMN clearance_level INTEGER;
ALTER TABLE projects ADD COLUMN configuration_flags TEXT;
ALTER TABLE tasks ADD COLUMN recurrence_rule TEXT;
ALTER TABLE project_assignments ADD COLUMN cost_center_code VARCHAR(20);
ALTER TABLE audit_logs ADD COLUMN session_id VARCHAR(100);

INSERT INTO departments (name, location, budget, established_date, manager_name, is_active, internal_code, description) 
VALUES ('Engineering', 'Building A', 5000000, '2020-01-01', 'Alice Smith', TRUE, 'ENG001', 'Hardware and Software engineering team');

INSERT INTO employees (department_id, first_name, last_name, email, hire_date, salary, role, phone_number, address, date_of_birth, is_contractor, emergency_contact)
VALUES (1, 'John', 'Doe', 'john.doe@company.com', '2021-05-15', 85000, 'Developer', '555-0101', '123 Tech Lane', '1990-10-10', FALSE, 'Jane Doe');

INSERT INTO projects (department_id, project_name, start_date, end_date, status, priority, client_name, total_budget, phase, project_lead_id, notes)
VALUES (1, 'Project Alpha', '2023-01-01', '2024-01-01', 'In Progress', 1, 'Client X', 100000, 'Development', 1, 'Initial phase of Alpha');

INSERT INTO tasks (project_id, title, description, assigned_to, due_date, estimated_hours, actual_hours, status, priority, created_at, updated_at)
VALUES (1, 'Database Design', 'Create schema for project', 1, '2023-06-01', 40, 35, 'Completed', 1, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

INSERT INTO project_assignments (project_id, employee_id, role_in_project, allocation_percentage, start_date, end_date, is_primary)
VALUES (1, 1, 'Lead Architect', 100, '2023-01-01', '2024-01-01', TRUE);

INSERT INTO audit_logs (table_name, action_type, changed_at, changed_by, old_value, new_value, ip_address, session_id)
VALUES ('projects', 'INSERT', CURRENT_TIMESTAMP, 'admin', NULL, 'New Project Created', '127.0.0.1', 'SESSION-001');

ALTER TABLE departments ADD COLUMN last_audit_date DATE;
ALTER TABLE employees ADD COLUMN last_login TIMESTAMP;
ALTER TABLE projects ADD COLUMN compliance_standard VARCHAR(50);
ALTER TABLE tasks ADD COLUMN dependency_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN billing_rate_multiplier NUMERIC(5,2);
ALTER TABLE audit_logs ADD COLUMN request_id UUID DEFAULT gen_random_uuid();