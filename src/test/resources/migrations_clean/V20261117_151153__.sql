DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS audit_logs;
DROP TABLE IF EXISTS user_profiles;
DROP TABLE IF EXISTS system_settings;
DROP TABLE IF EXISTS task_history;
DROP TABLE IF EXISTS employee_records;
DROP TABLE IF EXISTS department_hierarchy;
DROP TABLE IF EXISTS access_control_list;
DROP ROLE IF EXISTS app_admin;
DROP ROLE IF EXISTS app_user;

CREATE ROLE app_admin WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE app_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE department_hierarchy (
    dept_id INTEGER PRIMARY KEY,
    parent_id INTEGER,
    dept_name VARCHAR(255) NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employee_records (
    emp_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    dept_id INTEGER REFERENCES department_hierarchy(dept_id),
    salary_grade INTEGER,
    is_active BOOLEAN DEFAULT TRUE,
    hire_date DATE
);

CREATE TABLE user_profiles (
    profile_id SERIAL PRIMARY KEY,
    emp_id INTEGER UNIQUE REFERENCES employee_records(emp_id),
    bio TEXT,
    preferences TEXT,
    last_login TIMESTAMP
);

CREATE TABLE system_settings (
    setting_key VARCHAR(50) PRIMARY KEY,
    setting_value TEXT,
    updated_by VARCHAR(100),
    version_number INTEGER
);

CREATE TABLE task_history (
    history_id SERIAL PRIMARY KEY,
    task_name VARCHAR(200),
    status VARCHAR(50),
    executed_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    payload TEXT
);

CREATE TABLE audit_logs (
    log_id SERIAL PRIMARY KEY,
    event_type VARCHAR(50),
    target_table VARCHAR(100),
    target_id INTEGER,
    performed_by VARCHAR(100),
    details TEXT
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    emp_id INTEGER REFERENCES employee_records(emp_id),
    project_code VARCHAR(20),
    assigned_date DATE,
    estimated_hours NUMERIC(10, 2),
    role_description TEXT
);

CREATE TABLE access_control_list (
    acl_id SERIAL PRIMARY KEY,
    role_name VARCHAR(50),
    permission_mask INTEGER,
    resource_path VARCHAR(255)
);

GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO app_admin;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO app_user;

ALTER TABLE employee_records ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employee_records ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employee_records ADD COLUMN emergency_contact VARCHAR(200);
ALTER TABLE user_profiles ADD COLUMN theme_setting VARCHAR(50);
ALTER TABLE user_profiles ADD COLUMN language_code VARCHAR(10);
ALTER TABLE user_profiles ADD COLUMN notification_enabled BOOLEAN DEFAULT TRUE;
ALTER TABLE system_settings ADD COLUMN created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE system_settings ADD COLUMN environment_scope VARCHAR(50);
ALTER TABLE system_settings ADD COLUMN encrypted_flag BOOLEAN DEFAULT FALSE;
ALTER TABLE task_history ADD COLUMN severity_level INTEGER;
ALTER TABLE task_history ADD COLUMN initiator_user VARCHAR(100);
ALTER TABLE task_history ADD COLUMN retry_count INTEGER DEFAULT 0;
ALTER TABLE audit_logs ADD COLUMN ip_address VARCHAR(45);
ALTER TABLE audit_logs ADD COLUMN session_id VARCHAR(100);
ALTER TABLE audit_logs ADD COLUMN transaction_ref VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN priority_rank INTEGER;
ALTER TABLE project_assignments ADD COLUMN completion_status VARCHAR(20);
ALTER TABLE project_assignments ADD COLUMN supervisor_id INTEGER;
ALTER TABLE department_hierarchy ADD COLUMN cost_center_code VARCHAR(20);
ALTER TABLE department_hierarchy ADD COLUMN manager_name VARCHAR(100);
ALTER TABLE department_hierarchy ADD COLUMN office_location VARCHAR(100);
ALTER TABLE access_control_list ADD COLUMN access_granted BOOLEAN DEFAULT TRUE;
ALTER TABLE access_control_list ADD COLUMN expiration_date TIMESTAMP;
ALTER TABLE access_control_list ADD COLUMN security_clearance_level INTEGER;

INSERT INTO department_hierarchy (dept_id, dept_name) VALUES (1, 'Executive'), (2, 'Engineering'), (3, 'HR');
INSERT INTO system_settings (setting_key, setting_value, version_number) VALUES ('MAX_RETRIES', '5', 1);
INSERT INTO system_settings (setting_key, setting_value, version_number) VALUES ('DEFAULT_TIMEOUT', '300', 1);
INSERT INTO system_settings (setting_key, setting_value, version_number) VALUES ('MAINTENANCE_MODE', 'OFF', 1);
INSERT INTO system_settings (setting_key, setting_value, version_number) VALUES ('API_VERSION', '2.0', 1);
INSERT INTO system_settings (setting_key, setting_value, version_number) VALUES ('REGION_CODE', 'US-EAST', 1);
INSERT INTO system_settings (setting_key, setting_value, version_number) VALUES ('ENCRYPTION_ENABLED', 'TRUE', 1);
INSERT INTO system_settings (setting_key, setting_value, version_number) VALUES ('CACHE_TTL', '3600', 1);
INSERT INTO system_settings (setting_key, setting_value, version_number) VALUES ('ENABLE_LOGGING', 'TRUE', 1);
INSERT INTO system_settings (setting_key, setting_value, version_number) VALUES ('DB_POOL_SIZE', '20', 1);
INSERT INTO system_settings (setting_key, setting_value, version_number) VALUES ('AUTH_PROVIDER', 'OAUTH2', 1);
INSERT INTO system_settings (setting_key, setting_value, version_number) VALUES ('SESSION_TIMEOUT', '1800', 1);
INSERT INTO system_settings (setting_key, setting_value, version_number) VALUES ('FILE_UPLOAD_LIMIT', '10MB', 1);
INSERT INTO system_settings (setting_key, setting_value, version_number) VALUES ('ENABLE_METRICS', 'TRUE', 1);
INSERT INTO system_settings (setting_key, setting_value, version_number) VALUES ('DEBUG_MODE', 'FALSE', 1);
INSERT INTO system_settings (setting_key, setting_value, version_number) VALUES ('COMPRESSION_LEVEL', '6', 1);
INSERT INTO system_settings (setting_key, setting_value, version_number) VALUES ('LOG_ROTATION_DAYS', '30', 1);
INSERT INTO system_settings (setting_key, setting_value, version_number) VALUES ('MAX_CONCURRENT_USERS', '500', 1);
INSERT INTO system_settings (setting_key, setting_value, version_number) VALUES ('DATA_RETENTION_MONTHS', '24', 1);
INSERT INTO system_settings (setting_key, setting_value, version_number) VALUES ('PROXY_ENABLED', 'FALSE', 1);