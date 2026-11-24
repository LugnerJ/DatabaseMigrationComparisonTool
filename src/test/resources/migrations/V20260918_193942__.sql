DROP TABLE IF EXISTS audit_logs CASCADE;
DROP TABLE IF EXISTS user_permissions CASCADE;
DROP TABLE IF EXISTS resource_access CASCADE;
DROP TABLE IF EXISTS departments CASCADE;
DROP TABLE IF EXISTS employees CASCADE;
DROP USER IF EXISTS app_user;
DROP USER IF EXISTS admin_user;
DROP USER IF EXISTS readonly_user;

CREATE USER app_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER admin_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER readonly_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE departments (
  department_id SERIAL PRIMARY KEY,
  department_name VARCHAR(255) NOT NULL UNIQUE,
  description TEXT,
  budget NUMERIC(15, 2),
  created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
  is_active BOOLEAN NOT NULL DEFAULT TRUE,
  location VARCHAR(255),
  manager_name VARCHAR(255)
);

CREATE TABLE employees (
  employee_id SERIAL PRIMARY KEY,
  first_name VARCHAR(128) NOT NULL,
  last_name VARCHAR(128) NOT NULL,
  email VARCHAR(255) NOT NULL UNIQUE,
  phone_number VARCHAR(20),
  hire_date DATE NOT NULL,
  department_id INTEGER NOT NULL REFERENCES departments(department_id) ON DELETE RESTRICT,
  salary NUMERIC(12, 2),
  job_title VARCHAR(255),
  is_active BOOLEAN NOT NULL DEFAULT TRUE,
  created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
  employee_status VARCHAR(50) DEFAULT 'ACTIVE'
);

CREATE TABLE resource_access (
  access_id SERIAL PRIMARY KEY,
  employee_id INTEGER NOT NULL REFERENCES employees(employee_id) ON DELETE RESTRICT,
  resource_name VARCHAR(255) NOT NULL,
  resource_type VARCHAR(100),
  access_level VARCHAR(50) NOT NULL,
  granted_date TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
  expiration_date TIMESTAMP,
  is_revoked BOOLEAN NOT NULL DEFAULT FALSE,
  revocation_reason TEXT,
  created_by VARCHAR(255),
  approval_status VARCHAR(50) DEFAULT 'PENDING'
);

CREATE TABLE user_permissions (
  permission_id SERIAL PRIMARY KEY,
  employee_id INTEGER NOT NULL REFERENCES employees(employee_id) ON DELETE RESTRICT,
  permission_name VARCHAR(255) NOT NULL,
  permission_category VARCHAR(100),
  can_read BOOLEAN NOT NULL DEFAULT FALSE,
  can_write BOOLEAN NOT NULL DEFAULT FALSE,
  can_delete BOOLEAN NOT NULL DEFAULT FALSE,
  can_execute BOOLEAN NOT NULL DEFAULT FALSE,
  granted_date TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
  granted_by VARCHAR(255),
  is_temporary BOOLEAN NOT NULL DEFAULT FALSE,
  temporary_expiration TIMESTAMP,
  created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE audit_logs (
  log_id SERIAL PRIMARY KEY,
  table_name VARCHAR(255) NOT NULL,
  operation VARCHAR(50) NOT NULL,
  user_name VARCHAR(255) NOT NULL,
  timestamp TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
  old_values TEXT,
  new_values TEXT,
  affected_record_id INTEGER,
  ip_address VARCHAR(45),
  session_id VARCHAR(255),
  status VARCHAR(50) DEFAULT 'SUCCESS',
  error_message TEXT,
  duration_ms INTEGER
);

CREATE INDEX idx_employees_department_id ON employees(department_id);
CREATE INDEX idx_employees_email ON employees(email);
CREATE INDEX idx_employees_hire_date ON employees(hire_date);
CREATE INDEX idx_resource_access_employee_id ON resource_access(employee_id);
CREATE INDEX idx_resource_access_approval_status ON resource_access(approval_status);
CREATE INDEX idx_user_permissions_employee_id ON user_permissions(employee_id);
CREATE INDEX idx_user_permissions_permission_name ON user_permissions(permission_name);
CREATE INDEX idx_audit_logs_timestamp ON audit_logs(timestamp);
CREATE INDEX idx_audit_logs_user_name ON audit_logs(user_name);
CREATE INDEX idx_audit_logs_table_name ON audit_logs(table_name);

GRANT CONNECT ON DATABASE postgres TO app_user;
GRANT CONNECT ON DATABASE postgres TO admin_user;
GRANT CONNECT ON DATABASE postgres TO readonly_user;

GRANT USAGE ON SCHEMA public TO app_user;
GRANT USAGE ON SCHEMA public TO admin_user;
GRANT USAGE ON SCHEMA public TO readonly_user;

GRANT SELECT, INSERT, UPDATE ON departments TO app_user;
GRANT SELECT ON departments TO readonly_user;
GRANT ALL ON departments TO admin_user;

GRANT SELECT, INSERT, UPDATE ON employees TO app_user;
GRANT SELECT ON employees TO readonly_user;
GRANT ALL ON employees TO admin_user;

GRANT SELECT, INSERT, UPDATE ON resource_access TO app_user;
GRANT SELECT ON resource_access TO readonly_user;
GRANT ALL ON resource_access TO admin_user;

GRANT SELECT, INSERT, UPDATE ON user_permissions TO app_user;
GRANT SELECT ON user_permissions TO readonly_user;
GRANT ALL ON user_permissions TO admin_user;

GRANT SELECT ON audit_logs TO readonly_user;
GRANT SELECT, INSERT ON audit_logs TO app_user;
GRANT ALL ON audit_logs TO admin_user;

GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO app_user;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO admin_user;

ALTER DEFAULT PRIVILEGES IN SCHEMA public GRANT SELECT, INSERT, UPDATE ON TABLES TO app_user;
ALTER DEFAULT PRIVILEGES IN SCHEMA public GRANT SELECT ON TABLES TO readonly_user;
ALTER DEFAULT PRIVILEGES IN SCHEMA public GRANT ALL ON TABLES TO admin_user;

ALTER DEFAULT PRIVILEGES IN SCHEMA public GRANT USAGE, SELECT ON SEQUENCES TO app_user;
ALTER DEFAULT PRIVILEGES IN SCHEMA public GRANT USAGE, SELECT ON SEQUENCES TO admin_user;

INSERT INTO departments (department_name, description, budget, location, manager_name) VALUES
('Engineering', 'Software and Hardware Development Department', 500000.00, 'Building A, Floor 3', 'John Smith'),
('Finance', 'Financial Planning and Management Department', 300000.00, 'Building B, Floor 2', 'Sarah Johnson'),
('Human Resources', 'HR and Recruitment Department', 200000.00, 'Building A, Floor 1', 'Michael Brown'),
('Marketing', 'Marketing and Communications Department', 250000.00, 'Building C, Floor 1', 'Emily Davis'),
('Operations', 'Business Operations and Logistics Department', 400000.00, 'Building B, Floor 3', 'Robert Wilson');

INSERT INTO employees (first_name, last_name, email, phone_number, hire_date, department_id, salary, job_title, employee_status) VALUES
('Alice', 'Anderson', 'alice.anderson@company.com', '+1-555-0101', '2020-01-15', 1, 95000.00, 'Senior Software Engineer', 'ACTIVE'),
('Bob', 'Bennett', 'bob.bennett@company.com', '+1-555-0102', '2021-03-20', 1, 85000.00, 'Software Engineer', 'ACTIVE'),
('Carol', 'Carter', 'carol.carter@company.com', '+1-555-0103', '2019-06-10', 2, 80000.00, 'Financial Analyst', 'ACTIVE'),
('David', 'Davidson', 'david.davidson@company.com', '+1-555-0104', '2022-02-01', 3, 70000.00, 'HR Specialist', 'ACTIVE'),
('Emma', 'Evans', 'emma.evans@company.com', '+1-555-0105', '2021-09-15', 4, 75000.00, 'Marketing Manager', 'ACTIVE'),
('Frank', 'Franklin', 'frank.franklin@company.com', '+1-555-0106', '2020-11-08', 5, 88000.00, 'Operations Manager', 'ACTIVE');

INSERT INTO resource_access (employee_id, resource_name, resource_type, access_level, approval_status) VALUES
(1, 'Production Database', 'DATABASE', 'FULL', 'APPROVED'),
(2, 'Development Server', 'SERVER', 'READ_WRITE', 'APPROVED'),
(3, 'Financial Records System', 'APPLICATION', 'READ_WRITE', 'APPROVED'),
(4, 'HR Management Portal', 'APPLICATION', 'FULL', 'APPROVED'),
(5, 'Marketing Automation Tool', 'APPLICATION', 'READ_WRITE', 'APPROVED'),
(6, 'Supply Chain System', 'DATABASE', 'READ_WRITE', 'APPROVED');

INSERT INTO user_permissions (employee_id, permission_name, permission_category, can_read, can_write, can_delete, can_execute, granted_by) VALUES
(1, 'system_admin', 'SYSTEM', TRUE, TRUE, FALSE, TRUE, 'admin'),
(2, 'developer', 'SYSTEM', TRUE, TRUE, FALSE, TRUE, 'admin'),
(3, 'financial_manager', 'BUSINESS', TRUE, TRUE, TRUE, FALSE, 'admin'),
(4, 'hr_manager', 'BUSINESS', TRUE, TRUE, TRUE, FALSE, 'admin'),
(5, 'marketing_manager', 'BUSINESS', TRUE, TRUE, FALSE, FALSE, 'admin'),
(6, 'operations_manager', 'BUSINESS', TRUE, TRUE, FALSE, TRUE, 'admin');