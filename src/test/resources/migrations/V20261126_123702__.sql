DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS audit_logs;
DROP USER IF EXISTS application_user;
CREATE USER application_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE employees (
    employee_id INTEGER PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    hire_date DATE DEFAULT CURRENT_DATE,
    salary NUMERIC(12, 2),
    is_active BOOLEAN DEFAULT TRUE,
    department_id INTEGER
);
CREATE TABLE departments (
    department_id INTEGER PRIMARY KEY,
    dept_name VARCHAR(100) UNIQUE,
    manager_id INTEGER,
    location_code VARCHAR(10)
);
CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(200),
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    status VARCHAR(50)
);
CREATE TABLE project_members (
    member_id INTEGER PRIMARY KEY,
    project_id INTEGER,
    employee_id INTEGER,
    role_assigned VARCHAR(50)
);
CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER,
    task_name VARCHAR(255),
    priority_level INTEGER,
    assigned_to INTEGER,
    deadline TIMESTAMP
);
CREATE TABLE audit_logs (
    log_id SERIAL PRIMARY KEY,
    event_type VARCHAR(50),
    event_timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    affected_table VARCHAR(50),
    affected_row_id INTEGER,
    operator_user VARCHAR(100)
);
ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN contact_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN office_floor INTEGER;
ALTER TABLE employees ADD COLUMN internal_rating FLOAT;
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(100);
ALTER TABLE departments ADD COLUMN budget_allocation NUMERIC(15, 2);
ALTER TABLE departments ADD COLUMN building_number INTEGER;
ALTER TABLE departments ADD COLUMN capacity_limit INTEGER;
ALTER TABLE departments ADD COLUMN is_remote_friendly BOOLEAN;
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(20);
ALTER TABLE projects ADD COLUMN priority_score INTEGER;
ALTER TABLE projects ADD COLUMN category VARCHAR(50);
ALTER TABLE projects ADD COLUMN sponsor_name VARCHAR(100);
ALTER TABLE projects ADD COLUMN risk_level VARCHAR(20);
ALTER TABLE projects ADD COLUMN project_lead_id INTEGER;
ALTER TABLE project_members ADD COLUMN join_date DATE;
ALTER TABLE project_members ADD COLUMN hours_allocated NUMERIC(6, 2);
ALTER TABLE project_members ADD COLUMN skill_level VARCHAR(20);
ALTER TABLE project_members ADD COLUMN performance_rating FLOAT;
ALTER TABLE project_members ADD COLUMN last_review_date DATE;
ALTER TABLE project_tasks ADD COLUMN completion_percentage INTEGER;
ALTER TABLE project_tasks ADD COLUMN complexity_factor FLOAT;
ALTER TABLE project_tasks ADD COLUMN is_recurring BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN task_type VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN dependencies VARCHAR(255);
ALTER TABLE audit_logs ADD COLUMN system_module VARCHAR(50);
ALTER TABLE audit_logs ADD COLUMN severity_level VARCHAR(20);
ALTER TABLE audit_logs ADD COLUMN raw_data_snapshot TEXT;
ALTER TABLE audit_logs ADD COLUMN client_ip_address VARCHAR(45);
ALTER TABLE audit_logs ADD COLUMN request_id VARCHAR(100);
GRANT SELECT, INSERT, UPDATE ON ALL TABLES IN SCHEMA public TO application_user;
INSERT INTO departments (department_id, dept_name, location_code, budget_allocation, building_number, capacity_limit, is_remote_friendly, internal_code) VALUES (1, 'Engineering', 'LOC-001', 500000.00, 5, 50, TRUE, 'ENG-01');
INSERT INTO employees (employee_id, first_name, last_name, email, salary, department_id, middle_name, contact_number, office_floor, internal_rating, emergency_contact) VALUES (101, 'John', 'Doe', 'jdoe@corp.com', 95000.00, 1, 'Alexander', '555-0101', 2, 4.5, 'Jane Doe');
INSERT INTO projects (project_id, project_name, budget, start_date, end_date, status, priority_score, category, sponsor_name, risk_level, project_lead_id) VALUES (1, 'Cloud Migration', 120000.00, '2024-01-01', '2024-12-31', 'IN_PROGRESS', 9, 'Infrastructure', 'CTO Office', 'MEDIUM', 101);
INSERT INTO project_members (member_id, project_id, employee_id, role_assigned, join_date, hours_allocated, skill_level, performance_rating, last_review_date) VALUES (1, 1, 101, 'Lead', '2024-01-02', 40.00, 'Senior', 4.8, '2024-06-01');
INSERT INTO project_tasks (task_id, project_id, task_name, priority_level, assigned_to, deadline, completion_percentage, complexity_factor, is_recurring, task_type, dependencies) VALUES (1001, 1, 'Database Setup', 1, 101, '2024-03-01 17:00:00', 100, 1.2, FALSE, 'Technical', 'None');
INSERT INTO audit_logs (event_type, affected_table, affected_row_id, operator_user, system_module, severity_level, raw_data_snapshot, client_ip_address, request_id) VALUES ('INSERT', 'employees', 101, 'admin', 'HR', 'INFO', '{"name": "John Doe"}', '127.0.0.1', 'REQ-99999');