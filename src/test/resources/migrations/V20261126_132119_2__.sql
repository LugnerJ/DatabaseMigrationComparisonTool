DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employee_profiles;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS audit_logs;
DROP TABLE IF EXISTS system_settings;
DROP TABLE IF EXISTS client_contacts;
DROP TABLE IF EXISTS region_data;
DROP TABLE IF EXISTS vendor_contracts;
DROP TABLE IF EXISTS invoice_items;
DROP USER IF EXISTS reporting_user;
DROP USER IF EXISTS data_entry_user;

CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    office_location VARCHAR(255),
    budget NUMERIC(15, 2),
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    description TEXT
);

CREATE TABLE employee_profiles (
    emp_id INTEGER PRIMARY KEY,
    dept_id INTEGER REFERENCES departments(dept_id),
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    hire_date DATE,
    salary NUMERIC(12, 2),
    rank_level INTEGER,
    status VARCHAR(50),
    performance_score FLOAT,
    emergency_contact_name VARCHAR(200),
    emergency_contact_phone VARCHAR(50)
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    manager_id INTEGER REFERENCES employee_profiles(emp_id),
    priority_code VARCHAR(10),
    project_status VARCHAR(50),
    estimated_cost NUMERIC(15, 2),
    actual_cost NUMERIC(15, 2),
    is_internal BOOLEAN,
    notes TEXT
);

CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_name VARCHAR(255),
    assigned_to INTEGER REFERENCES employee_profiles(emp_id),
    deadline TIMESTAMP,
    is_completed BOOLEAN,
    difficulty_rating INTEGER,
    remarks TEXT,
    milestone_flag BOOLEAN,
    sequence_number INTEGER
);

CREATE TABLE audit_logs (
    log_id SERIAL PRIMARY KEY,
    event_type VARCHAR(100),
    actor VARCHAR(100),
    target_table VARCHAR(100),
    target_id INTEGER,
    change_details TEXT,
    timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    ip_address VARCHAR(45)
);

CREATE TABLE system_settings (
    setting_key VARCHAR(100) PRIMARY KEY,
    setting_value TEXT,
    description TEXT,
    last_modified_by VARCHAR(100),
    is_encrypted BOOLEAN
);

CREATE TABLE client_contacts (
    contact_id INTEGER PRIMARY KEY,
    client_name VARCHAR(255),
    contact_person VARCHAR(255),
    email_address VARCHAR(255),
    phone_number VARCHAR(50),
    preferred_language VARCHAR(50),
    last_contact_date DATE,
    lead_source VARCHAR(100)
);

CREATE TABLE region_data (
    region_code VARCHAR(10) PRIMARY KEY,
    region_name VARCHAR(255),
    tax_rate FLOAT,
    currency_code VARCHAR(3),
    headcount_limit INTEGER,
    timezone_offset INTEGER,
    is_tax_exempt BOOLEAN
);

CREATE TABLE vendor_contracts (
    contract_id INTEGER PRIMARY KEY,
    vendor_name VARCHAR(255),
    contract_start DATE,
    contract_end DATE,
    contract_value NUMERIC(15, 2),
    payment_terms VARCHAR(100),
    renewal_date DATE,
    contact_email VARCHAR(255)
);

CREATE TABLE invoice_items (
    item_id INTEGER PRIMARY KEY,
    invoice_number VARCHAR(100),
    description TEXT,
    quantity INTEGER,
    unit_price NUMERIC(12, 2),
    total_amount NUMERIC(15, 2),
    tax_amount NUMERIC(12, 2),
    account_code VARCHAR(50)
);

CREATE USER reporting_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER data_entry_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT ON ALL TABLES IN SCHEMA public TO reporting_user;
GRANT SELECT, INSERT, UPDATE ON projects, project_tasks, invoice_items TO data_entry_user;

ALTER TABLE departments ADD COLUMN internal_code VARCHAR(20);
ALTER TABLE employee_profiles ADD COLUMN secondary_email VARCHAR(255);
ALTER TABLE projects ADD COLUMN project_lead_email VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN priority_level INTEGER;
ALTER TABLE audit_logs ADD COLUMN session_id VARCHAR(100);
ALTER TABLE system_settings ADD COLUMN category VARCHAR(50);
ALTER TABLE client_contacts ADD COLUMN notes TEXT;
ALTER TABLE region_data ADD COLUMN continent VARCHAR(50);
ALTER TABLE vendor_contracts ADD COLUMN active_status BOOLEAN;
ALTER TABLE invoice_items ADD COLUMN category_id INTEGER;

INSERT INTO departments VALUES (1, 'Engineering', 'Building A', 500000.00, TRUE, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP, 'Core development', 'ENG-01');
INSERT INTO departments VALUES (2, 'Sales', 'Building B', 250000.00, TRUE, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP, 'Client acquisition', 'SAL-01');

INSERT INTO region_data VALUES ('US-CA', 'California', 0.08, 'USD', 1000, -8, FALSE, 'North America');
INSERT INTO region_data VALUES ('EU-DE', 'Germany', 0.19, 'EUR', 500, 1, FALSE, 'Europe');

INSERT INTO system_settings VALUES ('maintenance_mode', 'false', 'Enable or disable system', 'admin', FALSE, 'Global');
INSERT INTO system_settings VALUES ('timeout_limit', '3600', 'Session timeout in seconds', 'admin', FALSE, 'Security');

UPDATE projects SET actual_cost = 0.00 WHERE project_status = 'Planned';
UPDATE employee_profiles SET status = 'Active' WHERE rank_level > 5;
UPDATE vendor_contracts SET active_status = TRUE WHERE contract_end > CURRENT_DATE;
UPDATE invoice_items SET tax_amount = total_amount * 0.15 WHERE category_id IS NULL;
UPDATE client_contacts SET lead_source = 'Referral' WHERE lead_source IS NULL;
UPDATE departments SET budget = budget * 1.05 WHERE is_active = TRUE;
UPDATE audit_logs SET event_type = 'UPDATE' WHERE event_type IS NULL;
UPDATE system_settings SET setting_value = 'true' WHERE setting_key = 'maintenance_mode';
UPDATE project_tasks SET difficulty_rating = 3 WHERE difficulty_rating IS NULL;
UPDATE region_data SET tax_rate = 0.09 WHERE region_code = 'US-CA';