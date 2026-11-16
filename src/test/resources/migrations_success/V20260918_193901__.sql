DROP TABLE IF EXISTS audit_logs CASCADE;
DROP TABLE IF EXISTS user_permissions CASCADE;
DROP TABLE IF EXISTS resource_access CASCADE;
DROP TABLE IF EXISTS departments CASCADE;
DROP TABLE IF EXISTS employees CASCADE;
DROP TABLE IF EXISTS organizations CASCADE;
DROP USER IF EXISTS app_admin;
DROP USER IF EXISTS app_user;
DROP USER IF EXISTS app_readonly;

CREATE USER app_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_readonly WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE organizations (
  organization_id SERIAL PRIMARY KEY,
  organization_name VARCHAR(255) NOT NULL UNIQUE,
  organization_code VARCHAR(50) NOT NULL UNIQUE,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  is_active BOOLEAN DEFAULT TRUE,
  description TEXT,
  headquarters_location VARCHAR(255),
  annual_revenue NUMERIC(15, 2)
);

CREATE TABLE departments (
  department_id SERIAL PRIMARY KEY,
  organization_id INTEGER NOT NULL REFERENCES organizations(organization_id),
  department_name VARCHAR(255) NOT NULL,
  department_code VARCHAR(50) NOT NULL,
  budget_allocation NUMERIC(12, 2),
  head_of_department VARCHAR(255),
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  is_active BOOLEAN DEFAULT TRUE,
  UNIQUE(organization_id, department_code)
);

CREATE TABLE employees (
  employee_id SERIAL PRIMARY KEY,
  department_id INTEGER NOT NULL REFERENCES departments(department_id),
  organization_id INTEGER NOT NULL REFERENCES organizations(organization_id),
  first_name VARCHAR(100) NOT NULL,
  last_name VARCHAR(100) NOT NULL,
  email_address VARCHAR(255) NOT NULL UNIQUE,
  employment_status VARCHAR(50) CHECK (employment_status IN ('active', 'inactive', 'on_leave', 'terminated')),
  job_title VARCHAR(150),
  salary NUMERIC(10, 2),
  start_date DATE NOT NULL,
  end_date DATE,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  phone_number VARCHAR(20),
  emergency_contact VARCHAR(255)
);

CREATE TABLE resource_access (
  access_id SERIAL PRIMARY KEY,
  employee_id INTEGER NOT NULL REFERENCES employees(employee_id),
  organization_id INTEGER NOT NULL REFERENCES organizations(organization_id),
  resource_name VARCHAR(255) NOT NULL,
  resource_type VARCHAR(100) CHECK (resource_type IN ('database', 'application', 'server', 'file_system', 'api', 'service')),
  access_level VARCHAR(50) CHECK (access_level IN ('read', 'write', 'execute', 'admin', 'owner')),
  granted_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  expires_at TIMESTAMP,
  is_active BOOLEAN DEFAULT TRUE,
  approval_status VARCHAR(50) CHECK (approval_status IN ('pending', 'approved', 'rejected', 'revoked')),
  approved_by VARCHAR(255),
  approval_date TIMESTAMP,
  UNIQUE(employee_id, resource_name, resource_type)
);

CREATE TABLE user_permissions (
  permission_id SERIAL PRIMARY KEY,
  employee_id INTEGER NOT NULL REFERENCES employees(employee_id),
  organization_id INTEGER NOT NULL REFERENCES organizations(organization_id),
  permission_type VARCHAR(100) CHECK (permission_type IN ('create', 'read', 'update', 'delete', 'export', 'import', 'approve', 'audit')),
  module_name VARCHAR(150) NOT NULL,
  granted_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  expires_at TIMESTAMP,
  is_temporary BOOLEAN DEFAULT FALSE,
  granted_by VARCHAR(255),
  reason_for_grant TEXT,
  UNIQUE(employee_id, permission_type, module_name)
);

CREATE TABLE audit_logs (
  audit_id SERIAL PRIMARY KEY,
  employee_id INTEGER REFERENCES employees(employee_id),
  organization_id INTEGER NOT NULL REFERENCES organizations(organization_id),
  action_type VARCHAR(100) CHECK (action_type IN ('create', 'read', 'update', 'delete', 'access', 'permission_grant', 'permission_revoke')),
  table_affected VARCHAR(150) NOT NULL,
  record_id INTEGER,
  old_values TEXT,
  new_values TEXT,
  action_timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  ip_address VARCHAR(45),
  user_agent VARCHAR(500),
  status VARCHAR(50) CHECK (status IN ('success', 'failure', 'pending')),
  error_message TEXT,
  duration_ms INTEGER
);

CREATE INDEX idx_organizations_code ON organizations(organization_code);
CREATE INDEX idx_departments_org ON departments(organization_id);
CREATE INDEX idx_departments_code ON departments(department_code);
CREATE INDEX idx_employees_dept ON employees(department_id);
CREATE INDEX idx_employees_org ON employees(organization_id);
CREATE INDEX idx_employees_email ON employees(email_address);
CREATE INDEX idx_resource_access_emp ON resource_access(employee_id);
CREATE INDEX idx_resource_access_org ON resource_access(organization_id);
CREATE INDEX idx_resource_access_status ON resource_access(approval_status);
CREATE INDEX idx_user_permissions_emp ON user_permissions(employee_id);
CREATE INDEX idx_user_permissions_type ON user_permissions(permission_type);
CREATE INDEX idx_audit_logs_emp ON audit_logs(employee_id);
CREATE INDEX idx_audit_logs_org ON audit_logs(organization_id);
CREATE INDEX idx_audit_logs_timestamp ON audit_logs(action_timestamp);
CREATE INDEX idx_audit_logs_action ON audit_logs(action_type);

GRANT CONNECT ON DATABASE postgres TO app_admin, app_user, app_readonly;
GRANT USAGE ON SCHEMA public TO app_admin, app_user, app_readonly;

GRANT ALL PRIVILEGES ON TABLE organizations TO app_admin;
GRANT ALL PRIVILEGES ON TABLE departments TO app_admin;
GRANT ALL PRIVILEGES ON TABLE employees TO app_admin;
GRANT ALL PRIVILEGES ON TABLE resource_access TO app_admin;
GRANT ALL PRIVILEGES ON TABLE user_permissions TO app_admin;
GRANT ALL PRIVILEGES ON TABLE audit_logs TO app_admin;

GRANT ALL PRIVILEGES ON SEQUENCE organizations_organization_id_seq TO app_admin;
GRANT ALL PRIVILEGES ON SEQUENCE departments_department_id_seq TO app_admin;
GRANT ALL PRIVILEGES ON SEQUENCE employees_employee_id_seq TO app_admin;
GRANT ALL PRIVILEGES ON SEQUENCE resource_access_access_id_seq TO app_admin;
GRANT ALL PRIVILEGES ON SEQUENCE user_permissions_permission_id_seq TO app_admin;
GRANT ALL PRIVILEGES ON SEQUENCE audit_logs_audit_id_seq TO app_admin;

GRANT SELECT, INSERT, UPDATE ON TABLE organizations TO app_user;
GRANT SELECT, INSERT, UPDATE ON TABLE departments TO app_user;
GRANT SELECT, INSERT, UPDATE ON TABLE employees TO app_user;
GRANT SELECT, INSERT, UPDATE ON TABLE resource_access TO app_user;
GRANT SELECT, INSERT, UPDATE ON TABLE user_permissions TO app_user;
GRANT SELECT, INSERT ON TABLE audit_logs TO app_user;

GRANT USAGE ON SEQUENCE organizations_organization_id_seq TO app_user;
GRANT USAGE ON SEQUENCE departments_department_id_seq TO app_user;
GRANT USAGE ON SEQUENCE employees_employee_id_seq TO app_user;
GRANT USAGE ON SEQUENCE resource_access_access_id_seq TO app_user;
GRANT USAGE ON SEQUENCE user_permissions_permission_id_seq TO app_user;
GRANT USAGE ON SEQUENCE audit_logs_audit_id_seq TO app_user;

GRANT SELECT ON TABLE organizations TO app_readonly;
GRANT SELECT ON TABLE departments TO app_readonly;
GRANT SELECT ON TABLE employees TO app_readonly;
GRANT SELECT ON TABLE resource_access TO app_readonly;
GRANT SELECT ON TABLE user_permissions TO app_readonly;
GRANT SELECT ON TABLE audit_logs TO app_readonly;

ALTER DEFAULT PRIVILEGES FOR USER app_admin IN SCHEMA public GRANT ALL ON TABLES TO app_admin;
ALTER DEFAULT PRIVILEGES FOR USER app_admin IN SCHEMA public GRANT SELECT, INSERT, UPDATE ON TABLES TO app_user;
ALTER DEFAULT PRIVILEGES FOR USER app_admin IN SCHEMA public GRANT SELECT ON TABLES TO app_readonly;

INSERT INTO organizations (organization_name, organization_code, description, headquarters_location, annual_revenue) 
VALUES ('Global Tech Solutions', 'GTS-001', 'Leading technology solutions provider', 'San Francisco, CA', 500000000.00);

INSERT INTO departments (organization_id, department_name, department_code, budget_allocation, head_of_department) 
VALUES (1, 'Engineering', 'ENG-001', 5000000.00, 'John Smith');

INSERT INTO employees (department_id, organization_id, first_name, last_name, email_address, employment_status, job_title, salary, start_date, phone_number, emergency_contact) 
VALUES (1, 1, 'Jane', 'Doe', 'jane.doe@example.com', 'active', 'Senior Engineer', 150000.00, '2020-01-15', '+1-555-0101', 'John Doe');

INSERT INTO resource_access (employee_id, organization_id, resource_name, resource_type, access_level, approval_status, approved_by, approval_date) 
VALUES (1, 1, 'Production Database', 'database', 'admin', 'approved', 'Admin User', CURRENT_TIMESTAMP);

INSERT INTO user_permissions (employee_id, organization_id, permission_type, module_name, granted_by, reason_for_grant) 
VALUES (1, 1, 'create', 'employee_management', 'Admin User', 'Job requirement for senior engineer role');

INSERT INTO audit_logs (employee_id, organization_id, action_type, table_affected, record_id, new_values, status, duration_ms) 
VALUES (1, 1, 'create', 'employees', 1, '{"first_name":"Jane","last_name":"Doe","email":"jane.doe@example.com"}', 'success', 125);