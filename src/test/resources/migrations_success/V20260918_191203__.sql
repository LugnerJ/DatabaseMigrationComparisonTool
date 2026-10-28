DROP TABLE IF EXISTS audit_logs CASCADE;
DROP TABLE IF EXISTS user_permissions CASCADE;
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
  description TEXT,
  established_date DATE NOT NULL DEFAULT CURRENT_DATE,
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
  employee_status VARCHAR(50) NOT NULL DEFAULT 'ACTIVE',
  hire_date DATE NOT NULL DEFAULT CURRENT_DATE,
  salary_amount NUMERIC(12, 2),
  division_id INTEGER NOT NULL,
  created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
  FOREIGN KEY (division_id) REFERENCES company_divisions(division_id)
);

CREATE TABLE department_assignments (
  assignment_id SERIAL PRIMARY KEY,
  employee_id INTEGER NOT NULL,
  department_name VARCHAR(255) NOT NULL,
  assignment_start_date DATE NOT NULL DEFAULT CURRENT_DATE,
  assignment_end_date DATE,
  is_primary_assignment BOOLEAN NOT NULL DEFAULT TRUE,
  assignment_description TEXT,
  created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
  FOREIGN KEY (employee_id) REFERENCES employee_records(employee_id)
);

CREATE TABLE role_definitions (
  role_id SERIAL PRIMARY KEY,
  role_name VARCHAR(100) NOT NULL UNIQUE,
  role_description TEXT,
  role_level INTEGER NOT NULL,
  can_read_all_records BOOLEAN NOT NULL DEFAULT FALSE,
  can_write_all_records BOOLEAN NOT NULL DEFAULT FALSE,
  can_delete_records BOOLEAN NOT NULL DEFAULT FALSE,
  can_manage_users BOOLEAN NOT NULL DEFAULT FALSE,
  can_audit_system BOOLEAN NOT NULL DEFAULT FALSE,
  created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE user_permissions (
  permission_id SERIAL PRIMARY KEY,
  employee_id INTEGER NOT NULL,
  role_id INTEGER NOT NULL,
  permission_granted_date DATE NOT NULL DEFAULT CURRENT_DATE,
  permission_expires_date DATE,
  is_permission_active BOOLEAN NOT NULL DEFAULT TRUE,
  granted_by_employee_id INTEGER,
  permission_notes TEXT,
  created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
  FOREIGN KEY (employee_id) REFERENCES employee_records(employee_id),
  FOREIGN KEY (role_id) REFERENCES role_definitions(role_id),
  FOREIGN KEY (granted_by_employee_id) REFERENCES employee_records(employee_id)
);

CREATE TABLE audit_logs (
  audit_id BIGSERIAL PRIMARY KEY,
  table_name VARCHAR(255) NOT NULL,
  operation_type VARCHAR(50) NOT NULL,
  record_id INTEGER,
  affected_employee_id INTEGER,
  old_values TEXT,
  new_values TEXT,
  changed_by_employee_id INTEGER,
  operation_timestamp TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
  ip_address VARCHAR(45),
  session_identifier VARCHAR(255),
  operation_duration_ms INTEGER,
  FOREIGN KEY (changed_by_employee_id) REFERENCES employee_records(employee_id)
);

CREATE INDEX idx_employee_email ON employee_records(email_address);
CREATE INDEX idx_employee_division ON employee_records(division_id);
CREATE INDEX idx_employee_status ON employee_records(employee_status);
CREATE INDEX idx_department_employee ON department_assignments(employee_id);
CREATE INDEX idx_department_dates ON department_assignments(assignment_start_date, assignment_end_date);
CREATE INDEX idx_user_permissions_employee ON user_permissions(employee_id);
CREATE INDEX idx_user_permissions_role ON user_permissions(role_id);
CREATE INDEX idx_user_permissions_active ON user_permissions(is_permission_active);
CREATE INDEX idx_audit_employee ON audit_logs(affected_employee_id);
CREATE INDEX idx_audit_timestamp ON audit_logs(operation_timestamp DESC);
CREATE INDEX idx_audit_operation ON audit_logs(table_name, operation_type);
CREATE INDEX idx_role_level ON role_definitions(role_level);

CREATE USER app_readonly WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_readwrite WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT USAGE ON SCHEMA public TO app_readonly;
GRANT USAGE ON SCHEMA public TO app_readwrite;
GRANT USAGE ON SCHEMA public TO app_admin;

GRANT SELECT ON company_divisions TO app_readonly;
GRANT SELECT ON employee_records TO app_readonly;
GRANT SELECT ON department_assignments TO app_readonly;
GRANT SELECT ON role_definitions TO app_readonly;
GRANT SELECT ON user_permissions TO app_readonly;
GRANT SELECT ON audit_logs TO app_readonly;

GRANT SELECT, INSERT, UPDATE ON company_divisions TO app_readwrite;
GRANT SELECT, INSERT, UPDATE ON employee_records TO app_readwrite;
GRANT SELECT, INSERT, UPDATE ON department_assignments TO app_readwrite;
GRANT SELECT, INSERT, UPDATE ON role_definitions TO app_readwrite;
GRANT SELECT, INSERT, UPDATE ON user_permissions TO app_readwrite;
GRANT SELECT ON audit_logs TO app_readwrite;

GRANT ALL PRIVILEGES ON company_divisions TO app_admin;
GRANT ALL PRIVILEGES ON employee_records TO app_admin;
GRANT ALL PRIVILEGES ON department_assignments TO app_admin;
GRANT ALL PRIVILEGES ON role_definitions TO app_admin;
GRANT ALL PRIVILEGES ON user_permissions TO app_admin;
GRANT ALL PRIVILEGES ON audit_logs TO app_admin;

GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO app_readwrite;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO app_admin;

INSERT INTO company_divisions (division_name, division_code, description) VALUES ('Engineering', 'ENG', 'Software and systems engineering division');
INSERT INTO company_divisions (division_name, division_code, description) VALUES ('Operations', 'OPS', 'Business operations and management division');
INSERT INTO company_divisions (division_name, division_code, description) VALUES ('Sales', 'SALES', 'Sales and business development division');

INSERT INTO role_definitions (role_name, role_description, role_level, can_read_all_records, can_write_all_records, can_delete_records, can_manage_users, can_audit_system) VALUES ('Viewer', 'Can only view records', 1, TRUE, FALSE, FALSE, FALSE, FALSE);
INSERT INTO role_definitions (role_name, role_description, role_level, can_read_all_records, can_write_all_records, can_delete_records, can_manage_users, can_audit_system) VALUES ('Editor', 'Can read and write records', 2, TRUE, TRUE, FALSE, FALSE, FALSE);
INSERT INTO role_definitions (role_name, role_description, role_level, can_read_all_records, can_write_all_records, can_delete_records, can_manage_users, can_audit_system) VALUES ('Administrator', 'Full system access', 3, TRUE, TRUE, TRUE, TRUE, TRUE);

COMMIT;