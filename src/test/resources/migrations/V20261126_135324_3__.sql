DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS audit_logs;
DROP TABLE IF EXISTS company_meta;
DROP USER IF EXISTS hr_admin;
DROP USER IF EXISTS data_analyst;

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP
);

CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    department_id INTEGER REFERENCES departments(id),
    hire_date DATE NOT NULL,
    salary INTEGER,
    is_active BOOLEAN DEFAULT TRUE,
    performance_rating INTEGER
);

CREATE TABLE project_assignments (
    id SERIAL PRIMARY KEY,
    employee_id INTEGER REFERENCES employees(id),
    project_name VARCHAR(255),
    start_date DATE,
    end_date DATE,
    hours_allocated INTEGER,
    complexity_level VARCHAR(50)
);

CREATE TABLE audit_logs (
    log_id SERIAL PRIMARY KEY,
    action_type VARCHAR(50),
    table_name VARCHAR(100),
    performed_by VARCHAR(100),
    execution_time TIMESTAMP,
    status_code INTEGER,
    description TEXT
);

CREATE TABLE company_meta (
    key_name VARCHAR(100) PRIMARY KEY,
    key_value TEXT,
    last_modified TIMESTAMP
);

CREATE USER hr_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER data_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO hr_admin;
GRANT SELECT, INSERT, UPDATE ON employees TO hr_admin;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO hr_admin;
GRANT SELECT ON departments TO data_analyst;
GRANT SELECT ON employees TO data_analyst;
GRANT SELECT ON project_assignments TO data_analyst;
GRANT SELECT ON audit_logs TO data_analyst;

INSERT INTO departments (name, budget) VALUES ('Engineering', 500000);
INSERT INTO departments (name, budget) VALUES ('Human Resources', 150000);
INSERT INTO departments (name, budget) VALUES ('Marketing', 250000);
INSERT INTO departments (name, budget) VALUES ('Finance', 300000);
INSERT INTO departments (name, budget) VALUES ('Operations', 400000);

INSERT INTO employees (first_name, last_name, email, department_id, hire_date, salary, performance_rating) 
VALUES ('Alice', 'Smith', 'alice.smith@company.com', 1, '2020-01-15', 95000, 5);
INSERT INTO employees (first_name, last_name, email, department_id, hire_date, salary, performance_rating) 
VALUES ('Bob', 'Johnson', 'bob.johnson@company.com', 1, '2021-03-22', 88000, 4);
INSERT INTO employees (first_name, last_name, email, department_id, hire_date, salary, performance_rating) 
VALUES ('Charlie', 'Davis', 'charlie.davis@company.com', 2, '2019-06-10', 75000, 3);
INSERT INTO employees (first_name, last_name, email, department_id, hire_date, salary, performance_rating) 
VALUES ('Diana', 'Evans', 'diana.evans@company.com', 3, '2022-08-01', 82000, 4);

INSERT INTO project_assignments (employee_id, project_name, start_date, hours_allocated, complexity_level) 
VALUES (1, 'Cloud Migration', '2023-01-01', 120, 'High');
INSERT INTO project_assignments (employee_id, project_name, start_date, hours_allocated, complexity_level) 
VALUES (2, 'Database Optimization', '2023-02-15', 80, 'Medium');
INSERT INTO project_assignments (employee_id, project_name, start_date, hours_allocated, complexity_level) 
VALUES (3, 'Recruitment Drive', '2023-03-01', 40, 'Low');

INSERT INTO audit_logs (action_type, table_name, performed_by, execution_time, status_code, description)
VALUES ('INSERT', 'employees', 'system_admin', CURRENT_TIMESTAMP, 200, 'Initial bulk import of employees');

INSERT INTO company_meta (key_name, key_value, last_modified) VALUES ('region', 'NorthAmerica', CURRENT_TIMESTAMP);
INSERT INTO company_meta (key_name, key_value, last_modified) VALUES ('version', '1.0.4', CURRENT_TIMESTAMP);

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE employees ADD COLUMN office_location VARCHAR(100);
ALTER TABLE employees ADD COLUMN is_remote BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN social_security_last4 INTEGER;
ALTER TABLE employees ADD COLUMN vacation_days_remaining INTEGER DEFAULT 20;
ALTER TABLE employees ADD COLUMN education_level VARCHAR(100);
ALTER TABLE employees ADD COLUMN certifications TEXT;
ALTER TABLE employees ADD COLUMN github_handle VARCHAR(100);

ALTER TABLE departments ADD COLUMN manager_id INTEGER;
ALTER TABLE departments ADD COLUMN floor_number INTEGER;
ALTER TABLE departments ADD COLUMN is_open_plan BOOLEAN DEFAULT TRUE;
ALTER TABLE departments ADD COLUMN company_branch VARCHAR(100);
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE departments ADD COLUMN contact_email VARCHAR(255);
ALTER TABLE departments ADD COLUMN office_extension INTEGER;
ALTER TABLE departments ADD COLUMN requires_security_clearance BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN project_capacity INTEGER;
ALTER TABLE departments ADD COLUMN region_code VARCHAR(10);

ALTER TABLE project_assignments ADD COLUMN priority_rank INTEGER;
ALTER TABLE project_assignments ADD COLUMN budget_estimate INTEGER;
ALTER TABLE project_assignments ADD COLUMN is_client_facing BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN external_vendor_name VARCHAR(255);
ALTER TABLE project_assignments ADD COLUMN status_label VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN last_review_date DATE;
ALTER TABLE project_assignments ADD COLUMN tech_stack TEXT;
ALTER TABLE project_assignments ADD COLUMN dependency_list TEXT;
ALTER TABLE project_assignments ADD COLUMN milestone_count INTEGER;
ALTER TABLE project_assignments ADD COLUMN notes TEXT;

ALTER TABLE audit_logs ADD COLUMN ip_address VARCHAR(45);
ALTER TABLE audit_logs ADD COLUMN user_agent VARCHAR(255);
ALTER TABLE audit_logs ADD COLUMN request_id UUID;
ALTER TABLE audit_logs ADD COLUMN session_id VARCHAR(100);
ALTER TABLE audit_logs ADD COLUMN query_text TEXT;
ALTER TABLE audit_logs ADD COLUMN execution_ms INTEGER;
ALTER TABLE audit_logs ADD COLUMN affected_rows INTEGER;
ALTER TABLE audit_logs ADD COLUMN environment VARCHAR(50);
ALTER TABLE audit_logs ADD COLUMN server_id VARCHAR(50);
ALTER TABLE audit_logs ADD COLUMN error_message TEXT;

ALTER TABLE company_meta ADD COLUMN created_by VARCHAR(100);
ALTER TABLE company_meta ADD COLUMN is_locked BOOLEAN DEFAULT FALSE;
ALTER TABLE company_meta ADD COLUMN access_level INTEGER;
ALTER TABLE company_meta ADD COLUMN department_restricted VARCHAR(100);
ALTER TABLE company_meta ADD COLUMN display_order INTEGER;
ALTER TABLE company_meta ADD COLUMN category VARCHAR(100);
ALTER TABLE company_meta ADD COLUMN tags TEXT;
ALTER TABLE company_meta ADD COLUMN environment_type VARCHAR(50);
ALTER TABLE company_meta ADD COLUMN sync_enabled BOOLEAN DEFAULT TRUE;
ALTER TABLE company_meta ADD COLUMN archive_status BOOLEAN DEFAULT FALSE;