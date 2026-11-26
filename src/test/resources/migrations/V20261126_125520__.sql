DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users;
DROP TABLE IF EXISTS department_records;
DROP TABLE IF EXISTS audit_logs;
DROP TABLE IF EXISTS system_configurations;
DROP TABLE IF EXISTS resource_allocations;
DROP TABLE IF EXISTS client_profiles;
DROP TABLE IF EXISTS vendor_contacts;
DROP USER IF EXISTS manager_user;
DROP USER IF EXISTS analyst_user;
CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(255) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    access_level INTEGER DEFAULT 1
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    status VARCHAR(50)
);
CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_name TEXT,
    priority INTEGER,
    deadline TIMESTAMP,
    assigned_user_id INTEGER REFERENCES users(user_id)
);
CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users(user_id),
    role_name VARCHAR(100)
);
CREATE TABLE department_records (
    record_id SERIAL PRIMARY KEY,
    dept_name VARCHAR(100),
    head_of_dept VARCHAR(255),
    budget_allocation NUMERIC(15, 2),
    fiscal_year INTEGER
);
CREATE TABLE audit_logs (
    log_id SERIAL PRIMARY KEY,
    event_type VARCHAR(100),
    performed_by INTEGER REFERENCES users(user_id),
    event_timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    details TEXT
);
CREATE TABLE system_configurations (
    config_key VARCHAR(50) PRIMARY KEY,
    config_value VARCHAR(255),
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE resource_allocations (
    allocation_id SERIAL PRIMARY KEY,
    resource_name VARCHAR(100),
    usage_count INTEGER,
    allocated_to_project INTEGER REFERENCES projects(project_id)
);
CREATE TABLE client_profiles (
    client_id SERIAL PRIMARY KEY,
    client_name VARCHAR(255),
    industry VARCHAR(100),
    contact_email VARCHAR(255),
    contract_start DATE
);
CREATE TABLE vendor_contacts (
    vendor_id SERIAL PRIMARY KEY,
    company_name VARCHAR(255),
    support_number VARCHAR(50),
    account_manager VARCHAR(255)
);
CREATE USER manager_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER analyst_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE ON users TO manager_user;
GRANT SELECT, INSERT, UPDATE ON projects TO manager_user;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO manager_user;
GRANT SELECT, INSERT, UPDATE ON project_members TO manager_user;
GRANT SELECT ON department_records TO manager_user;
GRANT SELECT, INSERT ON audit_logs TO manager_user;
GRANT SELECT ON system_configurations TO manager_user;
GRANT SELECT, INSERT, UPDATE ON resource_allocations TO manager_user;
GRANT SELECT, INSERT ON client_profiles TO manager_user;
GRANT SELECT ON vendor_contacts TO manager_user;
GRANT SELECT ON users TO analyst_user;
GRANT SELECT ON projects TO analyst_user;
GRANT SELECT ON project_tasks TO analyst_user;
GRANT SELECT ON project_members TO analyst_user;
GRANT SELECT ON department_records TO analyst_user;
GRANT SELECT ON audit_logs TO analyst_user;
GRANT SELECT ON resource_allocations TO analyst_user;
GRANT SELECT ON client_profiles TO analyst_user;
ALTER TABLE users ADD COLUMN last_login TIMESTAMP;
ALTER TABLE projects ADD COLUMN priority_score INTEGER;
ALTER TABLE project_tasks ADD COLUMN estimated_hours NUMERIC(10, 2);
ALTER TABLE project_members ADD COLUMN joined_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE department_records ADD COLUMN region VARCHAR(100);
ALTER TABLE audit_logs ADD COLUMN ip_address VARCHAR(45);
ALTER TABLE system_configurations ADD COLUMN description TEXT;
ALTER TABLE resource_allocations ADD COLUMN is_depreciated BOOLEAN DEFAULT FALSE;
ALTER TABLE client_profiles ADD COLUMN region_code VARCHAR(10);
ALTER TABLE vendor_contacts ADD COLUMN contract_expiry DATE;
INSERT INTO users (username, email) VALUES ('admin', 'admin@corp.com');
INSERT INTO projects (title, budget, status) VALUES ('Alpha Phase', 50000.00, 'active');
INSERT INTO system_configurations (config_key, config_value, description) VALUES ('VERSION', '1.0.0', 'System core version');
INSERT INTO system_configurations (config_key, config_value, description) VALUES ('ENV', 'production', 'Operating environment');
INSERT INTO department_records (dept_name, fiscal_year) VALUES ('Engineering', 2024);
INSERT INTO department_records (dept_name, fiscal_year) VALUES ('Finance', 2024);
INSERT INTO vendor_contacts (company_name, account_manager) VALUES ('CloudServer Inc', 'John Doe');
INSERT INTO vendor_contacts (company_name, account_manager) VALUES ('DataStorage Ltd', 'Jane Smith');
INSERT INTO client_profiles (client_name, industry) VALUES ('Global Tech', 'Software');
INSERT INTO client_profiles (client_name, industry) VALUES ('Retail Solutions', 'Commerce');
INSERT INTO resource_allocations (resource_name, usage_count) VALUES ('Server A', 10);
INSERT INTO resource_allocations (resource_name, usage_count) VALUES ('Server B', 5);
UPDATE system_configurations SET config_value = '1.0.1' WHERE config_key = 'VERSION';
UPDATE projects SET status = 'completed' WHERE project_id = 1;
UPDATE users SET is_active = FALSE WHERE username = 'admin';