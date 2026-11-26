DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS employee_projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS office_locations;
DROP TABLE IF EXISTS audit_logs;
DROP TABLE IF EXISTS company_assets;
DROP USER IF EXISTS hr_manager;
DROP USER IF EXISTS data_analyst;

CREATE TABLE office_locations (
    location_id INT PRIMARY KEY,
    location_name VARCHAR(255) NOT NULL,
    floor_level INT,
    building_code CHAR(5),
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE departments (
    dept_id INT PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    head_of_department VARCHAR(100),
    budget NUMERIC(15, 2),
    location_id INT REFERENCES office_locations(location_id)
);

CREATE TABLE employees (
    emp_id INT PRIMARY KEY,
    first_name VARCHAR(50),
    last_name VARCHAR(50),
    email VARCHAR(100) UNIQUE,
    hire_date DATE,
    salary NUMERIC(12, 2),
    dept_id INT REFERENCES departments(dept_id),
    job_role VARCHAR(50),
    is_full_time BOOLEAN
);

CREATE TABLE project_tasks (
    task_id INT PRIMARY KEY,
    task_description TEXT,
    priority_level INT,
    estimated_hours INT,
    is_completed BOOLEAN DEFAULT FALSE,
    assigned_to INT REFERENCES employees(emp_id)
);

CREATE TABLE employee_projects (
    assignment_id INT PRIMARY KEY,
    emp_id INT REFERENCES employees(emp_id),
    task_id INT REFERENCES project_tasks(task_id),
    assigned_date DATE,
    due_date DATE
);

CREATE TABLE audit_logs (
    log_id SERIAL PRIMARY KEY,
    event_type VARCHAR(50),
    event_details TEXT,
    occurred_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    user_context VARCHAR(50)
);

CREATE TABLE company_assets (
    asset_id INT PRIMARY KEY,
    asset_name VARCHAR(100),
    purchase_value NUMERIC(12, 2),
    serial_number VARCHAR(100),
    status VARCHAR(20)
);

CREATE USER hr_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER data_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON employees TO hr_manager;
GRANT SELECT, INSERT, UPDATE ON departments TO hr_manager;
GRANT SELECT ON employees TO data_analyst;
GRANT SELECT ON project_tasks TO data_analyst;
GRANT SELECT ON employee_projects TO data_analyst;

INSERT INTO office_locations (location_id, location_name, floor_level, building_code) VALUES (1, 'Main HQ', 1, 'BLD01');
INSERT INTO office_locations (location_id, location_name, floor_level, building_code) VALUES (2, 'West Wing', 2, 'BLD02');
INSERT INTO departments (dept_id, dept_name, head_of_department, budget, location_id) VALUES (10, 'Engineering', 'Alice Smith', 500000.00, 1);
INSERT INTO departments (dept_id, dept_name, head_of_department, budget, location_id) VALUES (20, 'Human Resources', 'Bob Jones', 150000.00, 2);
INSERT INTO employees (emp_id, first_name, last_name, email, hire_date, salary, dept_id, job_role, is_full_time) VALUES (101, 'John', 'Doe', 'john.doe@corp.com', '2022-01-15', 75000.00, 10, 'Developer', TRUE);
INSERT INTO employees (emp_id, first_name, last_name, email, hire_date, salary, dept_id, job_role, is_full_time) VALUES (102, 'Jane', 'Smith', 'jane.smith@corp.com', '2023-03-22', 85000.00, 10, 'Lead Dev', TRUE);
INSERT INTO project_tasks (task_id, task_description, priority_level, estimated_hours, assigned_to) VALUES (501, 'Database Migration', 1, 40, 101);
INSERT INTO project_tasks (task_id, task_description, priority_level, estimated_hours, assigned_to) VALUES (502, 'Security Audit', 2, 20, 102);
INSERT INTO employee_projects (assignment_id, emp_id, task_id, assigned_date, due_date) VALUES (1001, 101, 501, '2024-01-01', '2024-02-01');
INSERT INTO employee_projects (assignment_id, emp_id, task_id, assigned_date, due_date) VALUES (1002, 102, 502, '2024-01-05', '2024-02-15');
INSERT INTO company_assets (asset_id, asset_name, purchase_value, serial_number, status) VALUES (9001, 'Workstation', 2500.00, 'SN-001', 'Active');
INSERT INTO company_assets (asset_id, asset_name, purchase_value, serial_number, status) VALUES (9002, 'Laptop', 1800.00, 'SN-002', 'Active');
INSERT INTO audit_logs (event_type, event_details, user_context) VALUES ('INIT', 'Initial database setup complete', 'admin');
INSERT INTO audit_logs (event_type, event_details, user_context) VALUES ('USER_ADD', 'Created user hr_manager', 'admin');
INSERT INTO audit_logs (event_type, event_details, user_context) VALUES ('USER_ADD', 'Created user data_analyst', 'admin');

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(100);
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE project_tasks ADD COLUMN start_date DATE;
ALTER TABLE company_assets ADD COLUMN maintenance_date DATE;
ALTER TABLE office_locations ADD COLUMN capacity INT;
ALTER TABLE employees ADD COLUMN department_head_id INT;
ALTER TABLE audit_logs ADD COLUMN severity_level INT;
ALTER TABLE departments ADD COLUMN office_zone VARCHAR(10);
ALTER TABLE employees ADD COLUMN preferred_language VARCHAR(20);
ALTER TABLE office_locations ADD COLUMN accessibility_compliant BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN dependency_task_id INT;
ALTER TABLE employees ADD COLUMN office_id INT;
ALTER TABLE departments ADD COLUMN regional_code INT;
ALTER TABLE company_assets ADD COLUMN depreciation_rate NUMERIC(5,2);
ALTER TABLE audit_logs ADD COLUMN request_source VARCHAR(100);
ALTER TABLE employees ADD COLUMN shift_pattern VARCHAR(10);
ALTER TABLE departments ADD COLUMN is_remote_friendly BOOLEAN;
ALTER TABLE office_locations ADD COLUMN parking_spaces INT;
ALTER TABLE project_tasks ADD COLUMN milestone_date DATE;
ALTER TABLE employees ADD COLUMN status VARCHAR(15);
ALTER TABLE departments ADD COLUMN reporting_line VARCHAR(50);
ALTER TABLE company_assets ADD COLUMN warranty_expiry DATE;
ALTER TABLE audit_logs ADD COLUMN session_id VARCHAR(50);
ALTER TABLE office_locations ADD COLUMN climate_control BOOLEAN;
ALTER TABLE employees ADD COLUMN contract_type VARCHAR(20);
ALTER TABLE departments ADD COLUMN cost_center VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN effort_estimate_units VARCHAR(10);
ALTER TABLE company_assets ADD COLUMN vendor_name VARCHAR(50);
ALTER TABLE audit_logs ADD COLUMN client_ip_address VARCHAR(45);
ALTER TABLE employees ADD COLUMN pension_scheme_id INT;
ALTER TABLE departments ADD COLUMN parent_dept_id INT;
ALTER TABLE office_locations ADD COLUMN emergency_exit_count INT;
ALTER TABLE project_tasks ADD COLUMN is_billable BOOLEAN;
ALTER TABLE company_assets ADD COLUMN category VARCHAR(50);
ALTER TABLE audit_logs ADD COLUMN execution_time_ms INT;
ALTER TABLE employees ADD COLUMN security_clearance_level INT;
ALTER TABLE departments ADD COLUMN mission_statement TEXT;
ALTER TABLE office_locations ADD COLUMN server_room_present BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN urgency_factor INT;
ALTER TABLE company_assets ADD COLUMN insurance_provider VARCHAR(50);
ALTER TABLE audit_logs ADD COLUMN affected_rows INT;
ALTER TABLE employees ADD COLUMN last_login_date TIMESTAMP;
ALTER TABLE departments ADD COLUMN access_rights_policy VARCHAR(100);
ALTER TABLE office_locations ADD COLUMN wifi_ssid VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN is_external_task BOOLEAN;
ALTER TABLE company_assets ADD COLUMN disposal_date DATE;
ALTER TABLE audit_logs ADD COLUMN application_version VARCHAR(20);
ALTER TABLE employees ADD COLUMN time_zone VARCHAR(50);
ALTER TABLE departments ADD COLUMN max_headcount INT;
ALTER TABLE office_locations ADD COLUMN smoking_area_permitted BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN completion_percentage INT;
ALTER TABLE company_assets ADD COLUMN purchase_order_number VARCHAR(50);
ALTER TABLE audit_logs ADD COLUMN error_code VARCHAR(20)