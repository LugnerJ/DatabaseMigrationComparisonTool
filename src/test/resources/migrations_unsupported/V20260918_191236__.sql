DROP TABLE IF EXISTS audit_log CASCADE;
DROP TABLE IF EXISTS user_permissions CASCADE;
DROP TABLE IF EXISTS resource_access CASCADE;
DROP TABLE IF EXISTS department_employees CASCADE;
DROP TABLE IF EXISTS departments CASCADE;
DROP TABLE IF EXISTS employees CASCADE;
DROP TABLE IF EXISTS system_config CASCADE;
DROP ROLE IF EXISTS analyst_user;
DROP ROLE IF EXISTS manager_user;
DROP ROLE IF EXISTS admin_user;

CREATE ROLE admin_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1' CREATEDB CREATEROLE;
CREATE ROLE manager_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1' NOINHERIT;
CREATE ROLE analyst_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1' NOINHERIT;

CREATE TABLE system_config (
  config_id SERIAL PRIMARY KEY NOT NULL,
  config_key VARCHAR(255) NOT NULL UNIQUE,
  config_value TEXT NOT NULL,
  config_description VARCHAR(500),
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP NOT NULL,
  updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP NOT NULL,
  is_active BOOLEAN DEFAULT TRUE NOT NULL
);

CREATE TABLE departments (
  department_id SERIAL PRIMARY KEY NOT NULL,
  department_name VARCHAR(255) NOT NULL UNIQUE,
  department_code VARCHAR(50) NOT NULL UNIQUE,
  location VARCHAR(255),
  budget NUMERIC(15, 2) DEFAULT 0.00 NOT NULL,
  manager_id INTEGER,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP NOT NULL,
  updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP NOT NULL,
  is_active BOOLEAN DEFAULT TRUE NOT NULL
);

CREATE TABLE employees (
  employee_id SERIAL PRIMARY KEY NOT NULL,
  first_name VARCHAR(100) NOT NULL,
  last_name VARCHAR(100) NOT NULL,
  email_address VARCHAR(255) NOT NULL UNIQUE,
  phone_number VARCHAR(20),
  hire_date DATE NOT NULL,
  salary NUMERIC(12, 2),
  department_id INTEGER REFERENCES departments(department_id) ON UPDATE CASCADE,
  job_title VARCHAR(150),
  employment_status VARCHAR(50) DEFAULT 'ACTIVE' NOT NULL CHECK (employment_status IN ('ACTIVE', 'INACTIVE', 'ON_LEAVE', 'TERMINATED')),
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP NOT NULL,
  updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP NOT NULL,
  is_active BOOLEAN DEFAULT TRUE NOT NULL
);

CREATE TABLE department_employees (
  department_employee_id SERIAL PRIMARY KEY NOT NULL,
  employee_id INTEGER NOT NULL REFERENCES employees(employee_id) ON UPDATE CASCADE,
  department_id INTEGER NOT NULL REFERENCES departments(department_id) ON UPDATE CASCADE,
  assignment_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP NOT NULL,
  assignment_percentage NUMERIC(5, 2) DEFAULT 100.00 NOT NULL,
  role_in_department VARCHAR(150),
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP NOT NULL,
  updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP NOT NULL
);

CREATE TABLE resource_access (
  resource_access_id SERIAL PRIMARY KEY NOT NULL,
  resource_name VARCHAR(255) NOT NULL,
  resource_type VARCHAR(100) NOT NULL CHECK (resource_type IN ('DATABASE', 'TABLE', 'SCHEMA', 'PROCEDURE', 'FUNCTION', 'VIEW', 'FILE', 'API')),
  resource_description TEXT,
  owner_id INTEGER REFERENCES employees(employee_id) ON UPDATE CASCADE,
  creation_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP NOT NULL,
  last_modified_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP NOT NULL,
  access_level VARCHAR(50) DEFAULT 'PRIVATE' NOT NULL CHECK (access_level IN ('PUBLIC', 'PRIVATE', 'RESTRICTED', 'CONFIDENTIAL'))
);

CREATE TABLE user_permissions (
  permission_id SERIAL PRIMARY KEY NOT NULL,
  user_role VARCHAR(100) NOT NULL,
  resource_access_id INTEGER NOT NULL REFERENCES resource_access(resource_access_id) ON UPDATE CASCADE,
  permission_type VARCHAR(100) NOT NULL CHECK (permission_type IN ('READ', 'WRITE', 'DELETE', 'EXECUTE', 'ADMIN', 'CREATE')),
  granted_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP NOT NULL,
  granted_by_user_id INTEGER REFERENCES employees(employee_id) ON UPDATE CASCADE,
  expiration_date TIMESTAMP,
  is_active BOOLEAN DEFAULT TRUE NOT NULL
);

CREATE TABLE audit_log (
  audit_log_id BIGSERIAL PRIMARY KEY NOT NULL,
  action_type VARCHAR(100) NOT NULL CHECK (action_type IN ('INSERT', 'UPDATE', 'DELETE', 'SELECT', 'CREATE', 'ALTER', 'DROP', 'EXECUTE')),
  table_name VARCHAR(255) NOT NULL,
  record_id INTEGER,
  old_values JSON,
  new_values JSON,
  performed_by_user VARCHAR(255),
  performed_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP NOT NULL,
  ip_address VARCHAR(45),
  session_id UUID,
  affected_rows INTEGER DEFAULT 1 NOT NULL,
  query_duration NUMERIC(10, 4),
  success_status BOOLEAN DEFAULT TRUE NOT NULL
);

CREATE INDEX idx_employees_department_id ON employees(department_id);
CREATE INDEX idx_employees_email ON employees(email_address);
CREATE INDEX idx_employees_hire_date ON employees(hire_date);
CREATE INDEX idx_employees_is_active ON employees(is_active);
CREATE INDEX idx_department_employees_employee_id ON department_employees(employee_id);
CREATE INDEX idx_department_employees_department_id ON department_employees(department_id);
CREATE INDEX idx_resource_access_owner_id ON resource_access(owner_id);
CREATE INDEX idx_resource_access_type ON resource_access(resource_type);
CREATE INDEX idx_user_permissions_user_role ON user_permissions(user_role);
CREATE INDEX idx_user_permissions_resource_id ON user_permissions(resource_access_id);
CREATE INDEX idx_user_permissions_active ON user_permissions(is_active);
CREATE INDEX idx_audit_log_table_name ON audit_log(table_name);
CREATE INDEX idx_audit_log_performed_at ON audit_log(performed_at);
CREATE INDEX idx_audit_log_action_type ON audit_log(action_type);
CREATE INDEX idx_audit_log_user ON audit_log(performed_by_user);
CREATE INDEX idx_system_config_key ON system_config(config_key);
CREATE INDEX idx_system_config_active ON system_config(is_active);

GRANT USAGE ON SCHEMA public TO admin_user;
GRANT USAGE ON SCHEMA public TO manager_user;
GRANT USAGE ON SCHEMA public TO analyst_user;

GRANT ALL PRIVILEGES ON system_config TO admin_user;
GRANT ALL PRIVILEGES ON departments TO admin_user;
GRANT ALL PRIVILEGES ON employees TO admin_user;
GRANT ALL PRIVILEGES ON department_employees TO admin_user;
GRANT ALL PRIVILEGES ON resource_access TO admin_user;
GRANT ALL PRIVILEGES ON user_permissions TO admin_user;
GRANT ALL PRIVILEGES ON audit_log TO admin_user;

GRANT ALL PRIVILEGES ON SEQUENCE system_config_config_id_seq TO admin_user;
GRANT ALL PRIVILEGES ON SEQUENCE departments_department_id_seq TO admin_user;
GRANT ALL PRIVILEGES ON SEQUENCE employees_employee_id_seq TO admin_user;
GRANT ALL PRIVILEGES ON SEQUENCE department_employees_department_employee_id_seq TO admin_user;
GRANT ALL PRIVILEGES ON SEQUENCE resource_access_resource_access_id_seq TO admin_user;
GRANT ALL PRIVILEGES ON SEQUENCE user_permissions_permission_id_seq TO admin_user;
GRANT ALL PRIVILEGES ON SEQUENCE audit_log_audit_log_id_seq TO admin_user;

GRANT SELECT, INSERT, UPDATE ON system_config TO manager_user;
GRANT SELECT, INSERT, UPDATE ON departments TO manager_user;
GRANT SELECT, INSERT, UPDATE ON employees TO manager_user;
GRANT SELECT, INSERT ON department_employees TO manager_user;
GRANT SELECT ON resource_access TO manager_user;
GRANT SELECT ON user_permissions TO manager_user;
GRANT SELECT ON audit_log TO manager_user;

GRANT USAGE ON SEQUENCE departments_department_id_seq TO manager_user;
GRANT USAGE ON SEQUENCE employees_employee_id_seq TO manager_user;
GRANT USAGE ON SEQUENCE department_employees_department_employee_id_seq TO manager_user;

GRANT SELECT ON system_config TO analyst_user;
GRANT SELECT ON departments TO analyst_user;
GRANT SELECT ON employees TO analyst_user;
GRANT SELECT ON department_employees TO analyst_user;
GRANT SELECT ON resource_access TO analyst_user;
GRANT SELECT ON user_permissions TO analyst_user;
GRANT SELECT ON audit_log TO analyst_user;

INSERT INTO system_config (config_key, config_value, config_description) VALUES ('database_version', '16.0', 'PostgreSQL database version for this migration');
INSERT INTO system_config (config_key, config_value, config_description) VALUES ('audit_enabled', 'true', 'Enable audit logging for all data modifications');
INSERT INTO system_config (config_key, config_value, config_description) VALUES ('max_session_duration', '28800', 'Maximum session duration in seconds');
INSERT INTO system_config (config_key, config_value, config_description) VALUES ('password_expiry_days', '90', 'Password expiration policy in days');

INSERT INTO departments (department_name, department_code, location, budget) VALUES ('Human Resources', 'HR', 'Building A Floor 1', 250000.00);
INSERT INTO departments (department_name, department_code, location, budget) VALUES ('Information Technology', 'IT', 'Building B Floor 3', 500000.00);
INSERT INTO departments (department_name, department_code, location, budget) VALUES ('Finance', 'FIN', 'Building A Floor 2', 350000.00);
INSERT INTO departments (department_name, department_code, location, budget) VALUES ('Operations', 'OPS', 'Building C Floor 1', 400000.00);

INSERT INTO employees (first_name, last_name, email_address, phone_number, hire_date, salary, department_id, job_title, employment_status) VALUES ('John', 'Anderson', 'john.anderson@company.com', '+1-555-0101', '2020-01-15', 85000.00, 2, 'Senior IT Director', 'ACTIVE');
INSERT INTO employees (first_name, last_name, email_address, phone_number, hire_date, salary, department_id, job_title, employment_status) VALUES ('Sarah', 'Mitchell', 'sarah.mitchell@company.com', '+1-555-0102', '2021-03-20', 72000.00, 1, 'HR Manager', 'ACTIVE');
INSERT INTO employees (first_name, last_name, email_address, phone_number, hire_date, salary, department_id, job_title, employment_status) VALUES ('Michael', 'Thompson', 'michael.thompson@company.com', '+1-555-0103', '2019-06-10', 95000.00, 3, 'Finance Director', 'ACTIVE');
INSERT INTO employees (first_name, last_name, email_address, phone_number, hire_date, salary, department_id, job_title, employment_status) VALUES ('Emily', 'Johnson', 'emily.johnson@company.com', '+1-555-0104', '2022-02-01', 68000.00, 2, 'Database Administrator', 'ACTIVE');
INSERT INTO employees (first_name, last_name, email_address, phone_number, hire_date, salary, department_id, job_title, employment_status) VALUES ('David', 'Williams', 'david.williams@company.com', '+1-555-0105', '2021-09-15', 62000.00, 4, 'Operations Specialist', 'ACTIVE');

INSERT INTO resource_access (resource_name, resource_type, resource_description, owner_id, access_level) VALUES ('production_database', 'DATABASE', 'Primary production database for all business operations', 1, 'CONFIDENTIAL');
INSERT INTO resource_access (resource_name, resource_type, resource_description, owner_id, access_level) VALUES ('employees_table', 'TABLE', 'Employee master data table with sensitive information', 1, 'RESTRICTED');
INSERT INTO resource_access (resource_name, resource_type, resource_description, owner_id, access_level) VALUES ('salary_report_schema', 'SCHEMA', 'Schema containing all salary and compensation related objects', 3, 'RESTRICTED');
INSERT INTO resource_access (resource_name, resource_type, resource_description, owner_id, access_level) VALUES ('backup_procedure', 'PROCEDURE', 'Database backup and recovery procedure', 1, 'CONFIDENTIAL');
INSERT INTO resource_access (resource_name, resource_type, resource_description, owner_id, access_level) VALUES ('audit_log_view', 'VIEW', 'Real-time audit logging view for compliance monitoring', 1, 'RESTRICTED');

INSERT INTO user_permissions (user_role, resource_access_id, permission_type, granted_by_user_id) VALUES ('admin_user', 1, 'ADMIN', 1);
INSERT INTO user_permissions (user_role, resource_access_id, permission_type, granted_by_user_id) VALUES ('admin_user', 2, 'ADMIN', 1);
INSERT INTO user_permissions (user_role, resource_access_id, permission_type, granted_by_user_id) VALUES ('admin_user', 3, 'ADMIN', 3);
INSERT INTO user_permissions (user_role, resource_access_id, permission_type, granted_by_user_id) VALUES ('admin_user', 4, 'EXECUTE', 1);
INSERT INTO user_permissions (user_role, resource_access_id, permission_type, granted_by_user_id) VALUES ('manager_user', 2, 'READ', 1);
INSERT INTO user_permissions (user_role, resource_access_id, permission_type, granted_by_user_id) VALUES ('manager_user', 5, 'READ', 1);
INSERT INTO user_permissions (user_role, resource_access_id, permission_type, granted_by_user_id) VALUES ('analyst_user', 5, 'READ', 1);
INSERT INTO user_permissions (user_role, resource_access_id, permission_type, granted_by_user_id) VALUES ('analyst_user', 2, 'READ', 1);

INSERT INTO department_employees (employee_id, department_id, assignment_percentage, role_in_department) VALUES (1, 2, 100.00, 'Lead Architect');
INSERT INTO department_employees (employee_id, department_id, assignment_percentage, role_in_department) VALUES (2, 1, 100.00, 'Department Head');
INSERT INTO department_employees (employee_id, department_id, assignment_percentage, role_in_department) VALUES (3, 3, 100.00, 'Department Head');
INSERT INTO department_employees (employee_id, department_id, assignment_percentage, role_in_department) VALUES (4, 2, 100.00, 'Senior Specialist');
INSERT INTO department_employees (employee_id, department_id, assignment_percentage, role_in_department) VALUES (5, 4, 100.00, 'Coordinator');

GRANT CONNECT ON DATABASE postgres TO admin_user;
GRANT CONNECT ON DATABASE postgres TO manager_user;
GRANT CONNECT ON DATABASE postgres TO analyst_user;

ALTER DEFAULT PRIVILEGES FOR USER admin_user IN SCHEMA public GRANT SELECT ON TABLES TO analyst_user;
ALTER DEFAULT PRIVILEGES FOR USER admin_user IN SCHEMA public GRANT SELECT, INSERT, UPDATE ON TABLES TO manager_user;