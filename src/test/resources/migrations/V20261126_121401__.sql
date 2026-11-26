DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS employee_tasks;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS audit_logs;
DROP USER IF EXISTS application_user;
DROP USER IF EXISTS reporting_user;
CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    code VARCHAR(10) UNIQUE NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    manager_id INT,
    budget NUMERIC(15, 2),
    location_region VARCHAR(100),
    department_head_email VARCHAR(255)
);
CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    title VARCHAR(500) NOT NULL,
    description TEXT,
    start_date DATE DEFAULT CURRENT_DATE,
    end_date DATE,
    status VARCHAR(50),
    priority_level INT,
    internal_ref_code UUID DEFAULT gen_random_uuid(),
    budget_allocated NUMERIC(15, 2),
    is_confidential BOOLEAN DEFAULT FALSE
);
CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    department_id INT REFERENCES departments(id),
    hire_date DATE,
    salary INT,
    job_title VARCHAR(100),
    is_remote BOOLEAN DEFAULT FALSE,
    office_floor INT,
    emergency_contact_phone VARCHAR(20)
);
CREATE TABLE employee_tasks (
    task_id SERIAL PRIMARY KEY,
    employee_id INT REFERENCES employees(id),
    task_description TEXT,
    assigned_date TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    due_date TIMESTAMP WITH TIME ZONE,
    is_completed BOOLEAN DEFAULT FALSE,
    effort_hours INT,
    category VARCHAR(50),
    complexity_score INT
);
CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(id),
    employee_id INT REFERENCES employees(id),
    role_assigned VARCHAR(100),
    allocation_percentage INT,
    assignment_start DATE,
    assignment_end DATE,
    is_active BOOLEAN DEFAULT TRUE
);
CREATE TABLE audit_logs (
    log_id SERIAL PRIMARY KEY,
    action_type VARCHAR(50),
    table_affected VARCHAR(100),
    performed_by VARCHAR(100),
    timestamp_recorded TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    details TEXT,
    is_critical BOOLEAN DEFAULT FALSE,
    session_id UUID
);
CREATE USER application_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER reporting_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO application_user;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO reporting_user;
INSERT INTO departments (name, code, budget, location_region) VALUES ('Engineering', 'ENG', 500000.00, 'North');
INSERT INTO departments (name, code, budget, location_region) VALUES ('Marketing', 'MKT', 250000.00, 'West');
INSERT INTO departments (name, code, budget, location_region) VALUES ('Sales', 'SLS', 300000.00, 'East');
INSERT INTO projects (title, status, priority_level) VALUES ('Cloud Migration', 'IN_PROGRESS', 1);
INSERT INTO projects (title, status, priority_level) VALUES ('Data Warehouse', 'PLANNING', 2);
INSERT INTO employees (first_name, last_name, email, department_id, salary) VALUES ('John', 'Doe', 'john.doe@example.com', 1, 95000);
INSERT INTO employees (first_name, last_name, email, department_id, salary) VALUES ('Jane', 'Smith', 'jane.smith@example.com', 2, 85000);
INSERT INTO employee_tasks (employee_id, task_description, effort_hours, complexity_score) VALUES (1, 'Setup Database', 10, 5);
INSERT INTO employee_tasks (employee_id, task_description, effort_hours, complexity_score) VALUES (2, 'Draft Content', 5, 2);
INSERT INTO project_assignments (project_id, employee_id, role_assigned, allocation_percentage) VALUES (1, 1, 'Lead Developer', 100);
INSERT INTO project_assignments (project_id, employee_id, role_assigned, allocation_percentage) VALUES (2, 2, 'Marketing Lead', 50);
INSERT INTO audit_logs (action_type, table_affected, performed_by, details) VALUES ('INSERT', 'employees', 'admin', 'Created new employee record');
INSERT INTO audit_logs (action_type, table_affected, performed_by, details) VALUES ('INSERT', 'projects', 'admin', 'Initialized new project');
ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN social_security_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN passport_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN secondary_email VARCHAR(255);
ALTER TABLE employees ADD COLUMN birth_date DATE;
ALTER TABLE employees ADD COLUMN blood_type VARCHAR(5);
ALTER TABLE employees ADD COLUMN years_of_experience INT;
ALTER TABLE employees ADD COLUMN languages_spoken TEXT;
ALTER TABLE projects ADD COLUMN version_number VARCHAR(10);
ALTER TABLE projects ADD COLUMN approved_by VARCHAR(100);
ALTER TABLE projects ADD COLUMN funding_source VARCHAR(100);
ALTER TABLE projects ADD COLUMN risks_identified TEXT;
ALTER TABLE projects ADD COLUMN milestones_count INT;
ALTER TABLE projects ADD COLUMN website_url VARCHAR(255);
ALTER TABLE projects ADD COLUMN repo_url VARCHAR(255);
ALTER TABLE departments ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE departments ADD COLUMN fax_number VARCHAR(20);
ALTER TABLE departments ADD COLUMN office_building VARCHAR(100);
ALTER TABLE departments ADD COLUMN room_number VARCHAR(10);
ALTER TABLE departments ADD COLUMN mailing_address TEXT;
ALTER TABLE departments ADD COLUMN tax_id VARCHAR(50);
ALTER TABLE employee_tasks ADD COLUMN priority_string VARCHAR(20);
ALTER TABLE employee_tasks ADD COLUMN feedback TEXT;
ALTER TABLE employee_tasks ADD COLUMN is_billable BOOLEAN DEFAULT TRUE;
ALTER TABLE employee_tasks ADD COLUMN associated_client VARCHAR(100);
ALTER TABLE employee_tasks ADD COLUMN original_due_date TIMESTAMP WITH TIME ZONE;
ALTER TABLE employee_tasks ADD COLUMN current_status_update TEXT;
ALTER TABLE employee_tasks ADD COLUMN supervisor_comment TEXT;
ALTER TABLE project_assignments ADD COLUMN cost_center VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN billable_rate NUMERIC(10, 2);
ALTER TABLE project_assignments ADD COLUMN bonus_percentage INT;
ALTER TABLE project_assignments ADD COLUMN reporting_manager_id INT;
ALTER TABLE project_assignments ADD COLUMN internal_notes TEXT;
ALTER TABLE audit_logs ADD COLUMN ip_address VARCHAR(45);
ALTER TABLE audit_logs ADD COLUMN browser_info TEXT;
ALTER TABLE audit_logs ADD COLUMN request_method VARCHAR(10);
ALTER TABLE audit_logs ADD COLUMN response_code INT;
ALTER TABLE audit_logs ADD COLUMN execution_time_ms INT;
ALTER TABLE audit_logs ADD COLUMN error_message TEXT;
ALTER TABLE audit_logs ADD COLUMN stack_trace TEXT;
ALTER TABLE audit_logs ADD COLUMN environment VARCHAR(20);