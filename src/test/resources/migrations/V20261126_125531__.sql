DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS audit_logs;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS staff_member;
CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    location VARCHAR(255),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    manager_name VARCHAR(255),
    office_number INTEGER,
    floor_level INTEGER,
    is_active BOOLEAN DEFAULT TRUE,
    description TEXT
);
CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    department_id INTEGER REFERENCES departments(department_id),
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    hire_date DATE NOT NULL,
    salary NUMERIC(12, 2),
    job_title VARCHAR(100),
    phone_number VARCHAR(20),
    emergency_contact VARCHAR(255),
    address TEXT,
    city VARCHAR(100),
    postal_code VARCHAR(20),
    country VARCHAR(100),
    is_full_time BOOLEAN DEFAULT TRUE,
    performance_score INTEGER,
    last_review_date DATE
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    start_date DATE NOT NULL,
    end_date DATE,
    budget NUMERIC(15, 2),
    status VARCHAR(50),
    priority VARCHAR(20),
    client_name VARCHAR(255),
    objective TEXT,
    tags TEXT[],
    is_internal BOOLEAN DEFAULT FALSE,
    project_code VARCHAR(50) UNIQUE,
    lead_employee_id INTEGER REFERENCES employees(employee_id)
);
CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_name VARCHAR(255) NOT NULL,
    description TEXT,
    assigned_to INTEGER REFERENCES employees(employee_id),
    due_date DATE,
    completed_at TIMESTAMP,
    is_urgent BOOLEAN DEFAULT FALSE,
    estimated_hours INTEGER,
    actual_hours INTEGER,
    difficulty_level INTEGER,
    notes TEXT
);
CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    role_name VARCHAR(100),
    assigned_date DATE DEFAULT CURRENT_DATE,
    hours_allocated INTEGER,
    is_lead BOOLEAN DEFAULT FALSE,
    access_level INTEGER,
    comments TEXT
);
CREATE TABLE audit_logs (
    log_id SERIAL PRIMARY KEY,
    table_name VARCHAR(100),
    action_type VARCHAR(50),
    performed_by VARCHAR(100),
    performed_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    old_value TEXT,
    new_value TEXT,
    ip_address VARCHAR(50),
    session_id VARCHAR(100),
    status_code INTEGER,
    details TEXT
);
CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER staff_member WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE ON departments TO project_manager;
GRANT SELECT, INSERT, UPDATE ON employees TO project_manager;
GRANT SELECT, INSERT, UPDATE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO project_manager;
GRANT SELECT ON departments TO staff_member;
GRANT SELECT ON employees TO staff_member;
GRANT SELECT ON projects TO staff_member;
GRANT SELECT, UPDATE ON project_tasks TO staff_member;
GRANT SELECT ON project_assignments TO staff_member;
ALTER TABLE departments ADD COLUMN IF NOT EXISTS region VARCHAR(100);
ALTER TABLE departments ADD COLUMN IF NOT EXISTS head_count INTEGER;
ALTER TABLE employees ADD COLUMN IF NOT EXISTS birth_date DATE;
ALTER TABLE employees ADD COLUMN IF NOT EXISTS social_security_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN IF NOT EXISTS risk_factor INTEGER;
ALTER TABLE projects ADD COLUMN IF NOT EXISTS milestone_count INTEGER;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS dependencies TEXT;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS blocking_task_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN IF NOT EXISTS hourly_rate NUMERIC(10, 2);
ALTER TABLE project_assignments ADD COLUMN IF NOT EXISTS approval_status VARCHAR(50);
ALTER TABLE audit_logs ADD COLUMN IF NOT EXISTS severity_level VARCHAR(20);
ALTER TABLE audit_logs ADD COLUMN IF NOT EXISTS error_message TEXT;
INSERT INTO departments (name, location, budget) VALUES ('Engineering', 'New York', 5000000.00);
INSERT INTO departments (name, location, budget) VALUES ('Marketing', 'San Francisco', 2000000.00);
INSERT INTO departments (name, location, budget) VALUES ('HR', 'Chicago', 1000000.00);
INSERT INTO departments (name, location, budget) VALUES ('Sales', 'London', 3000000.00);
INSERT INTO departments (name, location, budget) VALUES ('Finance', 'Berlin', 4000000.00);
INSERT INTO employees (department_id, first_name, last_name, email, hire_date, salary) VALUES (1, 'Alice', 'Smith', 'alice@company.com', '2020-01-15', 95000.00);
INSERT INTO employees (department_id, first_name, last_name, email, hire_date, salary) VALUES (1, 'Bob', 'Jones', 'bob@company.com', '2021-03-22', 88000.00);
INSERT INTO employees (department_id, first_name, last_name, email, hire_date, salary) VALUES (2, 'Charlie', 'Brown', 'charlie@company.com', '2019-11-10', 75000.00);
INSERT INTO projects (project_name, start_date, budget, status, project_code) VALUES ('Alpha', '2023-01-01', 500000.00, 'Ongoing', 'PRJ-001');
INSERT INTO projects (project_name, start_date, budget, status, project_code) VALUES ('Beta', '2023-06-01', 250000.00, 'Planned', 'PRJ-002');
INSERT INTO project_tasks (project_id, task_name, assigned_to, estimated_hours) VALUES (1, 'Database Migration', 1, 40);
INSERT INTO project_tasks (project_id, task_name, assigned_to, estimated_hours) VALUES (1, 'API Integration', 2, 80);
INSERT INTO project_tasks (project_id, task_name, assigned_to, estimated_hours) VALUES (2, 'Design Docs', 3, 20);
INSERT INTO project_assignments (project_id, employee_id, role_name, hours_allocated) VALUES (1, 1, 'Tech Lead', 100);
INSERT INTO project_assignments (project_id, employee_id, role_name, hours_allocated) VALUES (1, 2, 'Developer', 150);
INSERT INTO project_assignments (project_id, employee_id, role_name, hours_allocated) VALUES (2, 3, 'Designer', 50);
INSERT INTO audit_logs (table_name, action_type, performed_by) VALUES ('projects', 'INSERT', 'admin');
INSERT INTO audit_logs (table_name, action_type, performed_by) VALUES ('employees', 'INSERT', 'admin');
INSERT INTO audit_logs (table_name, action_type, performed_by) VALUES ('project_tasks', 'INSERT', 'admin');
INSERT INTO audit_logs (table_name, action_type, performed_by) VALUES ('project_assignments', 'INSERT', 'admin');
INSERT INTO audit_logs (table_name, action_type, performed_by) VALUES ('departments', 'INSERT', 'admin');
INSERT INTO audit_logs (table_name, action_type, performed_by) VALUES ('projects', 'UPDATE', 'manager');
INSERT INTO audit_logs (table_name, action_type, performed_by) VALUES ('employees', 'UPDATE', 'manager');
INSERT INTO audit_logs (table_name, action_type, performed_by) VALUES ('project_tasks', 'UPDATE', 'staff');
INSERT INTO audit_logs (table_name, action_type, performed_by) VALUES ('project_assignments', 'UPDATE', 'manager');
INSERT INTO audit_logs (table_name, action_type, performed_by) VALUES ('departments', 'UPDATE', 'admin');