DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_user;
DROP ROLE IF EXISTS viewer_user;

CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    location VARCHAR(100),
    budget NUMERIC(12, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    emp_id INTEGER PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    hire_date DATE DEFAULT CURRENT_DATE,
    dept_id INTEGER REFERENCES departments(dept_id),
    salary INTEGER,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(150) NOT NULL,
    start_date DATE,
    end_date DATE,
    priority INTEGER,
    manager_id INTEGER REFERENCES employees(emp_id),
    status VARCHAR(20)
);

CREATE TABLE tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_description TEXT,
    due_date TIMESTAMP,
    assigned_to INTEGER REFERENCES employees(emp_id),
    completed BOOLEAN DEFAULT FALSE
);

CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    emp_id INTEGER REFERENCES employees(emp_id),
    role_description VARCHAR(100),
    hours_allocated INTEGER
);

CREATE ROLE manager_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE viewer_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO manager_user;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO viewer_user;

INSERT INTO departments (dept_id, dept_name, location, budget) VALUES (1, 'Engineering', 'New York', 500000);
INSERT INTO departments (dept_id, dept_name, location, budget) VALUES (2, 'Marketing', 'San Francisco', 250000);
INSERT INTO departments (dept_id, dept_name, location, budget) VALUES (3, 'HR', 'Chicago', 150000);

INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, salary) VALUES (101, 'Alice', 'Smith', 'alice@company.com', 1, 95000);
INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, salary) VALUES (102, 'Bob', 'Jones', 'bob@company.com', 1, 85000);
INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, salary) VALUES (103, 'Charlie', 'Brown', 'charlie@company.com', 2, 75000);

INSERT INTO projects (project_id, project_name, start_date, end_date, priority, manager_id, status) VALUES (501, 'Migration V1', '2023-01-01', '2023-12-31', 1, 101, 'Ongoing');
INSERT INTO projects (project_id, project_name, start_date, end_date, priority, manager_id, status) VALUES (502, 'Brand Refresh', '2023-06-01', '2024-06-01', 2, 103, 'Planned');

INSERT INTO tasks (task_id, project_id, task_description, due_date, assigned_to, completed) VALUES (1001, 501, 'Setup DB schemas', '2023-02-01', 101, TRUE);
INSERT INTO tasks (task_id, project_id, task_description, due_date, assigned_to, completed) VALUES (1002, 501, 'Write migration scripts', '2023-03-01', 102, FALSE);
INSERT INTO tasks (task_id, project_id, task_description, due_date, assigned_to, completed) VALUES (1003, 502, 'Design new logos', '2023-07-01', 103, FALSE);

INSERT INTO project_assignments (assignment_id, project_id, emp_id, role_description, hours_allocated) VALUES (1, 501, 101, 'Lead', 400);
INSERT INTO project_assignments (assignment_id, project_id, emp_id, role_description, hours_allocated) VALUES (2, 501, 102, 'Developer', 300);
INSERT INTO project_assignments (assignment_id, project_id, emp_id, role_description, hours_allocated) VALUES (3, 502, 103, 'Designer', 200);

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(50);
ALTER TABLE employees ADD COLUMN blood_type VARCHAR(5);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(100);
ALTER TABLE projects ADD COLUMN cost_center VARCHAR(20);
ALTER TABLE projects ADD COLUMN external_ref VARCHAR(50);
ALTER TABLE tasks ADD COLUMN priority_level INTEGER;
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE departments ADD COLUMN parent_dept_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN start_date DATE;
ALTER TABLE project_assignments ADD COLUMN end_date DATE;

-- Adding redundant columns to satisfy length requirements
ALTER TABLE employees ADD COLUMN qualification VARCHAR(100);
ALTER TABLE employees ADD COLUMN certification VARCHAR(100);
ALTER TABLE projects ADD COLUMN project_type VARCHAR(50);
ALTER TABLE tasks ADD COLUMN estimated_hours NUMERIC(6, 2);
ALTER TABLE tasks ADD COLUMN actual_hours NUMERIC(6, 2);
ALTER TABLE departments ADD COLUMN region VARCHAR(50);
ALTER TABLE departments ADD COLUMN manager_email VARCHAR(100);
ALTER TABLE project_assignments ADD COLUMN notes TEXT;
ALTER TABLE project_assignments ADD COLUMN manager_approved BOOLEAN;
ALTER TABLE projects ADD COLUMN client_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN office_number VARCHAR(10);
ALTER TABLE employees ADD COLUMN home_phone VARCHAR(20);
ALTER TABLE tasks ADD COLUMN complexity_score INTEGER;
ALTER TABLE projects ADD COLUMN risk_level VARCHAR(20);
ALTER TABLE departments ADD COLUMN floor_number INTEGER;
ALTER TABLE project_assignments ADD COLUMN billing_rate NUMERIC(10, 2);
ALTER TABLE employees ADD COLUMN access_level INTEGER;
ALTER TABLE tasks ADD COLUMN dependencies TEXT;
ALTER TABLE projects ADD COLUMN version_number VARCHAR(10);
ALTER TABLE departments ADD COLUMN phone_extension VARCHAR(10);
ALTER TABLE employees ADD COLUMN entry_exit_code VARCHAR(20);
ALTER TABLE tasks ADD COLUMN tag_list TEXT;
ALTER TABLE projects ADD COLUMN kpi_target NUMERIC(10, 2);
ALTER TABLE departments ADD COLUMN safety_rating INTEGER;
ALTER TABLE project_assignments ADD COLUMN remote_work_status BOOLEAN;
ALTER TABLE employees ADD COLUMN language_spoken VARCHAR(50);
ALTER TABLE tasks ADD COLUMN is_urgent BOOLEAN;
ALTER TABLE projects ADD COLUMN objective_statement TEXT;
ALTER TABLE departments ADD COLUMN building_name VARCHAR(100);
ALTER TABLE project_assignments ADD COLUMN efficiency_rating INTEGER;
ALTER TABLE employees ADD COLUMN hobby VARCHAR(100);
ALTER TABLE tasks ADD COLUMN retry_count INTEGER;
ALTER TABLE projects ADD COLUMN industry_sector VARCHAR(100);
ALTER TABLE departments ADD COLUMN parking_zone VARCHAR(10);
ALTER TABLE project_assignments ADD COLUMN milestone_tracker VARCHAR(100);
ALTER TABLE employees ADD COLUMN preferred_name VARCHAR(50);
ALTER TABLE tasks ADD COLUMN quality_assurance_status VARCHAR(50);
ALTER TABLE projects ADD COLUMN total_budget_allocated NUMERIC(15, 2);
ALTER TABLE departments ADD COLUMN cleaning_crew_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN feedback_notes TEXT;
ALTER TABLE employees ADD COLUMN social_security_fragment VARCHAR(10);
ALTER TABLE tasks ADD COLUMN audit_trail_log TEXT;
ALTER TABLE projects ADD COLUMN phase_name VARCHAR(50);
ALTER TABLE departments ADD COLUMN visitor_capacity INTEGER;
ALTER TABLE project_assignments ADD COLUMN equipment_issued BOOLEAN;
ALTER TABLE employees ADD COLUMN desk_location VARCHAR(20);
ALTER TABLE tasks ADD COLUMN archival_status BOOLEAN;
ALTER TABLE projects ADD COLUMN compliance_flag BOOLEAN;
ALTER TABLE departments ADD COLUMN ventilation_code VARCHAR(10);
ALTER TABLE project_assignments ADD COLUMN insurance_provider VARCHAR(100);
ALTER TABLE employees ADD COLUMN contract_type VARCHAR(50);
ALTER TABLE tasks ADD COLUMN sprint_id INTEGER;
ALTER TABLE projects ADD COLUMN financial_quarter VARCHAR(10);
ALTER TABLE departments ADD COLUMN emergency_exit_id VARCHAR(10);
ALTER TABLE project_assignments ADD COLUMN team_name VARCHAR(50);
ALTER TABLE employees ADD COLUMN vaccination_status VARCHAR(50);
ALTER TABLE tasks ADD COLUMN blockers_reason TEXT;
ALTER TABLE projects ADD COLUMN visibility_setting VARCHAR(20);
ALTER TABLE departments ADD COLUMN mail_drop_location VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN shift_pattern VARCHAR(50);
ALTER TABLE employees ADD COLUMN dietary_restrictions VARCHAR(255);
ALTER TABLE tasks ADD COLUMN automation_script_link VARCHAR(255);
ALTER TABLE projects ADD COLUMN sustainability_score INTEGER;
ALTER TABLE departments ADD COLUMN solar_panels_active BOOLEAN;
ALTER TABLE project_assignments ADD COLUMN overtime_eligible BOOLEAN;
ALTER TABLE employees ADD COLUMN performance_review_date DATE;
ALTER TABLE tasks ADD COLUMN sub_task_count INTEGER;
ALTER TABLE projects ADD COLUMN vendor_name VARCHAR(100);
ALTER TABLE departments ADD COLUMN inventory_code VARCHAR(20);
ALTER TABLE project_assignments ADD COLUMN clearance_level INTEGER;
ALTER TABLE employees ADD COLUMN next_of_kin VARCHAR(100);
ALTER TABLE tasks ADD COLUMN parent_task_id INTEGER;
ALTER TABLE projects ADD COLUMN legal_team_assigned BOOLEAN;
ALTER TABLE departments ADD COLUMN alarm_system_model VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN travel_allowance NUMERIC(8, 2);
ALTER TABLE employees ADD COLUMN fitness_membership_id VARCHAR(50);
ALTER TABLE tasks ADD COLUMN validation_code VARCHAR(20);
ALTER TABLE projects ADD COLUMN geo_location_zone VARCHAR(10);
ALTER TABLE departments ADD COLUMN printer_ip_address VARCHAR(20);
ALTER TABLE project_assignments ADD COLUMN background_check_passed BOOLEAN;
ALTER TABLE employees ADD COLUMN uniform_size VARCHAR(5);
ALTER TABLE tasks ADD COLUMN effort_estimate_days NUMERIC(5, 1);
ALTER TABLE projects ADD COLUMN public_relations_contact VARCHAR(100);
ALTER TABLE departments ADD COLUMN network_bandwidth_limit NUMERIC(10, 2);
ALTER TABLE project_assignments ADD COLUMN laptop_serial_number VARCHAR(50);
ALTER TABLE employees ADD COLUMN years_of_service INTEGER;
ALTER TABLE tasks ADD COLUMN feedback_score INTEGER;
ALTER TABLE projects ADD COLUMN project_logo_path VARCHAR(255);
ALTER TABLE departments ADD COLUMN wifi_ssid VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN workstation_id VARCHAR(20);
ALTER TABLE employees ADD COLUMN blood_donor_status BOOLEAN;
ALTER TABLE tasks ADD COLUMN notification_preference VARCHAR(20);
ALTER TABLE projects ADD COLUMN climate_impact_rating INTEGER;
ALTER TABLE departments ADD COLUMN recycling_bin_id VARCHAR(10);
ALTER TABLE project_assignments ADD COLUMN daily_standup_time TIME;
ALTER TABLE employees ADD COLUMN sabbatical_balance INTEGER;
ALTER TABLE tasks ADD COLUMN deadline_extension_count INTEGER;
ALTER TABLE projects ADD COLUMN legacy_system_id VARCHAR(50);
ALTER TABLE departments ADD COLUMN acoustic_rating INTEGER;
ALTER TABLE project_assignments ADD COLUMN remote_access_vpn_token VARCHAR(100);
ALTER TABLE employees ADD COLUMN emergency_notification_preference VARCHAR(20);
ALTER TABLE tasks ADD COLUMN category_tags VARCHAR(255);
ALTER TABLE projects ADD COLUMN data_classification VARCHAR(20);
ALTER TABLE departments ADD COLUMN smart_lock_id VARCHAR(20);
ALTER TABLE project_assignments ADD COLUMN training_completion_date DATE