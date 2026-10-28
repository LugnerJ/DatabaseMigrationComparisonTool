DROP TABLE IF EXISTS audit_logs CASCADE;
DROP TABLE IF EXISTS user_permissions CASCADE;
DROP TABLE IF EXISTS role_mappings CASCADE;
DROP TABLE IF EXISTS department_assignments CASCADE;
DROP TABLE IF EXISTS employee_records CASCADE;
DROP TABLE IF EXISTS organization_units CASCADE;
DROP USER IF EXISTS data_analyst;
DROP USER IF EXISTS system_admin;
DROP USER IF EXISTS content_manager;
DROP ROLE IF EXISTS analyst_role;
DROP ROLE IF EXISTS admin_role;
DROP ROLE IF EXISTS manager_role;

CREATE ROLE analyst_role;
CREATE ROLE admin_role;
CREATE ROLE manager_role;

CREATE USER data_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER system_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER content_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT analyst_role TO data_analyst;
GRANT admin_role TO system_admin;
GRANT manager_role TO content_manager;

CREATE TABLE organization_units (
  unit_id SERIAL PRIMARY KEY,
  unit_name VARCHAR(255) NOT NULL,
  unit_code VARCHAR(50) UNIQUE NOT NULL,
  parent_unit_id INTEGER REFERENCES organization_units(unit_id),
  established_date DATE NOT NULL,
  is_active BOOLEAN DEFAULT TRUE,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employee_records (
  employee_id SERIAL PRIMARY KEY,
  employee_number VARCHAR(20) UNIQUE NOT NULL,
  first_name VARCHAR(100) NOT NULL,
  last_name VARCHAR(100) NOT NULL,
  email_address VARCHAR(255) UNIQUE NOT NULL,
  phone_number VARCHAR(20),
  unit_id INTEGER NOT NULL REFERENCES organization_units(unit_id),
  hire_date DATE NOT NULL,
  employment_status VARCHAR(50) CHECK (employment_status IN ('ACTIVE', 'INACTIVE', 'SUSPENDED', 'TERMINATED')),
  salary_band VARCHAR(10),
  manager_id INTEGER REFERENCES employee_records(employee_id),
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE department_assignments (
  assignment_id SERIAL PRIMARY KEY,
  employee_id INTEGER NOT NULL REFERENCES employee_records(employee_id),
  unit_id INTEGER NOT NULL REFERENCES organization_units(unit_id),
  assignment_start_date DATE NOT NULL,
  assignment_end_date DATE,
  is_primary_assignment BOOLEAN DEFAULT FALSE,
  assignment_percentage NUMERIC(5,2) DEFAULT 100.00,
  assignment_notes TEXT,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE role_mappings (
  mapping_id SERIAL PRIMARY KEY,
  employee_id INTEGER NOT NULL REFERENCES employee_records(employee_id),
  assigned_role VARCHAR(100) NOT NULL,
  role_level INTEGER CHECK (role_level BETWEEN 1 AND 10),
  role_start_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  role_end_date TIMESTAMP,
  is_active BOOLEAN DEFAULT TRUE,
  role_description TEXT,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE user_permissions (
  permission_id SERIAL PRIMARY KEY,
  employee_id INTEGER NOT NULL REFERENCES employee_records(employee_id),
  resource_name VARCHAR(255) NOT NULL,
  permission_type VARCHAR(50) CHECK (permission_type IN ('READ', 'WRITE', 'EXECUTE', 'DELETE', 'ADMIN')),
  granted_by INTEGER REFERENCES employee_records(employee_id),
  permission_granted_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  permission_expires_date TIMESTAMP,
  requires_mfa BOOLEAN DEFAULT FALSE,
  permission_scope VARCHAR(100),
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE audit_logs (
  log_id BIGSERIAL PRIMARY KEY,
  user_id INTEGER REFERENCES employee_records(employee_id),
  action_performed VARCHAR(255) NOT NULL,
  resource_accessed VARCHAR(255),
  change_timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  ip_address INET,
  session_id VARCHAR(100),
  old_value TEXT,
  new_value TEXT,
  change_reason TEXT,
  affected_rows INTEGER,
  query_executed TEXT,
  execution_duration_ms NUMERIC(10,2)
);

CREATE INDEX idx_employee_unit ON employee_records(unit_id);
CREATE INDEX idx_employee_status ON employee_records(employment_status);
CREATE INDEX idx_employee_hire_date ON employee_records(hire_date);
CREATE INDEX idx_assignment_employee ON department_assignments(employee_id);
CREATE INDEX idx_assignment_unit ON department_assignments(unit_id);
CREATE INDEX idx_assignment_dates ON department_assignments(assignment_start_date, assignment_end_date);
CREATE INDEX idx_role_mapping_employee ON role_mappings(employee_id);
CREATE INDEX idx_role_mapping_active ON role_mappings(is_active);
CREATE INDEX idx_permissions_employee ON user_permissions(employee_id);
CREATE INDEX idx_permissions_resource ON user_permissions(resource_name);
CREATE INDEX idx_permissions_type ON user_permissions(permission_type);
CREATE INDEX idx_audit_user ON audit_logs(user_id);
CREATE INDEX idx_audit_timestamp ON audit_logs(change_timestamp);
CREATE INDEX idx_audit_action ON audit_logs(action_performed);
CREATE INDEX idx_audit_resource ON audit_logs(resource_accessed);

GRANT USAGE ON SCHEMA public TO analyst_role;
GRANT USAGE ON SCHEMA public TO admin_role;
GRANT USAGE ON SCHEMA public TO manager_role;

GRANT SELECT ON organization_units TO analyst_role;
GRANT SELECT ON employee_records TO analyst_role;
GRANT SELECT ON department_assignments TO analyst_role;
GRANT SELECT ON role_mappings TO analyst_role;
GRANT SELECT ON audit_logs TO analyst_role;

GRANT SELECT, INSERT, UPDATE ON employee_records TO manager_role;
GRANT SELECT, INSERT, UPDATE ON department_assignments TO manager_role;
GRANT SELECT, INSERT, UPDATE ON role_mappings TO manager_role;
GRANT SELECT ON organization_units TO manager_role;
GRANT SELECT ON user_permissions TO manager_role;

GRANT SELECT, INSERT, UPDATE, DELETE ON organization_units TO admin_role;
GRANT SELECT, INSERT, UPDATE, DELETE ON employee_records TO admin_role;
GRANT SELECT, INSERT, UPDATE, DELETE ON department_assignments TO admin_role;
GRANT SELECT, INSERT, UPDATE, DELETE ON role_mappings TO admin_role;
GRANT SELECT, INSERT, UPDATE, DELETE ON user_permissions TO admin_role;
GRANT SELECT, INSERT, UPDATE, DELETE ON audit_logs TO admin_role;

GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO analyst_role;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO manager_role;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO admin_role;

ALTER TABLE organization_units OWNER TO system_admin;
ALTER TABLE employee_records OWNER TO system_admin;
ALTER TABLE department_assignments OWNER TO system_admin;
ALTER TABLE role_mappings OWNER TO system_admin;
ALTER TABLE user_permissions OWNER TO system_admin;
ALTER TABLE audit_logs OWNER TO system_admin;