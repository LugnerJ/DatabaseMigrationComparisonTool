DROP TABLE IF EXISTS audit_logs CASCADE;
DROP TABLE IF EXISTS user_permissions CASCADE;
DROP TABLE IF EXISTS role_definitions CASCADE;
DROP TABLE IF EXISTS department_assignments CASCADE;
DROP TABLE IF EXISTS employee_records CASCADE;
DROP TABLE IF EXISTS company_divisions CASCADE;
DROP USER IF EXISTS app_user;
DROP USER IF EXISTS audit_user;
DROP USER IF EXISTS readonly_user;

CREATE TABLE company_divisions (
  division_id SERIAL PRIMARY KEY,
  division_name VARCHAR(255) NOT NULL UNIQUE,
  division_code VARCHAR(50) NOT NULL UNIQUE,
  established_date DATE NOT NULL DEFAULT CURRENT_DATE,
  budget_allocation NUMERIC(15, 2) NOT NULL CHECK (budget_allocation > 0),
  head_office_location VARCHAR(255),
  description TEXT,
  is_active BOOLEAN NOT NULL DEFAULT TRUE,
  created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employee_records (
  employee_id SERIAL PRIMARY KEY,
  first_name VARCHAR(100) NOT NULL,
  last_name VARCHAR(100) NOT NULL,
  email_address VARCHAR(255) NOT NULL UNIQUE,
  phone_number VARCHAR(20),
  hire_date DATE NOT NULL,
  salary NUMERIC(12, 2) NOT NULL CHECK (salary >= 0),
  division_id INTEGER NOT NULL REFERENCES company_divisions(division_id),
  employment_status VARCHAR(50) NOT NULL DEFAULT 'ACTIVE',
  manager_id INTEGER REFERENCES employee_records(employee_id),
  date_of_birth DATE,
  address_line_one VARCHAR(255),
  address_line_two VARCHAR(255),
  city VARCHAR(100),
  state_province VARCHAR(100),
  postal_code VARCHAR(20),
  country VARCHAR(100),
  created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE role_definitions (
  role_id SERIAL PRIMARY KEY,
  role_name VARCHAR(100) NOT NULL UNIQUE,
  role_description TEXT,
  permission_level INTEGER NOT NULL CHECK (permission_level BETWEEN 1 AND 10),
  is_system_role BOOLEAN NOT NULL DEFAULT FALSE,
  can_manage_users BOOLEAN NOT NULL DEFAULT FALSE,
  can_manage_divisions BOOLEAN NOT NULL DEFAULT FALSE,
  can_audit_system BOOLEAN NOT NULL DEFAULT FALSE,
  can_generate_reports BOOLEAN NOT NULL DEFAULT FALSE,
  created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE department_assignments (
  assignment_id SERIAL PRIMARY KEY,
  employee_id INTEGER NOT NULL REFERENCES employee_records(employee_id),
  role_id INTEGER NOT NULL REFERENCES role_definitions(role_id),
  assignment_start_date DATE NOT NULL DEFAULT CURRENT_DATE,
  assignment_end_date DATE,
  is_primary_assignment BOOLEAN NOT NULL DEFAULT TRUE,
  assignment_notes TEXT,
  created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE user_permissions (
  permission_id SERIAL PRIMARY KEY,
  employee_id INTEGER NOT NULL REFERENCES employee_records(employee_id),
  permission_type VARCHAR(100) NOT NULL,
  resource_name VARCHAR(255) NOT NULL,
  can_read BOOLEAN NOT NULL DEFAULT FALSE,
  can_write BOOLEAN NOT NULL DEFAULT FALSE,
  can_delete BOOLEAN NOT NULL DEFAULT FALSE,
  can_execute BOOLEAN NOT NULL DEFAULT FALSE,
  permission_granted_date DATE NOT NULL DEFAULT CURRENT_DATE,
  permission_expiry_date DATE,
  granted_by_employee_id INTEGER REFERENCES employee_records(employee_id),
  created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
  UNIQUE(employee_id, permission_type, resource_name)
);

CREATE TABLE audit_logs (
  audit_log_id SERIAL PRIMARY KEY,
  action_type VARCHAR(100) NOT NULL,
  table_name VARCHAR(100) NOT NULL,
  record_id INTEGER,
  employee_id INTEGER REFERENCES employee_records(employee_id),
  old_values TEXT,
  new_values TEXT,
  ip_address VARCHAR(45),
  user_agent TEXT,
  timestamp_of_action TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
  action_status VARCHAR(50) NOT NULL DEFAULT 'SUCCESS',
  error_message TEXT
);

CREATE INDEX idx_employee_division ON employee_records(division_id);
CREATE INDEX idx_employee_manager ON employee_records(manager_id);
CREATE INDEX idx_employee_email ON employee_records(email_address);
CREATE INDEX idx_department_employee ON department_assignments(employee_id);
CREATE INDEX idx_department_role ON department_assignments(role_id);
CREATE INDEX idx_permissions_employee ON user_permissions(employee_id);
CREATE INDEX idx_permissions_expiry ON user_permissions(permission_expiry_date);
CREATE INDEX idx_audit_employee ON audit_logs(employee_id);
CREATE INDEX idx_audit_table ON audit_logs(table_name);
CREATE INDEX idx_audit_timestamp ON audit_logs(timestamp_of_action);
CREATE INDEX idx_division_active ON company_divisions(is_active);

CREATE USER app_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER audit_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER readonly_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT CONNECT ON DATABASE postgres TO app_user;
GRANT CONNECT ON DATABASE postgres TO audit_user;
GRANT CONNECT ON DATABASE postgres TO readonly_user;

GRANT USAGE ON SCHEMA public TO app_user;
GRANT USAGE ON SCHEMA public TO audit_user;
GRANT USAGE ON SCHEMA public TO readonly_user;

GRANT SELECT, INSERT, UPDATE ON company_divisions TO app_user;
GRANT SELECT, INSERT, UPDATE ON employee_records TO app_user;
GRANT SELECT, INSERT, UPDATE ON role_definitions TO app_user;
GRANT SELECT, INSERT, UPDATE ON department_assignments TO app_user;
GRANT SELECT, INSERT, UPDATE ON user_permissions TO app_user;

GRANT SELECT ON company_divisions TO readonly_user;
GRANT SELECT ON employee_records TO readonly_user;
GRANT SELECT ON role_definitions TO readonly_user;
GRANT SELECT ON department_assignments TO readonly_user;
GRANT SELECT ON user_permissions TO readonly_user;

GRANT SELECT, INSERT ON audit_logs TO audit_user;
GRANT SELECT ON company_divisions TO audit_user;
GRANT SELECT ON employee_records TO audit_user;
GRANT SELECT ON role_definitions TO audit_user;
GRANT SELECT ON department_assignments TO audit_user;
GRANT SELECT ON user_permissions TO audit_user;

GRANT USAGE, SELECT ON SEQUENCE company_divisions_division_id_seq TO app_user;
GRANT USAGE, SELECT ON SEQUENCE employee_records_employee_id_seq TO app_user;
GRANT USAGE, SELECT ON SEQUENCE role_definitions_role_id_seq TO app_user;
GRANT USAGE, SELECT ON SEQUENCE department_assignments_assignment_id_seq TO app_user;
GRANT USAGE, SELECT ON SEQUENCE user_permissions_permission_id_seq TO app_user;
GRANT USAGE, SELECT ON SEQUENCE audit_logs_audit_log_id_seq TO audit_user;

INSERT INTO company_divisions (division_name, division_code, budget_allocation, head_office_location, description) VALUES
  ('Engineering Division', 'ENG', 5000000.00, 'San Francisco, CA', 'Handles all software and hardware engineering projects'),
  ('Sales Division', 'SALES', 3000000.00, 'New York, NY', 'Manages customer acquisition and revenue generation'),
  ('Operations Division', 'OPS', 2500000.00, 'Chicago, IL', 'Oversees business operations and logistics'),
  ('Human Resources Division', 'HR', 1500000.00, 'Boston, MA', 'Handles employee management and talent acquisition');

INSERT INTO role_definitions (role_name, role_description, permission_level, can_manage_users, can_manage_divisions, can_audit_system, can_generate_reports) VALUES
  ('System Administrator', 'Full system access and control', 10, TRUE, TRUE, TRUE, TRUE),
  ('Manager', 'Can manage team members and resources', 7, TRUE, FALSE, FALSE, TRUE),
  ('Employee', 'Standard employee access', 3, FALSE, FALSE, FALSE, FALSE),
  ('Auditor', 'Can audit system activities', 5, FALSE, FALSE, TRUE, TRUE),
  ('Analyst', 'Can analyze data and generate reports', 4, FALSE, FALSE, FALSE, TRUE);

REVOKE ALL PRIVILEGES ON ALL TABLES IN SCHEMA public FROM PUBLIC;
REVOKE ALL PRIVILEGES ON ALL SEQUENCES IN SCHEMA public FROM PUBLIC;

GRANT SELECT, INSERT, UPDATE, DELETE ON company_divisions TO app_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON employee_records TO app_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON role_definitions TO app_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON department_assignments TO app_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON user_permissions TO app_user;

GRANT USAGE, SELECT ON SEQUENCE company_divisions_division_id_seq TO app_user;
GRANT USAGE, SELECT ON SEQUENCE employee_records_employee_id_seq TO app_user;
GRANT USAGE, SELECT ON SEQUENCE role_definitions_role_id_seq TO app_user;
GRANT USAGE, SELECT ON SEQUENCE department_assignments_assignment_id_seq TO app_user;
GRANT USAGE, SELECT ON SEQUENCE user_permissions_permission_id_seq TO app_user;
GRANT USAGE, SELECT ON SEQUENCE audit_logs_audit_log_id_seq TO audit_user;