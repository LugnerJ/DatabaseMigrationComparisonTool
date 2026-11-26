DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS employee_performance;
DROP TABLE IF EXISTS department_resources;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS employee_records;
DROP TABLE IF EXISTS department_directory;
DROP TABLE IF EXISTS project_logs;
DROP TABLE IF EXISTS user_access_audit;
DROP TABLE IF EXISTS system_configurations;
DROP USER IF EXISTS hr_admin_user;
DROP USER IF EXISTS project_manager_user;
CREATE USER hr_admin_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER project_manager_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE department_directory (
    dept_id SERIAL PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    dept_location VARCHAR(200),
    established_date DATE,
    budget_limit NUMERIC(15, 2),
    is_active BOOLEAN DEFAULT TRUE,
    manager_name TEXT,
    contact_email VARCHAR(255)
);
CREATE TABLE employee_records (
    emp_id SERIAL PRIMARY KEY,
    dept_id INTEGER REFERENCES department_directory(dept_id),
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    hire_date DATE NOT NULL,
    salary_grade INTEGER,
    job_title VARCHAR(100),
    is_full_time BOOLEAN,
    ssn_hash VARCHAR(64)
);
CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    task_name VARCHAR(255) NOT NULL,
    priority_level INTEGER,
    estimated_hours INTEGER,
    actual_hours INTEGER,
    deadline DATE,
    status VARCHAR(50)
);
CREATE TABLE department_resources (
    resource_id SERIAL PRIMARY KEY,
    dept_id INTEGER REFERENCES department_directory(dept_id),
    resource_name VARCHAR(255),
    quantity INTEGER,
    purchase_cost NUMERIC(15, 2),
    depreciation_rate FLOAT,
    last_maintenance DATE
);
CREATE TABLE employee_performance (
    performance_id SERIAL PRIMARY KEY,
    emp_id INTEGER REFERENCES employee_records(emp_id),
    review_date DATE,
    rating INTEGER,
    commentary TEXT,
    reviewer_id INTEGER
);
CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    emp_id INTEGER REFERENCES employee_records(emp_id),
    task_id INTEGER REFERENCES project_tasks(task_id),
    start_date DATE,
    end_date DATE,
    role_description TEXT
);
CREATE TABLE project_logs (
    log_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(task_id),
    log_timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    log_message TEXT,
    severity_level VARCHAR(20)
);
CREATE TABLE user_access_audit (
    audit_id SERIAL PRIMARY KEY,
    username VARCHAR(100),
    access_time TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    action_performed TEXT,
    ip_address VARCHAR(45)
);
CREATE TABLE system_configurations (
    config_id SERIAL PRIMARY KEY,
    config_key VARCHAR(100) UNIQUE,
    config_value VARCHAR(500),
    last_updated TIMESTAMP
);
GRANT SELECT, INSERT, UPDATE ON department_directory TO hr_admin_user;
GRANT SELECT, INSERT, UPDATE ON employee_records TO hr_admin_user;
GRANT SELECT, INSERT, UPDATE ON employee_performance TO hr_admin_user;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO project_manager_user;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO project_manager_user;
GRANT SELECT, INSERT, UPDATE ON project_logs TO project_manager_user;
GRANT SELECT ON department_directory TO project_manager_user;
GRANT SELECT ON employee_records TO project_manager_user;
ALTER TABLE department_directory ADD COLUMN secondary_contact VARCHAR(255);
ALTER TABLE employee_records ADD COLUMN emergency_contact_name VARCHAR(100);
ALTER TABLE employee_records ADD COLUMN emergency_contact_phone VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN description TEXT;
ALTER TABLE project_tasks ADD COLUMN created_by_user VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN is_flagged BOOLEAN DEFAULT FALSE;
ALTER TABLE department_resources ADD COLUMN supplier_name VARCHAR(200);
ALTER TABLE department_resources ADD COLUMN warranty_expiry DATE;
ALTER TABLE employee_performance ADD COLUMN training_recommendation TEXT;
ALTER TABLE project_assignments ADD COLUMN assigned_percent INTEGER DEFAULT 100;
ALTER TABLE project_logs ADD COLUMN modified_by VARCHAR(100);
ALTER TABLE user_access_audit ADD COLUMN session_id VARCHAR(100);
ALTER TABLE system_configurations ADD COLUMN environment_type VARCHAR(50);
INSERT INTO system_configurations (config_key, config_value, last_updated) VALUES ('APP_VERSION', '1.0.0', CURRENT_TIMESTAMP);
INSERT INTO system_configurations (config_key, config_value, last_updated) VALUES ('MAINTENANCE_MODE', 'FALSE', CURRENT_TIMESTAMP);
INSERT INTO system_configurations (config_key, config_value, last_updated) VALUES ('AUTH_TIMEOUT', '3600', CURRENT_TIMESTAMP);
INSERT INTO system_configurations (config_key, config_value, last_updated) VALUES ('LOG_LEVEL', 'INFO', CURRENT_TIMESTAMP);
INSERT INTO system_configurations (config_key, config_value, last_updated) VALUES ('MAX_RETRY', '3', CURRENT_TIMESTAMP);
INSERT INTO system_configurations (config_key, config_value, last_updated) VALUES ('DEFAULT_LOCALE', 'en_US', CURRENT_TIMESTAMP);
INSERT INTO system_configurations (config_key, config_value, last_updated) VALUES ('DB_SCHEMA_VERSION', '16', CURRENT_TIMESTAMP);
INSERT INTO system_configurations (config_key, config_value, last_updated) VALUES ('SESSION_TTL', '1800', CURRENT_TIMESTAMP);
INSERT INTO system_configurations (config_key, config_value, last_updated) VALUES ('ENABLE_CACHE', 'TRUE', CURRENT_TIMESTAMP);
INSERT INTO system_configurations (config_key, config_value, last_updated) VALUES ('ENCRYPTION_KEY_ID', 'KMS_001', CURRENT_TIMESTAMP);
INSERT INTO system_configurations (config_key, config_value, last_updated) VALUES ('API_ENDPOINT', 'https://api.internal.org', CURRENT_TIMESTAMP);
INSERT INTO system_configurations (config_key, config_value, last_updated) VALUES ('STORAGE_BUCKET', 'data-backups-01', CURRENT_TIMESTAMP);
INSERT INTO system_configurations (config_key, config_value, last_updated) VALUES ('REPORTING_SERVER', 'rep-01.local', CURRENT_TIMESTAMP);
INSERT INTO system_configurations (config_key, config_value, last_updated) VALUES ('CROSS_REGION_REPLICATION', 'FALSE', CURRENT_TIMESTAMP);
INSERT INTO system_configurations (config_key, config_value, last_updated) VALUES ('EMAIL_SERVER', 'smtp.internal.org', CURRENT_TIMESTAMP);
INSERT INTO system_configurations (config_key, config_value, last_updated) VALUES ('DATA_RETENTION_DAYS', '365', CURRENT_TIMESTAMP);
INSERT INTO system_configurations (config_key, config_value, last_updated) VALUES ('ENABLE_COMPRESSION', 'TRUE', CURRENT_TIMESTAMP);
INSERT INTO system_configurations (config_key, config_value, last_updated) VALUES ('BACKUP_CRON', '0 0 * * *', CURRENT_TIMESTAMP);
INSERT INTO system_configurations (config_key, config_value, last_updated) VALUES ('DEBUG_MODE', 'FALSE', CURRENT_TIMESTAMP);
INSERT INTO system_configurations (config_key, config_value, last_updated) VALUES ('TIMEZONE', 'UTC', CURRENT_TIMESTAMP)