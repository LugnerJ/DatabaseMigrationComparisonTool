DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_user;
DROP ROLE IF EXISTS analyst_user;

CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    location_code VARCHAR(10),
    budget_limit DECIMAL(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE employees (
    emp_id INTEGER PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE,
    dept_id INTEGER REFERENCES departments(dept_id),
    hire_date DATE,
    salary DECIMAL(12, 2),
    job_level INTEGER
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(150) NOT NULL,
    start_date DATE,
    end_date DATE,
    priority_rank INTEGER,
    status_code VARCHAR(20)
);

CREATE TABLE tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_description TEXT,
    assigned_to INTEGER REFERENCES employees(emp_id),
    estimated_hours INTEGER,
    actual_hours INTEGER,
    deadline DATE
);

CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    emp_id INTEGER REFERENCES employees(emp_id),
    project_id INTEGER REFERENCES projects(project_id),
    role_name VARCHAR(50),
    access_level INTEGER
);

CREATE ROLE manager_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE analyst_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

INSERT INTO departments (dept_id, dept_name, location_code, budget_limit) VALUES (1, 'Engineering', 'NYC', 500000.00);
INSERT INTO departments (dept_id, dept_name, location_code, budget_limit) VALUES (2, 'Sales', 'LON', 300000.00);
INSERT INTO departments (dept_id, dept_name, location_code, budget_limit) VALUES (3, 'Marketing', 'BER', 250000.00);
INSERT INTO departments (dept_id, dept_name, location_code, budget_limit) VALUES (4, 'Operations', 'TOK', 400000.00);
INSERT INTO departments (dept_id, dept_name, location_code, budget_limit) VALUES (5, 'HR', 'NYC', 150000.00);

INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, hire_date, salary, job_level) VALUES (101, 'John', 'Doe', 'j.doe@company.com', 1, '2020-01-15', 85000.00, 3);
INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, hire_date, salary, job_level) VALUES (102, 'Jane', 'Smith', 'jane.s@company.com', 1, '2021-03-22', 92000.00, 4);
INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, hire_date, salary, job_level) VALUES (103, 'Bob', 'Johnson', 'b.j@company.com', 2, '2019-11-05', 70000.00, 2);
INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, hire_date, salary, job_level) VALUES (104, 'Alice', 'Brown', 'alice.b@company.com', 3, '2022-06-12', 65000.00, 2);
INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, hire_date, salary, job_level) VALUES (105, 'Charlie', 'Davis', 'c.davis@company.com', 4, '2018-08-30', 75000.00, 3);

INSERT INTO projects (project_id, project_name, start_date, end_date, priority_rank, status_code) VALUES (1, 'Cloud Migration', '2023-01-01', '2023-12-31', 1, 'ACTIVE');
INSERT INTO projects (project_id, project_name, start_date, end_date, priority_rank, status_code) VALUES (2, 'Q1 Sales Campaign', '2023-02-01', '2023-05-01', 2, 'PLANNING');
INSERT INTO projects (project_id, project_name, start_date, end_date, priority_rank, status_code) VALUES (3, 'Global Expansion', '2023-06-01', '2024-06-01', 3, 'ON_HOLD');

INSERT INTO tasks (task_id, project_id, task_description, assigned_to, estimated_hours, actual_hours, deadline) VALUES (1, 1, 'AWS Setup', 101, 40, 35, '2023-02-15');
INSERT INTO tasks (task_id, project_id, task_description, assigned_to, estimated_hours, actual_hours, deadline) VALUES (2, 1, 'DB Schema Design', 102, 80, 75, '2023-03-01');
INSERT INTO tasks (task_id, project_id, task_description, assigned_to, estimated_hours, actual_hours, deadline) VALUES (3, 2, 'Ad Creative', 104, 20, 15, '2023-03-15');

INSERT INTO project_assignments (assignment_id, emp_id, project_id, role_name, access_level) VALUES (1, 101, 1, 'Lead Dev', 5);
INSERT INTO project_assignments (assignment_id, emp_id, project_id, role_name, access_level) VALUES (2, 102, 1, 'Architect', 5);
INSERT INTO project_assignments (assignment_id, emp_id, project_id, role_name, access_level) VALUES (3, 104, 2, 'Designer', 3);

GRANT SELECT ON departments, employees, projects, tasks, project_assignments TO analyst_user;
GRANT SELECT, INSERT, UPDATE ON departments, employees, projects, tasks, project_assignments TO manager_user;

ALTER TABLE departments ADD COLUMN department_head VARCHAR(100);
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN sponsor_name VARCHAR(100);
ALTER TABLE tasks ADD COLUMN severity_score INTEGER;
ALTER TABLE project_assignments ADD COLUMN is_primary BOOLEAN;
ALTER TABLE departments ADD COLUMN tax_id VARCHAR(50);
ALTER TABLE employees ADD COLUMN home_address TEXT;
ALTER TABLE projects ADD COLUMN budget_total DECIMAL(15, 2);
ALTER TABLE tasks ADD COLUMN dependency_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN comments TEXT;
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(20);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(100);
ALTER TABLE projects ADD COLUMN risk_rating INTEGER;
ALTER TABLE tasks ADD COLUMN quality_rating INTEGER;
ALTER TABLE project_assignments ADD COLUMN hours_allocated INTEGER;
ALTER TABLE departments ADD COLUMN region VARCHAR(50);
ALTER TABLE employees ADD COLUMN secondary_email VARCHAR(100);
ALTER TABLE projects ADD COLUMN documentation_link TEXT;
ALTER TABLE tasks ADD COLUMN approval_date DATE;
ALTER TABLE project_assignments ADD COLUMN start_assignment DATE;
ALTER TABLE departments ADD COLUMN floor_number INTEGER;
ALTER TABLE employees ADD COLUMN employee_type VARCHAR(20);
ALTER TABLE projects ADD COLUMN phase_name VARCHAR(50);
ALTER TABLE tasks ADD COLUMN task_type VARCHAR(30);
ALTER TABLE project_assignments ADD COLUMN billing_rate DECIMAL(10, 2);
ALTER TABLE departments ADD COLUMN office_hours TEXT;
ALTER TABLE employees ADD COLUMN manager_id INTEGER;
ALTER TABLE projects ADD COLUMN fiscal_year INTEGER;
ALTER TABLE tasks ADD COLUMN retry_count INTEGER;
ALTER TABLE project_assignments ADD COLUMN vacation_flag BOOLEAN;
ALTER TABLE departments ADD COLUMN site_manager VARCHAR(100);
ALTER TABLE employees ADD COLUMN nationality VARCHAR(50);
ALTER TABLE projects ADD COLUMN delivery_lead VARCHAR(100);
ALTER TABLE tasks ADD COLUMN validation_code VARCHAR(20);
ALTER TABLE project_assignments ADD COLUMN performance_score INTEGER;
ALTER TABLE departments ADD COLUMN parking_spot VARCHAR(20);
ALTER TABLE employees ADD COLUMN blood_type VARCHAR(5);
ALTER TABLE projects ADD COLUMN stakeholder_list TEXT;
ALTER TABLE tasks ADD COLUMN audit_trail TEXT;
ALTER TABLE project_assignments ADD COLUMN overtime_eligible BOOLEAN;
ALTER TABLE departments ADD COLUMN cleaning_crew VARCHAR(100);
ALTER TABLE employees ADD COLUMN language_spoken VARCHAR(50);
ALTER TABLE projects ADD COLUMN milestone_count INTEGER;
ALTER TABLE tasks ADD COLUMN priority_code VARCHAR(10);
ALTER TABLE project_assignments ADD COLUMN remote_work BOOLEAN;
ALTER TABLE departments ADD COLUMN security_level VARCHAR(20);
ALTER TABLE employees ADD COLUMN certification_level VARCHAR(50);
ALTER TABLE projects ADD COLUMN version_number VARCHAR(10);
ALTER TABLE tasks ADD COLUMN completion_percentage INTEGER;
ALTER TABLE project_assignments ADD COLUMN travel_required BOOLEAN;
ALTER TABLE departments ADD COLUMN emergency_contact_no VARCHAR(20);
ALTER TABLE employees ADD COLUMN fitness_membership BOOLEAN;
ALTER TABLE projects ADD COLUMN client_reference VARCHAR(50);
ALTER TABLE tasks ADD COLUMN block_reason TEXT;
ALTER TABLE project_assignments ADD COLUMN team_lead_id INTEGER;
ALTER TABLE departments ADD COLUMN power_consumption_kwh DECIMAL(10, 2);
ALTER TABLE employees ADD COLUMN salary_currency VARCHAR(5);
ALTER TABLE projects ADD COLUMN cloud_infrastructure_id VARCHAR(50);
ALTER TABLE tasks ADD COLUMN hardware_id VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN equipment_id VARCHAR(50);
ALTER TABLE departments ADD COLUMN ventilation_code VARCHAR(10);
ALTER TABLE employees ADD COLUMN union_member BOOLEAN;
ALTER TABLE projects ADD COLUMN server_cluster_id VARCHAR(50);
ALTER TABLE tasks ADD COLUMN network_priority INTEGER;
ALTER TABLE project_assignments ADD COLUMN insurance_provider VARCHAR(50);
ALTER TABLE departments ADD COLUMN wifi_ssid VARCHAR(50);
ALTER TABLE employees ADD COLUMN vacation_days_remaining INTEGER;
ALTER TABLE projects ADD COLUMN architecture_diagram_path TEXT;
ALTER TABLE tasks ADD COLUMN cpu_utilization_percent INTEGER;
ALTER TABLE project_assignments ADD COLUMN security_clearance_id VARCHAR(50);
ALTER TABLE departments ADD COLUMN cafeteria_budget DECIMAL(10, 2);
ALTER TABLE employees ADD COLUMN gender VARCHAR(10);
ALTER TABLE projects ADD COLUMN target_market VARCHAR(50);
ALTER TABLE tasks ADD COLUMN memory_usage_mb INTEGER;
ALTER TABLE project_assignments ADD COLUMN special_permit_id VARCHAR(50);
ALTER TABLE departments ADD COLUMN main_contact_person VARCHAR(100);
ALTER TABLE employees ADD COLUMN dietary_restriction TEXT;
ALTER TABLE projects ADD COLUMN competitor_name VARCHAR(50);
ALTER TABLE tasks ADD COLUMN log_file_location TEXT;
ALTER TABLE project_assignments ADD COLUMN shift_assignment VARCHAR(20);
ALTER TABLE departments ADD COLUMN access_key_id VARCHAR(50);
ALTER TABLE employees ADD COLUMN pension_id VARCHAR(50);
ALTER TABLE projects ADD COLUMN vendor_name VARCHAR(50);
ALTER TABLE tasks ADD COLUMN automation_script_path TEXT;
ALTER TABLE project_assignments ADD COLUMN workstation_id VARCHAR(20);
ALTER TABLE departments ADD COLUMN fire_safety_officer VARCHAR(50);
ALTER TABLE employees ADD COLUMN entry_permit_no VARCHAR(50);
ALTER TABLE projects ADD COLUMN public_facing BOOLEAN;
ALTER TABLE tasks ADD COLUMN debug_flag BOOLEAN;
ALTER TABLE project_assignments ADD COLUMN vehicle_plate_no VARCHAR(20);
ALTER TABLE departments ADD COLUMN inventory_id VARCHAR(50);
ALTER TABLE employees ADD COLUMN social_security_no VARCHAR(20);
ALTER TABLE projects ADD COLUMN environment_type VARCHAR(20);
ALTER TABLE tasks ADD COLUMN batch_id VARCHAR(20);
ALTER TABLE project_assignments ADD COLUMN access_card_no VARCHAR(20);
ALTER TABLE departments ADD COLUMN archive_path TEXT;
ALTER TABLE employees ADD COLUMN time_zone VARCHAR(50);
ALTER TABLE projects ADD COLUMN security_protocol_id VARCHAR(20);
ALTER TABLE tasks ADD COLUMN execution_priority INTEGER;
ALTER TABLE project_assignments ADD COLUMN notification_preference VARCHAR(20)