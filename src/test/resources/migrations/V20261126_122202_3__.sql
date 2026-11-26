DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS employee_details;
DROP TABLE IF EXISTS office_locations;
DROP TABLE IF EXISTS department_staffing;
DROP TABLE IF EXISTS client_contracts;
DROP TABLE IF EXISTS audit_log_entries;
DROP USER IF EXISTS project_manager_user;
DROP USER IF EXISTS data_analyst_user;
CREATE USER project_manager_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER data_analyst_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE office_locations (
    location_id INTEGER PRIMARY KEY,
    site_name VARCHAR(255) NOT NULL,
    region_code VARCHAR(10),
    floor_count INTEGER,
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP
);
CREATE TABLE department_staffing (
    dept_id INTEGER PRIMARY KEY,
    dept_name VARCHAR(255) NOT NULL,
    manager_name VARCHAR(255),
    budget_allocation NUMERIC(15, 2),
    headcount_target INTEGER,
    last_review_date DATE,
    notes TEXT
);
CREATE TABLE client_contracts (
    contract_id INTEGER PRIMARY KEY,
    client_name VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    contract_value NUMERIC(18, 2),
    status_label VARCHAR(50),
    renewed BOOLEAN
);
CREATE TABLE employee_details (
    emp_id INTEGER PRIMARY KEY,
    dept_id INTEGER REFERENCES department_staffing(dept_id),
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    hire_date DATE,
    salary INTEGER,
    job_title VARCHAR(100)
);
CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    emp_id INTEGER REFERENCES employee_details(emp_id),
    contract_id INTEGER REFERENCES client_contracts(contract_id),
    assignment_date DATE,
    hours_allocated INTEGER,
    priority_level INTEGER,
    description TEXT
);
CREATE TABLE audit_log_entries (
    log_id SERIAL PRIMARY KEY,
    event_type VARCHAR(50),
    actor_user VARCHAR(100),
    action_timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    table_name VARCHAR(100),
    row_id INTEGER,
    status_code INTEGER
);
INSERT INTO office_locations (location_id, site_name, region_code, floor_count) VALUES (1, 'North HQ', 'N-01', 5);
INSERT INTO office_locations (location_id, site_name, region_code, floor_count) VALUES (2, 'South HQ', 'S-01', 3);
INSERT INTO department_staffing (dept_id, dept_name, budget_allocation) VALUES (10, 'Engineering', 500000.00);
INSERT INTO department_staffing (dept_id, dept_name, budget_allocation) VALUES (20, 'Marketing', 250000.00);
INSERT INTO client_contracts (contract_id, client_name, contract_value) VALUES (100, 'Global Corp', 1000000.00);
INSERT INTO employee_details (emp_id, dept_id, first_name, last_name, email) VALUES (1, 10, 'John', 'Doe', 'john.doe@example.com');
GRANT SELECT ON office_locations TO data_analyst_user;
GRANT SELECT ON department_staffing TO data_analyst_user;
GRANT SELECT ON employee_details TO data_analyst_user;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO project_manager_user;
GRANT SELECT, INSERT, UPDATE ON client_contracts TO project_manager_user;
ALTER TABLE employee_details ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employee_details ADD COLUMN emergency_contact_name VARCHAR(255);
ALTER TABLE employee_details ADD COLUMN emergency_contact_phone VARCHAR(50);
ALTER TABLE employee_details ADD COLUMN passport_number VARCHAR(50);
ALTER TABLE employee_details ADD COLUMN visa_status VARCHAR(50);
ALTER TABLE employee_details ADD COLUMN blood_type VARCHAR(5);
ALTER TABLE employee_details ADD COLUMN dietary_restrictions TEXT;
ALTER TABLE employee_details ADD COLUMN office_id INTEGER REFERENCES office_locations(location_id);
ALTER TABLE department_staffing ADD COLUMN building_access_code VARCHAR(20);
ALTER TABLE department_staffing ADD COLUMN internal_mailing_list VARCHAR(255);
ALTER TABLE department_staffing ADD COLUMN project_management_software_id INTEGER;
ALTER TABLE department_staffing ADD COLUMN training_budget_multiplier FLOAT;
ALTER TABLE department_staffing ADD COLUMN remote_work_policy_id INTEGER;
ALTER TABLE department_staffing ADD COLUMN quarterly_meeting_day INTEGER;
ALTER TABLE client_contracts ADD COLUMN legal_rep_name VARCHAR(255);
ALTER TABLE client_contracts ADD COLUMN secondary_contact_email VARCHAR(255);
ALTER TABLE client_contracts ADD COLUMN payment_terms_days INTEGER;
ALTER TABLE client_contracts ADD COLUMN penalty_clause_active BOOLEAN;
ALTER TABLE client_contracts ADD COLUMN early_termination_fee NUMERIC(12, 2);
ALTER TABLE client_contracts ADD COLUMN project_phase_id INTEGER;
ALTER TABLE client_contracts ADD COLUMN service_level_agreement_version VARCHAR(20);
ALTER TABLE office_locations ADD COLUMN parking_spaces_available INTEGER;
ALTER TABLE office_locations ADD COLUMN fiber_optic_available BOOLEAN;
ALTER TABLE office_locations ADD COLUMN emergency_assembly_point VARCHAR(255);
ALTER TABLE office_locations ADD COLUMN cafeteria_present BOOLEAN;
ALTER TABLE office_locations ADD COLUMN generator_capacity_kva INTEGER;
ALTER TABLE office_locations ADD COLUMN floor_load_capacity_kg_sqm NUMERIC(10, 2);
ALTER TABLE project_assignments ADD COLUMN milestone_deadline DATE;
ALTER TABLE project_assignments ADD COLUMN completion_status_percent INTEGER;
ALTER TABLE project_assignments ADD COLUMN supervisor_comment TEXT;
ALTER TABLE project_assignments ADD COLUMN equipment_required_list TEXT;
ALTER TABLE project_assignments ADD COLUMN shift_pattern_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN security_clearance_required VARCHAR(50);
ALTER TABLE audit_log_entries ADD COLUMN system_ip_address VARCHAR(45);
ALTER TABLE audit_log_entries ADD COLUMN browser_fingerprint VARCHAR(255);
ALTER TABLE audit_log_entries ADD COLUMN session_id UUID;
ALTER TABLE audit_log_entries ADD COLUMN severity_level INTEGER;
ALTER TABLE audit_log_entries ADD COLUMN execution_duration_ms INTEGER;
ALTER TABLE audit_log_entries ADD COLUMN error_message TEXT;
ALTER TABLE audit_log_entries ADD COLUMN request_id VARCHAR(100);
INSERT INTO audit_log_entries (event_type, actor_user, table_name) VALUES ('INITIALIZATION', 'admin', 'ALL_TABLES');
INSERT INTO audit_log_entries (event_type, actor_user, table_name) VALUES ('SCHEMA_UPDATE', 'admin', 'employee_details');
INSERT INTO audit_log_entries (event_type, actor_user, table_name) VALUES ('SCHEMA_UPDATE', 'admin', 'office_locations');
INSERT INTO audit_log_entries (event_type, actor_user, table_name) VALUES ('SCHEMA_UPDATE', 'admin', 'department_staffing');
INSERT INTO audit_log_entries (event_type, actor_user, table_name) VALUES ('SCHEMA_UPDATE', 'admin', 'client_contracts');
INSERT INTO audit_log_entries (event_type, actor_user, table_name) VALUES ('SCHEMA_UPDATE', 'admin', 'project_assignments');
INSERT INTO audit_log_entries (event_type, actor_user, table_name) VALUES ('PERMISSION_GRANT', 'admin', 'project_manager_user');
INSERT INTO audit_log_entries (event_type, actor_user, table_name) VALUES ('PERMISSION_GRANT', 'admin', 'data_analyst_user');
CREATE TABLE hardware_assets (asset_id INTEGER PRIMARY KEY, serial_number VARCHAR(100), purchase_date DATE, asset_type VARCHAR(50));
CREATE TABLE software_licenses (license_id INTEGER PRIMARY KEY, product_name VARCHAR(255), expiry_date DATE, seat_count INTEGER);
CREATE TABLE vendor_contacts (vendor_id INTEGER PRIMARY KEY, vendor_name VARCHAR(255), contact_phone VARCHAR(50));
CREATE TABLE helpdesk_tickets (ticket_id INTEGER PRIMARY KEY, issue_summary TEXT, severity VARCHAR(20), assigned_to_emp_id INTEGER);
CREATE TABLE payroll_records (payroll_id INTEGER PRIMARY KEY, emp_id INTEGER, payment_date DATE, gross_amount NUMERIC(15, 2));
CREATE TABLE expense_reports (report_id INTEGER PRIMARY KEY, emp_id INTEGER, amount NUMERIC(12, 2), approved_by_emp_id INTEGER);
CREATE TABLE training_sessions (session_id INTEGER PRIMARY KEY, topic_name VARCHAR(255), instructor_name VARCHAR(255));
CREATE TABLE room_bookings (booking_id INTEGER PRIMARY KEY, room_name VARCHAR(50), start_time TIMESTAMP, end_time TIMESTAMP);
CREATE TABLE fleet_vehicles (vehicle_id INTEGER PRIMARY KEY, license_plate VARCHAR(20), model_name VARCHAR(100));
CREATE TABLE maintenance_logs (log_id INTEGER PRIMARY KEY, asset_id INTEGER, maintenance_date DATE, technician_name VARCHAR(100));