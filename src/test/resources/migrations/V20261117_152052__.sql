DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS employee_tasks;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS office_locations;
DROP TABLE IF EXISTS audit_logs;
DROP USER IF EXISTS application_user;
CREATE USER application_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE office_locations (
    location_id INTEGER PRIMARY KEY,
    location_name VARCHAR(255) NOT NULL,
    city VARCHAR(100),
    country VARCHAR(100),
    capacity INTEGER,
    floor_count INTEGER,
    has_gym BOOLEAN,
    has_cafeteria BOOLEAN,
    security_level INTEGER,
    last_inspection_date DATE,
    notes TEXT
);
CREATE TABLE departments (
    department_id INTEGER PRIMARY KEY,
    department_name VARCHAR(255) NOT NULL,
    head_of_department VARCHAR(255),
    budget NUMERIC(15, 2),
    location_id INTEGER REFERENCES office_locations(location_id),
    established_date DATE,
    department_code CHAR(5),
    is_active BOOLEAN DEFAULT TRUE,
    operational_hours_start TIME,
    operational_hours_end TIME,
    priority_level INTEGER
);
CREATE TABLE employees (
    employee_id INTEGER PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    hire_date DATE,
    department_id INTEGER REFERENCES departments(department_id),
    salary NUMERIC(12, 2),
    job_title VARCHAR(100),
    manager_id INTEGER REFERENCES employees(employee_id),
    is_full_time BOOLEAN,
    performance_rating INTEGER,
    tax_id VARCHAR(50),
    emergency_contact_phone VARCHAR(20)
);
CREATE TABLE employee_tasks (
    task_id INTEGER PRIMARY KEY,
    employee_id INTEGER REFERENCES employees(employee_id),
    task_name VARCHAR(255),
    description TEXT,
    start_date DATE,
    due_date DATE,
    completion_status VARCHAR(50),
    priority VARCHAR(20),
    estimated_hours INTEGER,
    actual_hours INTEGER,
    supervisor_id INTEGER REFERENCES employees(employee_id),
    is_billable BOOLEAN,
    project_code VARCHAR(20)
);
CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    project_name VARCHAR(255),
    employee_id INTEGER REFERENCES employees(employee_id),
    start_date DATE,
    end_date DATE,
    role_name VARCHAR(100),
    allocation_percentage INTEGER,
    is_lead BOOLEAN,
    budget_impact NUMERIC(12, 2),
    resource_type VARCHAR(50),
    status VARCHAR(50),
    comments TEXT
);
CREATE TABLE audit_logs (
    log_id SERIAL PRIMARY KEY,
    log_timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    action_type VARCHAR(50),
    target_table VARCHAR(100),
    target_id INTEGER,
    performed_by VARCHAR(100),
    ip_address VARCHAR(45),
    details TEXT,
    success BOOLEAN,
    error_message TEXT,
    execution_time_ms INTEGER,
    transaction_id INTEGER
);
GRANT SELECT, INSERT, UPDATE, DELETE ON office_locations TO application_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON departments TO application_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO application_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON employee_tasks TO application_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_assignments TO application_user;
GRANT SELECT, INSERT ON audit_logs TO application_user;
ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN date_of_birth DATE;
ALTER TABLE employees ADD COLUMN address_line_1 VARCHAR(255);
ALTER TABLE employees ADD COLUMN city VARCHAR(100);
ALTER TABLE employees ADD COLUMN postal_code VARCHAR(20);
ALTER TABLE employees ADD COLUMN citizenship VARCHAR(100);
ALTER TABLE employees ADD COLUMN blood_type VARCHAR(5);
ALTER TABLE employees ADD COLUMN emergency_contact_name VARCHAR(255);
ALTER TABLE employees ADD COLUMN education_level VARCHAR(50);
ALTER TABLE employees ADD COLUMN certifications TEXT;
ALTER TABLE employees ADD COLUMN preferred_language VARCHAR(50);
ALTER TABLE employees ADD COLUMN linkedin_url VARCHAR(255);
ALTER TABLE departments ADD COLUMN internal_phone_extension VARCHAR(10);
ALTER TABLE departments ADD COLUMN mailing_address VARCHAR(255);
ALTER TABLE departments ADD COLUMN region VARCHAR(100);
ALTER TABLE departments ADD COLUMN cost_center_id VARCHAR(50);
ALTER TABLE departments ADD COLUMN reporting_manager VARCHAR(255);
ALTER TABLE departments ADD COLUMN room_count INTEGER;
ALTER TABLE departments ADD COLUMN has_server_room BOOLEAN;
ALTER TABLE departments ADD COLUMN internet_bandwidth_mbps INTEGER;
ALTER TABLE departments ADD COLUMN is_remote_friendly BOOLEAN;
ALTER TABLE departments ADD COLUMN security_clearance_level VARCHAR(50);
ALTER TABLE departments ADD COLUMN floor_number INTEGER;
ALTER TABLE departments ADD COLUMN building_name VARCHAR(255);
ALTER TABLE departments ADD COLUMN parking_spaces INTEGER;
ALTER TABLE office_locations ADD COLUMN latitude NUMERIC(9, 6);
ALTER TABLE office_locations ADD COLUMN longitude NUMERIC(9, 6);
ALTER TABLE office_locations ADD COLUMN wifi_ssid VARCHAR(100);
ALTER TABLE office_locations ADD COLUMN proximity_to_metro BOOLEAN;
ALTER TABLE office_locations ADD COLUMN maintenance_status VARCHAR(50);
ALTER TABLE office_locations ADD COLUMN renovation_year INTEGER;
ALTER TABLE office_locations ADD COLUMN cooling_system_type VARCHAR(100);
ALTER TABLE office_locations ADD COLUMN electricity_provider VARCHAR(255);
ALTER TABLE office_locations ADD COLUMN has_ev_charging_station BOOLEAN;
ALTER TABLE office_locations ADD COLUMN access_code_required BOOLEAN;
ALTER TABLE office_locations ADD COLUMN reception_desk_present BOOLEAN;
ALTER TABLE office_locations ADD COLUMN mail_room_available BOOLEAN;
ALTER TABLE employee_tasks ADD COLUMN sprint_id VARCHAR(50);
ALTER TABLE employee_tasks ADD COLUMN story_points INTEGER;
ALTER TABLE employee_tasks ADD COLUMN dependency_task_id INTEGER;
ALTER TABLE employee_tasks ADD COLUMN blocker_reason TEXT;
ALTER TABLE employee_tasks ADD COLUMN is_recurring BOOLEAN;
ALTER TABLE employee_tasks ADD COLUMN recurrence_interval VARCHAR(50);
ALTER TABLE employee_tasks ADD COLUMN tech_stack_used TEXT;
ALTER TABLE employee_tasks ADD COLUMN code_repository_url VARCHAR(255);
ALTER TABLE employee_tasks ADD COLUMN peer_reviewer_id INTEGER;
ALTER TABLE employee_tasks ADD COLUMN qa_engineer_id INTEGER;
ALTER TABLE employee_tasks ADD COLUMN deployment_environment VARCHAR(50);
ALTER TABLE employee_tasks ADD COLUMN documentation_link VARCHAR(255);
ALTER TABLE project_assignments ADD COLUMN milestone_date DATE;
ALTER TABLE project_assignments ADD COLUMN deliverable_name VARCHAR(255);
ALTER TABLE project_assignments ADD COLUMN client_name VARCHAR(255);
ALTER TABLE project_assignments ADD COLUMN contract_type VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN is_client_facing BOOLEAN;
ALTER TABLE project_assignments ADD COLUMN travel_required BOOLEAN;
ALTER TABLE project_assignments ADD COLUMN overtime_approved BOOLEAN;
ALTER TABLE project_assignments ADD COLUMN external_reference_id VARCHAR(100);
ALTER TABLE project_assignments ADD COLUMN security_token_required BOOLEAN;
ALTER TABLE project_assignments ADD COLUMN software_access_granted BOOLEAN;
ALTER TABLE project_assignments ADD COLUMN hardware_provided BOOLEAN;
ALTER TABLE project_assignments ADD COLUMN asset_tag_number VARCHAR(100)