DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS user_profiles;
DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS project_metadata;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS organization_units;
DROP TABLE IF EXISTS audit_logs;
DROP TABLE IF EXISTS system_settings;
DROP USER IF EXISTS service_app_user;
DROP USER IF EXISTS reporting_analyst;

CREATE TABLE organization_units (
    id SERIAL PRIMARY KEY,
    unit_code VARCHAR(20) NOT NULL,
    unit_name VARCHAR(255) NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    unit_id INTEGER REFERENCES organization_units(id),
    name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    active BOOLEAN DEFAULT TRUE
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    dept_id INTEGER REFERENCES departments(id),
    title VARCHAR(255) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    priority_level INTEGER DEFAULT 1
);

CREATE TABLE project_metadata (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    key_name VARCHAR(100),
    value_data TEXT,
    is_encrypted BOOLEAN DEFAULT FALSE
);

CREATE TABLE user_profiles (
    id SERIAL PRIMARY KEY,
    username VARCHAR(50) NOT NULL UNIQUE,
    email VARCHAR(255) UNIQUE,
    full_name VARCHAR(255),
    employment_date DATE,
    is_admin BOOLEAN DEFAULT FALSE
);

CREATE TABLE project_assignments (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    user_id INTEGER REFERENCES user_profiles(id),
    role_description VARCHAR(100),
    assigned_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    task_name VARCHAR(255),
    status VARCHAR(50),
    due_date TIMESTAMP WITH TIME ZONE,
    estimated_hours INTEGER
);

CREATE TABLE audit_logs (
    id SERIAL PRIMARY KEY,
    event_type VARCHAR(100),
    performed_by VARCHAR(50),
    event_timestamp TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    details TEXT
);

CREATE TABLE system_settings (
    id SERIAL PRIMARY KEY,
    config_key VARCHAR(100) UNIQUE,
    config_value VARCHAR(255),
    last_modified TIMESTAMP WITH TIME ZONE
);

CREATE USER service_app_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER reporting_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON ALL TABLES IN SCHEMA public TO service_app_user;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO reporting_analyst;

INSERT INTO organization_units (unit_code, unit_name) VALUES ('DE-HQ', 'Headquarters');
INSERT INTO organization_units (unit_code, unit_name) VALUES ('DE-RD', 'Research and Development');
INSERT INTO organization_units (unit_code, unit_name) VALUES ('DE-OPS', 'Operations Center');
INSERT INTO organization_units (unit_code, unit_name) VALUES ('DE-FIN', 'Finance Department');
INSERT INTO organization_units (unit_code, unit_name) VALUES ('DE-HR', 'Human Resources');

INSERT INTO departments (unit_id, name, budget) VALUES (1, 'Administration', 500000.00);
INSERT INTO departments (unit_id, name, budget) VALUES (2, 'Innovation Lab', 2500000.00);
INSERT INTO departments (unit_id, name, budget) VALUES (3, 'Logistics', 1200000.00);

INSERT INTO projects (dept_id, title, description, priority_level) VALUES (2, 'AI Core Integration', 'Implementing neural networks for core systems', 5);
INSERT INTO projects (dept_id, title, description, priority_level) VALUES (2, 'Data Warehouse Migration', 'Moving legacy data to modern cloud', 4);
INSERT INTO projects (dept_id, title, description, priority_level) VALUES (3, 'Global Supply Chain Optimization', 'Improving transit times', 3);

INSERT INTO user_profiles (username, email, full_name, is_admin) VALUES ('admin_user', 'admin@corp.internal', 'Super User', TRUE);
INSERT INTO user_profiles (username, email, full_name, is_admin) VALUES ('dev_lead', 'lead@corp.internal', 'Lead Developer', FALSE);
INSERT INTO user_profiles (username, email, full_name, is_admin) VALUES ('analyst_01', 'analyst@corp.internal', 'Senior Analyst', FALSE);

INSERT INTO system_settings (config_key, config_value) VALUES ('MAINTENANCE_MODE', 'FALSE');
INSERT INTO system_settings (config_key, config_value) VALUES ('MAX_RETRIES', '3');
INSERT INTO system_settings (config_key, config_value) VALUES ('AUTH_PROVIDER', 'OAUTH2');

INSERT INTO audit_logs (event_type, performed_by, details) VALUES ('SYSTEM_INIT', 'admin_user', 'Initial database migration applied');
INSERT INTO audit_logs (event_type, performed_by, details) VALUES ('USER_CREATION', 'admin_user', 'Created service_app_user account');
INSERT INTO audit_logs (event_type, performed_by, details) VALUES ('SCHEMA_DEPLOY', 'admin_user', 'Created tables and assigned permissions');

ALTER TABLE projects ADD COLUMN version_tag VARCHAR(50) DEFAULT 'v1.0.0';
ALTER TABLE departments ADD COLUMN contact_email VARCHAR(255);
ALTER TABLE user_profiles ADD COLUMN internal_id UUID DEFAULT gen_random_uuid();
ALTER TABLE project_tasks ADD COLUMN priority_weight INTEGER DEFAULT 0;
ALTER TABLE project_metadata ADD COLUMN created_by VARCHAR(50);
ALTER TABLE audit_logs ADD COLUMN ip_address VARCHAR(45);
ALTER TABLE system_settings ADD COLUMN description TEXT;
ALTER TABLE organization_units ADD COLUMN region VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN is_active BOOLEAN DEFAULT TRUE;
ALTER TABLE departments ADD COLUMN established_year INTEGER;

UPDATE departments SET contact_email = 'finance@corp.internal' WHERE name = 'Administration';
UPDATE projects SET version_tag = 'v1.1.0' WHERE title = 'AI Core Integration';
UPDATE user_profiles SET full_name = 'Chief Administrator' WHERE username = 'admin_user';
UPDATE system_settings SET description = 'Disables all user requests during patching' WHERE config_key = 'MAINTENANCE_MODE';
UPDATE organization_units SET region = 'North America' WHERE unit_code = 'DE-HQ';

-- Placeholder for further structure integrity
CREATE TABLE IF NOT EXISTS schema_version_log (
    id SERIAL PRIMARY KEY,
    version_id VARCHAR(50),
    executed_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

INSERT INTO schema_version_log (version_id) VALUES ('1.0.0');