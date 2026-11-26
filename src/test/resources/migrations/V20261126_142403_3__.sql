DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS system_logs;
DROP USER IF EXISTS admin_user;
DROP USER IF EXISTS editor_user;
CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    location VARCHAR(255),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    manager_id INTEGER,
    status VARCHAR(50),
    is_active BOOLEAN DEFAULT TRUE,
    internal_code VARCHAR(20)
);
CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    department_id INTEGER REFERENCES departments(department_id),
    hire_date DATE,
    salary NUMERIC(15, 2),
    job_title VARCHAR(100),
    phone_number VARCHAR(20),
    address VARCHAR(500),
    city VARCHAR(100),
    state VARCHAR(100),
    zip_code VARCHAR(20),
    country VARCHAR(100),
    birth_date DATE,
    is_manager BOOLEAN DEFAULT FALSE,
    active_status BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    budget NUMERIC(15, 2),
    department_id INTEGER REFERENCES departments(department_id),
    description TEXT,
    priority INTEGER,
    status VARCHAR(50),
    owner_id INTEGER REFERENCES employees(employee_id),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title VARCHAR(255),
    description TEXT,
    assigned_to INTEGER REFERENCES employees(employee_id),
    due_date DATE,
    status VARCHAR(50),
    priority INTEGER,
    estimated_hours INTEGER,
    actual_hours INTEGER,
    completed_at TIMESTAMP,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    role VARCHAR(100),
    assigned_date DATE,
    is_active BOOLEAN DEFAULT TRUE,
    contribution_percentage INTEGER,
    notes TEXT
);
CREATE TABLE system_logs (
    log_id SERIAL PRIMARY KEY,
    event_type VARCHAR(100),
    message TEXT,
    log_level VARCHAR(20),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    actor_id INTEGER,
    ip_address VARCHAR(45)
);
CREATE USER admin_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER editor_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO admin_user;
GRANT SELECT, UPDATE ON departments, employees, projects, project_tasks TO editor_user;
ALTER TABLE departments ADD COLUMN IF NOT EXISTS region_code VARCHAR(10);
ALTER TABLE departments ADD COLUMN IF NOT EXISTS audit_timestamp TIMESTAMP;
ALTER TABLE departments ADD COLUMN IF NOT EXISTS category VARCHAR(50);
ALTER TABLE departments ADD COLUMN IF NOT EXISTS reporting_line VARCHAR(100);
ALTER TABLE employees ADD COLUMN IF NOT EXISTS secondary_email VARCHAR(255);
ALTER TABLE employees ADD COLUMN IF NOT EXISTS emergency_contact VARCHAR(255);
ALTER TABLE employees ADD COLUMN IF NOT EXISTS security_clearance VARCHAR(50);
ALTER TABLE employees ADD COLUMN IF NOT EXISTS office_floor INTEGER;
ALTER TABLE projects ADD COLUMN IF NOT EXISTS is_confidential BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN IF NOT EXISTS client_name VARCHAR(255);
ALTER TABLE projects ADD COLUMN IF NOT EXISTS contract_id VARCHAR(100);
ALTER TABLE projects ADD COLUMN IF NOT EXISTS milestone_count INTEGER;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS complexity_score INTEGER;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS blocker_reason TEXT;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS last_reviewed_by INTEGER;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS is_automated BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN IF NOT EXISTS manager_approval_date DATE;
ALTER TABLE project_assignments ADD COLUMN IF NOT EXISTS remote_allowed BOOLEAN DEFAULT TRUE;
ALTER TABLE project_assignments ADD COLUMN IF NOT EXISTS equipment_assigned TEXT;
ALTER TABLE project_assignments ADD COLUMN IF NOT EXISTS security_access_level INTEGER;
ALTER TABLE system_logs ADD COLUMN IF NOT EXISTS session_id VARCHAR(255);
ALTER TABLE system_logs ADD COLUMN IF NOT EXISTS browser_agent VARCHAR(500);
ALTER TABLE system_logs ADD COLUMN IF NOT EXISTS request_path VARCHAR(500);
ALTER TABLE system_logs ADD COLUMN IF NOT EXISTS is_critical BOOLEAN DEFAULT FALSE;
INSERT INTO departments (name, budget, location, internal_code) VALUES ('IT', 500000.00, 'Building A', 'DEPT-001');
INSERT INTO departments (name, budget, location, internal_code) VALUES ('HR', 200000.00, 'Building B', 'DEPT-002');
INSERT INTO departments (name, budget, location, internal_code) VALUES ('Sales', 750000.00, 'Building C', 'DEPT-003');
INSERT INTO departments (name, budget, location, internal_code) VALUES ('Marketing', 300000.00, 'Building D', 'DEPT-004');
INSERT INTO departments (name, budget, location, internal_code) VALUES ('Research', 900000.00, 'Lab Alpha', 'DEPT-005');
INSERT INTO employees (first_name, last_name, email, department_id, salary, job_title) VALUES ('John', 'Doe', 'john.doe@example.com', 1, 85000.00, 'Developer');
INSERT INTO employees (first_name, last_name, email, department_id, salary, job_title) VALUES ('Jane', 'Smith', 'jane.smith@example.com', 1, 95000.00, 'Lead Developer');
INSERT INTO employees (first_name, last_name, email, department_id, salary, job_title) VALUES ('Alice', 'Brown', 'alice.brown@example.com', 2, 65000.00, 'HR Specialist');
INSERT INTO employees (first_name, last_name, email, department_id, salary, job_title) VALUES ('Bob', 'Johnson', 'bob.johnson@example.com', 3, 72000.00, 'Sales Rep');
INSERT INTO employees (first_name, last_name, email, department_id, salary, job_title) VALUES ('Charlie', 'Davis', 'charlie.davis@example.com', 5, 110000.00, 'Lead Researcher');