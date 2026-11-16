DROP TABLE IF EXISTS audit_logs CASCADE;
DROP TABLE IF EXISTS user_roles CASCADE;
DROP TABLE IF EXISTS permissions CASCADE;
DROP TABLE IF EXISTS role_definitions CASCADE;
DROP TABLE IF EXISTS department_assignments CASCADE;
DROP TABLE IF EXISTS employee_records CASCADE;
DROP TABLE IF EXISTS company_divisions CASCADE;
DROP ROLE IF EXISTS app_admin;
DROP ROLE IF EXISTS app_user;
DROP ROLE IF EXISTS app_readonly;
DROP ROLE IF EXISTS app_auditor;

CREATE ROLE app_admin WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1' CREATEDB CREATEROLE;
CREATE ROLE app_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1' NOCREATEDB NOCREATEROLE;
CREATE ROLE app_readonly WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1' NOCREATEDB NOCREATEROLE;
CREATE ROLE app_auditor WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1' NOCREATEDB NOCREATEROLE;

CREATE TABLE company_divisions (
  division_id SERIAL PRIMARY KEY,
  division_name VARCHAR(255) NOT NULL UNIQUE,
  division_code VARCHAR(50) NOT NULL UNIQUE,
  headquarters_location VARCHAR(255),
  established_date DATE,
  is_active BOOLEAN DEFAULT TRUE,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employee_records (
  employee_id SERIAL PRIMARY KEY,
  first_name VARCHAR(100) NOT NULL,
  last_name VARCHAR(100) NOT NULL,
  email_address VARCHAR(255) NOT NULL UNIQUE,
  phone_number VARCHAR(20),
  date_of_birth DATE,
  hire_date DATE NOT NULL,
  employment_status VARCHAR(50) DEFAULT 'active',
  salary_amount NUMERIC(10,2),
  division_id INTEGER REFERENCES company_divisions(division_id),
  manager_id INTEGER REFERENCES employee_records(employee_id),
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  CONSTRAINT valid_salary CHECK (salary_amount > 0 OR salary_amount IS NULL),
  CONSTRAINT valid_employment_status CHECK (employment_status IN ('active', 'inactive', 'on_leave', 'terminated'))
);

CREATE TABLE department_assignments (
  assignment_id SERIAL PRIMARY KEY,
  employee_id INTEGER NOT NULL REFERENCES employee_records(employee_id),
  department_name VARCHAR(150) NOT NULL,
  assignment_start_date DATE NOT NULL,
  assignment_end_date DATE,
  is_primary_assignment BOOLEAN DEFAULT FALSE,
  assignment_hours_per_week NUMERIC(5,2),
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  CONSTRAINT valid_assignment_dates CHECK (assignment_end_date IS NULL OR assignment_end_date >= assignment_start_date)
);

CREATE TABLE role_definitions (
  role_id SERIAL PRIMARY KEY,
  role_name VARCHAR(100) NOT NULL UNIQUE,
  role_description TEXT,
  access_level INTEGER NOT NULL,
  is_system_role BOOLEAN DEFAULT FALSE,
  parent_role_id INTEGER REFERENCES role_definitions(role_id),
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  CONSTRAINT valid_access_level CHECK (access_level BETWEEN 0 AND 100)
);

CREATE TABLE permissions (
  permission_id SERIAL PRIMARY KEY,
  permission_name VARCHAR(150) NOT NULL UNIQUE,
  permission_description TEXT,
  resource_type VARCHAR(100) NOT NULL,
  action_type VARCHAR(50) NOT NULL,
  role_id INTEGER NOT NULL REFERENCES role_definitions(role_id),
  is_granted BOOLEAN DEFAULT TRUE,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE user_roles (
  user_role_id SERIAL PRIMARY KEY,
  employee_id INTEGER NOT NULL REFERENCES employee_records(employee_id),
  role_id INTEGER NOT NULL REFERENCES role_definitions(role_id),
  role_assignment_date DATE NOT NULL,
  role_expiration_date DATE,
  is_active BOOLEAN DEFAULT TRUE,
  assigned_by_employee_id INTEGER REFERENCES employee_records(employee_id),
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  CONSTRAINT valid_role_dates CHECK (role_expiration_date IS NULL OR role_expiration_date >= role_assignment_date),
  UNIQUE(employee_id, role_id)
);

CREATE TABLE audit_logs (
  audit_id BIGSERIAL PRIMARY KEY,
  table_name VARCHAR(100) NOT NULL,
  operation_type VARCHAR(10) NOT NULL,
  record_id INTEGER,
  old_values TEXT,
  new_values TEXT,
  changed_by_employee_id INTEGER REFERENCES employee_records(employee_id),
  change_timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  ip_address VARCHAR(45),
  session_id VARCHAR(255),
  CONSTRAINT valid_operation_type CHECK (operation_type IN ('INSERT', 'UPDATE', 'DELETE'))
);

GRANT USAGE ON SCHEMA public TO app_admin, app_user, app_readonly, app_auditor;

GRANT ALL PRIVILEGES ON TABLE company_divisions TO app_admin;
GRANT ALL PRIVILEGES ON TABLE employee_records TO app_admin;
GRANT ALL PRIVILEGES ON TABLE department_assignments TO app_admin;
GRANT ALL PRIVILEGES ON TABLE role_definitions TO app_admin;
GRANT ALL PRIVILEGES ON TABLE permissions TO app_admin;
GRANT ALL PRIVILEGES ON TABLE user_roles TO app_admin;
GRANT ALL PRIVILEGES ON TABLE audit_logs TO app_admin;

GRANT ALL PRIVILEGES ON SEQUENCE company_divisions_division_id_seq TO app_admin;
GRANT ALL PRIVILEGES ON SEQUENCE employee_records_employee_id_seq TO app_admin;
GRANT ALL PRIVILEGES ON SEQUENCE department_assignments_assignment_id_seq TO app_admin;
GRANT ALL PRIVILEGES ON SEQUENCE role_definitions_role_id_seq TO app_admin;
GRANT ALL PRIVILEGES ON SEQUENCE permissions_permission_id_seq TO app_admin;
GRANT ALL PRIVILEGES ON SEQUENCE user_roles_user_role_id_seq TO app_admin;
GRANT ALL PRIVILEGES ON SEQUENCE audit_logs_audit_id_seq TO app_admin;

GRANT SELECT, INSERT, UPDATE ON TABLE company_divisions TO app_user;
GRANT SELECT, INSERT, UPDATE ON TABLE employee_records TO app_user;
GRANT SELECT, INSERT, UPDATE ON TABLE department_assignments TO app_user;
GRANT SELECT ON TABLE role_definitions TO app_user;
GRANT SELECT ON TABLE permissions TO app_user;
GRANT SELECT ON TABLE user_roles TO app_user;
GRANT INSERT ON TABLE audit_logs TO app_user;

GRANT SELECT ON SEQUENCE company_divisions_division_id_seq TO app_user;
GRANT SELECT ON SEQUENCE employee_records_employee_id_seq TO app_user;
GRANT SELECT ON SEQUENCE department_assignments_assignment_id_seq TO app_user;

GRANT SELECT ON TABLE company_divisions TO app_readonly;
GRANT SELECT ON TABLE employee_records TO app_readonly;
GRANT SELECT ON TABLE department_assignments TO app_readonly;
GRANT SELECT ON TABLE role_definitions TO app_readonly;
GRANT SELECT ON TABLE permissions TO app_readonly;
GRANT SELECT ON TABLE user_roles TO app_readonly;

GRANT SELECT, INSERT ON TABLE audit_logs TO app_auditor;
GRANT SELECT ON TABLE company_divisions TO app_auditor;
GRANT SELECT ON TABLE employee_records TO app_auditor;
GRANT SELECT ON TABLE department_assignments TO app_auditor;
GRANT SELECT ON TABLE role_definitions TO app_auditor;
GRANT SELECT ON TABLE permissions TO app_auditor;
GRANT SELECT ON TABLE user_roles TO app_auditor;

INSERT INTO company_divisions (division_name, division_code, headquarters_location, established_date) VALUES
('North American Operations', 'NAO', 'New York', '2015-01-15'),
('European Division', 'EUD', 'London', '2016-03-22'),
('Asia Pacific Region', 'APR', 'Singapore', '2017-06-10');

INSERT INTO role_definitions (role_name, role_description, access_level, is_system_role) VALUES
('System Administrator', 'Full system access and configuration', 100, TRUE),
('Manager', 'Department and team management', 75, FALSE),
('Standard User', 'Regular employee access', 50, FALSE),
('Read Only User', 'View only permissions', 25, FALSE),
('Auditor', 'Audit and compliance review', 60, TRUE);

INSERT INTO permissions (permission_name, permission_description, resource_type, action_type, role_id, is_granted) VALUES
('manage_users', 'Create and modify user accounts', 'user_management', 'write', 1, TRUE),
('view_all_records', 'Access all employee records', 'employee_records', 'read', 1, TRUE),
('modify_salary', 'Update employee salary information', 'compensation', 'write', 2, TRUE),
('view_public_data', 'View publicly available information', 'general', 'read', 3, TRUE),
('audit_system', 'Access audit logs and compliance reports', 'audit', 'read', 5, TRUE);

CREATE INDEX idx_employee_email ON employee_records(email_address);
CREATE INDEX idx_employee_division ON employee_records(division_id);
CREATE INDEX idx_employee_manager ON employee_records(manager_id);
CREATE INDEX idx_department_assignment_employee ON department_assignments(employee_id);
CREATE INDEX idx_user_role_employee ON user_roles(employee_id);
CREATE INDEX idx_user_role_role ON user_roles(role_id);
CREATE INDEX idx_audit_table_record ON audit_logs(table_name, record_id);
CREATE INDEX idx_audit_timestamp ON audit_logs(change_timestamp);
CREATE INDEX idx_permission_role ON permissions(role_id);

ALTER TABLE company_divisions OWNER TO app_admin;
ALTER TABLE employee_records OWNER TO app_admin;
ALTER TABLE department_assignments OWNER TO app_admin;
ALTER TABLE role_definitions OWNER TO app_admin;
ALTER TABLE permissions OWNER TO app_admin;
ALTER TABLE user_roles OWNER TO app_admin;
ALTER TABLE audit_logs OWNER TO app_admin;