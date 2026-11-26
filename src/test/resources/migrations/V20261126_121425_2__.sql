DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS staff_member;

CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    location VARCHAR(100),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    emp_id INTEGER PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE,
    salary NUMERIC(12, 2),
    hire_date DATE,
    dept_id INTEGER REFERENCES departments(dept_id)
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(150) NOT NULL,
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    status VARCHAR(20)
);

CREATE TABLE tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_description TEXT,
    priority INTEGER,
    estimated_hours INTEGER
);

CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    emp_id INTEGER REFERENCES employees(emp_id),
    project_id INTEGER REFERENCES projects(project_id),
    role VARCHAR(50),
    assigned_date DATE
);

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER staff_member WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON tasks TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_assignments TO project_manager;

GRANT SELECT ON departments TO staff_member;
GRANT SELECT ON employees TO staff_member;
GRANT SELECT ON projects TO staff_member;
GRANT SELECT ON tasks TO staff_member;
GRANT SELECT ON project_assignments TO staff_member;

INSERT INTO departments (dept_id, dept_name, location) VALUES (1, 'Engineering', 'Building A');
INSERT INTO departments (dept_id, dept_name, location) VALUES (2, 'Marketing', 'Building B');
INSERT INTO departments (dept_id, dept_name, location) VALUES (3, 'HR', 'Building C');
INSERT INTO departments (dept_id, dept_name, location) VALUES (4, 'Finance', 'Building D');
INSERT INTO departments (dept_id, dept_name, location) VALUES (5, 'Sales', 'Building E');

INSERT INTO employees (emp_id, first_name, last_name, email, salary, hire_date, dept_id) VALUES (101, 'John', 'Doe', 'j.doe@company.com', 75000, '2020-01-15', 1);
INSERT INTO employees (emp_id, first_name, last_name, email, salary, hire_date, dept_id) VALUES (102, 'Jane', 'Smith', 'j.smith@company.com', 82000, '2019-03-22', 1);
INSERT INTO employees (emp_id, first_name, last_name, email, salary, hire_date, dept_id) VALUES (103, 'Alice', 'Brown', 'a.brown@company.com', 65000, '2021-06-10', 2);
INSERT INTO employees (emp_id, first_name, last_name, email, salary, hire_date, dept_id) VALUES (104, 'Bob', 'White', 'b.white@company.com', 70000, '2020-11-05', 2);
INSERT INTO employees (emp_id, first_name, last_name, email, salary, hire_date, dept_id) VALUES (105, 'Charlie', 'Davis', 'c.davis@company.com', 95000, '2018-09-12', 4);

INSERT INTO projects (project_id, project_name, budget, start_date, end_date, status) VALUES (1001, 'Migration Alpha', 500000, '2023-01-01', '2023-12-31', 'Active');
INSERT INTO projects (project_id, project_name, budget, start_date, end_date, status) VALUES (1002, 'Security Beta', 750000, '2023-06-01', '2024-06-01', 'Planned');
INSERT INTO projects (project_id, project_name, budget, start_date, end_date, status) VALUES (1003, 'Infrastructure Gamma', 1200000, '2024-01-01', '2025-01-01', 'Proposed');
INSERT INTO projects (project_id, project_name, budget, start_date, end_date, status) VALUES (1004, 'Cloud Delta', 300000, '2023-02-15', '2023-08-15', 'Completed');
INSERT INTO projects (project_id, project_name, budget, start_date, end_date, status) VALUES (1005, 'Data Epsilon', 900000, '2023-10-01', '2024-10-01', 'Active');

INSERT INTO tasks (task_id, project_id, task_description, priority, estimated_hours) VALUES (1, 1001, 'Initial Analysis', 1, 40);
INSERT INTO tasks (task_id, project_id, task_description, priority, estimated_hours) VALUES (2, 1001, 'Database Schema Design', 1, 80);
INSERT INTO tasks (task_id, project_id, task_description, priority, estimated_hours) VALUES (3, 1002, 'Firewall Setup', 2, 120);
INSERT INTO tasks (task_id, project_id, task_description, priority, estimated_hours) VALUES (4, 1002, 'SSL Configuration', 2, 60);
INSERT INTO tasks (task_id, project_id, task_description, priority, estimated_hours) VALUES (5, 1004, 'Data Migration', 3, 200);

INSERT INTO project_assignments (assignment_id, emp_id, project_id, role, assigned_date) VALUES (1, 101, 1001, 'Lead Developer', '2023-01-05');
INSERT INTO project_assignments (assignment_id, emp_id, project_id, role, assigned_date) VALUES (2, 102, 1001, 'Database Admin', '2023-01-05');
INSERT INTO project_assignments (assignment_id, emp_id, project_id, role, assigned_date) VALUES (3, 103, 1002, 'Security Analyst', '2023-06-05');
INSERT INTO project_assignments (assignment_id, emp_id, project_id, role, assigned_date) VALUES (4, 104, 1002, 'System Engineer', '2023-06-05');
INSERT INTO project_assignments (assignment_id, emp_id, project_id, role, assigned_date) VALUES (5, 105, 1004, 'Finance Auditor', '2023-02-20');

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(50);
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN manager_id INTEGER;
ALTER TABLE projects ADD COLUMN priority_level INTEGER;
ALTER TABLE tasks ADD COLUMN created_by INTEGER;
ALTER TABLE tasks ADD COLUMN due_date DATE;
ALTER TABLE departments ADD COLUMN budget_limit NUMERIC(15, 2);
ALTER TABLE departments ADD COLUMN active BOOLEAN DEFAULT TRUE;
ALTER TABLE projects ADD COLUMN region VARCHAR(50);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(100);
ALTER TABLE employees ADD COLUMN active_status BOOLEAN DEFAULT TRUE;
ALTER TABLE projects ADD COLUMN owner_dept INTEGER;
ALTER TABLE tasks ADD COLUMN assigned_to INTEGER;
ALTER TABLE project_assignments ADD COLUMN hours_worked NUMERIC(6, 2);
ALTER TABLE project_assignments ADD COLUMN completion_percentage INTEGER;
ALTER TABLE departments ADD COLUMN head_of_department INTEGER;
ALTER TABLE employees ADD COLUMN address_line1 VARCHAR(255);
ALTER TABLE employees ADD COLUMN city VARCHAR(100);
ALTER TABLE employees ADD COLUMN state VARCHAR(50);
ALTER TABLE employees ADD COLUMN zip_code VARCHAR(20);
ALTER TABLE projects ADD COLUMN complexity_score INTEGER;
ALTER TABLE projects ADD COLUMN client_name VARCHAR(150);
ALTER TABLE tasks ADD COLUMN task_type VARCHAR(50);
ALTER TABLE tasks ADD COLUMN dependencies_list TEXT;
ALTER TABLE project_assignments ADD COLUMN supervisor_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN performance_rating INTEGER;
ALTER TABLE departments ADD COLUMN phone_extension VARCHAR(10);
ALTER TABLE departments ADD COLUMN is_remote BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN social_security_last4 VARCHAR(4);
ALTER TABLE employees ADD COLUMN marriage_status VARCHAR(20);
ALTER TABLE projects ADD COLUMN project_notes TEXT;
ALTER TABLE projects ADD COLUMN risk_level VARCHAR(20);
ALTER TABLE tasks ADD COLUMN milestone_marker BOOLEAN DEFAULT FALSE;
ALTER TABLE tasks ADD COLUMN effort_category VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN notes TEXT;
ALTER TABLE project_assignments ADD COLUMN access_level VARCHAR(20);
ALTER TABLE departments ADD COLUMN audit_code VARCHAR(10);
ALTER TABLE departments ADD COLUMN department_code VARCHAR(10);
ALTER TABLE employees ADD COLUMN employee_type VARCHAR(20);
ALTER TABLE employees ADD COLUMN performance_review_date DATE;
ALTER TABLE projects ADD COLUMN launch_date DATE;
ALTER TABLE projects ADD COLUMN phase VARCHAR(50);
ALTER TABLE tasks ADD COLUMN complexity VARCHAR(20);
ALTER TABLE tasks ADD COLUMN feedback_required BOOLEAN DEFAULT TRUE;
ALTER TABLE project_assignments ADD COLUMN location_preference VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN remote_status BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN access_code INTEGER;
ALTER TABLE departments ADD COLUMN storage_capacity_gb INTEGER;
ALTER TABLE employees ADD COLUMN last_promotion_date DATE;
ALTER TABLE employees ADD COLUMN training_hours_completed INTEGER;
ALTER TABLE projects ADD COLUMN documentation_link TEXT;
ALTER TABLE projects ADD COLUMN stakeholder_emails TEXT;
ALTER TABLE tasks ADD COLUMN review_status VARCHAR(20);
ALTER TABLE tasks ADD COLUMN tags TEXT;
ALTER TABLE project_assignments ADD COLUMN clearance_level INTEGER;
ALTER TABLE project_assignments ADD COLUMN equipment_required TEXT;
ALTER TABLE departments ADD COLUMN internal_mail_stop VARCHAR(50);
ALTER TABLE departments ADD COLUMN maintenance_schedule TEXT;
ALTER TABLE employees ADD COLUMN certification_level VARCHAR(50);
ALTER TABLE employees ADD COLUMN language_spoken VARCHAR(50);
ALTER TABLE projects ADD COLUMN legal_compliance_check BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN vendor_name VARCHAR(150);
ALTER TABLE tasks ADD COLUMN verification_step_needed BOOLEAN DEFAULT TRUE;
ALTER TABLE tasks ADD COLUMN archival_status BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN travel_requirement BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN availability_percent INTEGER;
ALTER TABLE departments ADD COLUMN facility_manager_email VARCHAR(150);
ALTER TABLE departments ADD COLUMN building_code VARCHAR(20);
ALTER TABLE employees ADD COLUMN years_of_service INTEGER;
ALTER TABLE employees ADD COLUMN bonus_tier VARCHAR(20);
ALTER TABLE projects ADD COLUMN environmental_impact_score INTEGER;
ALTER TABLE projects ADD COLUMN sustainability_rating VARCHAR(10);
ALTER TABLE tasks ADD COLUMN validation_code VARCHAR(50);
ALTER TABLE tasks ADD COLUMN sequence_number INTEGER;
ALTER TABLE project_assignments ADD COLUMN shift_type VARCHAR(20);
ALTER TABLE project_assignments ADD COLUMN work_from_home_days INTEGER;
ALTER TABLE departments ADD COLUMN cost_center_id VARCHAR(50);
ALTER TABLE departments ADD COLUMN gl_account_number VARCHAR(50);
ALTER TABLE employees ADD COLUMN passport_number VARCHAR(50);
ALTER TABLE employees ADD COLUMN license_plate VARCHAR(20);
ALTER TABLE projects ADD COLUMN target_market VARCHAR(100);
ALTER TABLE projects ADD COLUMN industry_segment VARCHAR(100);
ALTER TABLE tasks ADD COLUMN completion_verified_by INTEGER;
ALTER TABLE tasks ADD COLUMN quality_score INTEGER;
ALTER TABLE project_assignments ADD COLUMN onboarding_status VARCHAR(20);
ALTER TABLE project_assignments ADD COLUMN exit_interview_date DATE;
ALTER TABLE departments ADD COLUMN tax_id VARCHAR(50);
ALTER TABLE departments ADD COLUMN fiscal_year_start DATE;
ALTER TABLE employees ADD COLUMN blood_type VARCHAR(5);
ALTER TABLE employees ADD COLUMN health_insurance_id VARCHAR(50);
ALTER TABLE projects ADD COLUMN contract_id VARCHAR(50);
ALTER TABLE projects ADD COLUMN payment_terms VARCHAR(100);
ALTER TABLE tasks ADD COLUMN error_count INTEGER;
ALTER TABLE tasks ADD COLUMN retry_allowed BOOLEAN DEFAULT TRUE;
ALTER TABLE project_assignments ADD COLUMN vacation_balance_days INTEGER;
ALTER TABLE project_assignments ADD COLUMN project_access_expiry_date DATE;
ALTER TABLE departments ADD COLUMN region_code VARCHAR(10);
ALTER TABLE departments ADD COLUMN zone_identifier VARCHAR(10)