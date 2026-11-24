DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS department_assignments;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employee_credentials;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS data_analyst;

CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    dept_name VARCHAR(255) NOT NULL,
    location VARCHAR(255),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    emp_id INTEGER PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    hire_date DATE NOT NULL,
    salary NUMERIC(12, 2)
);

CREATE TABLE employee_credentials (
    cred_id INTEGER PRIMARY KEY,
    emp_id INTEGER REFERENCES employees(emp_id),
    username VARCHAR(50) NOT NULL,
    password_hash VARCHAR(255) NOT NULL,
    last_login TIMESTAMP
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    manager_id INTEGER REFERENCES employees(emp_id),
    status VARCHAR(50)
);

CREATE TABLE department_assignments (
    assignment_id INTEGER PRIMARY KEY,
    emp_id INTEGER REFERENCES employees(emp_id),
    dept_id INTEGER REFERENCES departments(dept_id),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    role_title VARCHAR(100)
);

CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_description TEXT,
    priority INTEGER,
    assigned_to INTEGER REFERENCES employees(emp_id),
    due_date TIMESTAMP,
    is_completed BOOLEAN DEFAULT FALSE
);

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER data_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON departments TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO project_manager;
GRANT SELECT ON departments TO data_analyst;
GRANT SELECT ON employees TO data_analyst;
GRANT SELECT ON projects TO data_analyst;
GRANT SELECT ON project_tasks TO data_analyst;
GRANT SELECT ON department_assignments TO data_analyst;

INSERT INTO departments (dept_id, dept_name, location, budget) VALUES (1, 'Engineering', 'Building A', 500000.00);
INSERT INTO departments (dept_id, dept_name, location, budget) VALUES (2, 'HR', 'Building B', 150000.00);
INSERT INTO employees (emp_id, first_name, last_name, email, hire_date, salary) VALUES (101, 'Alice', 'Smith', 'alice@example.com', '2020-01-15', 85000.00);
INSERT INTO employees (emp_id, first_name, last_name, email, hire_date, salary) VALUES (102, 'Bob', 'Jones', 'bob@example.com', '2021-03-22', 72000.00);
INSERT INTO projects (project_id, project_name, start_date, end_date, manager_id, status) VALUES (500, 'Cloud Migration', '2023-01-01', '2023-12-31', 101, 'Active');
INSERT INTO project_tasks (task_id, project_id, task_description, priority, assigned_to, due_date, is_completed) VALUES (1000, 500, 'Define Architecture', 1, 102, '2023-02-01', TRUE);
INSERT INTO project_tasks (task_id, project_id, task_description, priority, assigned_to, due_date, is_completed) VALUES (1001, 500, 'Setup Server', 2, 102, '2023-03-01', FALSE);
INSERT INTO project_tasks (task_id, project_id, task_description, priority, assigned_to, due_date, is_completed) VALUES (1002, 500, 'Migration Scripts', 1, 101, '2023-04-01', FALSE);
INSERT INTO project_tasks (task_id, project_id, task_description, priority, assigned_to, due_date, is_completed) VALUES (1003, 500, 'UAT Testing', 3, 101, '2023-05-01', FALSE);
INSERT INTO project_tasks (task_id, project_id, task_description, priority, assigned_to, due_date, is_completed) VALUES (1004, 500, 'Data Validation', 2, 102, '2023-06-01', FALSE);
INSERT INTO project_tasks (task_id, project_id, task_description, priority, assigned_to, due_date, is_completed) VALUES (1005, 500, 'Documentation', 4, 101, '2023-07-01', FALSE);
INSERT INTO project_tasks (task_id, project_id, task_description, priority, assigned_to, due_date, is_completed) VALUES (1006, 500, 'Final Deploy', 1, 101, '2023-08-01', FALSE);
INSERT INTO project_tasks (task_id, project_id, task_description, priority, assigned_to, due_date, is_completed) VALUES (1007, 500, 'Backup Cleanup', 3, 102, '2023-09-01', FALSE);
INSERT INTO project_tasks (task_id, project_id, task_description, priority, assigned_to, due_date, is_completed) VALUES (1008, 500, 'Optimization', 2, 101, '2023-10-01', FALSE);
INSERT INTO project_tasks (task_id, project_id, task_description, priority, assigned_to, due_date, is_completed) VALUES (1009, 500, 'Performance Tuning', 2, 102, '2023-11-01', FALSE);
INSERT INTO project_tasks (task_id, project_id, task_description, priority, assigned_to, due_date, is_completed) VALUES (1010, 500, 'Project Closure', 5, 101, '2023-12-01', FALSE);

ALTER TABLE employees ADD COLUMN active BOOLEAN DEFAULT TRUE;
ALTER TABLE employees ADD COLUMN department_id INTEGER;
ALTER TABLE projects ADD COLUMN cost_code VARCHAR(20);
ALTER TABLE departments ADD COLUMN manager_id INTEGER;
ALTER TABLE projects ADD COLUMN priority_level INTEGER;
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE departments ADD COLUMN description TEXT;
ALTER TABLE project_tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE projects ADD COLUMN client_name VARCHAR(255);
ALTER TABLE employee_credentials ADD COLUMN failed_attempts INTEGER DEFAULT 0;
ALTER TABLE employees ADD COLUMN office_number VARCHAR(10);
ALTER TABLE departments ADD COLUMN is_active BOOLEAN DEFAULT TRUE;
ALTER TABLE project_tasks ADD COLUMN actual_hours INTEGER;
ALTER TABLE employees ADD COLUMN job_title VARCHAR(100);
ALTER TABLE projects ADD COLUMN budget_estimate NUMERIC(15,2);
ALTER TABLE departments ADD COLUMN cost_center VARCHAR(10);
ALTER TABLE project_tasks ADD COLUMN dependencies VARCHAR(50);
ALTER TABLE employees ADD COLUMN secondary_email VARCHAR(255);
ALTER TABLE projects ADD COLUMN risk_score INTEGER;
ALTER TABLE employee_credentials ADD COLUMN password_reset_token VARCHAR(255);
ALTER TABLE departments ADD COLUMN floor_level INTEGER;
ALTER TABLE employees ADD COLUMN gender VARCHAR(10);
ALTER TABLE project_tasks ADD COLUMN severity_level VARCHAR(20);
ALTER TABLE projects ADD COLUMN version_number INTEGER DEFAULT 1;
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE departments ADD COLUMN internal_phone VARCHAR(10);
ALTER TABLE project_tasks ADD COLUMN is_billable BOOLEAN DEFAULT TRUE;
ALTER TABLE projects ADD COLUMN project_type VARCHAR(50);
ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employee_credentials ADD COLUMN last_password_change TIMESTAMP;
ALTER TABLE departments ADD COLUMN site_code VARCHAR(5);
ALTER TABLE project_tasks ADD COLUMN reviewer_id INTEGER;
ALTER TABLE projects ADD COLUMN region_code VARCHAR(5);
ALTER TABLE employees ADD COLUMN tax_id VARCHAR(20);
ALTER TABLE departments ADD COLUMN operating_hours VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN quality_score INTEGER;
ALTER TABLE projects ADD COLUMN governance_level VARCHAR(20);
ALTER TABLE employees ADD COLUMN home_address TEXT;
ALTER TABLE employee_credentials ADD COLUMN account_locked BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN region_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN audit_trail TEXT;
ALTER TABLE projects ADD COLUMN primary_contact_id INTEGER;
ALTER TABLE employees ADD COLUMN birth_date DATE;
ALTER TABLE departments ADD COLUMN max_occupancy INTEGER;
ALTER TABLE project_tasks ADD COLUMN complexity_factor FLOAT;
ALTER TABLE projects ADD COLUMN regulatory_compliance BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN employment_status VARCHAR(20);
ALTER TABLE employee_credentials ADD COLUMN session_id VARCHAR(255);
ALTER TABLE departments ADD COLUMN utility_cost_center VARCHAR(10);
ALTER TABLE project_tasks ADD COLUMN escalation_path TEXT;
ALTER TABLE projects ADD COLUMN stakeholder_list TEXT;
ALTER TABLE employees ADD COLUMN skill_set TEXT;
ALTER TABLE departments ADD COLUMN safety_rating INTEGER;
ALTER TABLE project_tasks ADD COLUMN milestone_marker BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN sustainability_impact INTEGER;
ALTER TABLE employees ADD COLUMN blood_type VARCHAR(5);
ALTER TABLE employee_credentials ADD COLUMN security_question_1 VARCHAR(255);
ALTER TABLE departments ADD COLUMN energy_efficiency_score FLOAT;
ALTER TABLE project_tasks ADD COLUMN validation_method VARCHAR(50);
ALTER TABLE projects ADD COLUMN market_segment VARCHAR(50);
ALTER TABLE employees ADD COLUMN years_of_service INTEGER;
ALTER TABLE departments ADD COLUMN waste_disposal_type VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN resource_group_id INTEGER;
ALTER TABLE projects ADD COLUMN strategic_importance INTEGER;
ALTER TABLE employees ADD COLUMN preferred_language VARCHAR(20);
ALTER TABLE employee_credentials ADD COLUMN security_question_2 VARCHAR(255);
ALTER TABLE departments ADD COLUMN maintenance_schedule TEXT;
ALTER TABLE project_tasks ADD COLUMN error_logs TEXT;
ALTER TABLE projects ADD COLUMN financial_model VARCHAR(50);
ALTER TABLE employees ADD COLUMN certification_level VARCHAR(50);
ALTER TABLE departments ADD COLUMN fire_safety_protocol VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN attachment_path TEXT;
ALTER TABLE projects ADD COLUMN security_clearance_level INTEGER;
ALTER TABLE employees ADD COLUMN awards_received INTEGER;
ALTER TABLE employee_credentials ADD COLUMN last_ip_address VARCHAR(50);
ALTER TABLE departments ADD COLUMN public_access_flag BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN automated_test_run BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN partner_vendor VARCHAR(100);
ALTER TABLE employees ADD COLUMN travel_eligibility BOOLEAN DEFAULT TRUE;
ALTER TABLE departments ADD COLUMN building_owner VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN sign_off_date TIMESTAMP;
ALTER TABLE projects ADD COLUMN contingency_fund NUMERIC(12,2);
ALTER TABLE employees ADD COLUMN parking_spot_number VARCHAR(10);
ALTER TABLE employee_credentials ADD COLUMN multi_factor_enabled BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN network_subnet VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN feedback_notes TEXT;
ALTER TABLE projects ADD COLUMN profit_center_id VARCHAR(10);
ALTER TABLE employees ADD COLUMN uniform_size VARCHAR(5);
ALTER TABLE departments ADD COLUMN air_quality_index FLOAT;
ALTER TABLE project_tasks ADD COLUMN sprint_id INTEGER;
ALTER TABLE projects ADD COLUMN branding_template VARCHAR(50);
ALTER TABLE employees ADD COLUMN fitness_membership_id VARCHAR(20);
ALTER TABLE employee_credentials ADD COLUMN password_rotation_date DATE;
ALTER TABLE departments ADD COLUMN security_camera_count INTEGER;
ALTER TABLE project_tasks ADD COLUMN test_coverage_percentage FLOAT;
ALTER TABLE projects ADD COLUMN impact_analysis_report TEXT;
ALTER TABLE employees ADD COLUMN remote_work_status BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN floor_plan_url TEXT;
ALTER TABLE project_tasks ADD COLUMN deployment_env VARCHAR(20);
ALTER TABLE projects ADD COLUMN data_sensitivity_level INTEGER;
ALTER TABLE employees ADD COLUMN performance_rating FLOAT;
ALTER TABLE employee_credentials ADD COLUMN backup_email VARCHAR(255);
ALTER TABLE departments ADD COLUMN cooling_system_id VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN rollback_plan_url TEXT;
ALTER TABLE projects ADD COLUMN archival_status BOOLEAN DEFAULT FALSE;