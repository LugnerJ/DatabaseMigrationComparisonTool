DROP TABLE IF EXISTS audit_logs;
DROP TABLE IF EXISTS user_permissions;
DROP TABLE IF EXISTS role_assignments;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS organizations;
DROP USER IF EXISTS app_user;
DROP USER IF EXISTS readonly_user;
DROP USER IF EXISTS admin_user;

CREATE USER app_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER readonly_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER admin_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE organizations (
  organization_id BIGSERIAL PRIMARY KEY,
  organization_name VARCHAR(255) NOT NULL UNIQUE,
  organization_code VARCHAR(50) NOT NULL UNIQUE,
  created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
  is_active BOOLEAN DEFAULT TRUE,
  description TEXT,
  headquarters_location VARCHAR(500),
  employee_count INTEGER CHECK (employee_count >= 0),
  founded_year INTEGER CHECK (founded_year >= 1800 AND founded_year <= EXTRACT(YEAR FROM CURRENT_DATE))
);

CREATE TABLE departments (
  department_id BIGSERIAL PRIMARY KEY,
  organization_id BIGINT NOT NULL REFERENCES organizations(organization_id),
  department_name VARCHAR(255) NOT NULL,
  department_code VARCHAR(50) NOT NULL,
  department_head_name VARCHAR(255),
  budget NUMERIC(15,2) CHECK (budget >= 0),
  created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
  is_active BOOLEAN DEFAULT TRUE,
  parent_department_id BIGINT REFERENCES departments(department_id),
  location VARCHAR(500),
  UNIQUE(organization_id, department_code)
);

CREATE TABLE employees (
  employee_id BIGSERIAL PRIMARY KEY,
  department_id BIGINT NOT NULL REFERENCES departments(department_id),
  organization_id BIGINT NOT NULL REFERENCES organizations(organization_id),
  first_name VARCHAR(100) NOT NULL,
  last_name VARCHAR(100) NOT NULL,
  email_address VARCHAR(255) NOT NULL UNIQUE,
  phone_number VARCHAR(20),
  hire_date DATE NOT NULL,
  employment_status VARCHAR(50) NOT NULL CHECK (employment_status IN ('ACTIVE', 'INACTIVE', 'ON_LEAVE', 'TERMINATED')),
  job_title VARCHAR(255) NOT NULL,
  salary NUMERIC(12,2) CHECK (salary > 0),
  created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
  is_deleted BOOLEAN DEFAULT FALSE,
  manager_id BIGINT REFERENCES employees(employee_id),
  date_of_birth DATE,
  ssn_last_four VARCHAR(4),
  office_location VARCHAR(500),
  years_of_experience INTEGER CHECK (years_of_experience >= 0)
);

CREATE TABLE role_assignments (
  role_assignment_id BIGSERIAL PRIMARY KEY,
  employee_id BIGINT NOT NULL REFERENCES employees(employee_id),
  role_name VARCHAR(100) NOT NULL CHECK (role_name IN ('ADMIN', 'MANAGER', 'VIEWER', 'EDITOR', 'AUDITOR')),
  assigned_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
  assigned_by_employee_id BIGINT REFERENCES employees(employee_id),
  is_active BOOLEAN DEFAULT TRUE,
  valid_from DATE NOT NULL DEFAULT CURRENT_DATE,
  valid_to DATE CHECK (valid_to IS NULL OR valid_to > CURRENT_DATE),
  notes TEXT,
  UNIQUE(employee_id, role_name, valid_from)
);

CREATE TABLE user_permissions (
  permission_id BIGSERIAL PRIMARY KEY,
  role_name VARCHAR(100) NOT NULL CHECK (role_name IN ('ADMIN', 'MANAGER', 'VIEWER', 'EDITOR', 'AUDITOR')),
  resource_name VARCHAR(255) NOT NULL,
  action_name VARCHAR(100) NOT NULL CHECK (action_name IN ('CREATE', 'READ', 'UPDATE', 'DELETE', 'EXECUTE')),
  can_perform BOOLEAN DEFAULT TRUE,
  created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
  granted_by VARCHAR(100),
  permission_scope VARCHAR(100) CHECK (permission_scope IN ('ORGANIZATION', 'DEPARTMENT', 'EMPLOYEE', 'GLOBAL')),
  UNIQUE(role_name, resource_name, action_name, permission_scope)
);

CREATE TABLE audit_logs (
  audit_log_id BIGSERIAL PRIMARY KEY,
  employee_id BIGINT REFERENCES employees(employee_id),
  action_performed VARCHAR(255) NOT NULL,
  table_name VARCHAR(100) NOT NULL,
  record_id BIGINT NOT NULL,
  old_values TEXT,
  new_values TEXT,
  action_timestamp TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
  ip_address VARCHAR(45),
  user_agent VARCHAR(500),
  action_status VARCHAR(50) CHECK (action_status IN ('SUCCESS', 'FAILURE', 'PENDING')),
  error_message TEXT,
  transaction_id VARCHAR(50)
);

CREATE INDEX idx_organizations_active ON organizations(is_active) WHERE is_active = TRUE;
CREATE INDEX idx_departments_organization ON departments(organization_id);
CREATE INDEX idx_departments_active ON departments(is_active) WHERE is_active = TRUE;
CREATE INDEX idx_employees_department ON employees(department_id);
CREATE INDEX idx_employees_organization ON employees(organization_id);
CREATE INDEX idx_employees_email ON employees(email_address);
CREATE INDEX idx_employees_hire_date ON employees(hire_date);
CREATE INDEX idx_employees_status ON employees(employment_status);
CREATE INDEX idx_employees_deleted ON employees(is_deleted);
CREATE INDEX idx_role_assignments_employee ON role_assignments(employee_id);
CREATE INDEX idx_role_assignments_active ON role_assignments(is_active) WHERE is_active = TRUE;
CREATE INDEX idx_user_permissions_role ON user_permissions(role_name);
CREATE INDEX idx_audit_logs_employee ON audit_logs(employee_id);
CREATE INDEX idx_audit_logs_timestamp ON audit_logs(action_timestamp);
CREATE INDEX idx_audit_logs_table_record ON audit_logs(table_name, record_id);

GRANT CONNECT ON DATABASE postgres TO app_user;
GRANT USAGE ON SCHEMA public TO app_user;
GRANT SELECT, INSERT, UPDATE ON organizations TO app_user;
GRANT SELECT, INSERT, UPDATE ON departments TO app_user;
GRANT SELECT, INSERT, UPDATE ON employees TO app_user;
GRANT SELECT, INSERT, UPDATE ON role_assignments TO app_user;
GRANT SELECT, INSERT, UPDATE ON audit_logs TO app_user;
GRANT USAGE ON SEQUENCE organizations_organization_id_seq TO app_user;
GRANT USAGE ON SEQUENCE departments_department_id_seq TO app_user;
GRANT USAGE ON SEQUENCE employees_employee_id_seq TO app_user;
GRANT USAGE ON SEQUENCE role_assignments_role_assignment_id_seq TO app_user;
GRANT USAGE ON SEQUENCE audit_logs_audit_log_id_seq TO app_user;

GRANT CONNECT ON DATABASE postgres TO readonly_user;
GRANT USAGE ON SCHEMA public TO readonly_user;
GRANT SELECT ON organizations TO readonly_user;
GRANT SELECT ON departments TO readonly_user;
GRANT SELECT ON employees TO readonly_user;
GRANT SELECT ON role_assignments TO readonly_user;
GRANT SELECT ON user_permissions TO readonly_user;
GRANT SELECT ON audit_logs TO readonly_user;

GRANT CONNECT ON DATABASE postgres TO admin_user;
GRANT USAGE ON SCHEMA public TO admin_user;
GRANT ALL PRIVILEGES ON organizations TO admin_user;
GRANT ALL PRIVILEGES ON departments TO admin_user;
GRANT ALL PRIVILEGES ON employees TO admin_user;
GRANT ALL PRIVILEGES ON role_assignments TO admin_user;
GRANT ALL PRIVILEGES ON user_permissions TO admin_user;
GRANT ALL PRIVILEGES ON audit_logs TO admin_user;
GRANT ALL PRIVILEGES ON SEQUENCE organizations_organization_id_seq TO admin_user;
GRANT ALL PRIVILEGES ON SEQUENCE departments_department_id_seq TO admin_user;
GRANT ALL PRIVILEGES ON SEQUENCE employees_employee_id_seq TO admin_user;
GRANT ALL PRIVILEGES ON SEQUENCE role_assignments_role_assignment_id_seq TO admin_user;
GRANT ALL PRIVILEGES ON SEQUENCE audit_logs_audit_log_id_seq TO admin_user;
GRANT ALL PRIVILEGES ON SEQUENCE user_permissions_permission_id_seq TO admin_user;