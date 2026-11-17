DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS developer_user;
CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    dept_name VARCHAR(255) NOT NULL,
    location VARCHAR(255),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE employees (
    emp_id INTEGER PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    hire_date DATE,
    dept_id INTEGER REFERENCES departments(dept_id),
    salary NUMERIC(12, 2),
    is_active BOOLEAN DEFAULT TRUE,
    role_title VARCHAR(100),
    notes TEXT
);
CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    status VARCHAR(50),
    priority INTEGER,
    budget_allocated NUMERIC(15, 2),
    manager_id INTEGER REFERENCES employees(emp_id),
    description TEXT
);
CREATE TABLE tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_title VARCHAR(255) NOT NULL,
    assigned_to INTEGER REFERENCES employees(emp_id),
    due_date DATE,
    estimated_hours INTEGER,
    actual_hours INTEGER,
    status VARCHAR(50),
    priority INTEGER,
    complexity_level INTEGER
);
CREATE TABLE task_comments (
    comment_id INTEGER PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    author_id INTEGER REFERENCES employees(emp_id),
    comment_text TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    emp_id INTEGER REFERENCES employees(emp_id),
    role_on_project VARCHAR(100),
    assignment_start_date DATE,
    assignment_end_date DATE
);
CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER developer_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE, DELETE ON departments TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON tasks TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON task_comments TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_assignments TO project_manager;
GRANT SELECT ON departments TO developer_user;
GRANT SELECT ON employees TO developer_user;
GRANT SELECT ON projects TO developer_user;
GRANT SELECT, INSERT, UPDATE ON tasks TO developer_user;
GRANT SELECT, INSERT ON task_comments TO developer_user;
GRANT SELECT ON project_assignments TO developer_user;
INSERT INTO departments VALUES (1, 'Engineering', 'Building A', 500000.00, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);
INSERT INTO departments VALUES (2, 'Marketing', 'Building B', 250000.00, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);
INSERT INTO employees VALUES (101, 'John', 'Doe', 'jdoe@corp.com', '2020-01-15', 1, 85000.00, TRUE, 'Lead Engineer', 'High performance');
INSERT INTO employees VALUES (102, 'Jane', 'Smith', 'jsmith@corp.com', '2021-03-22', 1, 75000.00, TRUE, 'Developer', 'Back-end focus');
INSERT INTO projects VALUES (5001, 'Cloud Migration', '2023-01-01', '2023-12-31', 'In Progress', 1, 100000.00, 101, 'Migrating on-prem to cloud');
INSERT INTO tasks VALUES (10001, 5001, 'Setup VPC', 102, '2023-02-15', 40, 35, 'Completed', 1, 5);
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(100);
ALTER TABLE projects ADD COLUMN project_manager_email VARCHAR(255);
ALTER TABLE tasks ADD COLUMN blocker_reason TEXT;
ALTER TABLE projects ADD COLUMN is_confidential BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN last_login TIMESTAMP;
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE tasks ADD COLUMN quality_score INTEGER;
ALTER TABLE projects ADD COLUMN client_name VARCHAR(255);
ALTER TABLE employees ADD COLUMN address TEXT;
ALTER TABLE departments ADD COLUMN head_of_dept INTEGER;
ALTER TABLE tasks ADD COLUMN dependency_task_id INTEGER;
ALTER TABLE projects ADD COLUMN documentation_url VARCHAR(500);
ALTER TABLE employees ADD COLUMN certification_level VARCHAR(50);
ALTER TABLE projects ADD COLUMN repository_link VARCHAR(500);
ALTER TABLE tasks ADD COLUMN verification_status VARCHAR(50);
ALTER TABLE departments ADD COLUMN floor_number INTEGER;
ALTER TABLE projects ADD COLUMN risk_assessment_score INTEGER;
ALTER TABLE employees ADD COLUMN office_room VARCHAR(10);
ALTER TABLE tasks ADD COLUMN acceptance_criteria TEXT;
ALTER TABLE projects ADD COLUMN slack_channel VARCHAR(100);
ALTER TABLE employees ADD COLUMN preferred_language VARCHAR(50);
ALTER TABLE tasks ADD COLUMN effort_estimate_days INTEGER;
ALTER TABLE projects ADD COLUMN launch_phase VARCHAR(50);
ALTER TABLE employees ADD COLUMN skills_list TEXT;
ALTER TABLE tasks ADD COLUMN peer_reviewed BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN stakeholder_list TEXT;
ALTER TABLE employees ADD COLUMN department_head_id INTEGER;
ALTER TABLE tasks ADD COLUMN milestone_marker BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN billing_cycle VARCHAR(50);
ALTER TABLE employees ADD COLUMN hourly_rate NUMERIC(10, 2);
ALTER TABLE tasks ADD COLUMN architectural_impact VARCHAR(255);
ALTER TABLE projects ADD COLUMN project_vision TEXT;
ALTER TABLE employees ADD COLUMN secondary_email VARCHAR(255);
ALTER TABLE tasks ADD COLUMN deployment_env VARCHAR(50);
ALTER TABLE projects ADD COLUMN project_color_code VARCHAR(7);
ALTER TABLE employees ADD COLUMN employment_type VARCHAR(50);
ALTER TABLE tasks ADD COLUMN regression_test_required BOOLEAN DEFAULT TRUE;
ALTER TABLE projects ADD COLUMN maintenance_mode BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN linkedin_url VARCHAR(255);
ALTER TABLE tasks ADD COLUMN security_classification VARCHAR(50);
ALTER TABLE projects ADD COLUMN legacy_system_id VARCHAR(50);
ALTER TABLE employees ADD COLUMN dietary_restrictions TEXT;
ALTER TABLE tasks ADD COLUMN automated_test_coverage INTEGER;
ALTER TABLE projects ADD COLUMN compliance_standard VARCHAR(100);
ALTER TABLE employees ADD COLUMN emergency_phone VARCHAR(20);
ALTER TABLE tasks ADD COLUMN sprint_id VARCHAR(20);
ALTER TABLE projects ADD COLUMN target_market VARCHAR(100);
ALTER TABLE employees ADD COLUMN office_access_level INTEGER;
ALTER TABLE tasks ADD COLUMN jira_ticket_id VARCHAR(50);
ALTER TABLE projects ADD COLUMN project_charter_text TEXT;
ALTER TABLE employees ADD COLUMN blood_type VARCHAR(5);
ALTER TABLE tasks ADD COLUMN ticket_priority_override BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN vendor_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN date_of_birth DATE;
ALTER TABLE tasks ADD COLUMN task_category VARCHAR(50);
ALTER TABLE projects ADD COLUMN financial_code VARCHAR(50);
ALTER TABLE employees ADD COLUMN remote_work_eligibility BOOLEAN DEFAULT TRUE;
ALTER TABLE tasks ADD COLUMN client_facing_status VARCHAR(50);
ALTER TABLE projects ADD COLUMN project_maturity_level VARCHAR(50);
ALTER TABLE employees ADD COLUMN training_status VARCHAR(50);
ALTER TABLE tasks ADD COLUMN dev_notes TEXT;
ALTER TABLE projects ADD COLUMN geo_region VARCHAR(50);
ALTER TABLE employees ADD COLUMN work_station_id VARCHAR(20);
ALTER TABLE tasks ADD COLUMN validation_timestamp TIMESTAMP;
ALTER TABLE projects ADD COLUMN project_template_id VARCHAR(50);
ALTER TABLE employees ADD COLUMN annual_leave_days INTEGER;
ALTER TABLE tasks ADD COLUMN task_owner_id INTEGER;
ALTER TABLE projects ADD COLUMN resource_allocation_method VARCHAR(50);
ALTER TABLE employees ADD COLUMN project_access_role VARCHAR(50);
ALTER TABLE tasks ADD COLUMN time_logged_sum NUMERIC(10, 2);
ALTER TABLE projects ADD COLUMN data_privacy_level VARCHAR(20);
ALTER TABLE employees ADD COLUMN insurance_provider VARCHAR(100);
ALTER TABLE tasks ADD COLUMN resolution_code VARCHAR(20);
ALTER TABLE projects ADD COLUMN automation_level VARCHAR(50);
ALTER TABLE employees ADD COLUMN pension_fund_code VARCHAR(50);
ALTER TABLE tasks ADD COLUMN tech_stack_tags TEXT;
ALTER TABLE projects ADD COLUMN support_hours_sla INTEGER;
ALTER TABLE employees ADD COLUMN employee_rank VARCHAR(20);
ALTER TABLE tasks ADD COLUMN hardware_requirement VARCHAR(255);
ALTER TABLE projects ADD COLUMN deployment_frequency VARCHAR(50);
ALTER TABLE employees ADD COLUMN previous_dept_id INTEGER;
ALTER TABLE tasks ADD COLUMN issue_tracking_link VARCHAR(500);
ALTER TABLE projects ADD COLUMN project_phase_count INTEGER;
ALTER TABLE employees ADD COLUMN is_intern BOOLEAN DEFAULT FALSE;
ALTER TABLE tasks ADD COLUMN feature_flag_key VARCHAR(100);
ALTER TABLE projects ADD COLUMN executive_sponsor VARCHAR(100);
ALTER TABLE employees ADD COLUMN home_phone VARCHAR(20);
ALTER TABLE tasks ADD COLUMN code_review_id VARCHAR(50);
ALTER TABLE projects ADD COLUMN internal_visibility BOOLEAN DEFAULT TRUE;
ALTER TABLE employees ADD COLUMN tax_id VARCHAR(50);
ALTER TABLE tasks ADD COLUMN documentation_link VARCHAR(500);
ALTER TABLE projects ADD COLUMN cost_center_code VARCHAR(50);
ALTER TABLE employees ADD COLUMN laptop_serial VARCHAR(50);
ALTER TABLE tasks ADD COLUMN deployment_script_path VARCHAR(500);
ALTER TABLE projects ADD COLUMN project_version VARCHAR(20);
ALTER TABLE employees ADD COLUMN keycard_number VARCHAR(50);
ALTER TABLE tasks ADD COLUMN test_suite_name VARCHAR(100);
ALTER TABLE projects ADD COLUMN billing_status VARCHAR(50);
ALTER TABLE employees ADD COLUMN fitness_allowance BOOLEAN DEFAULT FALSE;
ALTER TABLE tasks ADD COLUMN rollback_strategy TEXT;
ALTER TABLE projects ADD COLUMN prototype_status VARCHAR(50);
ALTER TABLE employees ADD COLUMN visa_status VARCHAR(50);
ALTER TABLE tasks ADD COLUMN performance_impact_metric VARCHAR(100);
ALTER TABLE projects ADD COLUMN is_active BOOLEAN DEFAULT TRUE;