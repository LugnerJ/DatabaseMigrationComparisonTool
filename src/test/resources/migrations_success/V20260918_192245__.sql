DROP TABLE IF EXISTS audit_log CASCADE;
DROP TABLE IF EXISTS user_permissions CASCADE;
DROP TABLE IF EXISTS resource_access CASCADE;
DROP TABLE IF EXISTS department CASCADE;
DROP TABLE IF EXISTS employee CASCADE;
DROP TABLE IF EXISTS company CASCADE;
DROP USER IF EXISTS app_user;
DROP USER IF EXISTS report_user;
DROP USER IF EXISTS admin_user;

CREATE USER app_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER report_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER admin_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE company (
  company_id BIGSERIAL PRIMARY KEY,
  company_name VARCHAR(255) NOT NULL UNIQUE,
  company_code VARCHAR(50) NOT NULL UNIQUE,
  founded_date DATE NOT NULL,
  headquarters_location VARCHAR(255),
  annual_revenue NUMERIC(15, 2),
  employee_count INTEGER,
  industry_sector VARCHAR(100),
  registration_number VARCHAR(100) UNIQUE,
  tax_identifier VARCHAR(50),
  created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE department (
  department_id BIGSERIAL PRIMARY KEY,
  company_id BIGINT NOT NULL REFERENCES company(company_id),
  department_name VARCHAR(255) NOT NULL,
  department_code VARCHAR(50) NOT NULL,
  budget_allocation NUMERIC(12, 2),
  manager_name VARCHAR(255),
  location VARCHAR(255),
  description TEXT,
  active BOOLEAN DEFAULT TRUE,
  created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
  UNIQUE(company_id, department_code)
);

CREATE TABLE employee (
  employee_id BIGSERIAL PRIMARY KEY,
  company_id BIGINT NOT NULL REFERENCES company(company_id),
  department_id BIGINT NOT NULL REFERENCES department(department_id),
  first_name VARCHAR(100) NOT NULL,
  last_name VARCHAR(100) NOT NULL,
  email_address VARCHAR(255) NOT NULL UNIQUE,
  phone_number VARCHAR(20),
  date_of_birth DATE,
  hire_date DATE NOT NULL,
  job_title VARCHAR(150),
  employment_status VARCHAR(50) DEFAULT 'ACTIVE',
  salary NUMERIC(12, 2),
  supervisor_id BIGINT REFERENCES employee(employee_id),
  address_street VARCHAR(255),
  address_city VARCHAR(100),
  address_state VARCHAR(100),
  address_postal_code VARCHAR(20),
  address_country VARCHAR(100),
  created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE resource_access (
  access_id BIGSERIAL PRIMARY KEY,
  employee_id BIGINT NOT NULL REFERENCES employee(employee_id),
  resource_name VARCHAR(255) NOT NULL,
  resource_type VARCHAR(50) NOT NULL,
  access_level VARCHAR(50) NOT NULL,
  granted_date TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
  expiration_date TIMESTAMP WITH TIME ZONE,
  granted_by BIGINT REFERENCES employee(employee_id),
  reason_for_access TEXT,
  is_active BOOLEAN DEFAULT TRUE,
  created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE user_permissions (
  permission_id BIGSERIAL PRIMARY KEY,
  employee_id BIGINT NOT NULL REFERENCES employee(employee_id),
  permission_name VARCHAR(255) NOT NULL,
  permission_category VARCHAR(100),
  module_name VARCHAR(100),
  permission_value VARCHAR(50),
  granted_date TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
  expiration_date TIMESTAMP WITH TIME ZONE,
  granted_by BIGINT REFERENCES employee(employee_id),
  can_delegate BOOLEAN DEFAULT FALSE,
  description TEXT,
  created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
  UNIQUE(employee_id, permission_name, module_name)
);

CREATE TABLE audit_log (
  audit_id BIGSERIAL PRIMARY KEY,
  employee_id BIGINT REFERENCES employee(employee_id),
  action_type VARCHAR(100) NOT NULL,
  resource_type VARCHAR(100),
  resource_id BIGINT,
  change_details JSON,
  ip_address VARCHAR(45),
  user_agent TEXT,
  status VARCHAR(50),
  error_message TEXT,
  audit_timestamp TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE INDEX idx_company_code ON company(company_code);
CREATE INDEX idx_department_company ON department(company_id);
CREATE INDEX idx_employee_company ON employee(company_id);
CREATE INDEX idx_employee_department ON employee(department_id);
CREATE INDEX idx_employee_email ON employee(email_address);
CREATE INDEX idx_resource_employee ON resource_access(employee_id);
CREATE INDEX idx_permission_employee ON user_permissions(employee_id);
CREATE INDEX idx_audit_employee ON audit_log(employee_id);
CREATE INDEX idx_audit_timestamp ON audit_log(audit_timestamp);

GRANT USAGE ON SCHEMA public TO app_user;
GRANT USAGE ON SCHEMA public TO report_user;
GRANT USAGE ON SCHEMA public TO admin_user;

GRANT SELECT, INSERT, UPDATE ON company TO app_user;
GRANT SELECT, INSERT, UPDATE ON department TO app_user;
GRANT SELECT, INSERT, UPDATE ON employee TO app_user;
GRANT SELECT, INSERT, UPDATE ON resource_access TO app_user;
GRANT SELECT, INSERT, UPDATE ON user_permissions TO app_user;

GRANT SELECT ON company TO report_user;
GRANT SELECT ON department TO report_user;
GRANT SELECT ON employee TO report_user;
GRANT SELECT ON resource_access TO report_user;
GRANT SELECT ON user_permissions TO report_user;
GRANT SELECT ON audit_log TO report_user;

GRANT ALL PRIVILEGES ON company TO admin_user;
GRANT ALL PRIVILEGES ON department TO admin_user;
GRANT ALL PRIVILEGES ON employee TO admin_user;
GRANT ALL PRIVILEGES ON resource_access TO admin_user;
GRANT ALL PRIVILEGES ON user_permissions TO admin_user;
GRANT ALL PRIVILEGES ON audit_log TO admin_user;

GRANT ALL PRIVILEGES ON ALL SEQUENCES IN SCHEMA public TO admin_user;
GRANT ALL PRIVILEGES ON ALL SEQUENCES IN SCHEMA public TO app_user;

ALTER DEFAULT PRIVILEGES IN SCHEMA public GRANT SELECT ON TABLES TO report_user;
ALTER DEFAULT PRIVILEGES IN SCHEMA public GRANT SELECT, INSERT, UPDATE ON TABLES TO app_user;
ALTER DEFAULT PRIVILEGES IN SCHEMA public GRANT ALL PRIVILEGES ON TABLES TO admin_user;