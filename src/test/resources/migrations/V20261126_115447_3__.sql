DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS analyst_user;
CREATE ROLE analyst_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    location VARCHAR(255),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE
);
CREATE TABLE employees (
    emp_id INTEGER PRIMARY KEY,
    dept_id INTEGER REFERENCES departments(dept_id),
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    hire_date DATE,
    salary NUMERIC(12, 2),
    rank_level INTEGER,
    office_phone VARCHAR(50)
);
CREATE TABLE tasks (
    task_id INTEGER PRIMARY KEY,
    title VARCHAR(255),
    priority INTEGER,
    due_date TIMESTAMP,
    complexity_score FLOAT8,
    tags TEXT[],
    description TEXT
);
CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    emp_id INTEGER REFERENCES employees(emp_id),
    task_id INTEGER REFERENCES tasks(task_id),
    assigned_date DATE,
    estimated_hours FLOAT8,
    status VARCHAR(50)
);
GRANT SELECT ON ALL TABLES IN SCHEMA public TO analyst_user;
INSERT INTO departments (dept_id, name, location, budget, is_active) VALUES (1, 'Engineering', 'Building A', 500000.00, TRUE);
INSERT INTO departments (dept_id, name, location, budget, is_active) VALUES (2, 'Marketing', 'Building B', 250000.00, TRUE);
INSERT INTO departments (dept_id, name, location, budget, is_active) VALUES (3, 'HR', 'Building C', 100000.00, TRUE);
INSERT INTO departments (dept_id, name, location, budget, is_active) VALUES (4, 'Finance', 'Building D', 300000.00, TRUE);
INSERT INTO departments (dept_id, name, location, budget, is_active) VALUES (5, 'Operations', 'Building E', 400000.00, TRUE);
INSERT INTO employees (emp_id, dept_id, first_name, last_name, email, hire_date, salary, rank_level) VALUES (101, 1, 'John', 'Doe', 'john.doe@company.com', '2020-01-15', 95000.00, 3);
INSERT INTO employees (emp_id, dept_id, first_name, last_name, email, hire_date, salary, rank_level) VALUES (102, 1, 'Jane', 'Smith', 'jane.smith@company.com', '2021-03-22', 105000.00, 4);
INSERT INTO employees (emp_id, dept_id, first_name, last_name, email, hire_date, salary, rank_level) VALUES (103, 2, 'Alice', 'Brown', 'alice.brown@company.com', '2019-11-05', 80000.00, 2);
INSERT INTO employees (emp_id, dept_id, first_name, last_name, email, hire_date, salary, rank_level) VALUES (104, 3, 'Bob', 'Wilson', 'bob.wilson@company.com', '2022-07-12', 70000.00, 1);
INSERT INTO employees (emp_id, dept_id, first_name, last_name, email, hire_date, salary, rank_level) VALUES (105, 4, 'Charlie', 'Davis', 'charlie.davis@company.com', '2018-05-20', 120000.00, 5);
INSERT INTO tasks (task_id, title, priority, due_date, complexity_score) VALUES (1001, 'Database Migration', 1, '2024-12-31 17:00:00', 8.5);
INSERT INTO tasks (task_id, title, priority, due_date, complexity_score) VALUES (1002, 'API Refactoring', 2, '2024-11-15 12:00:00', 7.2);
INSERT INTO tasks (task_id, title, priority, due_date, complexity_score) VALUES (1003, 'User Research', 3, '2024-10-30 09:00:00', 5.0);
INSERT INTO tasks (task_id, title, priority, due_date, complexity_score) VALUES (1004, 'Budget Audit', 1, '2024-12-01 10:00:00', 9.1);
INSERT INTO tasks (task_id, title, priority, due_date, complexity_score) VALUES (1005, 'Compliance Review', 2, '2024-12-15 14:00:00', 6.8);
INSERT INTO project_assignments (assignment_id, emp_id, task_id, assigned_date, estimated_hours, status) VALUES (5001, 101, 1001, '2024-01-01', 40.0, 'In Progress');
INSERT INTO project_assignments (assignment_id, emp_id, task_id, assigned_date, estimated_hours, status) VALUES (5002, 102, 1002, '2024-01-05', 25.5, 'Completed');
INSERT INTO project_assignments (assignment_id, emp_id, task_id, assigned_date, estimated_hours, status) VALUES (5003, 103, 1003, '2024-01-10', 15.0, 'Pending');
INSERT INTO project_assignments (assignment_id, emp_id, task_id, assigned_date, estimated_hours, status) VALUES (5004, 105, 1004, '2024-02-01', 50.0, 'In Progress');
INSERT INTO project_assignments (assignment_id, emp_id, task_id, assigned_date, estimated_hours, status) VALUES (5005, 104, 1005, '2024-02-15', 20.0, 'Pending');
ALTER TABLE employees ADD COLUMN active_status BOOLEAN DEFAULT TRUE;
ALTER TABLE employees ADD COLUMN last_login TIMESTAMP;
ALTER TABLE employees ADD COLUMN login_attempts INTEGER DEFAULT 0;
ALTER TABLE employees ADD COLUMN home_address TEXT;
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE employees ADD COLUMN linkedin_url VARCHAR(500);
ALTER TABLE employees ADD COLUMN github_handle VARCHAR(100);
ALTER TABLE employees ADD COLUMN slack_id VARCHAR(50);
ALTER TABLE employees ADD COLUMN internal_notes TEXT;
ALTER TABLE employees ADD COLUMN manager_id INTEGER;
ALTER TABLE employees ADD COLUMN department_head_id INTEGER;
ALTER TABLE employees ADD COLUMN security_clearance_level INTEGER;
ALTER TABLE employees ADD COLUMN preferred_language VARCHAR(50);
ALTER TABLE employees ADD COLUMN time_zone VARCHAR(100);
ALTER TABLE employees ADD COLUMN date_of_birth DATE;
ALTER TABLE employees ADD COLUMN blood_type VARCHAR(5);
ALTER TABLE employees ADD COLUMN office_building VARCHAR(100);
ALTER TABLE employees ADD COLUMN parking_spot_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN access_card_id VARCHAR(50);
ALTER TABLE employees ADD COLUMN uniform_size VARCHAR(10);
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(20);
ALTER TABLE departments ADD COLUMN division_name VARCHAR(100);
ALTER TABLE departments ADD COLUMN parent_dept_id INTEGER;
ALTER TABLE departments ADD COLUMN cost_center_id VARCHAR(50);
ALTER TABLE departments ADD COLUMN fiscal_year_start_month INTEGER;
ALTER TABLE departments ADD COLUMN audit_required BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN server_cluster_name VARCHAR(100);
ALTER TABLE departments ADD COLUMN primary_contact_email VARCHAR(255);
ALTER TABLE departments ADD COLUMN secondary_contact_email VARCHAR(255);
ALTER TABLE departments ADD COLUMN building_floor INTEGER;
ALTER TABLE departments ADD COLUMN office_space_sqft NUMERIC(10, 2);
ALTER TABLE departments ADD COLUMN wifi_ssid VARCHAR(100);
ALTER TABLE departments ADD COLUMN printer_ip_address VARCHAR(50);
ALTER TABLE departments ADD COLUMN security_zone VARCHAR(50);
ALTER TABLE departments ADD COLUMN remote_work_policy_id INTEGER;
ALTER TABLE departments ADD COLUMN training_requirements_json TEXT;
ALTER TABLE departments ADD COLUMN software_license_pool VARCHAR(255);
ALTER TABLE departments ADD COLUMN inventory_code_prefix VARCHAR(10);
ALTER TABLE departments ADD COLUMN emergency_evacuation_point VARCHAR(100);
ALTER TABLE departments ADD COLUMN public_facing_name VARCHAR(255);
ALTER TABLE tasks ADD COLUMN assignee_id INTEGER;
ALTER TABLE tasks ADD COLUMN reporter_id INTEGER;
ALTER TABLE tasks ADD COLUMN sprint_id INTEGER;
ALTER TABLE tasks ADD COLUMN story_points INTEGER;
ALTER TABLE tasks ADD COLUMN epic_key VARCHAR(20);
ALTER TABLE tasks ADD COLUMN flag_blocked BOOLEAN DEFAULT FALSE;
ALTER TABLE tasks ADD COLUMN flag_urgent BOOLEAN DEFAULT FALSE;
ALTER TABLE tasks ADD COLUMN test_coverage_percentage NUMERIC(5, 2);
ALTER TABLE tasks ADD COLUMN code_review_required BOOLEAN DEFAULT TRUE;
ALTER TABLE tasks ADD COLUMN deployment_environment VARCHAR(50);
ALTER TABLE tasks ADD COLUMN documentation_url VARCHAR(500);
ALTER TABLE tasks ADD COLUMN milestone_date DATE;
ALTER TABLE tasks ADD COLUMN original_estimate_hours FLOAT8;
ALTER TABLE tasks ADD COLUMN actual_hours_spent FLOAT8;
ALTER TABLE tasks ADD COLUMN external_ticket_id VARCHAR(100);
ALTER TABLE tasks ADD COLUMN feedback_score INTEGER;
ALTER TABLE tasks ADD COLUMN root_cause_analysis TEXT;
ALTER TABLE tasks ADD COLUMN archival_status VARCHAR(20);
ALTER TABLE tasks ADD COLUMN created_by_user_id INTEGER;
ALTER TABLE tasks ADD COLUMN updated_by_user_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN approved_by_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN approval_timestamp TIMESTAMP;
ALTER TABLE project_assignments ADD COLUMN client_billing_rate NUMERIC(10, 2);
ALTER TABLE project_assignments ADD COLUMN is_billable BOOLEAN DEFAULT TRUE;
ALTER TABLE project_assignments ADD COLUMN timesheet_id VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN milestone_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN remote_log_enabled BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN feedback_received TEXT;
ALTER TABLE project_assignments ADD COLUMN handover_details TEXT;
ALTER TABLE project_assignments ADD COLUMN resource_group VARCHAR(100);
ALTER TABLE project_assignments ADD COLUMN shadow_assigned_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN task_dependencies_ids TEXT;
ALTER TABLE project_assignments ADD COLUMN quality_assurance_passed BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN performance_rating INTEGER;
ALTER TABLE project_assignments ADD COLUMN training_value_score INTEGER;
ALTER TABLE project_assignments ADD COLUMN equipment_required_list TEXT;
ALTER TABLE project_assignments ADD COLUMN software_access_granted BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN project_phase VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN data_classification_level VARCHAR(20);
ALTER TABLE project_assignments ADD COLUMN compliance_check_date DATE