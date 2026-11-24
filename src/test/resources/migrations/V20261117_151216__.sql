DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employee_profiles;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS data_analyst;

CREATE TABLE departments (
    department_id INTEGER PRIMARY KEY,
    department_name VARCHAR(100) NOT NULL,
    location_city VARCHAR(50),
    budget_allocation NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    employee_id INTEGER PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    department_id INTEGER REFERENCES departments(department_id),
    hire_date DATE,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE employee_profiles (
    profile_id INTEGER PRIMARY KEY,
    employee_id INTEGER UNIQUE REFERENCES employees(employee_id),
    bio TEXT,
    years_of_experience INTEGER,
    highest_degree VARCHAR(100)
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(200) NOT NULL,
    start_date DATE NOT NULL,
    end_date DATE,
    department_id INTEGER REFERENCES departments(department_id),
    priority_level INTEGER
);

CREATE TABLE project_members (
    membership_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    role_description VARCHAR(100),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_title VARCHAR(255) NOT NULL,
    assigned_to INTEGER REFERENCES employees(employee_id),
    due_date DATE,
    status VARCHAR(50)
);

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER data_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO project_manager;
GRANT SELECT, INSERT, UPDATE ON employees TO project_manager;
GRANT SELECT, INSERT, UPDATE ON employee_profiles TO project_manager;
GRANT SELECT, INSERT, UPDATE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_members TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO project_manager;

GRANT SELECT ON departments TO data_analyst;
GRANT SELECT ON employees TO data_analyst;
GRANT SELECT ON projects TO data_analyst;
GRANT SELECT ON project_tasks TO data_analyst;

INSERT INTO departments (department_id, department_name, location_city, budget_allocation) VALUES (1, 'Engineering', 'New York', 500000.00);
INSERT INTO departments (department_id, department_name, location_city, budget_allocation) VALUES (2, 'Marketing', 'San Francisco', 250000.00);
INSERT INTO departments (department_id, department_name, location_city, budget_allocation) VALUES (3, 'HR', 'Chicago', 150000.00);

INSERT INTO employees (employee_id, first_name, last_name, email, department_id, hire_date) VALUES (101, 'Alice', 'Smith', 'alice@company.com', 1, '2020-01-15');
INSERT INTO employees (employee_id, first_name, last_name, email, department_id, hire_date) VALUES (102, 'Bob', 'Johnson', 'bob@company.com', 1, '2021-03-22');
INSERT INTO employees (employee_id, first_name, last_name, email, department_id, hire_date) VALUES (103, 'Charlie', 'Davis', 'charlie@company.com', 2, '2019-11-10');

INSERT INTO projects (project_id, project_name, start_date, department_id, priority_level) VALUES (5001, 'Cloud Migration', '2023-01-01', 1, 1);
INSERT INTO projects (project_id, project_name, start_date, department_id, priority_level) VALUES (5002, 'Brand Relaunch', '2023-06-01', 2, 2);

INSERT INTO project_tasks (task_id, project_id, task_title, assigned_to, status) VALUES (9001, 5001, 'Setup VPC', 101, 'Completed');
INSERT INTO project_tasks (task_id, project_id, task_title, assigned_to, status) VALUES (9002, 5001, 'Configure RDS', 102, 'In Progress');

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN budget_estimate NUMERIC(15, 2);
ALTER TABLE project_tasks ADD COLUMN priority_rank INTEGER;
ALTER TABLE departments ADD COLUMN contact_email VARCHAR(100);
ALTER TABLE employee_profiles ADD COLUMN internal_rank VARCHAR(20);
ALTER TABLE project_members ADD COLUMN active_status BOOLEAN DEFAULT TRUE;
ALTER TABLE employees ADD COLUMN office_building VARCHAR(50);
ALTER TABLE projects ADD COLUMN phase_name VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE departments ADD COLUMN region_code VARCHAR(10);
ALTER TABLE employee_profiles ADD COLUMN social_security_hash VARCHAR(64);
ALTER TABLE project_members ADD COLUMN manager_id INTEGER;
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(100);
ALTER TABLE projects ADD COLUMN technology_stack TEXT;
ALTER TABLE project_tasks ADD COLUMN complexity_score INTEGER;
ALTER TABLE departments ADD COLUMN tax_id VARCHAR(30);
ALTER TABLE employee_profiles ADD COLUMN remote_work_eligibility BOOLEAN;
ALTER TABLE project_members ADD COLUMN security_clearance_level INTEGER;
ALTER TABLE employees ADD COLUMN personal_web_url VARCHAR(255);
ALTER TABLE projects ADD COLUMN milestone_count INTEGER;
ALTER TABLE project_tasks ADD COLUMN dependency_task_id INTEGER;
ALTER TABLE departments ADD COLUMN parent_dept_id INTEGER;
ALTER TABLE employee_profiles ADD COLUMN certification_list TEXT;
ALTER TABLE project_members ADD COLUMN access_card_id VARCHAR(50);
ALTER TABLE employees ADD COLUMN preferred_language VARCHAR(20);
ALTER TABLE projects ADD COLUMN client_reference_id VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN approval_date TIMESTAMP;
ALTER TABLE departments ADD COLUMN is_international BOOLEAN;
ALTER TABLE employee_profiles ADD COLUMN performance_rating FLOAT;
ALTER TABLE project_members ADD COLUMN entry_badge_required BOOLEAN;
ALTER TABLE employees ADD COLUMN timezone_offset INTERVAL;
ALTER TABLE projects ADD COLUMN delivery_lead_name VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN error_log_path TEXT;
ALTER TABLE departments ADD COLUMN head_count_capacity INTEGER;
ALTER TABLE employee_profiles ADD COLUMN training_hours_completed INTEGER;
ALTER TABLE project_members ADD COLUMN departure_reason TEXT;
ALTER TABLE employees ADD COLUMN profile_picture_uri VARCHAR(500);
ALTER TABLE projects ADD COLUMN feasibility_score FLOAT;
ALTER TABLE project_tasks ADD COLUMN ticket_reference_number VARCHAR(50);
ALTER TABLE departments ADD COLUMN mission_statement TEXT;
ALTER TABLE employee_profiles ADD COLUMN sabbatical_start_date DATE;
ALTER TABLE project_members ADD COLUMN mentor_employee_id INTEGER;
ALTER TABLE employees ADD COLUMN linkedin_profile_url VARCHAR(500);
ALTER TABLE projects ADD COLUMN risk_assessment_summary TEXT;
ALTER TABLE project_tasks ADD COLUMN resolution_notes TEXT;
ALTER TABLE departments ADD COLUMN facility_manager_name VARCHAR(100);
ALTER TABLE employee_profiles ADD COLUMN benefit_plan_code VARCHAR(20);
ALTER TABLE project_members ADD COLUMN task_authorization_scope VARCHAR(255);
ALTER TABLE employees ADD COLUMN employment_type VARCHAR(20);
ALTER TABLE projects ADD COLUMN legal_compliance_check_date DATE;
ALTER TABLE project_tasks ADD COLUMN auto_close_flag BOOLEAN;
ALTER TABLE departments ADD COLUMN fiscal_year_end_month INTEGER;
ALTER TABLE employee_profiles ADD COLUMN union_member_status BOOLEAN;
ALTER TABLE project_members ADD COLUMN site_access_duration_days INTEGER;
ALTER TABLE employees ADD COLUMN work_station_id VARCHAR(20);
ALTER TABLE projects ADD COLUMN procurement_order_id VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN retry_count INTEGER;
ALTER TABLE departments ADD COLUMN building_code VARCHAR(10);
ALTER TABLE employee_profiles ADD COLUMN salary_review_cycle_months INTEGER;
ALTER TABLE project_members ADD COLUMN project_role_level VARCHAR(20);
ALTER TABLE employees ADD COLUMN previous_employer VARCHAR(100);
ALTER TABLE projects ADD COLUMN marketing_campaign_id VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN notification_sent_flag BOOLEAN;
ALTER TABLE departments ADD COLUMN public_facing_flag BOOLEAN;
ALTER TABLE employee_profiles ADD COLUMN diversity_category_code VARCHAR(10);
ALTER TABLE project_members ADD COLUMN contractual_hours_per_week INTEGER;
ALTER TABLE employees ADD COLUMN termination_date DATE;
ALTER TABLE projects ADD COLUMN target_market_segment VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN archival_status_flag BOOLEAN;
ALTER TABLE departments ADD COLUMN floor_number INTEGER;
ALTER TABLE employee_profiles ADD COLUMN preferred_office_equipment VARCHAR(100);
ALTER TABLE project_members ADD COLUMN time_tracking_system_id VARCHAR(50);
ALTER TABLE employees ADD COLUMN parking_spot_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN maintenance_window_requirement TEXT;
ALTER TABLE project_tasks ADD COLUMN incident_priority_level INTEGER;
ALTER TABLE departments ADD COLUMN emergency_exit_plan_id VARCHAR(20);
ALTER TABLE employee_profiles ADD COLUMN mental_health_days_remaining INTEGER;
ALTER TABLE project_members ADD COLUMN project_security_group_name VARCHAR(50);
ALTER TABLE employees ADD COLUMN payroll_account_number VARCHAR(50);
ALTER TABLE projects ADD COLUMN cloud_provider_region_id VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN automated_test_suite_id VARCHAR(50);
ALTER TABLE departments ADD COLUMN internal_audit_rating VARCHAR(5);
ALTER TABLE employee_profiles ADD COLUMN wellness_program_participation_flag BOOLEAN;
ALTER TABLE project_members ADD COLUMN remote_connection_type VARCHAR(20);
ALTER TABLE employees ADD COLUMN data_privacy_consent_flag BOOLEAN;
ALTER TABLE projects ADD COLUMN traffic_forecast_id VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN feedback_summary TEXT;
ALTER TABLE departments ADD COLUMN visitor_access_policy_id VARCHAR(50);
ALTER TABLE employee_profiles ADD COLUMN career_path_trajectory_score FLOAT;
ALTER TABLE project_members ADD COLUMN workstation_audit_status VARCHAR(20)