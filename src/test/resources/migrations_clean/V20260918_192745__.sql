DROP TABLE IF EXISTS audit_log CASCADE;
DROP TABLE IF EXISTS user_permissions CASCADE;
DROP TABLE IF EXISTS role_definitions CASCADE;
DROP TABLE IF EXISTS department_assignments CASCADE;
DROP TABLE IF EXISTS employee_profiles CASCADE;
DROP TABLE IF EXISTS organization_units CASCADE;
DROP USER IF EXISTS app_admin;
DROP USER IF EXISTS app_user;
DROP USER IF EXISTS app_readonly;

CREATE USER app_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_readonly WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE organization_units (
  unit_id SERIAL PRIMARY KEY,
  unit_name VARCHAR(255) NOT NULL UNIQUE,
  unit_code VARCHAR(50) NOT NULL UNIQUE,
  parent_unit_id INTEGER REFERENCES organization_units(unit_id) ON DELETE RESTRICT,
  creation_timestamp TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
  last_modified_timestamp TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
  is_active BOOLEAN DEFAULT TRUE,
  description TEXT,
  budget_allocation NUMERIC(15, 2) DEFAULT 0.00,
  region_identifier VARCHAR(100),
  CONSTRAINT unit_name_length CHECK (LENGTH(unit_name) >= 3 AND LENGTH(unit_name) <= 255),
  CONSTRAINT unit_code_format CHECK (unit_code ~ '^[A-Z0-9]{3,20}$')
);

CREATE TABLE employee_profiles (
  employee_id SERIAL PRIMARY KEY,
  first_name VARCHAR(100) NOT NULL,
  last_name VARCHAR(100) NOT NULL,
  email_address VARCHAR(255) NOT NULL UNIQUE,
  phone_number VARCHAR(20),
  employee_status VARCHAR(50) DEFAULT 'ACTIVE',
  hire_date DATE NOT NULL,
  birth_date DATE,
  salary_amount NUMERIC(12, 2),
  unit_id INTEGER NOT NULL REFERENCES organization_units(unit_id) ON DELETE RESTRICT,
  manager_id INTEGER REFERENCES employee_profiles(employee_id) ON DELETE SET NULL,
  creation_date TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
  last_update_date TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
  country_code VARCHAR(2),
  timezone_name VARCHAR(50),
  is_verified BOOLEAN DEFAULT FALSE,
  CONSTRAINT email_format CHECK (email_address ~ '^[A-Za-z0-9._%+-]+@[A-Za-z0-9.-]+\.[A-Z|a-z]{2,}$'),
  CONSTRAINT salary_positive CHECK (salary_amount IS NULL OR salary_amount > 0),
  CONSTRAINT valid_hire_date CHECK (hire_date <= CURRENT_DATE)
);

CREATE TABLE role_definitions (
  role_id SERIAL PRIMARY KEY,
  role_name VARCHAR(100) NOT NULL UNIQUE,
  role_description TEXT,
  permission_level INTEGER NOT NULL CHECK (permission_level >= 0 AND permission_level <= 100),
  created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
  is_system_role BOOLEAN DEFAULT FALSE,
  parent_role_id INTEGER REFERENCES role_definitions(role_id) ON DELETE SET NULL,
  max_users_allowed INTEGER,
  CONSTRAINT role_name_valid CHECK (role_name ~ '^[A-Za-z_][A-Za-z0-9_]*$')
);

CREATE TABLE department_assignments (
  assignment_id SERIAL PRIMARY KEY,
  employee_id INTEGER NOT NULL REFERENCES employee_profiles(employee_id) ON DELETE CASCADE,
  unit_id INTEGER NOT NULL REFERENCES organization_units(unit_id) ON DELETE CASCADE,
  role_id INTEGER NOT NULL REFERENCES role_definitions(role_id) ON DELETE RESTRICT,
  assignment_start_date DATE NOT NULL DEFAULT CURRENT_DATE,
  assignment_end_date DATE,
  is_primary_assignment BOOLEAN DEFAULT TRUE,
  assignment_reason VARCHAR(255),
  created_timestamp TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
  modified_timestamp TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
  created_by_user_id INTEGER,
  modified_by_user_id INTEGER,
  CONSTRAINT valid_assignment_dates CHECK (assignment_end_date IS NULL OR assignment_end_date >= assignment_start_date),
  UNIQUE(employee_id, unit_id, assignment_start_date)
);

CREATE TABLE user_permissions (
  permission_id SERIAL PRIMARY KEY,
  role_id INTEGER NOT NULL REFERENCES role_definitions(role_id) ON DELETE CASCADE,
  permission_name VARCHAR(255) NOT NULL,
  permission_description TEXT,
  resource_type VARCHAR(100) NOT NULL,
  action_type VARCHAR(50) NOT NULL,
  granted_date TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
  expires_at TIMESTAMP WITH TIME ZONE,
  is_conditional BOOLEAN DEFAULT FALSE,
  condition_expression TEXT,
  CONSTRAINT valid_action CHECK (action_type IN ('CREATE', 'READ', 'UPDATE', 'DELETE', 'EXECUTE', 'ADMIN')),
  CONSTRAINT valid_resource CHECK (resource_type IN ('TABLE', 'VIEW', 'FUNCTION', 'SCHEMA', 'DATABASE', 'SEQUENCE')),
  UNIQUE(role_id, permission_name, resource_type)
);

CREATE TABLE audit_log (
  log_id SERIAL PRIMARY KEY,
  table_name VARCHAR(100) NOT NULL,
  operation_type VARCHAR(20) NOT NULL,
  record_id INTEGER,
  old_values JSONB,
  new_values JSONB,
  performed_by_user_id INTEGER,
  operation_timestamp TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
  ip_address VARCHAR(45),
  session_id UUID,
  change_reason TEXT,
  CONSTRAINT valid_operation CHECK (operation_type IN ('INSERT', 'UPDATE', 'DELETE', 'TRUNCATE'))
);

CREATE INDEX idx_organization_units_parent ON organization_units(parent_unit_id);
CREATE INDEX idx_organization_units_active ON organization_units(is_active);
CREATE INDEX idx_employee_profiles_unit ON employee_profiles(unit_id);
CREATE INDEX idx_employee_profiles_manager ON employee_profiles(manager_id);
CREATE INDEX idx_employee_profiles_email ON employee_profiles(email_address);
CREATE INDEX idx_role_definitions_level ON role_definitions(permission_level);
CREATE INDEX idx_department_assignments_employee ON department_assignments(employee_id);
CREATE INDEX idx_department_assignments_unit ON department_assignments(unit_id);
CREATE INDEX idx_department_assignments_role ON department_assignments(role_id);
CREATE INDEX idx_department_assignments_dates ON department_assignments(assignment_start_date, assignment_end_date);
CREATE INDEX idx_user_permissions_role ON user_permissions(role_id);
CREATE INDEX idx_user_permissions_expires ON user_permissions(expires_at);
CREATE INDEX idx_audit_log_timestamp ON audit_log(operation_timestamp);
CREATE INDEX idx_audit_log_table ON audit_log(table_name);
CREATE INDEX idx_audit_log_user ON audit_log(performed_by_user_id);

GRANT USAGE ON SCHEMA public TO app_admin, app_user, app_readonly;
GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA public TO app_admin;
GRANT SELECT, INSERT, UPDATE ON ALL TABLES IN SCHEMA public TO app_user;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO app_readonly;
GRANT USAGE ON ALL SEQUENCES IN SCHEMA public TO app_admin, app_user;
GRANT SELECT ON ALL SEQUENCES IN SCHEMA public TO app_readonly;

REVOKE CREATE ON SCHEMA public FROM PUBLIC;
GRANT CREATE ON SCHEMA public TO app_admin;

ALTER DEFAULT PRIVILEGES IN SCHEMA public GRANT ALL PRIVILEGES ON TABLES TO app_admin;
ALTER DEFAULT PRIVILEGES IN SCHEMA public GRANT SELECT, INSERT, UPDATE ON TABLES TO app_user;
ALTER DEFAULT PRIVILEGES IN SCHEMA public GRANT SELECT ON TABLES TO app_readonly;

INSERT INTO organization_units (unit_name, unit_code, description, region_identifier) VALUES
('Headquarters', 'HQ001', 'Main headquarters location', 'NORTH_AMERICA'),
('Sales Department', 'SAL001', 'Sales and business development', 'NORTH_AMERICA'),
('Engineering Department', 'ENG001', 'Research and development', 'NORTH_AMERICA');

INSERT INTO role_definitions (role_name, role_description, permission_level, is_system_role) VALUES
('ADMINISTRATOR', 'Full system access and control', 100, TRUE),
('MANAGER', 'Department and team management', 75, TRUE),
('EMPLOYEE', 'Standard employee access', 50, TRUE),
('VIEWER', 'Read-only access to system', 25, TRUE);

INSERT INTO user_permissions (role_id, permission_name, permission_description, resource_type, action_type) VALUES
(1, 'admin_all_tables', 'Administrative access to all tables', 'TABLE', 'ADMIN'),
(2, 'manager_read_write', 'Read and write access for managers', 'TABLE', 'READ'),
(2, 'manager_write', 'Write access for managers', 'TABLE', 'UPDATE'),
(3, 'employee_read', 'Standard read access for employees', 'TABLE', 'READ'),
(4, 'viewer_read_only', 'View-only access for read operations', 'TABLE', 'READ');