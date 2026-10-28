DROP TABLE IF EXISTS audit_logs CASCADE;
DROP TABLE IF EXISTS user_permissions CASCADE;
DROP TABLE IF EXISTS resource_access CASCADE;
DROP TABLE IF EXISTS departments CASCADE;
DROP TABLE IF EXISTS employees CASCADE;
DROP TABLE IF EXISTS audit_settings CASCADE;
DROP USER IF EXISTS app_admin;
DROP USER IF EXISTS app_readonly;
DROP USER IF EXISTS app_readwrite;

CREATE USER app_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_readonly WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_readwrite WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE departments (
  department_id SERIAL PRIMARY KEY,
  department_name VARCHAR(255) NOT NULL UNIQUE,
  department_description TEXT,
  created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
  is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE employees (
  employee_id SERIAL PRIMARY KEY,
  first_name VARCHAR(100) NOT NULL,
  last_name VARCHAR(100) NOT NULL,
  email_address VARCHAR(255) NOT NULL UNIQUE,
  phone_number VARCHAR(20),
  department_id INTEGER NOT NULL REFERENCES departments(department_id),
  hire_date DATE NOT NULL,
  salary_amount NUMERIC(12, 2),
  employment_status VARCHAR(50) DEFAULT 'active',
  created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
  CONSTRAINT salary_positive CHECK (salary_amount > 0)
);

CREATE TABLE audit_settings (
  setting_id SERIAL PRIMARY KEY,
  setting_name VARCHAR(255) NOT NULL UNIQUE,
  setting_value VARCHAR(500),
  is_enabled BOOLEAN DEFAULT TRUE,
  created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
  last_modified_by VARCHAR(255)
);

CREATE TABLE audit_logs (
  log_id BIGSERIAL PRIMARY KEY,
  employee_id INTEGER REFERENCES employees(employee_id),
  action_type VARCHAR(50) NOT NULL,
  action_description TEXT,
  affected_table_name VARCHAR(255),
  old_values JSONB,
  new_values JSONB,
  ip_address INET,
  user_agent VARCHAR(500),
  log_timestamp TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
  session_id UUID,
  status_code INTEGER
);

CREATE TABLE user_permissions (
  permission_id SERIAL PRIMARY KEY,
  employee_id INTEGER NOT NULL REFERENCES employees(employee_id) ON DELETE CASCADE,
  resource_type VARCHAR(100) NOT NULL,
  permission_level VARCHAR(50) NOT NULL,
  granted_date TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
  expiration_date TIMESTAMP WITH TIME ZONE,
  granted_by VARCHAR(255),
  is_revoked BOOLEAN DEFAULT FALSE,
  revocation_date TIMESTAMP WITH TIME ZONE,
  revocation_reason VARCHAR(500)
);

CREATE TABLE resource_access (
  access_id SERIAL PRIMARY KEY,
  permission_id INTEGER NOT NULL REFERENCES user_permissions(permission_id) ON DELETE CASCADE,
  resource_identifier VARCHAR(255) NOT NULL,
  resource_category VARCHAR(100) NOT NULL,
  access_start_time TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
  access_end_time TIMESTAMP WITH TIME ZONE,
  access_count INTEGER DEFAULT 0,
  last_accessed TIMESTAMP WITH TIME ZONE,
  is_approved BOOLEAN DEFAULT FALSE,
  approval_timestamp TIMESTAMP WITH TIME ZONE
);

CREATE INDEX idx_employees_department_id ON employees(department_id);
CREATE INDEX idx_employees_email_address ON employees(email_address);
CREATE INDEX idx_audit_logs_employee_id ON audit_logs(employee_id);
CREATE INDEX idx_audit_logs_log_timestamp ON audit_logs(log_timestamp);
CREATE INDEX idx_audit_logs_action_type ON audit_logs(action_type);
CREATE INDEX idx_user_permissions_employee_id ON user_permissions(employee_id);
CREATE INDEX idx_user_permissions_permission_level ON user_permissions(permission_level);
CREATE INDEX idx_resource_access_permission_id ON resource_access(permission_id);
CREATE INDEX idx_resource_access_resource_category ON resource_access(resource_category);
CREATE INDEX idx_audit_settings_setting_name ON audit_settings(setting_name);

GRANT USAGE ON SCHEMA public TO app_admin;
GRANT USAGE ON SCHEMA public TO app_readonly;
GRANT USAGE ON SCHEMA public TO app_readwrite;

GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA public TO app_admin;
GRANT ALL PRIVILEGES ON ALL SEQUENCES IN SCHEMA public TO app_admin;

GRANT SELECT ON departments TO app_readonly;
GRANT SELECT ON employees TO app_readonly;
GRANT SELECT ON audit_logs TO app_readonly;
GRANT SELECT ON user_permissions TO app_readonly;
GRANT SELECT ON resource_access TO app_readonly;
GRANT SELECT ON audit_settings TO app_readonly;

GRANT SELECT ON departments TO app_readwrite;
GRANT SELECT ON employees TO app_readwrite;
GRANT SELECT ON audit_logs TO app_readwrite;
GRANT SELECT ON user_permissions TO app_readwrite;
GRANT SELECT ON resource_access TO app_readwrite;
GRANT SELECT ON audit_settings TO app_readwrite;
GRANT INSERT ON departments TO app_readwrite;
GRANT INSERT ON employees TO app_readwrite;
GRANT INSERT ON audit_logs TO app_readwrite;
GRANT INSERT ON user_permissions TO app_readwrite;
GRANT INSERT ON resource_access TO app_readwrite;
GRANT INSERT ON audit_settings TO app_readwrite;
GRANT UPDATE ON departments TO app_readwrite;
GRANT UPDATE ON employees TO app_readwrite;
GRANT UPDATE ON audit_settings TO app_readwrite;

GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO app_readwrite;

ALTER TABLE departments OWNER TO app_admin;
ALTER TABLE employees OWNER TO app_admin;
ALTER TABLE audit_logs OWNER TO app_admin;
ALTER TABLE user_permissions OWNER TO app_admin;
ALTER TABLE resource_access OWNER TO app_admin;
ALTER TABLE audit_settings OWNER TO app_admin;

INSERT INTO departments (department_name, department_description, is_active) VALUES ('Information Technology', 'IT Department responsible for infrastructure and support', TRUE);
INSERT INTO departments (department_name, department_description, is_active) VALUES ('Human Resources', 'HR Department responsible for recruitment and employee relations', TRUE);
INSERT INTO departments (department_name, department_description, is_active) VALUES ('Finance', 'Finance Department responsible for accounting and budgeting', TRUE);

INSERT INTO audit_settings (setting_name, setting_value, is_enabled, last_modified_by) VALUES ('log_level', 'INFO', TRUE, 'system_admin');
INSERT INTO audit_settings (setting_name, setting_value, is_enabled, last_modified_by) VALUES ('retention_days', '365', TRUE, 'system_admin');
INSERT INTO audit_settings (setting_name, setting_value, is_enabled, last_modified_by) VALUES ('enable_ip_logging', 'true', TRUE, 'system_admin');

REVOKE CREATE ON SCHEMA public FROM PUBLIC;
GRANT CREATE ON SCHEMA public TO app_admin;