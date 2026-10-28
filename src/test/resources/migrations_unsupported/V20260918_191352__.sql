DROP TABLE IF EXISTS audit_logs CASCADE;
DROP TABLE IF EXISTS user_permissions CASCADE;
DROP TABLE IF EXISTS role_assignments CASCADE;
DROP TABLE IF EXISTS departments CASCADE;
DROP TABLE IF EXISTS employees CASCADE;
DROP TABLE IF EXISTS organization CASCADE;
DROP USER IF EXISTS app_admin;
DROP USER IF EXISTS app_user;
DROP USER IF EXISTS app_viewer;

CREATE TABLE organization (
  id SERIAL PRIMARY KEY,
  name VARCHAR(255) NOT NULL UNIQUE,
  description TEXT,
  founded_date DATE NOT NULL,
  headquarters_location VARCHAR(255),
  employee_count INTEGER DEFAULT 0 CHECK (employee_count >= 0),
  annual_revenue NUMERIC(15, 2) CHECK (annual_revenue >= 0),
  is_active BOOLEAN DEFAULT TRUE,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE departments (
  id SERIAL PRIMARY KEY,
  organization_id INTEGER NOT NULL REFERENCES organization(id),
  name VARCHAR(255) NOT NULL,
  description TEXT,
  department_head_name VARCHAR(255),
  budget_allocation NUMERIC(12, 2) CHECK (budget_allocation >= 0),
  employee_count INTEGER DEFAULT 0 CHECK (employee_count >= 0),
  location VARCHAR(255),
  is_active BOOLEAN DEFAULT TRUE,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  UNIQUE(organization_id, name)
);

CREATE TABLE employees (
  id SERIAL PRIMARY KEY,
  organization_id INTEGER NOT NULL REFERENCES organization(id),
  department_id INTEGER NOT NULL REFERENCES departments(id),
  first_name VARCHAR(100) NOT NULL,
  last_name VARCHAR(100) NOT NULL,
  email_address VARCHAR(255) NOT NULL UNIQUE,
  phone_number VARCHAR(20),
  job_title VARCHAR(150),
  employment_status VARCHAR(50) DEFAULT 'ACTIVE' CHECK (employment_status IN ('ACTIVE', 'INACTIVE', 'ON_LEAVE', 'TERMINATED')),
  salary NUMERIC(10, 2) CHECK (salary > 0),
  hire_date DATE NOT NULL,
  termination_date DATE,
  manager_id INTEGER REFERENCES employees(id),
  office_location VARCHAR(255),
  is_permanent BOOLEAN DEFAULT TRUE,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE role_assignments (
  id SERIAL PRIMARY KEY,
  employee_id INTEGER NOT NULL REFERENCES employees(id),
  role_name VARCHAR(100) NOT NULL,
  description TEXT,
  assignment_date DATE NOT NULL,
  expiration_date DATE,
  is_active BOOLEAN DEFAULT TRUE,
  assigned_by_employee_id INTEGER REFERENCES employees(id),
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE user_permissions (
  id SERIAL PRIMARY KEY,
  employee_id INTEGER NOT NULL REFERENCES employees(id),
  permission_name VARCHAR(150) NOT NULL,
  permission_description TEXT,
  resource_type VARCHAR(100),
  resource_identifier VARCHAR(255),
  access_level VARCHAR(50) DEFAULT 'READ' CHECK (access_level IN ('READ', 'WRITE', 'DELETE', 'EXECUTE', 'ADMIN')),
  granted_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  revoked_date TIMESTAMP,
  is_active BOOLEAN DEFAULT TRUE,
  granted_by_employee_id INTEGER REFERENCES employees(id),
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  UNIQUE(employee_id, permission_name, resource_identifier)
);

CREATE TABLE audit_logs (
  id SERIAL PRIMARY KEY,
  employee_id INTEGER REFERENCES employees(id),
  action_type VARCHAR(100) NOT NULL,
  table_name VARCHAR(100),
  record_id INTEGER,
  old_values TEXT,
  new_values TEXT,
  ip_address VARCHAR(45),
  user_agent TEXT,
  action_timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  status VARCHAR(50) DEFAULT 'SUCCESS' CHECK (status IN ('SUCCESS', 'FAILURE', 'PENDING')),
  error_message TEXT,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE INDEX idx_organization_active ON organization(is_active);
CREATE INDEX idx_departments_org_active ON departments(organization_id, is_active);
CREATE INDEX idx_employees_org_dept ON employees(organization_id, department_id);
CREATE INDEX idx_employees_status ON employees(employment_status);
CREATE INDEX idx_employees_email ON employees(email_address);
CREATE INDEX idx_role_assignments_employee ON role_assignments(employee_id, is_active);
CREATE INDEX idx_user_permissions_employee ON user_permissions(employee_id, is_active);
CREATE INDEX idx_audit_logs_timestamp ON audit_logs(action_timestamp);
CREATE INDEX idx_audit_logs_employee ON audit_logs(employee_id);

CREATE USER app_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_viewer WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT USAGE ON SCHEMA public TO app_admin, app_user, app_viewer;

GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO app_admin;
GRANT SELECT, INSERT, UPDATE ON organization, departments, employees, role_assignments, user_permissions TO app_user;
GRANT SELECT ON organization, departments, employees, role_assignments, user_permissions TO app_viewer;
GRANT SELECT ON audit_logs TO app_admin;

GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO app_admin, app_user;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO app_viewer;

ALTER DEFAULT PRIVILEGES IN SCHEMA public GRANT SELECT, INSERT, UPDATE, DELETE ON TABLES TO app_admin;
ALTER DEFAULT PRIVILEGES IN SCHEMA public GRANT SELECT, INSERT, UPDATE ON TABLES TO app_user;
ALTER DEFAULT PRIVILEGES IN SCHEMA public GRANT SELECT ON TABLES TO app_viewer;
ALTER DEFAULT PRIVILEGES IN SCHEMA public GRANT USAGE, SELECT ON SEQUENCES TO app_admin, app_user, app_viewer;