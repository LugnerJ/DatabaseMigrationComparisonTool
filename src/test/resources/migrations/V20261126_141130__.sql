DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS employee_projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS company_assets;
DROP TABLE IF EXISTS office_locations;
DROP TABLE IF EXISTS audit_logs;
DROP TABLE IF EXISTS system_settings;
DROP TABLE IF EXISTS client_contacts;
DROP TABLE IF EXISTS project_milestones;
DROP USER IF EXISTS db_admin_user;
DROP USER IF EXISTS report_viewer;
DROP USER IF EXISTS data_entry_clerk;

CREATE USER db_admin_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER report_viewer WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER data_entry_clerk WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE office_locations (
    location_id SERIAL PRIMARY KEY,
    location_name VARCHAR(255) NOT NULL,
    country_code VARCHAR(10),
    floor_level INTEGER,
    has_emergency_exit BOOLEAN DEFAULT TRUE,
    last_inspected DATE
);

CREATE TABLE departments (
    dept_id SERIAL PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    budget_allocation NUMERIC(15, 2),
    location_id INTEGER REFERENCES office_locations(location_id),
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE employees (
    emp_id SERIAL PRIMARY KEY,
    first_name VARCHAR(50),
    last_name VARCHAR(50),
    email VARCHAR(150) UNIQUE,
    hire_date DATE,
    salary INTEGER,
    dept_id INTEGER REFERENCES departments(dept_id),
    job_title VARCHAR(100)
);

CREATE TABLE company_assets (
    asset_id SERIAL PRIMARY KEY,
    asset_tag VARCHAR(50),
    asset_type VARCHAR(50),
    assigned_to_emp_id INTEGER REFERENCES employees(emp_id),
    purchase_cost NUMERIC(12, 2),
    status VARCHAR(20)
);

CREATE TABLE project_milestones (
    milestone_id SERIAL PRIMARY KEY,
    project_code VARCHAR(20),
    milestone_name VARCHAR(200),
    expected_completion_date DATE,
    is_completed BOOLEAN DEFAULT FALSE
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    milestone_id INTEGER REFERENCES project_milestones(milestone_id),
    task_description TEXT,
    priority_level INTEGER,
    assigned_emp_id INTEGER REFERENCES employees(emp_id),
    due_date TIMESTAMP,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE audit_logs (
    log_id SERIAL PRIMARY KEY,
    user_identifier VARCHAR(100),
    operation_type VARCHAR(50),
    table_affected VARCHAR(100),
    affected_row_id INTEGER,
    log_timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE system_settings (
    setting_key VARCHAR(100) PRIMARY KEY,
    setting_value VARCHAR(255),
    updated_by VARCHAR(50),
    last_update TIMESTAMP
);

CREATE TABLE client_contacts (
    contact_id SERIAL PRIMARY KEY,
    client_name VARCHAR(255),
    contact_email VARCHAR(150),
    phone_number VARCHAR(30),
    region_id INTEGER,
    preferred_contact_method VARCHAR(20)
);

CREATE TABLE employee_projects (
    rel_id SERIAL PRIMARY KEY,
    emp_id INTEGER REFERENCES employees(emp_id),
    milestone_id INTEGER REFERENCES project_milestones(milestone_id),
    role_description TEXT,
    allocation_percentage INTEGER
);

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(50);
ALTER TABLE employees ADD COLUMN emergency_contact_phone VARCHAR(30);
ALTER TABLE employees ADD COLUMN passport_number VARCHAR(50);
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE departments ADD COLUMN manager_id INTEGER;
ALTER TABLE office_locations ADD COLUMN building_id VARCHAR(20);
ALTER TABLE office_locations ADD COLUMN capacity INTEGER;

GRANT SELECT, INSERT, UPDATE ON ALL TABLES IN SCHEMA public TO data_entry_clerk;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO report_viewer;
GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA public TO db_admin_user;

INSERT INTO office_locations (location_name, country_code, floor_level, building_id, capacity) 
VALUES ('Headquarters', 'US', 1, 'BLDG-001', 500);

INSERT INTO departments (dept_name, budget_allocation, internal_code) 
VALUES ('Engineering', 500000.00, 'ENG-01');

INSERT INTO system_settings (setting_key, setting_value, updated_by) 
VALUES ('MAINTENANCE_MODE', 'FALSE', 'SYSTEM');

INSERT INTO system_settings (setting_key, setting_value, updated_by) 
VALUES ('MAX_RETRIES', '5', 'ADMIN');

INSERT INTO system_settings (setting_key, setting_value, updated_by) 
VALUES ('DEFAULT_REGION', 'NORTH_AMERICA', 'ADMIN');

INSERT INTO system_settings (setting_key, setting_value, updated_by) 
VALUES ('LOGGING_LEVEL', 'VERBOSE', 'ADMIN');

INSERT INTO system_settings (setting_key, setting_value, updated_by) 
VALUES ('TIMEOUT_SECONDS', '30', 'SYSTEM');

INSERT INTO project_milestones (project_code, milestone_name, expected_completion_date) 
VALUES ('ALPHA-X', 'Phase One Design', '2025-12-31');

INSERT INTO project_milestones (project_code, milestone_name, expected_completion_date) 
VALUES ('BETA-Y', 'Database Migration', '2026-06-01');

INSERT INTO project_milestones (project_code, milestone_name, expected_completion_date) 
VALUES ('GAMMA-Z', 'User Testing', '2025-11-15');

INSERT INTO project_milestones (project_code, milestone_name, expected_completion_date) 
VALUES ('DELTA-W', 'Security Audit', '2026-01-10');

INSERT INTO project_milestones (project_code, milestone_name, expected_completion_date) 
VALUES ('EPSILON-V', 'Beta Release', '2026-02-20');

INSERT INTO client_contacts (client_name, contact_email, phone_number, region_id) 
VALUES ('Global Corp', 'contact@global.com', '555-0101', 1);

INSERT INTO client_contacts (client_name, contact_email, phone_number, region_id) 
VALUES ('Tech Innovations', 'info@tech.io', '555-0202', 2);

INSERT INTO client_contacts (client_name, contact_email, phone_number, region_id) 
VALUES ('Health Solutions', 'support@health.net', '555-0303', 3);

INSERT INTO client_contacts (client_name, contact_email, phone_number, region_id) 
VALUES ('Retail Group', 'sales@retail.com', '555-0404', 1);

INSERT INTO client_contacts (client_name, contact_email, phone_number, region_id) 
VALUES ('Education Hub', 'desk@edu.org', '555-0505', 4);