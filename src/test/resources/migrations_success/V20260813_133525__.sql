DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS company_departments;
DROP TABLE IF EXISTS employee_profiles;
DROP TABLE IF EXISTS application_logs;
DROP TABLE IF EXISTS configuration_settings;
DROP TABLE IF EXISTS audit_trails;
DROP TABLE IF EXISTS regional_offices;
DROP TABLE IF EXISTS inventory_items;
DROP TABLE IF EXISTS vendor_contracts;
DROP ROLE IF EXISTS manager_user;
DROP ROLE IF EXISTS analyst_user;

CREATE ROLE manager_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE analyst_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE company_departments (
    department_id SERIAL PRIMARY KEY,
    department_name TEXT NOT NULL,
    budget_code INTEGER,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employee_profiles (
    employee_id SERIAL PRIMARY KEY,
    full_name TEXT NOT NULL,
    email TEXT UNIQUE NOT NULL,
    department_id INTEGER REFERENCES company_departments(department_id),
    hire_date DATE DEFAULT CURRENT_DATE,
    salary_grade INTEGER
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_title TEXT NOT NULL,
    lead_manager_id INTEGER REFERENCES employee_profiles(employee_id),
    start_date DATE,
    estimated_end_date DATE,
    status_code INTEGER DEFAULT 1
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_description TEXT,
    priority_level INTEGER,
    assigned_to_id INTEGER REFERENCES employee_profiles(employee_id)
);

CREATE TABLE application_logs (
    log_id SERIAL PRIMARY KEY,
    log_severity TEXT,
    message_body TEXT,
    generated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE configuration_settings (
    config_key TEXT PRIMARY KEY,
    config_value TEXT,
    last_updated TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE audit_trails (
    audit_id SERIAL PRIMARY KEY,
    actor_user TEXT,
    action_performed TEXT,
    target_table TEXT,
    timestamp_recorded TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE regional_offices (
    office_id SERIAL PRIMARY KEY,
    region_name TEXT,
    manager_contact TEXT,
    operating_hours TEXT
);

CREATE TABLE inventory_items (
    item_id SERIAL PRIMARY KEY,
    item_name TEXT,
    sku_identifier TEXT UNIQUE,
    stock_count INTEGER DEFAULT 0
);

CREATE TABLE vendor_contracts (
    contract_id SERIAL PRIMARY KEY,
    vendor_name TEXT,
    expiry_date DATE,
    contract_value NUMERIC(15, 2)
);

GRANT SELECT, INSERT, UPDATE ON ALL TABLES IN SCHEMA public TO manager_user;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO analyst_user;

INSERT INTO company_departments (department_name, budget_code) VALUES ('Engineering', 101);
INSERT INTO company_departments (department_name, budget_code) VALUES ('Marketing', 102);
INSERT INTO company_departments (department_name, budget_code) VALUES ('Finance', 103);
INSERT INTO company_departments (department_name, budget_code) VALUES ('HR', 104);
INSERT INTO company_departments (department_name, budget_code) VALUES ('Legal', 105);

INSERT INTO employee_profiles (full_name, email, department_id, salary_grade) VALUES ('Alice Smith', 'alice@corp.com', 1, 5);
INSERT INTO employee_profiles (full_name, email, department_id, salary_grade) VALUES ('Bob Jones', 'bob@corp.com', 2, 4);
INSERT INTO employee_profiles (full_name, email, department_id, salary_grade) VALUES ('Charlie Day', 'charlie@corp.com', 3, 6);

INSERT INTO projects (project_title, lead_manager_id, status_code) VALUES ('Cloud Migration', 1, 1);
INSERT INTO projects (project_title, lead_manager_id, status_code) VALUES ('Brand Launch', 2, 1);

INSERT INTO inventory_items (item_name, sku_identifier, stock_count) VALUES ('Server Rack', 'SR-001', 50);
INSERT INTO inventory_items (item_name, sku_identifier, stock_count) VALUES ('Workstation', 'WS-002', 120);

ALTER TABLE projects ADD COLUMN priority_rank INTEGER DEFAULT 0;
ALTER TABLE projects ADD COLUMN completion_percentage INTEGER DEFAULT 0;
ALTER TABLE employee_profiles ADD COLUMN internal_phone_extension TEXT;
ALTER TABLE employee_profiles ADD COLUMN active_status BOOLEAN DEFAULT TRUE;
ALTER TABLE vendor_contracts ADD COLUMN renewal_status TEXT;
ALTER TABLE regional_offices ADD COLUMN square_footage INTEGER;
ALTER TABLE regional_offices ADD COLUMN is_primary_site BOOLEAN DEFAULT FALSE;
ALTER TABLE application_logs ADD COLUMN request_source_ip TEXT;
ALTER TABLE audit_trails ADD COLUMN transaction_id TEXT;
ALTER TABLE configuration_settings ADD COLUMN environment_scope TEXT;

UPDATE configuration_settings SET config_value = 'production' WHERE config_key = 'db_env';
UPDATE employee_profiles SET internal_phone_extension = '555-0101' WHERE employee_id = 1;
UPDATE projects SET completion_percentage = 25 WHERE project_id = 1;

INSERT INTO audit_trails (actor_user, action_performed, target_table) VALUES ('system_admin', 'INITIAL_MIGRATION', 'ALL');
INSERT INTO application_logs (log_severity, message_body) VALUES ('INFO', 'Database initialization completed successfully');
INSERT INTO configuration_settings (config_key, config_value) VALUES ('version', '1.0.0');
INSERT INTO configuration_settings (config_key, config_value) VALUES ('max_connections', '100');
INSERT INTO configuration_settings (config_key, config_value) VALUES ('maintenance_window', '02:00-04:00');
INSERT INTO configuration_settings (config_key, config_value) VALUES ('encryption_enabled', 'true');
INSERT INTO configuration_settings (config_key, config_value) VALUES ('backup_retention_days', '30');
INSERT INTO configuration_settings (config_key, config_value) VALUES ('log_rotation_period', 'daily');
INSERT INTO configuration_settings (config_key, config_value) VALUES ('alert_email_list', 'admins@corp.com');
INSERT INTO configuration_settings (config_key, config_value) VALUES ('service_timeout_ms', '5000');