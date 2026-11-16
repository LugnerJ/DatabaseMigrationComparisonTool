DROP TABLE IF EXISTS audit_log CASCADE;
DROP TABLE IF EXISTS user_permissions CASCADE;
DROP TABLE IF EXISTS role_definitions CASCADE;
DROP TABLE IF EXISTS department_assignments CASCADE;
DROP TABLE IF EXISTS employee_details CASCADE;
DROP TABLE IF EXISTS company_divisions CASCADE;
DROP USER IF EXISTS data_analyst;
DROP USER IF EXISTS system_admin;
DROP USER IF EXISTS report_generator;
DROP ROLE IF EXISTS analytics_role;
DROP ROLE IF EXISTS admin_role;
DROP ROLE IF EXISTS read_only_role;

CREATE ROLE analytics_role NOINHERIT;
CREATE ROLE admin_role NOINHERIT;
CREATE ROLE read_only_role NOINHERIT;

CREATE USER data_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1' IN ROLE analytics_role;
CREATE USER system_admin WITH PASSWORD 'iAmAHighlySecure!Password!1' IN ROLE admin_role;
CREATE USER report_generator WITH PASSWORD 'iAmAHighlySecure!Password!1' IN ROLE read_only_role;

CREATE TABLE company_divisions (
  division_id SERIAL PRIMARY KEY,
  division_name VARCHAR(255) NOT NULL UNIQUE,
  division_code VARCHAR(50) NOT NULL UNIQUE,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  is_active BOOLEAN DEFAULT TRUE,
  head_count INTEGER DEFAULT 0,
  budget_allocation NUMERIC(15,2) CHECK (budget_allocation >= 0)
);

CREATE TABLE employee_details (
  employee_id SERIAL PRIMARY KEY,
  first_name VARCHAR(100) NOT NULL,
  last_name VARCHAR(100) NOT NULL,
  email_address VARCHAR(255) UNIQUE,
  phone_number VARCHAR(20),
  division_id INTEGER NOT NULL REFERENCES company_divisions(division_id),
  employment_status VARCHAR(50) DEFAULT 'ACTIVE',
  hire_date DATE NOT NULL,
  salary NUMERIC(12,2) CHECK (salary > 0),
  job_title VARCHAR(150),
  manager_id INTEGER REFERENCES employee_details(employee_id),
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE department_assignments (
  assignment_id SERIAL PRIMARY KEY,
  employee_id INTEGER NOT NULL REFERENCES employee_details(employee_id),
  department_name VARCHAR(150) NOT NULL,
  start_date DATE NOT NULL,
  end_date DATE,
  assignment_percentage NUMERIC(5,2) CHECK (assignment_percentage > 0 AND assignment_percentage <= 100),
  is_primary_assignment BOOLEAN DEFAULT FALSE,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE role_definitions (
  role_id SERIAL PRIMARY KEY,
  role_name VARCHAR(100) NOT NULL UNIQUE,
  role_description TEXT,
  permission_level INTEGER CHECK (permission_level BETWEEN 1 AND 10),
  is_system_role BOOLEAN DEFAULT FALSE,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE user_permissions (
  permission_id SERIAL PRIMARY KEY,
  user_id INTEGER NOT NULL REFERENCES employee_details(employee_id),
  role_id INTEGER NOT NULL REFERENCES role_definitions(role_id),
  granted_by INTEGER REFERENCES employee_details(employee_id),
  granted_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  expiration_date TIMESTAMP,
  is_active BOOLEAN DEFAULT TRUE,
  permission_scope VARCHAR(255),
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE audit_log (
  audit_id SERIAL PRIMARY KEY,
  table_name VARCHAR(100) NOT NULL,
  operation_type VARCHAR(20),
  affected_record_id INTEGER,
  changed_by INTEGER REFERENCES employee_details(employee_id),
  change_timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  previous_values TEXT,
  new_values TEXT,
  ip_address VARCHAR(45),
  session_id VARCHAR(255),
  operation_status VARCHAR(50),
  error_message TEXT
);

GRANT USAGE ON SCHEMA public TO analytics_role, admin_role, read_only_role;

GRANT SELECT ON company_divisions TO analytics_role;
GRANT SELECT ON company_divisions TO read_only_role;
GRANT SELECT, INSERT, UPDATE, DELETE ON company_divisions TO admin_role;

GRANT SELECT ON employee_details TO analytics_role;
GRANT SELECT ON employee_details TO read_only_role;
GRANT SELECT, INSERT, UPDATE, DELETE ON employee_details TO admin_role;

GRANT SELECT ON department_assignments TO analytics_role;
GRANT SELECT ON department_assignments TO read_only_role;
GRANT SELECT, INSERT, UPDATE, DELETE ON department_assignments TO admin_role;

GRANT SELECT ON role_definitions TO analytics_role;
GRANT SELECT ON role_definitions TO read_only_role;
GRANT SELECT, INSERT, UPDATE, DELETE ON role_definitions TO admin_role;

GRANT SELECT ON user_permissions TO analytics_role;
GRANT SELECT ON user_permissions TO read_only_role;
GRANT SELECT, INSERT, UPDATE, DELETE ON user_permissions TO admin_role;

GRANT SELECT ON audit_log TO analytics_role;
GRANT SELECT ON audit_log TO read_only_role;
GRANT SELECT, INSERT, UPDATE, DELETE ON audit_log TO admin_role;

GRANT USAGE, SELECT ON SEQUENCE company_divisions_division_id_seq TO analytics_role, admin_role;
GRANT USAGE, SELECT ON SEQUENCE employee_details_employee_id_seq TO analytics_role, admin_role;
GRANT USAGE, SELECT ON SEQUENCE department_assignments_assignment_id_seq TO analytics_role, admin_role;
GRANT USAGE, SELECT ON SEQUENCE role_definitions_role_id_seq TO analytics_role, admin_role;
GRANT USAGE, SELECT ON SEQUENCE user_permissions_permission_id_seq TO analytics_role, admin_role;
GRANT USAGE, SELECT ON SEQUENCE audit_log_audit_id_seq TO analytics_role, admin_role;

CREATE INDEX idx_employee_division_id ON employee_details(division_id);
CREATE INDEX idx_employee_manager_id ON employee_details(manager_id);
CREATE INDEX idx_employee_email ON employee_details(email_address);
CREATE INDEX idx_department_employee_id ON department_assignments(employee_id);
CREATE INDEX idx_permissions_user_id ON user_permissions(user_id);
CREATE INDEX idx_permissions_role_id ON user_permissions(role_id);
CREATE INDEX idx_audit_table_name ON audit_log(table_name);
CREATE INDEX idx_audit_changed_by ON audit_log(changed_by);
CREATE INDEX idx_audit_timestamp ON audit_log(change_timestamp);

ALTER TABLE company_divisions OWNER TO system_admin;
ALTER TABLE employee_details OWNER TO system_admin;
ALTER TABLE department_assignments OWNER TO system_admin;
ALTER TABLE role_definitions OWNER TO system_admin;
ALTER TABLE user_permissions OWNER TO system_admin;
ALTER TABLE audit_log OWNER TO system_admin;

INSERT INTO company_divisions (division_name, division_code, budget_allocation, head_count) VALUES
('Engineering Division', 'ENG-001', 500000.00, 45),
('Sales and Marketing Division', 'SALES-001', 300000.00, 28),
('Human Resources Division', 'HR-001', 150000.00, 12),
('Finance Division', 'FIN-001', 250000.00, 18);

INSERT INTO role_definitions (role_name, role_description, permission_level, is_system_role) VALUES
('System Administrator', 'Full system access with all permissions', 10, TRUE),
('Data Analyst', 'Access to data analysis and reporting tools', 7, FALSE),
('Report Generator', 'Read-only access for report generation', 5, FALSE),
('Employee Manager', 'Manage employee information and assignments', 6, FALSE),
('Audit Reviewer', 'Review audit logs and compliance reports', 8, FALSE);

REVOKE ALL PRIVILEGES ON ALL TABLES IN SCHEMA public FROM PUBLIC;
REVOKE ALL PRIVILEGES ON ALL SEQUENCES IN SCHEMA public FROM PUBLIC;