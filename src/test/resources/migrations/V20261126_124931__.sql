DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS audits;
DROP USER IF EXISTS hr_manager;
DROP USER IF EXISTS project_lead;
CREATE USER hr_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER project_lead WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    location VARCHAR(255),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    manager_id INTEGER,
    department_code CHAR(5) UNIQUE
);
CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    priority_level INTEGER,
    status VARCHAR(50),
    budget_allocated NUMERIC(15, 2),
    is_internal BOOLEAN DEFAULT FALSE,
    owner_email VARCHAR(255)
);
CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    department_id INTEGER REFERENCES departments(id),
    salary NUMERIC(12, 2),
    hire_date DATE,
    job_title VARCHAR(100),
    is_remote BOOLEAN DEFAULT FALSE,
    ssn_hash VARCHAR(64)
);
CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    employee_id INTEGER REFERENCES employees(id),
    project_id INTEGER REFERENCES projects(id),
    role VARCHAR(100),
    hours_allocated INTEGER,
    assigned_date DATE DEFAULT CURRENT_DATE,
    completion_percentage INTEGER DEFAULT 0
);
CREATE TABLE audits (
    audit_id SERIAL PRIMARY KEY,
    table_name VARCHAR(100),
    action_type VARCHAR(50),
    performed_by VARCHAR(100),
    timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    payload TEXT
);
INSERT INTO departments (name, budget, location, department_code) VALUES ('Engineering', 5000000.00, 'New York', 'ENG01');
INSERT INTO departments (name, budget, location, department_code) VALUES ('Human Resources', 1000000.00, 'London', 'HR001');
INSERT INTO projects (title, description, status, budget_allocated) VALUES ('Cloud Migration', 'Migrate all services to cloud', 'IN_PROGRESS', 250000.00);
INSERT INTO projects (title, description, status, budget_allocated) VALUES ('Security Audit', 'Review of internal access logs', 'PLANNED', 50000.00);
INSERT INTO employees (first_name, last_name, email, department_id, salary) VALUES ('John', 'Doe', 'john.doe@example.com', 1, 95000.00);
INSERT INTO employees (first_name, last_name, email, department_id, salary) VALUES ('Jane', 'Smith', 'jane.smith@example.com', 2, 85000.00);
INSERT INTO project_assignments (employee_id, project_id, role, hours_allocated) VALUES (1, 1, 'Lead Architect', 400);
INSERT INTO project_assignments (employee_id, project_id, role, hours_allocated) VALUES (2, 2, 'Coordinator', 120);
GRANT SELECT, INSERT, UPDATE ON departments TO hr_manager;
GRANT SELECT, INSERT, UPDATE ON employees TO hr_manager;
GRANT SELECT ON projects TO project_lead;
GRANT SELECT, INSERT ON project_assignments TO project_lead;
ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN emergency_contact_phone VARCHAR(20);
ALTER TABLE employees ADD COLUMN remote_work_allowance NUMERIC(10, 2);
ALTER TABLE employees ADD COLUMN preferred_language VARCHAR(10);
ALTER TABLE employees ADD COLUMN vacation_days_remaining INTEGER;
ALTER TABLE projects ADD COLUMN progress_notes TEXT;
ALTER TABLE projects ADD COLUMN compliance_standard VARCHAR(50);
ALTER TABLE projects ADD COLUMN server_cluster_id VARCHAR(50);
ALTER TABLE projects ADD COLUMN data_classification VARCHAR(20);
ALTER TABLE projects ADD COLUMN risk_score INTEGER;
ALTER TABLE project_assignments ADD COLUMN milestone_date DATE;
ALTER TABLE project_assignments ADD COLUMN feedback_score INTEGER;
ALTER TABLE project_assignments ADD COLUMN manager_approval BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN approval_date TIMESTAMP;
ALTER TABLE project_assignments ADD COLUMN internal_note TEXT;
ALTER TABLE departments ADD COLUMN phone_extension VARCHAR(10);
ALTER TABLE departments ADD COLUMN head_count_limit INTEGER;
ALTER TABLE departments ADD COLUMN office_building_name VARCHAR(100);
ALTER TABLE departments ADD COLUMN security_clearance_level INTEGER;
ALTER TABLE departments ADD COLUMN facility_code VARCHAR(10);
ALTER TABLE audits ADD COLUMN severity_level VARCHAR(20);
ALTER TABLE audits ADD COLUMN remote_ip_address VARCHAR(45);
ALTER TABLE audits ADD COLUMN module_name VARCHAR(100);
ALTER TABLE audits ADD COLUMN status_code INTEGER;
ALTER TABLE audits ADD COLUMN user_agent TEXT;
INSERT INTO audits (table_name, action_type, performed_by, severity_level) VALUES ('employees', 'UPDATE', 'system_admin', 'LOW');
INSERT INTO audits (table_name, action_type, performed_by, severity_level) VALUES ('projects', 'INSERT', 'project_lead', 'MEDIUM');
INSERT INTO audits (table_name, action_type, performed_by, severity_level) VALUES ('departments', 'UPDATE', 'hr_manager', 'HIGH');
UPDATE departments SET phone_extension = '101' WHERE department_code = 'ENG01';
UPDATE departments SET phone_extension = '202' WHERE department_code = 'HR001';
UPDATE projects SET compliance_standard = 'ISO-27001' WHERE status = 'IN_PROGRESS';
UPDATE projects SET compliance_standard = 'SOC2' WHERE status = 'PLANNED';
UPDATE employees SET vacation_days_remaining = 20 WHERE salary > 80000;
UPDATE employees SET vacation_days_remaining = 15 WHERE salary <= 80000;
ALTER TABLE employees ALTER COLUMN middle_name SET DEFAULT 'N/A';
ALTER TABLE employees ALTER COLUMN remote_work_allowance SET DEFAULT 0.00;
ALTER TABLE projects ALTER COLUMN data_classification SET DEFAULT 'INTERNAL';
ALTER TABLE projects ALTER COLUMN risk_score SET DEFAULT 0;
ALTER TABLE project_assignments ALTER COLUMN feedback_score SET DEFAULT 0;
ALTER TABLE departments ALTER COLUMN head_count_limit SET DEFAULT 50;
ALTER TABLE audits ALTER COLUMN severity_level SET DEFAULT 'INFO';
ALTER TABLE audits ALTER COLUMN status_code SET DEFAULT 200;
SELECT * FROM employees;
SELECT * FROM projects;
SELECT * FROM departments;
SELECT * FROM project_assignments;
SELECT * FROM audits;