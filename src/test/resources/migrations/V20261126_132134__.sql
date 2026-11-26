DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS office_locations;
DROP TABLE IF EXISTS security_logs;
DROP TABLE IF EXISTS audit_trail;
DROP ROLE IF EXISTS admin_user;
DROP ROLE IF EXISTS analyst_user;
CREATE TABLE office_locations (
    location_id INT PRIMARY KEY,
    location_name VARCHAR(255) NOT NULL,
    address_line1 VARCHAR(255),
    city VARCHAR(100),
    zip_code VARCHAR(20),
    region_code VARCHAR(10)
);
CREATE TABLE departments (
    dept_id INT PRIMARY KEY,
    dept_name VARCHAR(255) NOT NULL,
    manager_id INT,
    location_id INT REFERENCES office_locations(location_id),
    budget_limit NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE employees (
    emp_id INT PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    dept_id INT REFERENCES departments(dept_id),
    hire_date DATE,
    salary INT,
    job_title VARCHAR(100)
);
CREATE TABLE projects (
    project_id INT PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    dept_id INT REFERENCES departments(dept_id),
    is_active BOOLEAN DEFAULT TRUE
);
CREATE TABLE project_tasks (
    task_id INT PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    task_description TEXT,
    priority INT,
    estimated_hours INT,
    assigned_to INT REFERENCES employees(emp_id)
);
CREATE TABLE project_assignments (
    assignment_id INT PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    emp_id INT REFERENCES employees(emp_id),
    role_assigned VARCHAR(50),
    assignment_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE audit_trail (
    audit_id SERIAL PRIMARY KEY,
    table_name VARCHAR(100),
    operation_type VARCHAR(50),
    performed_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    actor_id INT
);
CREATE TABLE security_logs (
    log_id SERIAL PRIMARY KEY,
    event_severity VARCHAR(20),
    message TEXT,
    ip_address VARCHAR(45),
    log_timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE ROLE admin_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE analyst_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO admin_user;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO analyst_user;
INSERT INTO office_locations (location_id, location_name, address_line1, city, zip_code, region_code) VALUES (1, 'HQ', '1 Main St', 'New York', '10001', 'NY');
INSERT INTO office_locations (location_id, location_name, address_line1, city, zip_code, region_code) VALUES (2, 'West', '200 Market', 'San Francisco', '94105', 'CA');
INSERT INTO office_locations (location_id, location_name, address_line1, city, zip_code, region_code) VALUES (3, 'Central', '300 Oak', 'Chicago', '60601', 'IL');
INSERT INTO departments (dept_id, dept_name, location_id, budget_limit) VALUES (10, 'Engineering', 1, 500000.00);
INSERT INTO departments (dept_id, dept_name, location_id, budget_limit) VALUES (20, 'Sales', 2, 250000.00);
INSERT INTO departments (dept_id, dept_name, location_id, budget_limit) VALUES (30, 'HR', 3, 150000.00);
INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, hire_date, salary, job_title) VALUES (1, 'John', 'Doe', 'john@example.com', 10, '2020-01-01', 95000, 'Developer');
INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, hire_date, salary, job_title) VALUES (2, 'Jane', 'Smith', 'jane@example.com', 20, '2021-02-15', 80000, 'Sales Rep');
INSERT INTO projects (project_id, project_name, start_date, dept_id) VALUES (100, 'Alpha', '2023-01-01', 10);
INSERT INTO projects (project_id, project_name, start_date, dept_id) VALUES (101, 'Beta', '2023-03-01', 20);
INSERT INTO project_tasks (task_id, project_id, task_description, priority, estimated_hours, assigned_to) VALUES (1, 100, 'Database Schema', 1, 40, 1);
INSERT INTO project_tasks (task_id, project_id, task_description, priority, estimated_hours, assigned_to) VALUES (2, 101, 'Market Research', 2, 20, 2);
INSERT INTO project_assignments (assignment_id, project_id, emp_id, role_assigned) VALUES (1, 100, 1, 'Lead');
INSERT INTO project_assignments (assignment_id, project_id, emp_id, role_assigned) VALUES (2, 101, 2, 'Support');
INSERT INTO audit_trail (table_name, operation_type, actor_id) VALUES ('employees', 'INSERT', 1);
INSERT INTO security_logs (event_severity, message, ip_address) VALUES ('INFO', 'Migration completed successfully', '127.0.0.1');
ALTER TABLE employees ADD COLUMN active_status BOOLEAN DEFAULT TRUE;
ALTER TABLE employees ADD COLUMN passport_number VARCHAR(50);
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE projects ADD COLUMN funding_source VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN due_date DATE;
ALTER TABLE office_locations ADD COLUMN latitude NUMERIC(10, 6);
ALTER TABLE office_locations ADD COLUMN longitude NUMERIC(10, 6);
ALTER TABLE audit_trail ADD COLUMN metadata TEXT;
ALTER TABLE security_logs ADD COLUMN user_id INT;
ALTER TABLE projects ADD COLUMN priority_level INT;
ALTER TABLE departments ADD COLUMN head_count INT;
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(100);
ALTER TABLE project_assignments ADD COLUMN efficiency_score INT;
ALTER TABLE office_locations ADD COLUMN floor_count INT;
ALTER TABLE security_logs ADD COLUMN request_id VARCHAR(50);
ALTER TABLE audit_trail ADD COLUMN environment_info VARCHAR(255);
ALTER TABLE projects ADD COLUMN category VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN status VARCHAR(20);
ALTER TABLE employees ADD COLUMN bonus_rate NUMERIC(5, 2);
ALTER TABLE departments ADD COLUMN parent_dept_id INT;
ALTER TABLE office_locations ADD COLUMN facility_type VARCHAR(50);
ALTER TABLE audit_trail ADD COLUMN session_id VARCHAR(100);
ALTER TABLE security_logs ADD COLUMN request_method VARCHAR(10);
ALTER TABLE projects ADD COLUMN complexity_score INT;
ALTER TABLE project_tasks ADD COLUMN review_needed BOOLEAN;
ALTER TABLE employees ADD COLUMN marital_status VARCHAR(20);
ALTER TABLE departments ADD COLUMN description TEXT;
ALTER TABLE office_locations ADD COLUMN contact_number VARCHAR(20);
ALTER TABLE audit_trail ADD COLUMN source_ip VARCHAR(45);
ALTER TABLE security_logs ADD COLUMN response_time_ms INT;
ALTER TABLE projects ADD COLUMN lead_architect INT;
ALTER TABLE project_tasks ADD COLUMN task_type VARCHAR(30);
ALTER TABLE employees ADD COLUMN nationality VARCHAR(50);
ALTER TABLE departments ADD COLUMN regional_head VARCHAR(100);
ALTER TABLE office_locations ADD COLUMN is_remote BOOLEAN;
ALTER TABLE audit_trail ADD COLUMN request_uri VARCHAR(500);
ALTER TABLE security_logs ADD COLUMN browser_info VARCHAR(255);
ALTER TABLE projects ADD COLUMN board_approved BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN dependency_id INT;
ALTER TABLE employees ADD COLUMN remote_work_eligibility BOOLEAN;
ALTER TABLE departments ADD COLUMN operating_hours VARCHAR(100);
ALTER TABLE office_locations ADD COLUMN building_capacity INT;
ALTER TABLE audit_trail ADD COLUMN transaction_id VARCHAR(50);
ALTER TABLE security_logs ADD COLUMN auth_method VARCHAR(20);
ALTER TABLE projects ADD COLUMN fiscal_year INT;
ALTER TABLE project_tasks ADD COLUMN actual_hours INT;
ALTER TABLE employees ADD COLUMN language_spoken VARCHAR(50);
ALTER TABLE departments ADD COLUMN contact_email VARCHAR(255);
ALTER TABLE office_locations ADD COLUMN security_level INT;
ALTER TABLE audit_trail ADD COLUMN latency_ms INT;
ALTER TABLE security_logs ADD COLUMN error_code VARCHAR(10);
ALTER TABLE projects ADD COLUMN steering_committee VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN milestone_id INT;
ALTER TABLE employees ADD COLUMN certification_level VARCHAR(50);
ALTER TABLE departments ADD COLUMN public_facing BOOLEAN;
ALTER TABLE office_locations ADD COLUMN is_owned BOOLEAN;
ALTER TABLE audit_trail ADD COLUMN application_name VARCHAR(100);
ALTER TABLE security_logs ADD COLUMN protocol_version VARCHAR(10);
ALTER TABLE projects ADD COLUMN risk_rating VARCHAR(10);
ALTER TABLE project_tasks ADD COLUMN blocker_id INT;
ALTER TABLE employees ADD COLUMN last_login TIMESTAMP;
ALTER TABLE departments ADD COLUMN cost_center_id VARCHAR(20);
ALTER TABLE office_locations ADD COLUMN maintenance_schedule VARCHAR(255);
ALTER TABLE audit_trail ADD COLUMN commit_hash VARCHAR(100);
ALTER TABLE security_logs ADD COLUMN tenant_id INT;
ALTER TABLE projects ADD COLUMN documentation_url VARCHAR(500);
ALTER TABLE project_tasks ADD COLUMN quality_gate_status VARCHAR(20);
ALTER TABLE employees ADD COLUMN avatar_url VARCHAR(500);
ALTER TABLE departments ADD COLUMN foundation_date DATE;
ALTER TABLE office_locations ADD COLUMN internet_provider VARCHAR(100);
ALTER TABLE audit_trail ADD COLUMN request_headers TEXT;
ALTER TABLE security_logs ADD COLUMN server_id VARCHAR(50);
ALTER TABLE projects ADD COLUMN legal_clearance BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN acceptance_criteria TEXT;
ALTER TABLE employees ADD COLUMN preferred_name VARCHAR(100);
ALTER TABLE departments ADD COLUMN hierarchy_level INT;
ALTER TABLE office_locations ADD COLUMN parking_available BOOLEAN;
ALTER TABLE audit_trail ADD COLUMN platform_os VARCHAR(50);
ALTER TABLE security_logs ADD COLUMN api_version VARCHAR(10);
ALTER TABLE projects ADD COLUMN target_market VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN completion_percentage INT;
ALTER TABLE employees ADD COLUMN secondary_email VARCHAR(255);
ALTER TABLE departments ADD COLUMN primary_goal TEXT;
ALTER TABLE office_locations ADD COLUMN electricity_grid VARCHAR(50);
ALTER TABLE audit_trail ADD COLUMN db_user_name VARCHAR(100);
ALTER TABLE security_logs ADD COLUMN client_id VARCHAR(50);
ALTER TABLE projects ADD COLUMN success_metrics TEXT;
ALTER TABLE project_tasks ADD COLUMN tags VARCHAR(255);
ALTER TABLE employees ADD COLUMN skill_set TEXT;
ALTER TABLE departments ADD COLUMN tax_id VARCHAR(20);
ALTER TABLE office_locations ADD COLUMN heat_index_sensor_id VARCHAR(50);
ALTER TABLE audit_trail ADD COLUMN app_version VARCHAR(20);
ALTER TABLE security_logs ADD COLUMN log_origin VARCHAR(50);
ALTER TABLE projects ADD COLUMN sustainability_index INT;
ALTER TABLE project_tasks ADD COLUMN effort_level VARCHAR(20);
ALTER TABLE employees ADD COLUMN health_check_date DATE;
ALTER TABLE departments ADD COLUMN internal_wiki_link VARCHAR(500);
ALTER TABLE office_locations ADD COLUMN fire_safety_rating INT;
ALTER TABLE audit_trail ADD COLUMN trace_id VARCHAR(100);
ALTER TABLE security_logs ADD COLUMN device_type VARCHAR(50);