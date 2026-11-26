DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS data_analyst;

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER data_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    hire_date DATE DEFAULT CURRENT_DATE,
    salary NUMERIC(15, 2),
    status VARCHAR(50)
);

CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    department_name VARCHAR(100) NOT NULL,
    location_city VARCHAR(100),
    budget_limit NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    department_id INTEGER REFERENCES departments(department_id),
    priority_level INTEGER,
    budget_allocated NUMERIC(15, 2),
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    role_description TEXT,
    assignment_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    hours_allocated INTEGER
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_name VARCHAR(255),
    description TEXT,
    deadline DATE,
    estimated_hours INTEGER,
    actual_hours INTEGER,
    status VARCHAR(50)
);

INSERT INTO departments (department_name, location_city, budget_limit) VALUES ('Engineering', 'New York', 500000.00);
INSERT INTO departments (department_name, location_city, budget_limit) VALUES ('Marketing', 'Chicago', 250000.00);
INSERT INTO departments (department_name, location_city, budget_limit) VALUES ('Sales', 'San Francisco', 300000.00);
INSERT INTO departments (department_name, location_city, budget_limit) VALUES ('Human Resources', 'Austin', 150000.00);
INSERT INTO departments (department_name, location_city, budget_limit) VALUES ('Legal', 'Washington', 200000.00);

INSERT INTO employees (first_name, last_name, email, salary, status) VALUES ('John', 'Doe', 'john.doe@corp.com', 85000.00, 'Full-time');
INSERT INTO employees (first_name, last_name, email, salary, status) VALUES ('Jane', 'Smith', 'jane.smith@corp.com', 92000.00, 'Full-time');
INSERT INTO employees (first_name, last_name, email, salary, status) VALUES ('Robert', 'Brown', 'robert.brown@corp.com', 75000.00, 'Contract');
INSERT INTO employees (first_name, last_name, email, salary, status) VALUES ('Emily', 'Davis', 'emily.davis@corp.com', 68000.00, 'Part-time');
INSERT INTO employees (first_name, last_name, email, salary, status) VALUES ('Michael', 'Wilson', 'michael.wilson@corp.com', 95000.00, 'Full-time');

INSERT INTO projects (project_name, start_date, end_date, department_id, priority_level, budget_allocated) VALUES ('Cloud Migration', '2023-01-01', '2023-12-31', 1, 1, 100000.00);
INSERT INTO projects (project_name, start_date, end_date, department_id, priority_level, budget_allocated) VALUES ('Brand Refresh', '2023-03-15', '2023-09-30', 2, 2, 50000.00);
INSERT INTO projects (project_name, start_date, end_date, department_id, priority_level, budget_allocated) VALUES ('Sales Automation', '2023-06-01', '2024-01-15', 3, 1, 75000.00);

INSERT INTO project_members (project_id, employee_id, role_description, hours_allocated) VALUES (1, 1, 'Lead Architect', 40);
INSERT INTO project_members (project_id, employee_id, role_description, hours_allocated) VALUES (1, 2, 'Senior Developer', 40);
INSERT INTO project_members (project_id, employee_id, role_description, hours_allocated) VALUES (2, 4, 'Designer', 20);
INSERT INTO project_members (project_id, employee_id, role_description, hours_allocated) VALUES (3, 5, 'Sales Manager', 30);

INSERT INTO project_tasks (project_id, task_name, description, deadline, estimated_hours, status) VALUES (1, 'Setup Server', 'Initial AWS migration setup', '2023-02-01', 20, 'Completed');
INSERT INTO project_tasks (project_id, task_name, description, deadline, estimated_hours, status) VALUES (1, 'Database Migration', 'Migrate production DB', '2023-03-01', 80, 'In Progress');
INSERT INTO project_tasks (project_id, task_name, description, deadline, estimated_hours, status) VALUES (2, 'Logo Design', 'Create new company logo', '2023-04-15', 40, 'Pending');
INSERT INTO project_tasks (project_id, task_name, description, deadline, estimated_hours, status) VALUES (3, 'CRM Integration', 'Integrate Salesforce API', '2023-08-01', 120, 'Pending');

GRANT SELECT, INSERT, UPDATE ON departments TO project_manager;
GRANT SELECT, INSERT, UPDATE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO project_manager;
GRANT SELECT ON employees TO data_analyst;
GRANT SELECT ON projects TO data_analyst;
GRANT SELECT ON project_tasks TO data_analyst;

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN address TEXT;
ALTER TABLE projects ADD COLUMN progress_percentage INTEGER;
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE project_tasks ADD COLUMN priority_label VARCHAR(20);
ALTER TABLE projects ADD COLUMN last_updated TIMESTAMP DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE employees ADD COLUMN birth_date DATE;
ALTER TABLE employees ADD COLUMN emergency_contact_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN emergency_contact_phone VARCHAR(20);
ALTER TABLE departments ADD COLUMN region VARCHAR(50);
ALTER TABLE projects ADD COLUMN vendor_name VARCHAR(255);
ALTER TABLE project_members ADD COLUMN contract_reference_number VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN is_flagged BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN social_security_hash TEXT;
ALTER TABLE employees ADD COLUMN office_building_code VARCHAR(10);
ALTER TABLE employees ADD COLUMN preferred_language VARCHAR(20);
ALTER TABLE departments ADD COLUMN reporting_manager_id INTEGER;
ALTER TABLE projects ADD COLUMN steering_committee_members TEXT;
ALTER TABLE project_members ADD COLUMN security_clearance_level INTEGER;
ALTER TABLE project_tasks ADD COLUMN review_comments TEXT;
ALTER TABLE employees ADD COLUMN skill_set_tags TEXT;
ALTER TABLE employees ADD COLUMN previous_employer VARCHAR(255);
ALTER TABLE departments ADD COLUMN cost_center_id INTEGER;
ALTER TABLE projects ADD COLUMN funding_source VARCHAR(100);
ALTER TABLE project_members ADD COLUMN certification_id VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN dependencies_list TEXT;
ALTER TABLE employees ADD COLUMN parking_spot_number INTEGER;
ALTER TABLE employees ADD COLUMN badge_access_id VARCHAR(50);
ALTER TABLE departments ADD COLUMN fiscal_year_start_month INTEGER;
ALTER TABLE projects ADD COLUMN regulatory_compliance_notes TEXT;
ALTER TABLE project_members ADD COLUMN weekly_reporting_day VARCHAR(10);
ALTER TABLE project_tasks ADD COLUMN related_jira_ticket_id VARCHAR(50);
ALTER TABLE employees ADD COLUMN blood_type VARCHAR(5);
ALTER TABLE employees ADD COLUMN allergy_information TEXT;
ALTER TABLE departments ADD COLUMN timezone VARCHAR(50);
ALTER TABLE projects ADD COLUMN environmental_impact_score INTEGER;
ALTER TABLE project_members ADD COLUMN proxy_employee_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN automation_script_path VARCHAR(500);
ALTER TABLE employees ADD COLUMN remote_work_eligibility BOOLEAN;
ALTER TABLE employees ADD COLUMN travel_preference VARCHAR(50);
ALTER TABLE departments ADD COLUMN maintenance_team_email VARCHAR(255);
ALTER TABLE projects ADD COLUMN client_feedback_score DECIMAL(3, 2);
ALTER TABLE project_members ADD COLUMN remote_site_location VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN failure_count INTEGER;
ALTER TABLE employees ADD COLUMN total_vacation_days_accrued INTEGER;
ALTER TABLE employees ADD COLUMN tenure_in_months INTEGER;
ALTER TABLE departments ADD COLUMN building_name VARCHAR(100);
ALTER TABLE projects ADD COLUMN public_disclosure_required BOOLEAN;
ALTER TABLE project_members ADD COLUMN access_key_id VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN test_coverage_percentage INTEGER;
ALTER TABLE employees ADD COLUMN primary_project_id INTEGER;
ALTER TABLE employees ADD COLUMN secondary_project_id INTEGER;
ALTER TABLE departments ADD COLUMN parent_department_id INTEGER;
ALTER TABLE projects ADD COLUMN maintenance_mode_enabled BOOLEAN;
ALTER TABLE project_members ADD COLUMN hardware_provisioned_date DATE;
ALTER TABLE project_tasks ADD COLUMN error_log_path VARCHAR(500);
ALTER TABLE employees ADD COLUMN laptop_serial_number VARCHAR(100);
ALTER TABLE employees ADD COLUMN security_training_completed_date DATE;
ALTER TABLE departments ADD COLUMN safety_officer_name VARCHAR(100);
ALTER TABLE projects ADD COLUMN data_classification_level VARCHAR(20);
ALTER TABLE project_members ADD COLUMN building_access_card_id VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN blocker_id INTEGER;
ALTER TABLE employees ADD COLUMN emergency_evacuation_floor INTEGER;
ALTER TABLE employees ADD COLUMN uniform_size VARCHAR(10);
ALTER TABLE departments ADD COLUMN floor_number INTEGER;
ALTER TABLE projects ADD COLUMN server_cluster_id VARCHAR(50);
ALTER TABLE project_members ADD COLUMN workstation_id VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN severity_rank INTEGER;
ALTER TABLE employees ADD COLUMN retirement_plan_id VARCHAR(50);
ALTER TABLE employees ADD COLUMN health_insurance_plan_id VARCHAR(50);
ALTER TABLE departments ADD COLUMN cafeteria_discount_eligible BOOLEAN;
ALTER TABLE projects ADD COLUMN backup_frequency_hours INTEGER;
ALTER TABLE project_members ADD COLUMN shift_pattern VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN risk_assessment_score INTEGER;
ALTER TABLE employees ADD COLUMN dental_plan_id VARCHAR(50);
ALTER TABLE employees ADD COLUMN visual_impairment_accommodations TEXT;
ALTER TABLE departments ADD COLUMN shuttle_service_available BOOLEAN;
ALTER TABLE projects ADD COLUMN encryption_standard VARCHAR(50);
ALTER TABLE project_members ADD COLUMN physical_access_zone VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN bug_tracker_url VARCHAR(500);
ALTER TABLE employees ADD COLUMN commuting_method VARCHAR(50);
ALTER TABLE employees ADD COLUMN hobby_interest_tags TEXT;
ALTER TABLE departments ADD COLUMN waste_disposal_policy_id VARCHAR(50);
ALTER TABLE projects ADD COLUMN load_balancer_config_id VARCHAR(50);
ALTER TABLE project_members ADD COLUMN login_attempts_failed INTEGER;
ALTER TABLE project_tasks ADD COLUMN resolution_time_minutes INTEGER;
ALTER TABLE employees ADD COLUMN last_login_ip VARCHAR(50);
ALTER TABLE employees ADD COLUMN bio_summary TEXT;
ALTER TABLE departments ADD COLUMN fire_drill_last_date DATE;
ALTER TABLE projects ADD COLUMN cache_timeout_seconds INTEGER;
ALTER TABLE project_members ADD COLUMN software_license_id VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN peer_review_required BOOLEAN;
ALTER TABLE employees ADD COLUMN passport_number_hash TEXT;
ALTER TABLE employees ADD COLUMN drivers_license_number_hash TEXT;
ALTER TABLE departments ADD COLUMN energy_rating_score INTEGER;
ALTER TABLE projects ADD COLUMN deployment_frequency_days INTEGER;
ALTER TABLE project_members ADD COLUMN data_access_role_id VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN rollback_procedure_id VARCHAR(50)