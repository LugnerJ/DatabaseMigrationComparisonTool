DROP TABLE IF EXISTS audit_log CASCADE;
DROP TABLE IF EXISTS user_permissions CASCADE;
DROP TABLE IF EXISTS resource_access CASCADE;
DROP TABLE IF EXISTS department CASCADE;
DROP TABLE IF EXISTS employee CASCADE;
DROP TABLE IF EXISTS company CASCADE;
DROP USER IF EXISTS app_user;
DROP USER IF EXISTS audit_user;
DROP USER IF EXISTS readonly_user;

CREATE USER app_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER audit_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER readonly_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE company (
  company_id SERIAL PRIMARY KEY,
  company_name VARCHAR(255) NOT NULL UNIQUE,
  company_registration_number VARCHAR(100) NOT NULL UNIQUE,
  company_founded_date DATE NOT NULL,
  company_country VARCHAR(100) NOT NULL,
  company_tax_id VARCHAR(100) NOT NULL UNIQUE,
  company_email_domain VARCHAR(255) NOT NULL UNIQUE,
  company_headquarters_address VARCHAR(500) NOT NULL,
  company_phone_number VARCHAR(20) NOT NULL,
  company_website_url VARCHAR(255),
  company_industry_classification VARCHAR(100) NOT NULL,
  company_employee_count INTEGER CHECK (company_employee_count > 0),
  company_annual_revenue NUMERIC(15, 2),
  company_description TEXT,
  company_status VARCHAR(50) DEFAULT 'active' CHECK (company_status IN ('active', 'inactive', 'suspended')),
  company_created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  company_updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE department (
  department_id SERIAL PRIMARY KEY,
  company_id INTEGER NOT NULL REFERENCES company(company_id),
  department_name VARCHAR(255) NOT NULL,
  department_code VARCHAR(50) NOT NULL,
  department_manager_id INTEGER,
  department_budget NUMERIC(12, 2),
  department_location VARCHAR(255),
  department_description TEXT,
  department_status VARCHAR(50) DEFAULT 'active' CHECK (department_status IN ('active', 'inactive', 'archived')),
  department_created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  department_updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  UNIQUE (company_id, department_code)
);

CREATE TABLE employee (
  employee_id SERIAL PRIMARY KEY,
  company_id INTEGER NOT NULL REFERENCES company(company_id),
  department_id INTEGER NOT NULL REFERENCES department(department_id),
  employee_first_name VARCHAR(100) NOT NULL,
  employee_last_name VARCHAR(100) NOT NULL,
  employee_email VARCHAR(255) NOT NULL UNIQUE,
  employee_phone_number VARCHAR(20),
  employee_date_of_birth DATE,
  employee_hire_date DATE NOT NULL,
  employee_job_title VARCHAR(100) NOT NULL,
  employee_salary NUMERIC(10, 2) NOT NULL CHECK (employee_salary > 0),
  employee_social_security_number VARCHAR(50) UNIQUE,
  employee_address VARCHAR(500),
  employee_city VARCHAR(100),
  employee_postal_code VARCHAR(20),
  employee_employment_status VARCHAR(50) DEFAULT 'active' CHECK (employee_employment_status IN ('active', 'inactive', 'on_leave', 'terminated', 'retired')),
  employee_employment_type VARCHAR(50) NOT NULL CHECK (employee_employment_type IN ('full_time', 'part_time', 'contract', 'temporary')),
  employee_performance_rating NUMERIC(3, 1) CHECK (employee_performance_rating >= 1.0 AND employee_performance_rating <= 5.0),
  employee_created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  employee_updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE resource_access (
  access_id SERIAL PRIMARY KEY,
  employee_id INTEGER NOT NULL REFERENCES employee(employee_id),
  resource_name VARCHAR(255) NOT NULL,
  resource_type VARCHAR(100) NOT NULL CHECK (resource_type IN ('database', 'application', 'file_system', 'api', 'service', 'infrastructure')),
  access_level VARCHAR(50) NOT NULL CHECK (access_level IN ('read_only', 'read_write', 'admin', 'execute', 'delete')),
  access_grant_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  access_expiration_date TIMESTAMP,
  access_reason TEXT NOT NULL,
  access_approver_id INTEGER REFERENCES employee(employee_id),
  access_status VARCHAR(50) DEFAULT 'active' CHECK (access_status IN ('active', 'inactive', 'pending_approval', 'revoked', 'expired')),
  access_created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  access_updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE user_permissions (
  permission_id SERIAL PRIMARY KEY,
  employee_id INTEGER NOT NULL REFERENCES employee(employee_id),
  permission_name VARCHAR(255) NOT NULL,
  permission_category VARCHAR(100) NOT NULL CHECK (permission_category IN ('system', 'module', 'feature', 'data', 'reporting')),
  permission_description TEXT,
  permission_granted_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  permission_expiration_date TIMESTAMP,
  permission_approver_id INTEGER REFERENCES employee(employee_id),
  permission_status VARCHAR(50) DEFAULT 'granted' CHECK (permission_status IN ('granted', 'revoked', 'pending', 'expired', 'conditional')),
  permission_created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  permission_updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  UNIQUE (employee_id, permission_name, permission_category)
);

CREATE TABLE audit_log (
  audit_id BIGSERIAL PRIMARY KEY,
  table_name VARCHAR(255) NOT NULL,
  record_id INTEGER NOT NULL,
  action_performed VARCHAR(50) NOT NULL CHECK (action_performed IN ('INSERT', 'UPDATE', 'DELETE', 'TRUNCATE', 'SELECT', 'GRANT', 'REVOKE')),
  performed_by_employee_id INTEGER REFERENCES employee(employee_id),
  performed_by_username VARCHAR(100),
  action_timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  old_values TEXT,
  new_values TEXT,
  affected_columns VARCHAR(500),
  change_reason TEXT,
  ip_address VARCHAR(45),
  session_id VARCHAR(255),
  audit_status VARCHAR(50) DEFAULT 'completed' CHECK (audit_status IN ('pending', 'completed', 'flagged', 'archived')),
  audit_created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE INDEX idx_company_status ON company(company_status) WHERE company_status = 'active';
CREATE INDEX idx_company_created_at ON company(company_created_at);
CREATE INDEX idx_department_company_id ON department(company_id);
CREATE INDEX idx_department_status ON department(department_status);
CREATE INDEX idx_employee_company_id ON employee(company_id);
CREATE INDEX idx_employee_department_id ON employee(department_id);
CREATE INDEX idx_employee_email ON employee(employee_email);
CREATE INDEX idx_employee_employment_status ON employee(employee_employment_status);
CREATE INDEX idx_employee_hire_date ON employee(employee_hire_date);
CREATE INDEX idx_resource_access_employee_id ON resource_access(employee_id);
CREATE INDEX idx_resource_access_resource_type ON resource_access(resource_type);
CREATE INDEX idx_resource_access_access_status ON resource_access(access_status);
CREATE INDEX idx_user_permissions_employee_id ON user_permissions(employee_id);
CREATE INDEX idx_user_permissions_permission_status ON user_permissions(permission_status);
CREATE INDEX idx_audit_log_table_name ON audit_log(table_name);
CREATE INDEX idx_audit_log_action_timestamp ON audit_log(action_timestamp);
CREATE INDEX idx_audit_log_performed_by_employee_id ON audit_log(performed_by_employee_id);

GRANT CONNECT ON DATABASE postgres TO app_user;
GRANT USAGE ON SCHEMA public TO app_user;
GRANT SELECT, INSERT, UPDATE ON company TO app_user;
GRANT SELECT, INSERT, UPDATE ON department TO app_user;
GRANT SELECT, INSERT, UPDATE ON employee TO app_user;
GRANT SELECT, INSERT, UPDATE ON resource_access TO app_user;
GRANT SELECT, INSERT, UPDATE ON user_permissions TO app_user;
GRANT USAGE ON SEQUENCE company_company_id_seq TO app_user;
GRANT USAGE ON SEQUENCE department_department_id_seq TO app_user;
GRANT USAGE ON SEQUENCE employee_employee_id_seq TO app_user;
GRANT USAGE ON SEQUENCE resource_access_access_id_seq TO app_user;
GRANT USAGE ON SEQUENCE user_permissions_permission_id_seq TO app_user;

GRANT CONNECT ON DATABASE postgres TO audit_user;
GRANT USAGE ON SCHEMA public TO audit_user;
GRANT SELECT ON company TO audit_user;
GRANT SELECT ON department TO audit_user;
GRANT SELECT ON employee TO audit_user;
GRANT SELECT ON resource_access TO audit_user;
GRANT SELECT ON user_permissions TO audit_user;
GRANT SELECT, INSERT ON audit_log TO audit_user;
GRANT USAGE ON SEQUENCE audit_log_audit_id_seq TO audit_user;

GRANT CONNECT ON DATABASE postgres TO readonly_user;
GRANT USAGE ON SCHEMA public TO readonly_user;
GRANT SELECT ON company TO readonly_user;
GRANT SELECT ON department TO readonly_user;
GRANT SELECT ON employee TO readonly_user;
GRANT SELECT ON resource_access TO readonly_user;
GRANT SELECT ON user_permissions TO readonly_user;
GRANT SELECT ON audit_log TO readonly_user;

ALTER DEFAULT PRIVILEGES IN SCHEMA public GRANT SELECT ON TABLES TO readonly_user;
ALTER DEFAULT PRIVILEGES IN SCHEMA public GRANT SELECT, INSERT, UPDATE ON TABLES TO app_user;
ALTER DEFAULT PRIVILEGES IN SCHEMA public GRANT SELECT, INSERT ON TABLES TO audit_user;