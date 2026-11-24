DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS user_profiles;
DROP TABLE IF EXISTS organization_departments;
DROP TABLE IF EXISTS project_data;
DROP TABLE IF EXISTS audit_logs;
DROP TABLE IF EXISTS system_configurations;
DROP TABLE IF EXISTS resource_allocations;
DROP TABLE IF EXISTS vendor_contracts;
DROP TABLE IF EXISTS client_feedback;
DROP TABLE IF EXISTS training_records;
DROP USER IF EXISTS service_admin;
DROP USER IF EXISTS data_analyst;
CREATE USER service_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER data_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE organization_departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    internal_code VARCHAR(50) UNIQUE,
    head_of_department VARCHAR(255),
    budget_allocation NUMERIC(15, 2),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE user_profiles (
    id SERIAL PRIMARY KEY,
    username VARCHAR(100) UNIQUE NOT NULL,
    email VARCHAR(255) NOT NULL,
    department_id INTEGER REFERENCES organization_departments(id),
    is_active BOOLEAN DEFAULT TRUE,
    last_login TIMESTAMP WITH TIME ZONE,
    security_clearance_level INTEGER DEFAULT 1
);
CREATE TABLE project_data (
    id SERIAL PRIMARY KEY,
    project_name VARCHAR(500) NOT NULL,
    start_date DATE NOT NULL,
    end_date DATE,
    status VARCHAR(50),
    manager_id INTEGER REFERENCES user_profiles(id),
    priority_index INTEGER DEFAULT 0
);
CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES project_data(id),
    task_description TEXT,
    assigned_to INTEGER REFERENCES user_profiles(id),
    due_date TIMESTAMP WITH TIME ZONE,
    is_completed BOOLEAN DEFAULT FALSE
);
CREATE TABLE audit_logs (
    id SERIAL PRIMARY KEY,
    log_event VARCHAR(255),
    performed_by INTEGER REFERENCES user_profiles(id),
    event_timestamp TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    affected_table VARCHAR(100),
    raw_details TEXT
);
CREATE TABLE system_configurations (
    id SERIAL PRIMARY KEY,
    config_key VARCHAR(100) UNIQUE NOT NULL,
    config_value VARCHAR(1000),
    is_encrypted BOOLEAN DEFAULT FALSE,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE resource_allocations (
    id SERIAL PRIMARY KEY,
    resource_name VARCHAR(255),
    allocated_to_project INTEGER REFERENCES project_data(id),
    quantity INTEGER DEFAULT 1,
    reservation_start TIMESTAMP WITH TIME ZONE,
    reservation_end TIMESTAMP WITH TIME ZONE
);
CREATE TABLE vendor_contracts (
    id SERIAL PRIMARY KEY,
    vendor_name VARCHAR(255),
    contract_start DATE,
    contract_end DATE,
    is_renewed BOOLEAN DEFAULT FALSE,
    annual_fee NUMERIC(15, 2)
);
CREATE TABLE client_feedback (
    id SERIAL PRIMARY KEY,
    client_name VARCHAR(255),
    rating INTEGER,
    comments TEXT,
    review_date TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE training_records (
    id SERIAL PRIMARY KEY,
    employee_id INTEGER REFERENCES user_profiles(id),
    training_module VARCHAR(255),
    completion_date DATE,
    certification_id VARCHAR(100)
);
ALTER TABLE project_data ADD COLUMN project_notes TEXT;
ALTER TABLE project_data ADD COLUMN risk_assessment_score INTEGER;
ALTER TABLE project_tasks ADD COLUMN estimated_hours NUMERIC(10, 2);
ALTER TABLE project_tasks ADD COLUMN actual_hours NUMERIC(10, 2);
ALTER TABLE user_profiles ADD COLUMN date_of_joining DATE;
ALTER TABLE user_profiles ADD COLUMN office_location VARCHAR(200);
ALTER TABLE audit_logs ADD COLUMN transaction_id VARCHAR(100);
ALTER TABLE audit_logs ADD COLUMN severity_level VARCHAR(20);
ALTER TABLE organization_departments ADD COLUMN region_code VARCHAR(10);
ALTER TABLE organization_departments ADD COLUMN contact_number VARCHAR(30);
GRANT SELECT, INSERT, UPDATE, DELETE ON organization_departments TO service_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON user_profiles TO service_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_data TO service_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO service_admin;
GRANT SELECT ON audit_logs TO data_analyst;
GRANT SELECT ON project_data TO data_analyst;
GRANT SELECT ON project_tasks TO data_analyst;
GRANT SELECT ON client_feedback TO data_analyst;
GRANT SELECT ON training_records TO data_analyst;
INSERT INTO system_configurations (config_key, config_value) VALUES ('MAX_RETRIES', '5');
INSERT INTO system_configurations (config_key, config_value) VALUES ('LOG_RETENTION_DAYS', '90');
INSERT INTO system_configurations (config_key, config_value) VALUES ('ENVIRONMENT', 'PRODUCTION');
INSERT INTO system_configurations (config_key, config_value) VALUES ('MAINTENANCE_MODE', 'FALSE');
INSERT INTO system_configurations (config_key, config_value) VALUES ('DEFAULT_LOCALE', 'en_US');
INSERT INTO system_configurations (config_key, config_value) VALUES ('ENCRYPTION_ALGO', 'AES256');
INSERT INTO system_configurations (config_key, config_value) VALUES ('TIMEOUT_SECONDS', '30');
INSERT INTO system_configurations (config_key, config_value) VALUES ('API_VERSION', '2.0.0');
INSERT INTO system_configurations (config_key, config_value) VALUES ('MAX_CONNECTIONS', '100');
INSERT INTO system_configurations (config_key, config_value) VALUES ('SESSION_DURATION', '3600');
INSERT INTO organization_departments (name, internal_code) VALUES ('Engineering', 'ENG');
INSERT INTO organization_departments (name, internal_code) VALUES ('Marketing', 'MKT');
INSERT INTO organization_departments (name, internal_code) VALUES ('Human Resources', 'HR');
INSERT INTO organization_departments (name, internal_code) VALUES ('Sales', 'SAL');
INSERT INTO organization_departments (name, internal_code) VALUES ('Legal', 'LEG');
INSERT INTO organization_departments (name, internal_code) VALUES ('Operations', 'OPS');
INSERT INTO organization_departments (name, internal_code) VALUES ('Support', 'SUP');
INSERT INTO organization_departments (name, internal_code) VALUES ('Product', 'PRD');
INSERT INTO organization_departments (name, internal_code) VALUES ('Finance', 'FIN');
INSERT INTO organization_departments (name, internal_code) VALUES ('IT', 'IT');