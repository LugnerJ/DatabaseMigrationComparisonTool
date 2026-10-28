DROP DATABASE IF EXISTS complex_migration_db;
CREATE DATABASE complex_migration_db;

DROP ROLE IF EXISTS admin_user;
DROP ROLE IF EXISTS readonly_user;
DROP ROLE IF EXISTS readwrite_user;

CREATE ROLE admin_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1' SUPERUSER CREATEDB CREATEROLE;
CREATE ROLE readonly_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE readwrite_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

GRANT CONNECT ON DATABASE complex_migration_db TO admin_user, readonly_user, readwrite_user;

DROP TABLE IF EXISTS audit_logs;
DROP TABLE IF EXISTS user_sessions;
DROP TABLE IF EXISTS permissions;
DROP TABLE IF EXISTS user_roles;
DROP TABLE IF EXISTS roles;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS company_info;

CREATE TABLE company_info (
  id SERIAL PRIMARY KEY,
  company_name VARCHAR(255) NOT NULL UNIQUE,
  registration_number VARCHAR(50) NOT NULL UNIQUE,
  established_date DATE NOT NULL,
  headquarters_address VARCHAR(500) NOT NULL,
  contact_email VARCHAR(255) NOT NULL,
  phone_number VARCHAR(20),
  website_url VARCHAR(255),
  employee_count_estimate INTEGER,
  annual_revenue NUMERIC(15, 2),
  industry_type VARCHAR(100) NOT NULL,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE departments (
  id SERIAL PRIMARY KEY,
  company_id INTEGER NOT NULL REFERENCES company_info(id),
  department_name VARCHAR(255) NOT NULL,
  department_code VARCHAR(50) NOT NULL UNIQUE,
  manager_name VARCHAR(255),
  budget_allocation NUMERIC(12, 2),
  location VARCHAR(255),
  description TEXT,
  established_date DATE DEFAULT CURRENT_DATE,
  is_operational BOOLEAN DEFAULT TRUE,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
  id SERIAL PRIMARY KEY,
  employee_id_code VARCHAR(50) NOT NULL UNIQUE,
  first_name VARCHAR(100) NOT NULL,
  last_name VARCHAR(100) NOT NULL,
  email_address VARCHAR(255) NOT NULL UNIQUE,
  phone_number VARCHAR(20),
  date_of_birth DATE,
  department_id INTEGER NOT NULL REFERENCES departments(id),
  job_title VARCHAR(150) NOT NULL,
  employment_status VARCHAR(50) DEFAULT 'ACTIVE',
  salary NUMERIC(10, 2),
  hire_date DATE NOT NULL,
  contract_end_date DATE,
  manager_id INTEGER REFERENCES employees(id),
  work_location VARCHAR(255),
  is_remote BOOLEAN DEFAULT FALSE,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE roles (
  id SERIAL PRIMARY KEY,
  role_name VARCHAR(100) NOT NULL UNIQUE,
  role_code VARCHAR(50) NOT NULL UNIQUE,
  description TEXT,
  access_level INTEGER,
  is_system_role BOOLEAN DEFAULT FALSE,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE user_roles (
  id SERIAL PRIMARY KEY,
  employee_id INTEGER NOT NULL REFERENCES employees(id),
  role_id INTEGER NOT NULL REFERENCES roles(id),
  assigned_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  expiration_date TIMESTAMP,
  assigned_by VARCHAR(100),
  reason_for_assignment TEXT,
  is_active BOOLEAN DEFAULT TRUE,
  UNIQUE(employee_id, role_id)
);

CREATE TABLE permissions (
  id SERIAL PRIMARY KEY,
  role_id INTEGER NOT NULL REFERENCES roles(id),
  permission_name VARCHAR(100) NOT NULL,
  permission_code VARCHAR(50) NOT NULL,
  resource_type VARCHAR(100) NOT NULL,
  action_allowed VARCHAR(100) NOT NULL,
  description TEXT,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  UNIQUE(role_id, permission_code)
);

CREATE TABLE user_sessions (
  id SERIAL PRIMARY KEY,
  employee_id INTEGER NOT NULL REFERENCES employees(id),
  session_token VARCHAR(500) NOT NULL UNIQUE,
  login_timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  logout_timestamp TIMESTAMP,
  user_agent TEXT,
  session_status VARCHAR(50) DEFAULT 'ACTIVE',
  last_activity TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  is_mobile_session BOOLEAN DEFAULT FALSE
);

CREATE TABLE audit_logs (
  id SERIAL PRIMARY KEY,
  employee_id INTEGER REFERENCES employees(id),
  action_performed VARCHAR(255) NOT NULL,
  affected_table VARCHAR(100) NOT NULL,
  affected_record_id INTEGER,
  old_values TEXT,
  new_values TEXT,
  timestamp_of_action TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  status_code VARCHAR(10),
  description TEXT
);

ALTER TABLE company_info OWNER TO admin_user;
ALTER TABLE departments OWNER TO admin_user;
ALTER TABLE employees OWNER TO admin_user;
ALTER TABLE roles OWNER TO admin_user;
ALTER TABLE user_roles OWNER TO admin_user;
ALTER TABLE permissions OWNER TO admin_user;
ALTER TABLE user_sessions OWNER TO admin_user;
ALTER TABLE audit_logs OWNER TO admin_user;

GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO readwrite_user;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO readonly_user;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO readwrite_user;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO readonly_user;

INSERT INTO company_info (company_name, registration_number, established_date, headquarters_address, contact_email, phone_number, website_url, employee_count_estimate, annual_revenue, industry_type) VALUES ('TechCorp Global Solutions', 'REG-2024-001', '2015-03-15', '123 Innovation Drive, Silicon Valley, CA 94025', 'contact@techcorp.com', '+1-408-555-0100', 'https://www.techcorp.com', 500, 125000000.00, 'Information Technology');

INSERT INTO departments (company_id, department_name, department_code, manager_name, budget_allocation, location, description) VALUES (1, 'Software Development', 'DEV-001', 'John Smith', 750000.00, 'Building A, Floor 3', 'Responsible for all software product development and maintenance');

INSERT INTO departments (company_id, department_name, department_code, manager_name, budget_allocation, location, description) VALUES (1, 'Human Resources', 'HR-001', 'Sarah Johnson', 250000.00, 'Building A, Floor 1', 'Manages recruitment, payroll, and employee relations');

INSERT INTO roles (role_name, role_code, description, access_level, is_system_role) VALUES ('System Administrator', 'ADMIN', 'Full system access and configuration rights', 10, TRUE);
INSERT INTO roles (role_name, role_code, description, access_level, is_system_role) VALUES ('Manager', 'MGR', 'Management and team oversight capabilities', 7, FALSE);
INSERT INTO roles (role_name, role_code, description, access_level, is_system_role) VALUES ('Employee', 'EMP', 'Standard employee access level', 3, FALSE);
INSERT INTO roles (role_name, role_code, description, access_level, is_system_role) VALUES ('Auditor', 'AUDIT', 'Read-only access for compliance and auditing', 4, FALSE);

INSERT INTO permissions (role_id, permission_name, permission_code, resource_type, action_allowed, description) VALUES (1, 'Create User', 'PERM_CREATE_USER', 'USERS', 'CREATE', 'Permission to create new user accounts');
INSERT INTO permissions (role_id, permission_name, permission_code, resource_type, action_allowed, description) VALUES (1, 'Delete User', 'PERM_DELETE_USER', 'USERS', 'DELETE', 'Permission to delete user accounts');
INSERT INTO permissions (role_id, permission_name, permission_code, resource_type, action_allowed, description) VALUES (1, 'Modify System Settings', 'PERM_SYS_CONFIG', 'SYSTEM', 'WRITE', 'Permission to modify system configuration');
INSERT INTO permissions (role_id, permission_name, permission_code, resource_type, action_allowed, description) VALUES (2, 'View Reports', 'PERM_VIEW_REPORTS', 'REPORTS', 'READ', 'Permission to access and view reports');
INSERT INTO permissions (role_id, permission_name, permission_code, resource_type, action_allowed, description) VALUES (2, 'Manage Team', 'PERM_MANAGE_TEAM', 'EMPLOYEES', 'WRITE', 'Permission to manage team member information');
INSERT INTO permissions (role_id, permission_name, permission_code, resource_type, action_allowed, description) VALUES (3, 'View Profile', 'PERM_VIEW_PROFILE', 'PROFILE', 'READ', 'Permission to view personal profile');
INSERT INTO permissions (role_id, permission_name, permission_code, resource_type, action_allowed, description) VALUES (4, 'Audit Logs', 'PERM_AUDIT_LOGS', 'AUDIT', 'READ', 'Permission to access audit logs');

CREATE INDEX idx_employees_department ON employees(department_id);
CREATE INDEX idx_employees_email ON employees(email_address);
CREATE INDEX idx_employees_status ON employees(employment_status);
CREATE INDEX idx_user_roles_employee ON user_roles(employee_id);
CREATE INDEX idx_user_roles_role ON user_roles(role_id);
CREATE INDEX idx_permissions_role ON permissions(role_id);
CREATE INDEX idx_audit_logs_employee ON audit_logs(employee_id);
CREATE INDEX idx_audit_logs_timestamp ON audit_logs(timestamp_of_action);
CREATE INDEX idx_user_sessions_employee ON user_sessions(employee_id);
CREATE INDEX idx_user_sessions_status ON user_sessions(session_status);