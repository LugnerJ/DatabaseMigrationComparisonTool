DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS employee_performance;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS audit_logs;
DROP TABLE IF EXISTS system_configurations;
DROP TABLE IF EXISTS client_contacts;
DROP TABLE IF EXISTS meeting_records;
DROP TABLE IF EXISTS supplier_contracts;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS data_analyst;
DROP USER IF EXISTS guest_auditor;
CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    location VARCHAR(255),
    budget_code VARCHAR(50),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    priority_level INTEGER,
    status VARCHAR(50),
    manager_name VARCHAR(100),
    estimated_cost NUMERIC(15, 2),
    technical_stack VARCHAR(500)
);
CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE,
    department_id INTEGER REFERENCES departments(department_id),
    hire_date DATE,
    salary NUMERIC(12, 2),
    job_title VARCHAR(100),
    is_full_time BOOLEAN
);
CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    role_assigned VARCHAR(100),
    hours_allocated INTEGER,
    start_date DATE
);
CREATE TABLE employee_performance (
    performance_id SERIAL PRIMARY KEY,
    employee_id INTEGER REFERENCES employees(employee_id),
    review_date DATE,
    rating INTEGER,
    comments TEXT,
    reviewer_id INTEGER
);
CREATE TABLE audit_logs (
    log_id SERIAL PRIMARY KEY,
    action_type VARCHAR(100),
    table_name VARCHAR(100),
    record_id INTEGER,
    changed_by VARCHAR(100),
    change_time TIMESTAMP
);
CREATE TABLE system_configurations (
    config_id SERIAL PRIMARY KEY,
    setting_key VARCHAR(255) UNIQUE,
    setting_value VARCHAR(255),
    updated_at TIMESTAMP
);
CREATE TABLE client_contacts (
    contact_id SERIAL PRIMARY KEY,
    client_name VARCHAR(255),
    contact_email VARCHAR(255),
    phone_number VARCHAR(50),
    last_contact DATE
);
CREATE TABLE meeting_records (
    meeting_id SERIAL PRIMARY KEY,
    meeting_topic VARCHAR(255),
    meeting_date TIMESTAMP,
    duration_minutes INTEGER,
    notes TEXT
);
CREATE TABLE supplier_contracts (
    contract_id SERIAL PRIMARY KEY,
    supplier_name VARCHAR(255),
    contract_start DATE,
    contract_end DATE,
    contract_value NUMERIC(15, 2),
    renewal_date DATE
);
CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER data_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER guest_auditor WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE ON departments TO project_manager;
GRANT SELECT, INSERT, UPDATE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO project_manager;
GRANT SELECT ON employees TO data_analyst;
GRANT SELECT ON employee_performance TO data_analyst;
GRANT SELECT ON audit_logs TO data_analyst;
GRANT SELECT ON audit_logs TO guest_auditor;
GRANT SELECT ON meeting_records TO guest_auditor;
GRANT SELECT ON supplier_contracts TO guest_auditor;
ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(100);
ALTER TABLE projects ADD COLUMN client_id INTEGER;
ALTER TABLE projects ADD COLUMN region VARCHAR(100);
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(20);
ALTER TABLE client_contacts ADD COLUMN notes TEXT;
ALTER TABLE client_contacts ADD COLUMN lead_score INTEGER;
ALTER TABLE supplier_contracts ADD COLUMN status VARCHAR(50);
ALTER TABLE supplier_contracts ADD COLUMN assigned_manager VARCHAR(100);
ALTER TABLE meeting_records ADD COLUMN meeting_link VARCHAR(500);
ALTER TABLE meeting_records ADD COLUMN is_recorded BOOLEAN;
ALTER TABLE system_configurations ADD COLUMN description TEXT;
ALTER TABLE system_configurations ADD COLUMN environment VARCHAR(50);
INSERT INTO departments (name, location) VALUES ('Engineering', 'New York');
INSERT INTO departments (name, location) VALUES ('HR', 'London');
INSERT INTO projects (project_name, status) VALUES ('Cloud Migration', 'In Progress');
INSERT INTO projects (project_name, status) VALUES ('AI Research', 'Planning');
INSERT INTO system_configurations (setting_key, setting_value) VALUES ('MAX_LOGIN_ATTEMPTS', '5');
INSERT INTO system_configurations (setting_key, setting_value) VALUES ('ENABLE_LOGGING', 'true');
INSERT INTO client_contacts (client_name, contact_email) VALUES ('Acme Corp', 'contact@acme.com');
INSERT INTO meeting_records (meeting_topic, duration_minutes) VALUES ('Weekly Sync', 60);
INSERT INTO supplier_contracts (supplier_name, contract_value) VALUES ('Cloud Provider', 50000.00);