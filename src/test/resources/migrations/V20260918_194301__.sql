DROP TABLE IF EXISTS audit_log CASCADE;
DROP TABLE IF EXISTS user_permissions CASCADE;
DROP TABLE IF EXISTS resource_access CASCADE;
DROP TABLE IF EXISTS department CASCADE;
DROP TABLE IF EXISTS employee CASCADE;
DROP TABLE IF EXISTS company CASCADE;
DROP USER IF EXISTS application_user;
DROP USER IF EXISTS audit_user;
DROP USER IF EXISTS readonly_user;

CREATE USER application_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER audit_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER readonly_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE company (
  company_id SERIAL PRIMARY KEY,
  company_name VARCHAR(255) NOT NULL UNIQUE,
  company_code VARCHAR(50) NOT NULL UNIQUE,
  founded_year INTEGER NOT NULL CHECK (founded_year >= 1800 AND founded_year <= EXTRACT(YEAR FROM CURRENT_DATE)),
  headquarters_city VARCHAR(100) NOT NULL,
  headquarters_country VARCHAR(100) NOT NULL,
  total_employees INTEGER DEFAULT 0 CHECK (total_employees >= 0),
  annual_revenue NUMERIC(15, 2) DEFAULT 0.00 CHECK (annual_revenue >= 0),
  is_active BOOLEAN DEFAULT TRUE,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE department (
  department_id SERIAL PRIMARY KEY,
  company_id INTEGER NOT NULL REFERENCES company(company_id),
  department_name VARCHAR(255) NOT NULL,
  department_code VARCHAR(50) NOT NULL,
  budget_allocation NUMERIC(12, 2) NOT NULL CHECK (budget_allocation > 0),
  manager_name VARCHAR(255),
  location VARCHAR(100),
  is_active BOOLEAN DEFAULT TRUE,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  UNIQUE(company_id, department_code)
);

CREATE TABLE employee (
  employee_id SERIAL PRIMARY KEY,
  company_id INTEGER NOT NULL REFERENCES company(company_id),
  department_id INTEGER NOT NULL REFERENCES department(department_id),
  first_name VARCHAR(100) NOT NULL,
  last_name VARCHAR(100) NOT NULL,
  email_address VARCHAR(255) NOT NULL UNIQUE,
  phone_number VARCHAR(20),
  hire_date DATE NOT NULL CHECK (hire_date <= CURRENT_DATE),
  salary NUMERIC(10, 2) NOT NULL CHECK (salary > 0),
  job_title VARCHAR(150) NOT NULL,
  employment_status VARCHAR(50) DEFAULT 'ACTIVE' CHECK (employment_status IN ('ACTIVE', 'INACTIVE', 'ON_LEAVE', 'TERMINATED')),
  is_manager BOOLEAN DEFAULT FALSE,
  manager_employee_id INTEGER REFERENCES employee(employee_id),
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE resource_access (
  resource_id SERIAL PRIMARY KEY,
  employee_id INTEGER NOT NULL REFERENCES employee(employee_id),
  resource_name VARCHAR(255) NOT NULL,
  resource_type VARCHAR(100) NOT NULL CHECK (resource_type IN ('DATABASE', 'APPLICATION', 'FILE_SYSTEM', 'API', 'NETWORK', 'PHYSICAL')),
  access_level VARCHAR(50) NOT NULL CHECK (access_level IN ('READ', 'WRITE', 'EXECUTE', 'ADMIN', 'DENY')),
  granted_date DATE NOT NULL DEFAULT CURRENT_DATE,
  expiration_date DATE CHECK (expiration_date > granted_date),
  is_active BOOLEAN DEFAULT TRUE,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE user_permissions (
  permission_id SERIAL PRIMARY KEY,
  employee_id INTEGER NOT NULL REFERENCES employee(employee_id),
  permission_name VARCHAR(255) NOT NULL,
  permission_category VARCHAR(100) NOT NULL CHECK (permission_category IN ('ADMIN', 'OPERATIONS', 'FINANCE', 'HUMAN_RESOURCES', 'SECURITY', 'DEVELOPMENT')),
  permission_description TEXT,
  can_create BOOLEAN DEFAULT FALSE,
  can_read BOOLEAN DEFAULT TRUE,
  can_update BOOLEAN DEFAULT FALSE,
  can_delete BOOLEAN DEFAULT FALSE,
  can_approve BOOLEAN DEFAULT FALSE,
  grant_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  revoke_date TIMESTAMP,
  is_active BOOLEAN DEFAULT TRUE CHECK ((revoke_date IS NULL AND is_active = TRUE) OR (revoke_date IS NOT NULL AND is_active = FALSE)),
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  UNIQUE(employee_id, permission_name, permission_category)
);

CREATE TABLE audit_log (
  audit_id SERIAL PRIMARY KEY,
  action_type VARCHAR(50) NOT NULL CHECK (action_type IN ('INSERT', 'UPDATE', 'DELETE', 'SELECT', 'LOGIN', 'LOGOUT', 'PERMISSION_GRANT', 'PERMISSION_REVOKE')),
  table_name VARCHAR(100),
  record_id INTEGER,
  employee_id INTEGER REFERENCES employee(employee_id),
  old_values TEXT,
  new_values TEXT,
  change_reason VARCHAR(500),
  performed_by VARCHAR(255),
  performed_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  ip_address VARCHAR(45),
  user_agent TEXT,
  transaction_id VARCHAR(100) UNIQUE
);

CREATE INDEX idx_company_code ON company(company_code);
CREATE INDEX idx_department_company ON department(company_id);
CREATE INDEX idx_employee_company ON employee(company_id);
CREATE INDEX idx_employee_department ON employee(department_id);
CREATE INDEX idx_employee_email ON employee(email_address);
CREATE INDEX idx_employee_manager ON employee(manager_employee_id);
CREATE INDEX idx_resource_employee ON resource_access(employee_id);
CREATE INDEX idx_resource_type ON resource_access(resource_type);
CREATE INDEX idx_permission_employee ON user_permissions(employee_id);
CREATE INDEX idx_permission_category ON user_permissions(permission_category);
CREATE INDEX idx_audit_employee ON audit_log(employee_id);
CREATE INDEX idx_audit_action ON audit_log(action_type);
CREATE INDEX idx_audit_timestamp ON audit_log(performed_at);
CREATE INDEX idx_audit_table ON audit_log(table_name);

GRANT CONNECT ON DATABASE postgres TO application_user;
GRANT USAGE ON SCHEMA public TO application_user;
GRANT USAGE ON SCHEMA public TO readonly_user;
GRANT USAGE ON SCHEMA public TO audit_user;

GRANT SELECT, INSERT, UPDATE ON company TO application_user;
GRANT SELECT, INSERT, UPDATE ON department TO application_user;
GRANT SELECT, INSERT, UPDATE ON employee TO application_user;
GRANT SELECT, INSERT, UPDATE ON resource_access TO application_user;
GRANT SELECT, INSERT, UPDATE ON user_permissions TO application_user;
GRANT SELECT, INSERT ON audit_log TO application_user;

GRANT SELECT ON company TO readonly_user;
GRANT SELECT ON department TO readonly_user;
GRANT SELECT ON employee TO readonly_user;
GRANT SELECT ON resource_access TO readonly_user;
GRANT SELECT ON user_permissions TO readonly_user;
GRANT SELECT ON audit_log TO readonly_user;

GRANT SELECT ON company TO audit_user;
GRANT SELECT ON department TO audit_user;
GRANT SELECT ON employee TO audit_user;
GRANT SELECT ON resource_access TO audit_user;
GRANT SELECT ON user_permissions TO audit_user;
GRANT SELECT, INSERT ON audit_log TO audit_user;

GRANT USAGE, SELECT ON SEQUENCE company_company_id_seq TO application_user;
GRANT USAGE, SELECT ON SEQUENCE department_department_id_seq TO application_user;
GRANT USAGE, SELECT ON SEQUENCE employee_employee_id_seq TO application_user;
GRANT USAGE, SELECT ON SEQUENCE resource_access_resource_id_seq TO application_user;
GRANT USAGE, SELECT ON SEQUENCE user_permissions_permission_id_seq TO application_user;
GRANT USAGE, SELECT ON SEQUENCE audit_log_audit_id_seq TO application_user;

GRANT USAGE, SELECT ON SEQUENCE company_company_id_seq TO readonly_user;
GRANT USAGE, SELECT ON SEQUENCE department_department_id_seq TO readonly_user;
GRANT USAGE, SELECT ON SEQUENCE employee_employee_id_seq TO readonly_user;
GRANT USAGE, SELECT ON SEQUENCE resource_access_resource_id_seq TO readonly_user;
GRANT USAGE, SELECT ON SEQUENCE user_permissions_permission_id_seq TO readonly_user;
GRANT USAGE, SELECT ON SEQUENCE audit_log_audit_id_seq TO readonly_user;

GRANT USAGE, SELECT ON SEQUENCE audit_log_audit_id_seq TO audit_user;

ALTER DEFAULT PRIVILEGES IN SCHEMA public GRANT SELECT ON TABLES TO readonly_user;
ALTER DEFAULT PRIVILEGES IN SCHEMA public GRANT SELECT ON TABLES TO application_user;

INSERT INTO company (company_name, company_code, founded_year, headquarters_city, headquarters_country, total_employees, annual_revenue, is_active) VALUES ('TechCorp International', 'TECI', 2005, 'San Francisco', 'USA', 1500, 250000000.00, TRUE);
INSERT INTO company (company_name, company_code, founded_year, headquarters_city, headquarters_country, total_employees, annual_revenue, is_active) VALUES ('Global Solutions Ltd', 'GLSL', 1998, 'London', 'United Kingdom', 3200, 450000000.00, TRUE);

INSERT INTO department (company_id, department_name, department_code, budget_allocation, manager_name, location, is_active) VALUES (1, 'Software Development', 'SWDEV', 500000.00, 'John Mitchell', 'San Francisco', TRUE);
INSERT INTO department (company_id, department_name, department_code, budget_allocation, manager_name, location, is_active) VALUES (1, 'Human Resources', 'HRMN', 300000.00, 'Sarah Johnson', 'San Francisco', TRUE);
INSERT INTO department (company_id, department_name, department_code, budget_allocation, manager_name, location, is_active) VALUES (2, 'Operations', 'OPER', 400000.00, 'Michael Brown', 'London', TRUE);

INSERT INTO employee (company_id, department_id, first_name, last_name, email_address, phone_number, hire_date, salary, job_title, employment_status, is_manager, manager_employee_id) VALUES (1, 1, 'John', 'Mitchell', 'john.mitchell@techcorp.com', '+1-415-555-0101', '2008-03-15', 95000.00, 'Engineering Manager', 'ACTIVE', TRUE, NULL);
INSERT INTO employee (company_id, department_id, first_name, last_name, email_address, phone_number, hire_date, salary, job_title, employment_status, is_manager, manager_employee_id) VALUES (1, 1, 'Alice', 'Chen', 'alice.chen@techcorp.com', '+1-415-555-0102', '2015-07-20', 75000.00, 'Senior Developer', 'ACTIVE', FALSE, 1);
INSERT INTO employee (company_id, department_id, first_name, last_name, email_address, phone_number, hire_date, salary, job_title, employment_status, is_manager, manager_employee_id) VALUES (1, 2, 'Sarah', 'Johnson', 'sarah.johnson@techcorp.com', '+1-415-555-0103', '2010-01-10', 85000.00, 'HR Manager', 'ACTIVE', TRUE, NULL);
INSERT INTO employee (company_id, department_id, first_name, last_name, email_address, phone_number, hire_date, salary, job_title, employment_status, is_manager, manager_employee_id) VALUES (2, 3, 'Michael', 'Brown', 'michael.brown@globalsolutions.com', '+44-20-7946-0958', '2012-05-08', 90000.00, 'Operations Director', 'ACTIVE', TRUE, NULL);

INSERT INTO resource_access (employee_id, resource_name, resource_type, access_level, granted_date, expiration_date, is_active) VALUES (1, 'Production Database Server', 'DATABASE', 'ADMIN', '2015-08-01', '2025-08-01', TRUE);
INSERT INTO resource_access (employee_id, resource_name, resource_type, access_level, granted_date, expiration_date, is_active) VALUES (2, 'Development Database Server', 'DATABASE', 'WRITE', '2017-03-15', '2026-03-15', TRUE);
INSERT INTO resource_access (employee_id, resource_name, resource_type, access_level, granted_date, expiration_date, is_active) VALUES (3, 'HR Management System', 'APPLICATION', 'ADMIN', '2018-02-01', '2025-02-01', TRUE);
INSERT INTO resource_access (employee_id, resource_name, resource_type, access_level, granted_date, expiration_date, is_active) VALUES (4, 'Operations Dashboard', 'APPLICATION', 'READ', '2019-06-10', '2024-06-10', TRUE);

INSERT INTO user_permissions (employee_id, permission_name, permission_category, permission_description, can_create, can_read, can_update, can_delete, can_approve, is_active) VALUES (1, 'System Administrator', 'ADMIN', 'Full system administration capabilities', TRUE, TRUE, TRUE, TRUE, TRUE, TRUE);
INSERT INTO user_permissions (employee_id, permission_name, permission_category, permission_description, can_create, can_read, can_update, can_delete, can_approve, is_active) VALUES (2, 'Developer Access', 'DEVELOPMENT', 'Standard developer permissions for code repository and builds', TRUE, TRUE, TRUE, FALSE, FALSE, TRUE);
INSERT INTO user_permissions (employee_id, permission_name, permission_category, permission_description, can_create, can_read, can_update, can_delete, can_approve, is_active) VALUES (3, 'HR Administrator', 'HUMAN_RESOURCES', 'Full HR system administration', TRUE, TRUE, TRUE, TRUE, TRUE, TRUE);
INSERT INTO user_permissions (employee_id, permission_name, permission_category, permission_description, can_create, can_read, can_update, can_delete, can_approve, is_active) VALUES (4, 'Operations Manager', 'OPERATIONS', 'Operations team management and reporting', TRUE, TRUE, TRUE, FALSE, TRUE, TRUE);

INSERT INTO audit_log (action_type, table_name, record_id, employee_id, new_values, change_reason, performed_by, ip_address) VALUES ('INSERT', 'company', 1, 1, '{"company_name":"TechCorp International","founded_year":2005}', 'Initial company setup', 'system_admin', '192.168.1.100');
INSERT INTO audit_log (action_type, table_name, record_id, employee_id, new_values, change_reason, performed_by, ip_address) VALUES ('INSERT', 'employee', 1, NULL, '{"first_name":"John","last_name":"Mitchell","job_title":"Engineering Manager"}', 'Employee onboarding', 'sarah.johnson@techcorp.com', '192.168.1.101');