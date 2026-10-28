DROP TABLE IF EXISTS audit_logs CASCADE;
DROP TABLE IF EXISTS user_permissions CASCADE;
DROP TABLE IF EXISTS resource_access_mapping CASCADE;
DROP TABLE IF EXISTS departments CASCADE;
DROP TABLE IF EXISTS employees CASCADE;
DROP TABLE IF EXISTS organizations CASCADE;
DROP USER IF EXISTS app_admin;
DROP USER IF EXISTS app_user;
DROP USER IF EXISTS app_viewer;

CREATE USER app_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_viewer WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE organizations (
  organization_id SERIAL PRIMARY KEY,
  organization_name VARCHAR(255) NOT NULL UNIQUE,
  organization_code VARCHAR(50) NOT NULL UNIQUE,
  country_code CHAR(2) NOT NULL,
  postal_code VARCHAR(20),
  city_name VARCHAR(150),
  street_address VARCHAR(255),
  contact_email VARCHAR(255),
  contact_phone VARCHAR(20),
  founded_year INTEGER CHECK (founded_year >= 1800 AND founded_year <= EXTRACT(YEAR FROM CURRENT_DATE)),
  is_active BOOLEAN DEFAULT TRUE,
  created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
  created_by VARCHAR(100),
  updated_by VARCHAR(100)
);

CREATE TABLE departments (
  department_id SERIAL PRIMARY KEY,
  organization_id INTEGER NOT NULL REFERENCES organizations(organization_id),
  department_name VARCHAR(255) NOT NULL,
  department_code VARCHAR(50) NOT NULL,
  department_head_name VARCHAR(255),
  budget_allocation NUMERIC(15, 2) CHECK (budget_allocation >= 0),
  location_description VARCHAR(500),
  is_active BOOLEAN DEFAULT TRUE,
  created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
  UNIQUE(organization_id, department_code)
);

CREATE TABLE employees (
  employee_id SERIAL PRIMARY KEY,
  department_id INTEGER NOT NULL REFERENCES departments(department_id),
  organization_id INTEGER NOT NULL REFERENCES organizations(organization_id),
  first_name VARCHAR(100) NOT NULL,
  last_name VARCHAR(100) NOT NULL,
  email_address VARCHAR(255) UNIQUE NOT NULL,
  phone_number VARCHAR(20),
  employee_code VARCHAR(50) UNIQUE NOT NULL,
  job_title VARCHAR(150),
  employment_status VARCHAR(50) DEFAULT 'ACTIVE' CHECK (employment_status IN ('ACTIVE', 'INACTIVE', 'ON_LEAVE', 'TERMINATED')),
  hire_date DATE,
  salary_amount NUMERIC(12, 2) CHECK (salary_amount >= 0),
  manager_id INTEGER REFERENCES employees(employee_id),
  is_active BOOLEAN DEFAULT TRUE,
  created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
  UNIQUE(organization_id, employee_code)
);

CREATE TABLE user_permissions (
  permission_id SERIAL PRIMARY KEY,
  permission_name VARCHAR(255) NOT NULL UNIQUE,
  permission_description TEXT,
  permission_category VARCHAR(100),
  resource_type VARCHAR(100),
  action_type VARCHAR(100) CHECK (action_type IN ('READ', 'WRITE', 'DELETE', 'EXECUTE', 'ADMIN')),
  is_system_permission BOOLEAN DEFAULT FALSE,
  created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE resource_access_mapping (
  access_id SERIAL PRIMARY KEY,
  employee_id INTEGER NOT NULL REFERENCES employees(employee_id),
  permission_id INTEGER NOT NULL REFERENCES user_permissions(permission_id),
  resource_identifier VARCHAR(255),
  grant_date TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
  expiration_date TIMESTAMP WITH TIME ZONE,
  is_temporary_access BOOLEAN DEFAULT FALSE,
  granted_by VARCHAR(100),
  access_reason TEXT,
  is_revoked BOOLEAN DEFAULT FALSE,
  revocation_date TIMESTAMP WITH TIME ZONE,
  revoked_by VARCHAR(100),
  revocation_reason TEXT,
  UNIQUE(employee_id, permission_id, resource_identifier)
);

CREATE TABLE audit_logs (
  audit_id BIGSERIAL PRIMARY KEY,
  table_name VARCHAR(100) NOT NULL,
  operation_type VARCHAR(20) CHECK (operation_type IN ('INSERT', 'UPDATE', 'DELETE')),
  record_id INTEGER,
  old_values TEXT,
  new_values TEXT,
  changed_fields TEXT,
  performed_by VARCHAR(100),
  performed_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
  ip_address INET,
  user_agent TEXT,
  session_id VARCHAR(255)
);

CREATE INDEX idx_organizations_active ON organizations(is_active) WHERE is_active = TRUE;
CREATE INDEX idx_organizations_country ON organizations(country_code);
CREATE INDEX idx_departments_organization ON departments(organization_id);
CREATE INDEX idx_departments_active ON departments(is_active) WHERE is_active = TRUE;
CREATE INDEX idx_employees_department ON employees(department_id);
CREATE INDEX idx_employees_organization ON employees(organization_id);
CREATE INDEX idx_employees_manager ON employees(manager_id);
CREATE INDEX idx_employees_status ON employees(employment_status);
CREATE INDEX idx_employees_active ON employees(is_active) WHERE is_active = TRUE;
CREATE INDEX idx_permissions_category ON user_permissions(permission_category);
CREATE INDEX idx_permissions_resource ON user_permissions(resource_type);
CREATE INDEX idx_access_employee ON resource_access_mapping(employee_id);
CREATE INDEX idx_access_permission ON resource_access_mapping(permission_id);
CREATE INDEX idx_access_expiration ON resource_access_mapping(expiration_date) WHERE is_temporary_access = TRUE;
CREATE INDEX idx_access_revoked ON resource_access_mapping(is_revoked);
CREATE INDEX idx_audit_table ON audit_logs(table_name);
CREATE INDEX idx_audit_timestamp ON audit_logs(performed_at DESC);
CREATE INDEX idx_audit_operation ON audit_logs(operation_type);

GRANT CONNECT ON DATABASE postgres TO app_admin;
GRANT CONNECT ON DATABASE postgres TO app_user;
GRANT CONNECT ON DATABASE postgres TO app_viewer;

GRANT USAGE ON SCHEMA public TO app_admin;
GRANT USAGE ON SCHEMA public TO app_user;
GRANT USAGE ON SCHEMA public TO app_viewer;

GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA public TO app_admin;
GRANT ALL PRIVILEGES ON ALL SEQUENCES IN SCHEMA public TO app_admin;

GRANT SELECT, INSERT, UPDATE ON organizations TO app_user;
GRANT SELECT, INSERT, UPDATE ON departments TO app_user;
GRANT SELECT, INSERT, UPDATE ON employees TO app_user;
GRANT SELECT, INSERT ON audit_logs TO app_user;
GRANT SELECT, INSERT, UPDATE ON user_permissions TO app_user;
GRANT SELECT, INSERT, UPDATE ON resource_access_mapping TO app_user;

GRANT USAGE ON ALL SEQUENCES IN SCHEMA public TO app_user;
GRANT USAGE ON ALL SEQUENCES IN SCHEMA public TO app_viewer;

GRANT SELECT ON organizations TO app_viewer;
GRANT SELECT ON departments TO app_viewer;
GRANT SELECT ON employees TO app_viewer;
GRANT SELECT ON user_permissions TO app_viewer;
GRANT SELECT ON resource_access_mapping TO app_viewer;
GRANT SELECT ON audit_logs TO app_viewer;

ALTER DEFAULT PRIVILEGES IN SCHEMA public GRANT ALL ON TABLES TO app_admin;
ALTER DEFAULT PRIVILEGES IN SCHEMA public GRANT SELECT, INSERT, UPDATE ON TABLES TO app_user;
ALTER DEFAULT PRIVILEGES IN SCHEMA public GRANT SELECT ON TABLES TO app_viewer;

INSERT INTO user_permissions (permission_name, permission_description, permission_category, resource_type, action_type, is_system_permission) VALUES
('MANAGE_ORGANIZATIONS', 'Permission to manage all organizations', 'ADMIN', 'ORGANIZATION', 'ADMIN', TRUE),
('MANAGE_DEPARTMENTS', 'Permission to manage all departments', 'ADMIN', 'DEPARTMENT', 'ADMIN', TRUE),
('MANAGE_EMPLOYEES', 'Permission to manage all employees', 'ADMIN', 'EMPLOYEE', 'ADMIN', TRUE),
('VIEW_AUDIT_LOGS', 'Permission to view audit logs', 'AUDIT', 'AUDIT_LOG', 'READ', TRUE),
('READ_SALARY_DATA', 'Permission to read employee salary data', 'FINANCE', 'EMPLOYEE', 'READ', FALSE),
('EXECUTE_REPORTS', 'Permission to execute system reports', 'REPORTING', 'REPORT', 'EXECUTE', FALSE),
('WRITE_PAYROLL', 'Permission to write payroll records', 'FINANCE', 'PAYROLL', 'WRITE', FALSE);