DROP TABLE IF EXISTS audit_logs CASCADE;
DROP TABLE IF EXISTS user_roles CASCADE;
DROP TABLE IF EXISTS permissions CASCADE;
DROP TABLE IF EXISTS role_definitions CASCADE;
DROP TABLE IF EXISTS department_assignments CASCADE;
DROP TABLE IF EXISTS employee_records CASCADE;
DROP TABLE IF EXISTS company_divisions CASCADE;
DROP USER IF EXISTS app_readonly;
DROP USER IF EXISTS app_readwrite;
DROP USER IF EXISTS app_admin;

CREATE TABLE company_divisions (
  division_id SERIAL PRIMARY KEY,
  division_name VARCHAR(255) NOT NULL UNIQUE,
  division_code VARCHAR(50) NOT NULL UNIQUE,
  established_date DATE NOT NULL DEFAULT CURRENT_DATE,
  is_active BOOLEAN NOT NULL DEFAULT TRUE,
  headquarters_location VARCHAR(255),
  budget_allocation NUMERIC(15, 2) DEFAULT 0.00,
  created_at TIMESTAMP WITH TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP WITH TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employee_records (
  employee_id SERIAL PRIMARY KEY,
  first_name VARCHAR(100) NOT NULL,
  last_name VARCHAR(100) NOT NULL,
  email_address VARCHAR(255) NOT NULL UNIQUE,
  phone_number VARCHAR(20),
  date_of_birth DATE,
  hire_date DATE NOT NULL DEFAULT CURRENT_DATE,
  employment_status VARCHAR(50) NOT NULL DEFAULT 'ACTIVE',
  salary NUMERIC(12, 2) NOT NULL DEFAULT 0.00,
  division_id INTEGER NOT NULL REFERENCES company_divisions(division_id),
  manager_employee_id INTEGER REFERENCES employee_records(employee_id),
  created_at TIMESTAMP WITH TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP WITH TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
  is_deleted BOOLEAN NOT NULL DEFAULT FALSE
);

CREATE TABLE department_assignments (
  assignment_id SERIAL PRIMARY KEY,
  employee_id INTEGER NOT NULL REFERENCES employee_records(employee_id),
  department_name VARCHAR(100) NOT NULL,
  start_date DATE NOT NULL DEFAULT CURRENT_DATE,
  end_date DATE,
  is_primary BOOLEAN NOT NULL DEFAULT FALSE,
  assignment_level VARCHAR(50) DEFAULT 'STANDARD',
  created_at TIMESTAMP WITH TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP WITH TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE role_definitions (
  role_id SERIAL PRIMARY KEY,
  role_name VARCHAR(100) NOT NULL UNIQUE,
  role_description TEXT,
  role_hierarchy_level INTEGER NOT NULL DEFAULT 0,
  is_system_role BOOLEAN NOT NULL DEFAULT FALSE,
  created_at TIMESTAMP WITH TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP WITH TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE permissions (
  permission_id SERIAL PRIMARY KEY,
  permission_name VARCHAR(150) NOT NULL UNIQUE,
  permission_description TEXT,
  resource_type VARCHAR(100) NOT NULL,
  action_type VARCHAR(50) NOT NULL,
  created_at TIMESTAMP WITH TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE user_roles (
  user_role_id SERIAL PRIMARY KEY,
  employee_id INTEGER NOT NULL REFERENCES employee_records(employee_id),
  role_id INTEGER NOT NULL REFERENCES role_definitions(role_id),
  assigned_by_employee_id INTEGER REFERENCES employee_records(employee_id),
  assignment_date TIMESTAMP WITH TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
  expiration_date TIMESTAMP WITH TIME ZONE,
  is_active BOOLEAN NOT NULL DEFAULT TRUE,
  created_at TIMESTAMP WITH TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP WITH TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE audit_logs (
  audit_id BIGSERIAL PRIMARY KEY,
  table_name VARCHAR(100) NOT NULL,
  record_id INTEGER,
  action_type VARCHAR(50) NOT NULL,
  employee_id INTEGER REFERENCES employee_records(employee_id),
  old_values JSON,
  new_values JSON,
  action_timestamp TIMESTAMP WITH TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
  ip_address VARCHAR(45),
  user_agent TEXT,
  additional_context JSON
);

CREATE INDEX idx_employee_division ON employee_records(division_id);
CREATE INDEX idx_employee_manager ON employee_records(manager_employee_id);
CREATE INDEX idx_employee_status ON employee_records(employment_status);
CREATE INDEX idx_department_employee ON department_assignments(employee_id);
CREATE INDEX idx_user_roles_employee ON user_roles(employee_id);
CREATE INDEX idx_user_roles_role ON user_roles(role_id);
CREATE INDEX idx_user_roles_active ON user_roles(is_active);
CREATE INDEX idx_audit_table_record ON audit_logs(table_name, record_id);
CREATE INDEX idx_audit_timestamp ON audit_logs(action_timestamp);
CREATE INDEX idx_audit_employee ON audit_logs(employee_id);

CREATE USER app_readonly WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_readwrite WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT CONNECT ON DATABASE postgres TO app_readonly;
GRANT CONNECT ON DATABASE postgres TO app_readwrite;
GRANT CONNECT ON DATABASE postgres TO app_admin;

GRANT USAGE ON SCHEMA public TO app_readonly;
GRANT USAGE ON SCHEMA public TO app_readwrite;
GRANT USAGE ON SCHEMA public TO app_admin;

GRANT SELECT ON company_divisions TO app_readonly;
GRANT SELECT ON employee_records TO app_readonly;
GRANT SELECT ON department_assignments TO app_readonly;
GRANT SELECT ON role_definitions TO app_readonly;
GRANT SELECT ON permissions TO app_readonly;
GRANT SELECT ON user_roles TO app_readonly;
GRANT SELECT ON audit_logs TO app_readonly;

GRANT SELECT, INSERT, UPDATE ON company_divisions TO app_readwrite;
GRANT SELECT, INSERT, UPDATE ON employee_records TO app_readwrite;
GRANT SELECT, INSERT, UPDATE ON department_assignments TO app_readwrite;
GRANT SELECT, INSERT, UPDATE ON role_definitions TO app_readwrite;
GRANT SELECT, INSERT, UPDATE ON permissions TO app_readwrite;
GRANT SELECT, INSERT, UPDATE ON user_roles TO app_readwrite;
GRANT SELECT, INSERT, UPDATE ON audit_logs TO app_readwrite;

GRANT SELECT ON SEQUENCE company_divisions_division_id_seq TO app_readwrite;
GRANT SELECT ON SEQUENCE employee_records_employee_id_seq TO app_readwrite;
GRANT SELECT ON SEQUENCE department_assignments_assignment_id_seq TO app_readwrite;
GRANT SELECT ON SEQUENCE role_definitions_role_id_seq TO app_readwrite;
GRANT SELECT ON SEQUENCE permissions_permission_id_seq TO app_readwrite;
GRANT SELECT ON SEQUENCE user_roles_user_role_id_seq TO app_readwrite;
GRANT SELECT ON SEQUENCE audit_logs_audit_id_seq TO app_readwrite;

GRANT ALL PRIVILEGES ON company_divisions TO app_admin;
GRANT ALL PRIVILEGES ON employee_records TO app_admin;
GRANT ALL PRIVILEGES ON department_assignments TO app_admin;
GRANT ALL PRIVILEGES ON role_definitions TO app_admin;
GRANT ALL PRIVILEGES ON permissions TO app_admin;
GRANT ALL PRIVILEGES ON user_roles TO app_admin;
GRANT ALL PRIVILEGES ON audit_logs TO app_admin;

GRANT ALL PRIVILEGES ON SEQUENCE company_divisions_division_id_seq TO app_admin;
GRANT ALL PRIVILEGES ON SEQUENCE employee_records_employee_id_seq TO app_admin;
GRANT ALL PRIVILEGES ON SEQUENCE department_assignments_assignment_id_seq TO app_admin;
GRANT ALL PRIVILEGES ON SEQUENCE role_definitions_role_id_seq TO app_admin;
GRANT ALL PRIVILEGES ON SEQUENCE permissions_permission_id_seq TO app_admin;
GRANT ALL PRIVILEGES ON SEQUENCE user_roles_user_role_id_seq TO app_admin;
GRANT ALL PRIVILEGES ON SEQUENCE audit_logs_audit_id_seq TO app_admin;

INSERT INTO company_divisions (division_name, division_code, headquarters_location, budget_allocation) VALUES ('Engineering Division', 'ENG-001', 'San Francisco, CA', 5000000.00);
INSERT INTO company_divisions (division_name, division_code, headquarters_location, budget_allocation) VALUES ('Sales and Marketing Division', 'SAM-002', 'New York, NY', 3500000.00);
INSERT INTO company_divisions (division_name, division_code, headquarters_location, budget_allocation) VALUES ('Operations Division', 'OPS-003', 'Chicago, IL', 2750000.00);

INSERT INTO role_definitions (role_name, role_description, role_hierarchy_level, is_system_role) VALUES ('System Administrator', 'Full system access and configuration rights', 100, TRUE);
INSERT INTO role_definitions (role_name, role_description, role_hierarchy_level, is_system_role) VALUES ('Database Administrator', 'Database maintenance and optimization', 90, TRUE);
INSERT INTO role_definitions (role_name, role_description, role_hierarchy_level, is_system_role) VALUES ('Division Manager', 'Division-level management and oversight', 75, FALSE);
INSERT INTO role_definitions (role_name, role_description, role_hierarchy_level, is_system_role) VALUES ('Department Lead', 'Department-level supervision and coordination', 50, FALSE);
INSERT INTO role_definitions (role_name, role_description, role_hierarchy_level, is_system_role) VALUES ('Senior Staff', 'Senior individual contributor position', 40, FALSE);
INSERT INTO role_definitions (role_name, role_description, role_hierarchy_level, is_system_role) VALUES ('Staff Member', 'Standard individual contributor position', 25, FALSE);

INSERT INTO permissions (permission_name, permission_description, resource_type, action_type) VALUES ('READ_EMPLOYEE_DATA', 'Permission to read employee records', 'EMPLOYEE', 'READ');
INSERT INTO permissions (permission_name, permission_description, resource_type, action_type) VALUES ('WRITE_EMPLOYEE_DATA', 'Permission to modify employee records', 'EMPLOYEE', 'WRITE');
INSERT INTO permissions (permission_name, permission_description, resource_type, action_type) VALUES ('DELETE_EMPLOYEE_DATA', 'Permission to delete employee records', 'EMPLOYEE', 'DELETE');
INSERT INTO permissions (permission_name, permission_description, resource_type, action_type) VALUES ('READ_AUDIT_LOGS', 'Permission to view audit logs', 'AUDIT', 'READ');
INSERT INTO permissions (permission_name, permission_description, resource_type, action_type) VALUES ('WRITE_AUDIT_LOGS', 'Permission to create audit log entries', 'AUDIT', 'WRITE');
INSERT INTO permissions (permission_name, permission_description, resource_type, action_type) VALUES ('READ_ROLE_ASSIGNMENTS', 'Permission to view role assignments', 'ROLE', 'READ');
INSERT INTO permissions (permission_name, permission_description, resource_type, action_type) VALUES ('MANAGE_ROLE_ASSIGNMENTS', 'Permission to assign and revoke roles', 'ROLE', 'WRITE');