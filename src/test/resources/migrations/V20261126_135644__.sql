DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS employee_assignments;
DROP TABLE IF EXISTS project_details;
DROP TABLE IF EXISTS employee_records;
DROP TABLE IF EXISTS department_hierarchy;
DROP TABLE IF EXISTS system_logs;
DROP TABLE IF EXISTS user_credentials;
DROP TABLE IF EXISTS inventory_stock;
DROP TABLE IF EXISTS supply_chain_data;
DROP TABLE IF EXISTS client_contacts;
DROP USER IF EXISTS admin_svc;
DROP USER IF EXISTS auditor_svc;
CREATE USER admin_svc WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER auditor_svc WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE department_hierarchy (
    dept_id INTEGER PRIMARY KEY,
    dept_name VARCHAR(255) NOT NULL,
    parent_id INTEGER,
    budget_limit NUMERIC(15, 2),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE employee_records (
    emp_id SERIAL PRIMARY KEY,
    full_name VARCHAR(500),
    dept_id INTEGER,
    join_date DATE,
    salary_grade INTEGER,
    is_active BOOLEAN DEFAULT TRUE
);
CREATE TABLE project_details (
    project_id SERIAL PRIMARY KEY,
    title TEXT NOT NULL,
    manager_id INTEGER,
    start_date DATE,
    end_date DATE,
    status VARCHAR(50),
    priority_level INTEGER
);
CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER,
    description TEXT,
    deadline TIMESTAMP,
    assigned_to INTEGER
);
CREATE TABLE employee_assignments (
    assignment_id SERIAL PRIMARY KEY,
    emp_id INTEGER,
    project_id INTEGER,
    role_description TEXT,
    hours_allocated NUMERIC(10, 2)
);
CREATE TABLE system_logs (
    log_id SERIAL PRIMARY KEY,
    event_type VARCHAR(100),
    severity_level INTEGER,
    log_message TEXT,
    created_by VARCHAR(100),
    recorded_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE user_credentials (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(100) UNIQUE,
    email_address VARCHAR(255),
    last_login TIMESTAMP,
    account_status VARCHAR(20)
);
CREATE TABLE inventory_stock (
    sku_id VARCHAR(50) PRIMARY KEY,
    item_name VARCHAR(255),
    quantity_on_hand INTEGER,
    reorder_threshold INTEGER,
    warehouse_zone VARCHAR(50)
);
CREATE TABLE supply_chain_data (
    shipment_id SERIAL PRIMARY KEY,
    supplier_name VARCHAR(255),
    origin_country VARCHAR(100),
    transit_days INTEGER,
    cost_estimate NUMERIC(15, 2)
);
CREATE TABLE client_contacts (
    client_id SERIAL PRIMARY KEY,
    company_name VARCHAR(255),
    contact_person VARCHAR(255),
    phone_number VARCHAR(30),
    industry_sector VARCHAR(100)
);
ALTER TABLE employee_records ADD COLUMN middle_name VARCHAR(255);
ALTER TABLE employee_records ADD COLUMN emergency_contact_name VARCHAR(255);
ALTER TABLE project_details ADD COLUMN internal_code VARCHAR(50);
ALTER TABLE project_details ADD COLUMN risk_score INTEGER;
ALTER TABLE system_logs ADD COLUMN node_id VARCHAR(50);
ALTER TABLE system_logs ADD COLUMN request_id UUID;
ALTER TABLE user_credentials ADD COLUMN failed_attempts INTEGER DEFAULT 0;
ALTER TABLE user_credentials ADD COLUMN security_question TEXT;
ALTER TABLE inventory_stock ADD COLUMN supplier_id INTEGER;
ALTER TABLE inventory_stock ADD COLUMN batch_expiry_date DATE;
GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO admin_svc;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO auditor_svc;
INSERT INTO department_hierarchy (dept_id, dept_name, budget_limit) VALUES (1, 'Engineering', 500000.00);
INSERT INTO department_hierarchy (dept_id, dept_name, budget_limit) VALUES (2, 'Operations', 300000.00);
INSERT INTO department_hierarchy (dept_id, dept_name, budget_limit) VALUES (3, 'Sales', 200000.00);
INSERT INTO department_hierarchy (dept_id, dept_name, budget_limit) VALUES (4, 'Human Resources', 150000.00);
INSERT INTO department_hierarchy (dept_id, dept_name, budget_limit) VALUES (5, 'Marketing', 250000.00);
INSERT INTO project_details (title, status, priority_level) VALUES ('Alpha Migration', 'IN_PROGRESS', 1);
INSERT INTO project_details (title, status, priority_level) VALUES ('Beta Release', 'PLANNED', 2);
INSERT INTO project_details (title, status, priority_level) VALUES ('Gamma Research', 'HALTED', 3);
INSERT INTO system_logs (event_type, severity_level, log_message) VALUES ('AUTH_FAILURE', 2, 'Invalid login attempt');
INSERT INTO system_logs (event_type, severity_level, log_message) VALUES ('DATA_EXPORT', 1, 'Records archived');
INSERT INTO user_credentials (username, email_address, account_status) VALUES ('admin_root', 'admin@example.com', 'ACTIVE');
INSERT INTO user_credentials (username, email_address, account_status) VALUES ('auditor_view', 'audit@example.com', 'ACTIVE');
INSERT INTO inventory_stock (sku_id, item_name, quantity_on_hand, reorder_threshold) VALUES ('HW-001', 'Server Rack', 10, 2);
INSERT INTO inventory_stock (sku_id, item_name, quantity_on_hand, reorder_threshold) VALUES ('HW-002', 'Network Switch', 25, 5);
INSERT INTO supply_chain_data (supplier_name, origin_country, transit_days, cost_estimate) VALUES ('Global Logistics', 'Germany', 5, 12000.00);
INSERT INTO client_contacts (company_name, contact_person, industry_sector) VALUES ('TechFlow', 'Alice Smith', 'Software');
INSERT INTO client_contacts (company_name, contact_person, industry_sector) VALUES ('BioMed', 'Bob Jones', 'Healthcare');
INSERT INTO client_contacts (company_name, contact_person, industry_sector) VALUES ('RetailGiant', 'Charlie Brown', 'Commerce');
INSERT INTO client_contacts (company_name, contact_person, industry_sector) VALUES ('EduCloud', 'Diana Prince', 'Education');
INSERT INTO client_contacts (company_name, contact_person, industry_sector) VALUES ('EnergyCorp', 'Edward Norton', 'Energy');