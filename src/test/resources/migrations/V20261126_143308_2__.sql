DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS employee_records;
DROP TABLE IF EXISTS department_structures;
DROP TABLE IF EXISTS operational_logs;
DROP TABLE IF EXISTS system_configurations;
DROP USER IF EXISTS service_account_alpha;
DROP USER IF EXISTS report_viewer_beta;

CREATE USER service_account_alpha WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER report_viewer_beta WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE department_structures (
    department_id SERIAL PRIMARY KEY,
    department_name VARCHAR(255) NOT NULL,
    cost_center_code INTEGER NOT NULL,
    budget_allocation NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE employee_records (
    employee_id SERIAL PRIMARY KEY,
    department_id INTEGER REFERENCES department_structures(department_id),
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email_address VARCHAR(255) UNIQUE NOT NULL,
    hire_date DATE NOT NULL,
    salary_grade INTEGER,
    employment_status VARCHAR(50)
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_title VARCHAR(255) NOT NULL,
    assigned_lead_id INTEGER REFERENCES employee_records(employee_id),
    priority_level INTEGER DEFAULT 1,
    start_date DATE,
    deadline_date DATE,
    task_description TEXT
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(task_id),
    employee_id INTEGER REFERENCES employee_records(employee_id),
    hours_allocated INTEGER,
    role_definition VARCHAR(100)
);

CREATE TABLE operational_logs (
    log_id SERIAL PRIMARY KEY,
    log_severity INTEGER,
    log_message VARCHAR(500),
    recorded_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    source_module VARCHAR(100)
);

CREATE TABLE system_configurations (
    config_key VARCHAR(100) PRIMARY KEY,
    config_value VARCHAR(1000),
    last_updated_by VARCHAR(100),
    is_encrypted BOOLEAN DEFAULT FALSE
);

INSERT INTO department_structures (department_name, cost_center_code, budget_allocation) VALUES ('Engineering', 101, 500000.00);
INSERT INTO department_structures (department_name, cost_center_code, budget_allocation) VALUES ('Human Resources', 102, 200000.00);
INSERT INTO department_structures (department_name, cost_center_code, budget_allocation) VALUES ('Marketing', 103, 350000.00);

INSERT INTO employee_records (department_id, first_name, last_name, email_address, hire_date) VALUES (1, 'Alice', 'Smith', 'alice.smith@corp.com', '2020-01-15');
INSERT INTO employee_records (department_id, first_name, last_name, email_address, hire_date) VALUES (1, 'Bob', 'Jones', 'bob.jones@corp.com', '2021-03-22');

INSERT INTO project_tasks (project_title, assigned_lead_id, task_description) VALUES ('Cloud Migration', 1, 'Migrate legacy servers to cloud');
INSERT INTO project_tasks (project_title, assigned_lead_id, task_description) VALUES ('Network Audit', 2, 'Perform comprehensive network security audit');

INSERT INTO project_assignments (task_id, employee_id, hours_allocated, role_definition) VALUES (1, 1, 40, 'Lead Architect');
INSERT INTO project_assignments (task_id, employee_id, hours_allocated, role_definition) VALUES (2, 2, 20, 'Network Security Analyst');

INSERT INTO operational_logs (log_severity, log_message, source_module) VALUES (1, 'System Bootup', 'Kernel');
INSERT INTO operational_logs (log_severity, log_message, source_module) VALUES (2, 'User Login Success', 'AuthModule');

INSERT INTO system_configurations (config_key, config_value, last_updated_by) VALUES ('MAX_CONNECTION_POOL', '100', 'admin');
INSERT INTO system_configurations (config_key, config_value, last_updated_by) VALUES ('SESSION_TIMEOUT', '3600', 'admin');

GRANT SELECT, INSERT, UPDATE ON department_structures TO service_account_alpha;
GRANT SELECT, INSERT, UPDATE ON employee_records TO service_account_alpha;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO service_account_alpha;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO service_account_alpha;
GRANT SELECT ON department_structures TO report_viewer_beta;
GRANT SELECT ON employee_records TO report_viewer_beta;
GRANT SELECT ON project_tasks TO report_viewer_beta;
GRANT SELECT ON project_assignments TO report_viewer_beta;

ALTER TABLE employee_records ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employee_records ADD COLUMN office_location VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN status_code VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN completion_percentage INTEGER;
ALTER TABLE department_structures ADD COLUMN head_of_department VARCHAR(100);
ALTER TABLE department_structures ADD COLUMN region_code VARCHAR(10);
ALTER TABLE operational_logs ADD COLUMN transaction_id VARCHAR(50);
ALTER TABLE operational_logs ADD COLUMN request_origin VARCHAR(100);
ALTER TABLE system_configurations ADD COLUMN description TEXT;
ALTER TABLE system_configurations ADD COLUMN environment_scope VARCHAR(50);
ALTER TABLE employee_records ADD COLUMN contact_number VARCHAR(20);
ALTER TABLE employee_records ADD COLUMN emergency_contact VARCHAR(200);
ALTER TABLE project_tasks ADD COLUMN estimated_budget NUMERIC(12, 2);
ALTER TABLE project_tasks ADD COLUMN resource_requirements TEXT;
ALTER TABLE department_structures ADD COLUMN floor_number INTEGER;
ALTER TABLE department_structures ADD COLUMN building_name VARCHAR(100);
ALTER TABLE operational_logs ADD COLUMN latency_ms INTEGER;
ALTER TABLE operational_logs ADD COLUMN stack_trace TEXT;
ALTER TABLE system_configurations ADD COLUMN is_read_only BOOLEAN;
ALTER TABLE system_configurations ADD COLUMN version_tag VARCHAR(20);
ALTER TABLE project_assignments ADD COLUMN phase_name VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN dependency_id INTEGER;
ALTER TABLE employee_records ADD COLUMN passport_number VARCHAR(50);
ALTER TABLE employee_records ADD COLUMN tax_id_number VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN risk_assessment_score INTEGER;
ALTER TABLE project_tasks ADD COLUMN stakeholder_name VARCHAR(200);
ALTER TABLE department_structures ADD COLUMN organization_unit VARCHAR(100);
ALTER TABLE department_structures ADD COLUMN contact_email VARCHAR(255);
ALTER TABLE operational_logs ADD COLUMN user_agent VARCHAR(500);
ALTER TABLE operational_logs ADD COLUMN ip_address VARCHAR(45);
ALTER TABLE system_configurations ADD COLUMN min_value INTEGER;
ALTER TABLE system_configurations ADD COLUMN max_value INTEGER;
ALTER TABLE project_assignments ADD COLUMN start_timestamp TIMESTAMP;
ALTER TABLE project_assignments ADD COLUMN end_timestamp TIMESTAMP;
ALTER TABLE employee_records ADD COLUMN qualification_level VARCHAR(50);
ALTER TABLE employee_records ADD COLUMN languages_spoken VARCHAR(200);
ALTER TABLE project_tasks ADD COLUMN client_id VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN contract_number VARCHAR(100);
ALTER TABLE department_structures ADD COLUMN facility_code VARCHAR(50);
ALTER TABLE department_structures ADD COLUMN access_key VARCHAR(100);
ALTER TABLE operational_logs ADD COLUMN session_token VARCHAR(255);
ALTER TABLE operational_logs ADD COLUMN request_id VARCHAR(255);
ALTER TABLE system_configurations ADD COLUMN reload_required BOOLEAN;
ALTER TABLE system_configurations ADD COLUMN patch_version VARCHAR(20);
ALTER TABLE project_assignments ADD COLUMN comment_field TEXT;
ALTER TABLE project_assignments ADD COLUMN approval_status VARCHAR(50);
ALTER TABLE employee_records ADD COLUMN retirement_date DATE;
ALTER TABLE employee_records ADD COLUMN security_clearance_level VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN project_sponsor VARCHAR(200);
ALTER TABLE project_tasks ADD COLUMN target_market VARCHAR(200);
ALTER TABLE department_structures ADD COLUMN country_code VARCHAR(5);
ALTER TABLE department_structures ADD COLUMN timezone_offset VARCHAR(10);
ALTER TABLE operational_logs ADD COLUMN payload_data VARCHAR(1000);
ALTER TABLE operational_logs ADD COLUMN response_code INTEGER;
ALTER TABLE system_configurations ADD COLUMN created_by_user VARCHAR(100);
ALTER TABLE system_configurations ADD COLUMN validation_regex VARCHAR(500);
ALTER TABLE project_assignments ADD COLUMN milestone_marker BOOLEAN;
ALTER TABLE project_assignments ADD COLUMN effort_percentage INTEGER;
ALTER TABLE employee_records ADD COLUMN badge_number VARCHAR(50);
ALTER TABLE employee_records ADD COLUMN access_card_id VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN feedback_summary TEXT;
ALTER TABLE project_tasks ADD COLUMN lesson_learned TEXT;
ALTER TABLE department_structures ADD COLUMN latitude NUMERIC(9, 6);
ALTER TABLE department_structures ADD COLUMN longitude NUMERIC(9, 6);
ALTER TABLE operational_logs ADD COLUMN hardware_id VARCHAR(100);
ALTER TABLE operational_logs ADD COLUMN OS_version VARCHAR(100);
ALTER TABLE system_configurations ADD COLUMN effective_date DATE;
ALTER TABLE system_configurations ADD COLUMN expiry_date DATE;
ALTER TABLE project_assignments ADD COLUMN internal_rate_of_return NUMERIC(10, 2);
ALTER TABLE project_assignments ADD COLUMN net_present_value NUMERIC(10, 2)