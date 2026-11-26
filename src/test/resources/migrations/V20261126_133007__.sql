DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS work_logs;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS projects;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS developer_role;

CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    location VARCHAR(100),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    emp_id INTEGER PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE,
    hire_date DATE,
    dept_id INTEGER REFERENCES departments(dept_id),
    salary INTEGER,
    status VARCHAR(20),
    job_title VARCHAR(50),
    office_phone VARCHAR(20),
    emergency_contact VARCHAR(100),
    is_active BOOLEAN DEFAULT TRUE,
    access_level INTEGER
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(100) NOT NULL,
    start_date DATE,
    end_date DATE,
    priority VARCHAR(10),
    description TEXT,
    manager_id INTEGER REFERENCES employees(emp_id),
    budget_allocated NUMERIC(15, 2),
    completion_percentage INTEGER,
    client_name VARCHAR(100),
    department_id INTEGER REFERENCES departments(dept_id)
);

CREATE TABLE work_logs (
    log_id INTEGER PRIMARY KEY,
    emp_id INTEGER REFERENCES employees(emp_id),
    project_id INTEGER REFERENCES projects(project_id),
    hours_worked NUMERIC(5, 2),
    log_date DATE,
    description TEXT,
    approved BOOLEAN DEFAULT FALSE,
    approver_id INTEGER REFERENCES employees(emp_id)
);

CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    emp_id INTEGER REFERENCES employees(emp_id),
    project_id INTEGER REFERENCES projects(project_id),
    assigned_date DATE,
    role_in_project VARCHAR(50),
    is_lead BOOLEAN DEFAULT FALSE
);

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER developer_role WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO project_manager;
GRANT SELECT, INSERT, UPDATE ON employees TO project_manager;
GRANT SELECT, INSERT, UPDATE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE ON work_logs TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO project_manager;

GRANT SELECT ON departments TO developer_role;
GRANT SELECT ON employees TO developer_role;
GRANT SELECT ON projects TO developer_role;
GRANT SELECT, INSERT ON work_logs TO developer_role;
GRANT SELECT ON project_assignments TO developer_role;

INSERT INTO departments (dept_id, dept_name, location, budget) VALUES (1, 'IT', 'Building A', 500000);
INSERT INTO departments (dept_id, dept_name, location, budget) VALUES (2, 'HR', 'Building B', 200000);
INSERT INTO departments (dept_id, dept_name, location, budget) VALUES (3, 'Finance', 'Building C', 350000);

INSERT INTO employees (emp_id, first_name, last_name, email, hire_date, dept_id, salary, job_title) 
VALUES (101, 'Alice', 'Smith', 'alice@company.com', '2020-01-10', 1, 80000, 'Senior Developer');
INSERT INTO employees (emp_id, first_name, last_name, email, hire_date, dept_id, salary, job_title) 
VALUES (102, 'Bob', 'Johnson', 'bob@company.com', '2021-02-15', 1, 70000, 'Junior Developer');
INSERT INTO employees (emp_id, first_name, last_name, email, hire_date, dept_id, salary, job_title) 
VALUES (103, 'Charlie', 'Davis', 'charlie@company.com', '2019-05-20', 2, 65000, 'HR Manager');

INSERT INTO projects (project_id, project_name, start_date, end_date, priority, manager_id, budget_allocated, department_id)
VALUES (501, 'Cloud Migration', '2023-06-01', '2023-12-31', 'High', 101, 100000, 1);
INSERT INTO projects (project_id, project_name, start_date, end_date, priority, manager_id, budget_allocated, department_id)
VALUES (502, 'Payroll Upgrade', '2023-07-01', '2023-09-30', 'Medium', 103, 50000, 2);

INSERT INTO work_logs (log_id, emp_id, project_id, hours_worked, log_date, description)
VALUES (1001, 101, 501, 8.0, '2023-06-02', 'Setup cloud instances');
INSERT INTO work_logs (log_id, emp_id, project_id, hours_worked, log_date, description)
VALUES (1002, 102, 501, 7.5, '2023-06-02', 'Database configuration');

INSERT INTO project_assignments (assignment_id, emp_id, project_id, assigned_date, role_in_project, is_lead)
VALUES (2001, 101, 501, '2023-06-01', 'Lead Architect', TRUE);
INSERT INTO project_assignments (assignment_id, emp_id, project_id, assigned_date, role_in_project, is_lead)
VALUES (2002, 102, 501, '2023-06-01', 'Backend Developer', FALSE);

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(50);
ALTER TABLE employees ADD COLUMN date_of_birth DATE;
ALTER TABLE employees ADD COLUMN street_address VARCHAR(100);
ALTER TABLE employees ADD COLUMN city VARCHAR(50);
ALTER TABLE employees ADD COLUMN postal_code VARCHAR(10);
ALTER TABLE employees ADD COLUMN country VARCHAR(50);
ALTER TABLE projects ADD COLUMN status_code INTEGER;
ALTER TABLE projects ADD COLUMN vendor_name VARCHAR(100);
ALTER TABLE projects ADD COLUMN internal_code VARCHAR(20);
ALTER TABLE work_logs ADD COLUMN task_type VARCHAR(50);
ALTER TABLE departments ADD COLUMN manager_id INTEGER;
ALTER TABLE departments ADD COLUMN category VARCHAR(50);
ALTER TABLE departments ADD COLUMN is_active BOOLEAN;
ALTER TABLE employees ADD COLUMN termination_date DATE;
ALTER TABLE employees ADD COLUMN security_clearance VARCHAR(20);
ALTER TABLE projects ADD COLUMN risk_level VARCHAR(20);
ALTER TABLE projects ADD COLUMN audit_trail_ref VARCHAR(50);
ALTER TABLE work_logs ADD COLUMN reference_url VARCHAR(255);
ALTER TABLE work_logs ADD COLUMN system_flag BOOLEAN;
ALTER TABLE project_assignments ADD COLUMN skill_set TEXT;
ALTER TABLE project_assignments ADD COLUMN allocation_percentage INTEGER;
ALTER TABLE project_assignments ADD COLUMN end_reason VARCHAR(100);
ALTER TABLE departments ADD COLUMN tax_id VARCHAR(50);
ALTER TABLE departments ADD COLUMN region VARCHAR(50);
ALTER TABLE employees ADD COLUMN pension_id VARCHAR(50);
ALTER TABLE employees ADD COLUMN union_member BOOLEAN;
ALTER TABLE projects ADD COLUMN license_key VARCHAR(100);
ALTER TABLE work_logs ADD COLUMN billable_hours BOOLEAN;
ALTER TABLE project_assignments ADD COLUMN reporting_manager_id INTEGER;
ALTER TABLE departments ADD COLUMN operational_hours VARCHAR(50);
ALTER TABLE employees ADD COLUMN blood_type VARCHAR(5);
ALTER TABLE projects ADD COLUMN compliance_standard VARCHAR(50);
ALTER TABLE work_logs ADD COLUMN validation_code VARCHAR(20);
ALTER TABLE project_assignments ADD COLUMN phase_id INTEGER;
ALTER TABLE departments ADD COLUMN cost_center_code VARCHAR(20);
ALTER TABLE employees ADD COLUMN preferred_language VARCHAR(20);
ALTER TABLE projects ADD COLUMN sustainability_score INTEGER;
ALTER TABLE work_logs ADD COLUMN priority_flag BOOLEAN;
ALTER TABLE project_assignments ADD COLUMN cross_functional_role VARCHAR(50);
ALTER TABLE departments ADD COLUMN building_code VARCHAR(10);
ALTER TABLE employees ADD COLUMN emergency_phone VARCHAR(20);
ALTER TABLE projects ADD COLUMN architecture_type VARCHAR(50);
ALTER TABLE work_logs ADD COLUMN session_id VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN override_flag BOOLEAN;
ALTER TABLE departments ADD COLUMN parent_dept_id INTEGER;
ALTER TABLE employees ADD COLUMN driving_license_number VARCHAR(50);
ALTER TABLE projects ADD COLUMN public_facing BOOLEAN;
ALTER TABLE work_logs ADD COLUMN device_type VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN access_rights VARCHAR(50);
ALTER TABLE departments ADD COLUMN safety_rating INTEGER;
ALTER TABLE employees ADD COLUMN home_phone VARCHAR(20);
ALTER TABLE projects ADD COLUMN deployment_env VARCHAR(20);
ALTER TABLE work_logs ADD COLUMN network_ip VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN shadow_user_id INTEGER;
ALTER TABLE departments ADD COLUMN inventory_code VARCHAR(20);
ALTER TABLE employees ADD COLUMN badge_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN patch_version VARCHAR(20);
ALTER TABLE work_logs ADD COLUMN remote_connection BOOLEAN;
ALTER TABLE project_assignments ADD COLUMN training_required BOOLEAN;
ALTER TABLE departments ADD COLUMN floor_number INTEGER;
ALTER TABLE employees ADD COLUMN passport_number VARCHAR(50);
ALTER TABLE projects ADD COLUMN database_schema_name VARCHAR(50);
ALTER TABLE work_logs ADD COLUMN latency_ms INTEGER;
ALTER TABLE project_assignments ADD COLUMN cost_impact_score INTEGER;
ALTER TABLE departments ADD COLUMN utility_account_id VARCHAR(50);
ALTER TABLE employees ADD COLUMN citizenship VARCHAR(50);
ALTER TABLE projects ADD COLUMN storage_bucket_name VARCHAR(50);
ALTER TABLE work_logs ADD COLUMN error_count INTEGER;
ALTER TABLE project_assignments ADD COLUMN security_token VARCHAR(100);
ALTER TABLE departments ADD COLUMN server_room_id VARCHAR(20);
ALTER TABLE employees ADD COLUMN tax_status VARCHAR(20);
ALTER TABLE projects ADD COLUMN encryption_level VARCHAR(20);
ALTER TABLE work_logs ADD COLUMN commit_hash VARCHAR(64);
ALTER TABLE project_assignments ADD COLUMN clearance_level INTEGER;
ALTER TABLE departments ADD COLUMN climate_control_zone VARCHAR(10);
ALTER TABLE employees ADD COLUMN visa_type VARCHAR(20);
ALTER TABLE projects ADD COLUMN backup_policy VARCHAR(50);
ALTER TABLE work_logs ADD COLUMN batch_id VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN remote_access_granted BOOLEAN;
ALTER TABLE departments ADD COLUMN facility_manager_email VARCHAR(100);
ALTER TABLE employees ADD COLUMN veteran_status BOOLEAN;
ALTER TABLE projects ADD COLUMN maintenance_window VARCHAR(50);
ALTER TABLE work_logs ADD COLUMN approval_timestamp TIMESTAMP;
ALTER TABLE project_assignments ADD COLUMN notification_preference VARCHAR(20);
ALTER TABLE departments ADD COLUMN waste_management_code VARCHAR(20);
ALTER TABLE employees ADD COLUMN direct_deposit_routing_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN disaster_recovery_plan_id VARCHAR(50);
ALTER TABLE work_logs ADD COLUMN verification_hash VARCHAR(100);
ALTER TABLE project_assignments ADD COLUMN access_expiry_date DATE;
ALTER TABLE departments ADD COLUMN fire_safety_rating INTEGER;
ALTER TABLE employees ADD COLUMN height_cm INTEGER;
ALTER TABLE projects ADD COLUMN service_level_agreement_code VARCHAR(50);
ALTER TABLE work_logs ADD COLUMN incident_report_ref VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN resource_group_name VARCHAR(50);
ALTER TABLE departments ADD COLUMN cleaning_crew_contact VARCHAR(100);
ALTER TABLE employees ADD COLUMN weight_kg INTEGER;
ALTER TABLE projects ADD COLUMN software_stack_id VARCHAR(50);
ALTER TABLE work_logs ADD COLUMN debugging_mode BOOLEAN;
ALTER TABLE project_assignments ADD COLUMN work_station_id VARCHAR(20);
ALTER TABLE departments ADD COLUMN capacity_max_people INTEGER;
ALTER TABLE employees ADD COLUMN eye_color VARCHAR(20);
ALTER TABLE projects ADD COLUMN uptime_requirement_percent NUMERIC(5, 2);
ALTER TABLE work_logs ADD COLUMN automated_task_id VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN temporary_access_key VARCHAR(50)