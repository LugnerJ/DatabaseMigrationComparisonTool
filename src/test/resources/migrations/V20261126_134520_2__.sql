DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS time_entries;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS company_metadata;
DROP TABLE IF EXISTS audit_logs;
DROP TABLE IF EXISTS client_profiles;
DROP TABLE IF EXISTS service_levels;
DROP TABLE IF EXISTS access_control;
DROP USER IF EXISTS service_account_admin;
DROP USER IF EXISTS app_user_read;
CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    code VARCHAR(10) UNIQUE NOT NULL,
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    region_id INTEGER,
    manager_name VARCHAR(255)
);
CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    hire_date DATE,
    department_id INTEGER REFERENCES departments(id),
    salary NUMERIC(12, 2),
    job_title VARCHAR(100),
    is_fulltime BOOLEAN DEFAULT TRUE,
    termination_date DATE
);
CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    department_id INTEGER REFERENCES departments(id),
    priority_level INTEGER,
    budget_allocated NUMERIC(15, 2),
    status VARCHAR(50),
    owner_id INTEGER REFERENCES employees(id)
);
CREATE TABLE time_entries (
    id SERIAL PRIMARY KEY,
    employee_id INTEGER REFERENCES employees(id),
    project_id INTEGER REFERENCES projects(id),
    hours_worked NUMERIC(5, 2),
    entry_date DATE,
    description VARCHAR(500),
    is_billable BOOLEAN DEFAULT TRUE,
    approval_status VARCHAR(20),
    approved_by_manager_id INTEGER
);
CREATE TABLE project_assignments (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    employee_id INTEGER REFERENCES employees(id),
    role_description VARCHAR(255),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    end_date DATE,
    allocation_percentage INTEGER
);
CREATE TABLE company_metadata (
    key_name VARCHAR(100) PRIMARY KEY,
    value_data TEXT,
    last_updated TIMESTAMP,
    version_id INTEGER,
    environment_label VARCHAR(50),
    is_encrypted BOOLEAN
);
CREATE TABLE audit_logs (
    log_id SERIAL PRIMARY KEY,
    entity_name VARCHAR(100),
    action_type VARCHAR(50),
    performed_by VARCHAR(100),
    timestamp_val TIMESTAMP,
    ip_address VARCHAR(45),
    change_details TEXT
);
CREATE TABLE client_profiles (
    client_id SERIAL PRIMARY KEY,
    company_name VARCHAR(255),
    contact_email VARCHAR(255),
    industry_sector VARCHAR(100),
    contract_start_date DATE,
    contract_end_date DATE,
    total_lifetime_value NUMERIC(18, 2),
    region_code VARCHAR(5)
);
CREATE TABLE service_levels (
    sl_id SERIAL PRIMARY KEY,
    level_name VARCHAR(50),
    max_response_time_minutes INTEGER,
    sla_percentage NUMERIC(5, 2),
    is_premium BOOLEAN
);
CREATE TABLE access_control (
    access_id SERIAL PRIMARY KEY,
    username VARCHAR(100),
    resource_type VARCHAR(50),
    permission_granted VARCHAR(10),
    created_at TIMESTAMP,
    valid_until TIMESTAMP
);
CREATE USER service_account_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_user_read WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE, DELETE ON departments TO service_account_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO service_account_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO service_account_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON time_entries TO service_account_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_assignments TO service_account_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON company_metadata TO service_account_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON audit_logs TO service_account_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON client_profiles TO service_account_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON service_levels TO service_account_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON access_control TO service_account_admin;
GRANT SELECT ON departments TO app_user_read;
GRANT SELECT ON employees TO app_user_read;
GRANT SELECT ON projects TO app_user_read;
GRANT SELECT ON time_entries TO app_user_read;
GRANT SELECT ON project_assignments TO app_user_read;
GRANT SELECT ON client_profiles TO app_user_read;
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(20);
ALTER TABLE departments ADD COLUMN building_number INTEGER;
ALTER TABLE departments ADD COLUMN floor_level INTEGER;
ALTER TABLE departments ADD COLUMN is_remote_enabled BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN passport_number VARCHAR(50);
ALTER TABLE employees ADD COLUMN emergency_contact_name VARCHAR(255);
ALTER TABLE employees ADD COLUMN emergency_contact_phone VARCHAR(50);
ALTER TABLE employees ADD COLUMN home_address TEXT;
ALTER TABLE projects ADD COLUMN project_lead_email VARCHAR(255);
ALTER TABLE projects ADD COLUMN target_market VARCHAR(100);
ALTER TABLE projects ADD COLUMN is_confidential BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN risk_score INTEGER;
ALTER TABLE time_entries ADD COLUMN location_log VARCHAR(255);
ALTER TABLE time_entries ADD COLUMN device_id VARCHAR(100);
ALTER TABLE client_profiles ADD COLUMN tax_id VARCHAR(50);
ALTER TABLE client_profiles ADD COLUMN account_manager VARCHAR(255);
ALTER TABLE client_profiles ADD COLUMN billing_cycle VARCHAR(20);
ALTER TABLE service_levels ADD COLUMN penalty_fee_multiplier NUMERIC(5, 2);
ALTER TABLE service_levels ADD COLUMN escalation_path VARCHAR(255);
ALTER TABLE access_control ADD COLUMN security_clearance_level INTEGER;
ALTER TABLE access_control ADD COLUMN authentication_method VARCHAR(50);
INSERT INTO departments (name, code, budget, manager_name) VALUES ('Engineering', 'ENG', 1000000, 'Jane Doe');
INSERT INTO departments (name, code, budget, manager_name) VALUES ('Human Resources', 'HR', 500000, 'John Smith');
INSERT INTO departments (name, code, budget, manager_name) VALUES ('Sales', 'SALES', 750000, 'Alice Johnson');
INSERT INTO employees (first_name, last_name, email, job_title) VALUES ('Bob', 'Builder', 'bob@company.com', 'Developer');
INSERT INTO employees (first_name, last_name, email, job_title) VALUES ('Charlie', 'Admin', 'charlie@company.com', 'HR Lead');
INSERT INTO projects (title, status, budget_allocated) VALUES ('Database Migration', 'In Progress', 50000);
INSERT INTO projects (title, status, budget_allocated) VALUES ('Cloud Transition', 'Planned', 120000);
INSERT INTO client_profiles (company_name, contact_email, industry_sector) VALUES ('TechCorp', 'info@techcorp.com', 'Software');
INSERT INTO service_levels (level_name, max_response_time_minutes, sla_percentage) VALUES ('Gold', 60, 99.99);
INSERT INTO service_levels (level_name, max_response_time_minutes, sla_percentage) VALUES ('Silver', 240, 99.50);
INSERT INTO company_metadata (key_name, value_data, environment_label) VALUES ('DB_VERSION', '1.0.1', 'production');
INSERT INTO company_metadata (key_name, value_data, environment_label) VALUES ('MAINTENANCE_WINDOW', 'Sunday 02:00', 'production');
INSERT INTO access_control (username, resource_type, permission_granted) VALUES ('admin', 'ALL', 'READWRITE');
INSERT INTO access_control (username, resource_type, permission_granted) VALUES ('guest', 'REPORT', 'READ');