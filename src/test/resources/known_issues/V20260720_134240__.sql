DROP DATABASE IF EXISTS complex_migration_db;
CREATE DATABASE complex_migration_db;

DROP USER IF EXISTS app_admin;
DROP USER IF EXISTS app_readonly;
DROP USER IF EXISTS app_writer;

CREATE USER app_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_readonly WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_writer WITH PASSWORD 'iAmAHighlySecure!Password!1';

DROP TABLE IF EXISTS audit_logs;
DROP TABLE IF EXISTS user_notifications;
DROP TABLE IF EXISTS permission_roles;
DROP TABLE IF EXISTS access_control_entries;
DROP TABLE IF EXISTS department_assignments;
DROP TABLE IF EXISTS employee_records;
DROP TABLE IF EXISTS system_configuration;
DROP TABLE IF EXISTS organization_units;

CREATE TABLE organization_units (
  org_unit_id SERIAL PRIMARY KEY,
  unit_name VARCHAR(255) NOT NULL UNIQUE,
  unit_description TEXT,
  parent_unit_id INTEGER REFERENCES organization_units(org_unit_id),
  created_timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  modified_timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  status VARCHAR(50)
);

CREATE TABLE system_configuration (
  config_id SERIAL PRIMARY KEY,
  config_key VARCHAR(255) NOT NULL UNIQUE,
  config_value TEXT NOT NULL,
  config_type VARCHAR(50),
  is_sensitive BOOLEAN DEFAULT FALSE,
  created_by VARCHAR(100),
  created_timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  last_modified_by VARCHAR(100),
  last_modified_timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employee_records (
  employee_id SERIAL PRIMARY KEY,
  first_name VARCHAR(100) NOT NULL,
  last_name VARCHAR(100) NOT NULL,
  email_address VARCHAR(255) NOT NULL UNIQUE,
  phone_number VARCHAR(20),
  date_of_birth DATE,
  hire_date DATE NOT NULL,
  employment_status VARCHAR(50) DEFAULT 'ACTIVE',
  org_unit_id INTEGER NOT NULL REFERENCES organization_units(org_unit_id),
  salary_band VARCHAR(50),
  created_timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  modified_timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE department_assignments (
  assignment_id SERIAL PRIMARY KEY,
  employee_id INTEGER NOT NULL REFERENCES employee_records(employee_id),
  department_name VARCHAR(255) NOT NULL,
  assignment_start_date DATE NOT NULL,
  assignment_end_date DATE,
  assignment_role VARCHAR(100) NOT NULL,
  is_primary_assignment BOOLEAN DEFAULT TRUE,
  created_timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  modified_timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE access_control_entries (
  ace_id SERIAL PRIMARY KEY,
  resource_identifier VARCHAR(255) NOT NULL,
  resource_type VARCHAR(100),
  principal_name VARCHAR(255) NOT NULL,
  principal_type VARCHAR(50),
  permission_level VARCHAR(50),
  grant_timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  grant_source VARCHAR(100),
  is_inherited BOOLEAN DEFAULT FALSE
);

CREATE TABLE permission_roles (
  role_id SERIAL PRIMARY KEY,
  role_name VARCHAR(255) NOT NULL UNIQUE,
  role_description TEXT,
  permission_set VARCHAR(1000) NOT NULL,
  is_system_role BOOLEAN DEFAULT FALSE,
  created_timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  modified_timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  created_by VARCHAR(100)
);

CREATE TABLE user_notifications (
  notification_id SERIAL PRIMARY KEY,
  recipient_user_name VARCHAR(255) NOT NULL,
  notification_subject VARCHAR(500) NOT NULL,
  notification_body TEXT NOT NULL,
  notification_type VARCHAR(100),
  is_read BOOLEAN DEFAULT FALSE,
  created_timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  read_timestamp TIMESTAMP,
  priority_level INTEGER
);

CREATE TABLE audit_logs (
  audit_id BIGSERIAL PRIMARY KEY,
  audit_action VARCHAR(255) NOT NULL,
  audit_entity_type VARCHAR(100) NOT NULL,
  audit_entity_id INTEGER,
  audit_entity_name VARCHAR(255),
  previous_value_state TEXT,
  new_value_state TEXT,
  actor_user_name VARCHAR(255) NOT NULL,
  action_timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  action_source_ip VARCHAR(45),
  action_session_id VARCHAR(255)
);

CREATE INDEX idx_employee_org_unit ON employee_records(org_unit_id);
CREATE INDEX idx_employee_status ON employee_records(employment_status);
CREATE INDEX idx_employee_email ON employee_records(email_address);
CREATE INDEX idx_department_employee ON department_assignments(employee_id);
CREATE INDEX idx_department_primary ON department_assignments(is_primary_assignment);
CREATE INDEX idx_ace_resource ON access_control_entries(resource_identifier, resource_type);
CREATE INDEX idx_ace_principal ON access_control_entries(principal_name, principal_type);
CREATE INDEX idx_notification_recipient ON user_notifications(recipient_user_name, is_read);
CREATE INDEX idx_audit_entity ON audit_logs(audit_entity_type, audit_entity_id);
CREATE INDEX idx_audit_timestamp ON audit_logs(action_timestamp);
CREATE INDEX idx_config_key ON system_configuration(config_key);

GRANT CONNECT ON DATABASE complex_migration_db TO app_admin, app_readonly, app_writer;

GRANT USAGE ON SCHEMA public TO app_admin, app_readonly, app_writer;

GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA public TO app_admin;
GRANT ALL PRIVILEGES ON ALL SEQUENCES IN SCHEMA public TO app_admin;

GRANT SELECT ON ALL TABLES IN SCHEMA public TO app_readonly;

GRANT SELECT, INSERT, UPDATE ON employee_records TO app_writer;
GRANT SELECT, INSERT, UPDATE ON department_assignments TO app_writer;
GRANT SELECT, INSERT, UPDATE ON user_notifications TO app_writer;
GRANT SELECT, INSERT ON audit_logs TO app_writer;
GRANT SELECT ON organization_units TO app_writer;
GRANT SELECT ON system_configuration TO app_writer;

GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO app_writer;

ALTER TABLE organization_units OWNER TO app_admin;
ALTER TABLE system_configuration OWNER TO app_admin;
ALTER TABLE employee_records OWNER TO app_admin;
ALTER TABLE department_assignments OWNER TO app_admin;
ALTER TABLE access_control_entries OWNER TO app_admin;
ALTER TABLE permission_roles OWNER TO app_admin;
ALTER TABLE user_notifications OWNER TO app_admin;
ALTER TABLE audit_logs OWNER TO app_admin;

INSERT INTO organization_units (unit_name, unit_description, status) VALUES ('Executive', 'Executive Leadership Division', 'ACTIVE');
INSERT INTO organization_units (unit_name, unit_description, status) VALUES ('Operations', 'Operations Management Unit', 'ACTIVE');
INSERT INTO organization_units (unit_name, unit_description, status) VALUES ('Technology', 'Information Technology Department', 'ACTIVE');
INSERT INTO organization_units (unit_name, unit_description, status) VALUES ('Human Resources', 'Human Resources and Personnel', 'ACTIVE');

INSERT INTO permission_roles (role_name, role_description, permission_set, is_system_role, created_by) VALUES ('SUPERADMIN', 'Full system administration access with unrestricted capabilities and complete control over all resources and operations', 'CREATE,READ,UPDATE,DELETE,EXECUTE,ADMIN', TRUE, 'system');
INSERT INTO permission_roles (role_name, role_description, permission_set, is_system_role, created_by) VALUES ('MANAGER', 'Management capabilities for assigned resources and subordinates with authority to delegate and modify configurations', 'CREATE,READ,UPDATE,EXECUTE', FALSE, 'system');
INSERT INTO permission_roles (role_name, role_description, permission_set, is_system_role, created_by) VALUES ('OPERATOR', 'Standard operator access with read and limited write capabilities for daily operational tasks', 'READ,WRITE', FALSE, 'system');
INSERT INTO permission_roles (role_name, role_description, permission_set, is_system_role, created_by) VALUES ('VIEWER', 'Read-only access to assigned resources and data without modification capabilities', 'READ', FALSE, 'system');

INSERT INTO system_configuration (config_key, config_value, config_type, is_sensitive, created_by) VALUES ('app.name', 'Complex Migration System', 'STRING', FALSE, 'system');
INSERT INTO system_configuration (config_key, config_value, config_type, is_sensitive, created_by) VALUES ('app.version', '1.0.0', 'STRING', FALSE, 'system');
INSERT INTO system_configuration (config_key, config_value, config_type, is_sensitive, created_by) VALUES ('max_concurrent_users', '500', 'INTEGER', FALSE, 'system');
INSERT INTO system_configuration (config_key, config_value, config_type, is_sensitive, created_by) VALUES ('enable_audit_logging', 'true', 'BOOLEAN', FALSE, 'system');
INSERT INTO system_configuration (config_key, config_value, config_type, is_sensitive, created_by) VALUES ('session_timeout_minutes', '30', 'INTEGER', FALSE, 'system');
INSERT INTO system_configuration (config_key, config_value, config_type, is_sensitive, created_by) VALUES ('enable_mfa', 'true', 'BOOLEAN', FALSE, 'system');

INSERT INTO access_control_entries (resource_identifier, resource_type, principal_name, principal_type, permission_level, grant_source) VALUES ('employee_records', 'TABLE', 'app_admin', 'USER', 'ADMIN', 'MIGRATION_SETUP');
INSERT INTO access_control_entries (resource_identifier, resource_type, principal_name, principal_type, permission_level, grant_source) VALUES ('audit_logs', 'TABLE', 'app_admin', 'USER', 'ADMIN', 'MIGRATION_SETUP');
INSERT INTO access_control_entries (resource_identifier, resource_type, principal_name, principal_type, permission_level, grant_source) VALUES ('employee_records', 'TABLE', 'app_readonly', 'USER', 'READ', 'MIGRATION_SETUP');
INSERT INTO access_control_entries (resource_identifier, resource_type, principal_name, principal_type, permission_level, grant_source) VALUES ('employee_records', 'TABLE', 'app_writer', 'USER', 'WRITE', 'MIGRATION_SETUP');
INSERT INTO access_control_entries (resource_identifier, resource_type, principal_name, principal_type, permission_level, grant_source) VALUES ('department_assignments', 'TABLE', 'app_writer', 'USER', 'WRITE', 'MIGRATION_SETUP');
INSERT INTO access_control_entries (resource_identifier, resource_type, principal_name, principal_type, permission_level, grant_source) VALUES ('user_notifications', 'TABLE', 'app_writer', 'USER', 'WRITE', 'MIGRATION_SETUP')