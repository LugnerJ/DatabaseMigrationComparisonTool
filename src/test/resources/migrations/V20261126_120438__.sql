DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_metadata;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS user_profiles;
DROP TABLE IF EXISTS user_credentials;
DROP TABLE IF EXISTS department_hierarchy;
DROP TABLE IF EXISTS system_audit_logs;
DROP TABLE IF EXISTS application_settings;
DROP TABLE IF EXISTS workflow_states;
DROP TABLE IF EXISTS data_archive_reference;
DROP TABLE IF EXISTS resource_allocation;
DROP TABLE IF EXISTS vendor_contracts;
DROP TABLE IF EXISTS contact_information;
DROP USER IF EXISTS service_account_admin;
DROP USER IF EXISTS service_account_viewer;

CREATE TABLE department_hierarchy (
    dept_id INTEGER PRIMARY KEY,
    parent_dept_id INTEGER,
    dept_name VARCHAR(100) NOT NULL,
    dept_code VARCHAR(10) UNIQUE,
    manager_id INTEGER,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE user_profiles (
    user_id SERIAL PRIMARY KEY,
    first_name VARCHAR(50),
    last_name VARCHAR(50),
    email VARCHAR(255) UNIQUE NOT NULL,
    dept_id INTEGER REFERENCES department_hierarchy(dept_id),
    is_active BOOLEAN DEFAULT TRUE,
    last_login TIMESTAMP
);

CREATE TABLE user_credentials (
    credential_id SERIAL PRIMARY KEY,
    user_id INTEGER UNIQUE REFERENCES user_profiles(user_id),
    hashed_password VARCHAR(255) NOT NULL,
    password_updated TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_metadata (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(200) NOT NULL,
    start_date DATE,
    end_date DATE,
    budget NUMERIC(15, 2),
    status VARCHAR(20)
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES project_metadata(project_id),
    task_name VARCHAR(255),
    priority INTEGER,
    assigned_user_id INTEGER REFERENCES user_profiles(user_id),
    estimated_hours INTEGER
);

CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES project_metadata(project_id),
    user_id INTEGER REFERENCES user_profiles(user_id),
    role_name VARCHAR(50),
    joined_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(task_id),
    member_id INTEGER REFERENCES project_members(member_id),
    allocated_percentage INTEGER
);

CREATE TABLE system_audit_logs (
    log_id SERIAL PRIMARY KEY,
    event_type VARCHAR(50),
    actor_id INTEGER,
    target_table VARCHAR(50),
    target_id INTEGER,
    log_timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    details TEXT
);

CREATE TABLE application_settings (
    setting_key VARCHAR(100) PRIMARY KEY,
    setting_value VARCHAR(500),
    updated_by INTEGER
);

CREATE TABLE workflow_states (
    state_id SERIAL PRIMARY KEY,
    state_name VARCHAR(50),
    next_state_id INTEGER,
    transition_rules TEXT
);

CREATE TABLE data_archive_reference (
    archive_id SERIAL PRIMARY KEY,
    original_table VARCHAR(50),
    archive_date TIMESTAMP,
    storage_path VARCHAR(255)
);

CREATE TABLE resource_allocation (
    resource_id SERIAL PRIMARY KEY,
    resource_name VARCHAR(100),
    resource_type VARCHAR(50),
    capacity INTEGER
);

CREATE TABLE vendor_contracts (
    contract_id SERIAL PRIMARY KEY,
    vendor_name VARCHAR(100),
    contract_start DATE,
    contract_end DATE,
    total_value NUMERIC(15, 2)
);

CREATE TABLE contact_information (
    contact_id SERIAL PRIMARY KEY,
    user_id INTEGER REFERENCES user_profiles(user_id),
    phone_number VARCHAR(20),
    address_line_1 VARCHAR(255),
    city VARCHAR(100),
    postal_code VARCHAR(20)
);

CREATE USER service_account_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER service_account_viewer WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO service_account_admin;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO service_account_viewer;

ALTER TABLE project_metadata ADD COLUMN category VARCHAR(50);
ALTER TABLE project_metadata ADD COLUMN complexity_level INTEGER;
ALTER TABLE user_profiles ADD COLUMN internal_rank INTEGER;
ALTER TABLE user_profiles ADD COLUMN office_location VARCHAR(100);
ALTER TABLE department_hierarchy ADD COLUMN cost_center_code VARCHAR(20);
ALTER TABLE department_hierarchy ADD COLUMN region VARCHAR(50);
ALTER TABLE resource_allocation ADD COLUMN availability_status VARCHAR(20);
ALTER TABLE resource_allocation ADD COLUMN primary_contact VARCHAR(100);
ALTER TABLE vendor_contracts ADD COLUMN renewal_date DATE;
ALTER TABLE vendor_contracts ADD COLUMN compliance_status VARCHAR(50);

INSERT INTO department_hierarchy (dept_id, dept_name, dept_code) VALUES (1, 'Engineering', 'ENG');
INSERT INTO department_hierarchy (dept_id, dept_name, dept_code) VALUES (2, 'Human Resources', 'HR');
INSERT INTO department_hierarchy (dept_id, dept_name, dept_code) VALUES (3, 'Sales', 'SLS');
INSERT INTO department_hierarchy (dept_id, dept_name, dept_code) VALUES (4, 'Marketing', 'MKT');
INSERT INTO department_hierarchy (dept_id, dept_name, dept_code) VALUES (5, 'Operations', 'OPS');

INSERT INTO application_settings (setting_key, setting_value) VALUES ('theme', 'dark');
INSERT INTO application_settings (setting_key, setting_value) VALUES ('language', 'en-US');
INSERT INTO application_settings (setting_key, setting_value) VALUES ('max_connections', '100');
INSERT INTO application_settings (setting_key, setting_value) VALUES ('enable_logging', 'true');
INSERT INTO application_settings (setting_key, setting_value) VALUES ('maintenance_mode', 'false');

INSERT INTO workflow_states (state_name) VALUES ('Draft');
INSERT INTO workflow_states (state_name) VALUES ('Review');
INSERT INTO workflow_states (state_name) VALUES ('Approved');
INSERT INTO workflow_states (state_name) VALUES ('Rejected');
INSERT INTO workflow_states (state_name) VALUES ('Archived');