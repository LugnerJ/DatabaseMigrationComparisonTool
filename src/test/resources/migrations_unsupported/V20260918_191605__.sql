DROP TABLE IF EXISTS audit_logs CASCADE;
DROP TABLE IF EXISTS user_roles CASCADE;
DROP TABLE IF EXISTS permissions CASCADE;
DROP TABLE IF EXISTS role_definitions CASCADE;
DROP TABLE IF EXISTS user_accounts CASCADE;
DROP TABLE IF EXISTS department CASCADE;
DROP TABLE IF EXISTS organization CASCADE;
DROP USER IF EXISTS app_admin;
DROP USER IF EXISTS app_readonly;
DROP USER IF EXISTS app_data_processor;

CREATE TABLE organization (
  id SERIAL PRIMARY KEY,
  name VARCHAR(255) NOT NULL UNIQUE,
  description TEXT,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  is_active BOOLEAN DEFAULT TRUE,
  headquarters_city VARCHAR(100),
  employee_count INTEGER,
  annual_revenue NUMERIC(15, 2),
  tax_id VARCHAR(50) UNIQUE
);

CREATE TABLE department (
  id SERIAL PRIMARY KEY,
  organization_id INTEGER NOT NULL REFERENCES organization(id),
  name VARCHAR(255) NOT NULL,
  description TEXT,
  budget NUMERIC(12, 2),
  manager_name VARCHAR(255),
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  is_operational BOOLEAN DEFAULT TRUE,
  UNIQUE(organization_id, name)
);

CREATE TABLE user_accounts (
  id SERIAL PRIMARY KEY,
  username VARCHAR(100) NOT NULL UNIQUE,
  email VARCHAR(255) NOT NULL UNIQUE,
  full_name VARCHAR(255) NOT NULL,
  department_id INTEGER REFERENCES department(id),
  organization_id INTEGER NOT NULL REFERENCES organization(id),
  password_hash VARCHAR(255) NOT NULL,
  last_login TIMESTAMP,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  is_active BOOLEAN DEFAULT TRUE,
  is_locked BOOLEAN DEFAULT FALSE,
  failed_login_attempts INTEGER DEFAULT 0,
  phone_number VARCHAR(20),
  address TEXT,
  job_title VARCHAR(150)
);

CREATE TABLE role_definitions (
  id SERIAL PRIMARY KEY,
  role_name VARCHAR(100) NOT NULL UNIQUE,
  description TEXT,
  privilege_level INTEGER NOT NULL CHECK (privilege_level BETWEEN 1 AND 10),
  can_edit_users BOOLEAN DEFAULT FALSE,
  can_delete_users BOOLEAN DEFAULT FALSE,
  can_view_reports BOOLEAN DEFAULT FALSE,
  can_approve_changes BOOLEAN DEFAULT FALSE,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  is_system_role BOOLEAN DEFAULT FALSE
);

CREATE TABLE permissions (
  id SERIAL PRIMARY KEY,
  role_id INTEGER NOT NULL REFERENCES role_definitions(id),
  resource_name VARCHAR(255) NOT NULL,
  action_type VARCHAR(50) NOT NULL,
  granted_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  granted_by_user_id INTEGER REFERENCES user_accounts(id),
  expiry_date TIMESTAMP,
  is_conditional BOOLEAN DEFAULT FALSE,
  condition_expression TEXT,
  UNIQUE(role_id, resource_name, action_type)
);

CREATE TABLE user_roles (
  id SERIAL PRIMARY KEY,
  user_id INTEGER NOT NULL REFERENCES user_accounts(id),
  role_id INTEGER NOT NULL REFERENCES role_definitions(id),
  assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  assigned_by_user_id INTEGER REFERENCES user_accounts(id),
  expiry_date TIMESTAMP,
  is_primary BOOLEAN DEFAULT FALSE,
  UNIQUE(user_id, role_id)
);

CREATE TABLE audit_logs (
  id BIGSERIAL PRIMARY KEY,
  user_id INTEGER REFERENCES user_accounts(id),
  action VARCHAR(255) NOT NULL,
  table_name VARCHAR(100) NOT NULL,
  record_id INTEGER,
  old_values TEXT,
  new_values TEXT,
  ip_address VARCHAR(45),
  user_agent TEXT,
  timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  status VARCHAR(50),
  error_message TEXT
);

CREATE INDEX idx_audit_logs_user_id ON audit_logs(user_id);
CREATE INDEX idx_audit_logs_timestamp ON audit_logs(timestamp);
CREATE INDEX idx_audit_logs_table_name ON audit_logs(table_name);
CREATE INDEX idx_user_accounts_organization_id ON user_accounts(organization_id);
CREATE INDEX idx_user_accounts_department_id ON user_accounts(department_id);
CREATE INDEX idx_department_organization_id ON department(organization_id);
CREATE INDEX idx_user_roles_user_id ON user_roles(user_id);
CREATE INDEX idx_user_roles_role_id ON user_roles(role_id);
CREATE INDEX idx_permissions_role_id ON permissions(role_id);

CREATE USER app_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_readonly WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_data_processor WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT CONNECT ON DATABASE postgres TO app_admin;
GRANT CONNECT ON DATABASE postgres TO app_readonly;
GRANT CONNECT ON DATABASE postgres TO app_data_processor;

GRANT USAGE ON SCHEMA public TO app_admin;
GRANT USAGE ON SCHEMA public TO app_readonly;
GRANT USAGE ON SCHEMA public TO app_data_processor;

GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA public TO app_admin;
GRANT ALL PRIVILEGES ON ALL SEQUENCES IN SCHEMA public TO app_admin;

GRANT SELECT ON organization TO app_readonly;
GRANT SELECT ON department TO app_readonly;
GRANT SELECT ON user_accounts TO app_readonly;
GRANT SELECT ON role_definitions TO app_readonly;
GRANT SELECT ON permissions TO app_readonly;
GRANT SELECT ON user_roles TO app_readonly;
GRANT SELECT ON audit_logs TO app_readonly;

GRANT SELECT, INSERT, UPDATE ON organization TO app_data_processor;
GRANT SELECT, INSERT, UPDATE ON department TO app_data_processor;
GRANT SELECT, INSERT, UPDATE ON user_accounts TO app_data_processor;
GRANT SELECT, INSERT ON audit_logs TO app_data_processor;
GRANT SELECT ON role_definitions TO app_data_processor;
GRANT SELECT ON permissions TO app_data_processor;
GRANT SELECT ON user_roles TO app_data_processor;

GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO app_readonly;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO app_data_processor;

ALTER DEFAULT PRIVILEGES IN SCHEMA public GRANT SELECT ON TABLES TO app_readonly;
ALTER DEFAULT PRIVILEGES IN SCHEMA public GRANT SELECT, INSERT, UPDATE ON TABLES TO app_data_processor;

INSERT INTO organization (name, description, headquarters_city, employee_count, annual_revenue, tax_id) VALUES
('TechCorp International', 'A leading technology solutions provider specializing in enterprise software and cloud infrastructure', 'San Francisco', 5000, 250000000.00, 'TC-2024-001'),
('DataSystems Ltd', 'Data analytics and business intelligence solutions for financial institutions and corporations', 'London', 3500, 180000000.00, 'DS-2024-002'),
('InnovateLabs Inc', 'Research and development focused on artificial intelligence and machine learning applications', 'Boston', 1200, 85000000.00, 'IL-2024-003');

INSERT INTO department (organization_id, name, description, budget, manager_name, is_operational) VALUES
(1, 'Engineering', 'Software development and infrastructure management', 5000000.00, 'John Mitchell', TRUE),
(1, 'Sales and Marketing', 'Customer acquisition and brand management', 2500000.00, 'Sarah Johnson', TRUE),
(1, 'Human Resources', 'Employee management and recruitment', 1200000.00, 'Emily Rodriguez', TRUE),
(2, 'Analytics Team', 'Data processing and statistical analysis', 3200000.00, 'David Chen', TRUE),
(2, 'Client Services', 'Customer support and account management', 1800000.00, 'Patricia Williams', TRUE),
(3, 'Research Team', 'AI and ML research and development', 4500000.00, 'Dr. Alexander Schmidt', TRUE);

INSERT INTO role_definitions (role_name, description, privilege_level, can_edit_users, can_delete_users, can_view_reports, can_approve_changes, is_system_role) VALUES
('Super Administrator', 'Full system access with all privileges and oversight capabilities', 10, TRUE, TRUE, TRUE, TRUE, TRUE),
('System Administrator', 'Administrative access to system configuration and user management', 9, TRUE, FALSE, TRUE, TRUE, FALSE),
('Department Manager', 'Management access to department resources and team members', 7, TRUE, FALSE, TRUE, FALSE, FALSE),
('Senior Analyst', 'Advanced access to analytics and reporting with some approval authority', 6, FALSE, FALSE, TRUE, TRUE, FALSE),
('Data Analyst', 'Access to analytics and reports within assigned department', 5, FALSE, FALSE, TRUE, FALSE, FALSE),
('Standard User', 'Basic access to assigned resources and personal records', 3, FALSE, FALSE, FALSE, FALSE, FALSE),
('Guest User', 'Limited read-only access to public information and documentation', 1, FALSE, FALSE, FALSE, FALSE, FALSE);

INSERT INTO user_accounts (username, email, full_name, department_id, organization_id, password_hash, is_active, is_locked, job_title, phone_number) VALUES
('admin_user', 'admin@techcorp.com', 'Administrator User', 1, 1, 'hash_admin_12345', TRUE, FALSE, 'IT Director', '+1-415-555-0101'),
('john_mitchell', 'john.mitchell@techcorp.com', 'John Mitchell', 1, 1, 'hash_john_98765', TRUE, FALSE, 'Engineering Manager', '+1-415-555-0102'),
('sarah_johnson', 'sarah.johnson@techcorp.com', 'Sarah Johnson', 2, 1, 'hash_sarah_54321', TRUE, FALSE, 'Sales Director', '+1-415-555-0103'),
('emily_rodriguez', 'emily.rodriguez@techcorp.com', 'Emily Rodriguez', 3, 1, 'hash_emily_11111', TRUE, FALSE, 'HR Manager', '+1-415-555-0104'),
('david_chen', 'david.chen@datasystems.com', 'David Chen', 4, 2, 'hash_david_22222', TRUE, FALSE, 'Analytics Lead', '+44-20-7946-0958'),
('patricia_williams', 'patricia.williams@datasystems.com', 'Patricia Williams', 5, 2, 'hash_patricia_33333', TRUE, FALSE, 'Client Services Manager', '+44-20-7946-0959'),
('alexander_schmidt', 'alexander.schmidt@innovatelabs.com', 'Dr. Alexander Schmidt', 6, 3, 'hash_alexander_44444', TRUE, FALSE, 'Research Director', '+1-617-555-0105');

INSERT INTO permissions (role_id, resource_name, action_type, granted_by_user_id, is_conditional) VALUES
(1, 'organization', 'CREATE', 1, FALSE),
(1, 'organization', 'READ', 1, FALSE),
(1, 'organization', 'UPDATE', 1, FALSE),
(1, 'organization', 'DELETE', 1, FALSE),
(1, 'user_accounts', 'CREATE', 1, FALSE),
(1, 'user_accounts', 'READ', 1, FALSE),
(1, 'user_accounts', 'UPDATE', 1, FALSE),
(1, 'user_accounts', 'DELETE', 1, FALSE),
(1, 'audit_logs', 'READ', 1, FALSE),
(2, 'organization', 'READ', 1, FALSE),
(2, 'user_accounts', 'CREATE', 1, FALSE),
(2, 'user_accounts', 'READ', 1, FALSE),
(2, 'user_accounts', 'UPDATE', 1, FALSE),
(2, 'department', 'READ', 1, FALSE),
(2, 'audit_logs', 'READ', 1, FALSE),
(3, 'department', 'READ', 1, TRUE),
(3, 'user_accounts', 'READ', 1, TRUE),
(3, 'user_accounts', 'UPDATE', 1, TRUE),
(4, 'user_accounts', 'READ', 1, FALSE),
(5, 'user_accounts', 'READ', 1, FALSE),
(6, 'user_accounts', 'READ', 1, TRUE),
(7, 'organization', 'READ', 1, FALSE);

INSERT INTO user_roles (user_id, role_id, assigned_by_user_id, is_primary) VALUES
(1, 1, 1, TRUE),
(2, 2, 1, TRUE),
(3, 3, 1, TRUE),
(4, 3, 1, TRUE),
(5, 4, 1, TRUE),
(6, 3, 1, TRUE),
(7, 4, 1, TRUE);

INSERT INTO audit_logs (user_id, action, table_name, record_id, status) VALUES
(1, 'SYSTEM_INITIALIZATION', 'user_accounts', 1, 'SUCCESS'),
(1, 'USER_CREATED', 'user_accounts', 2, 'SUCCESS'),
(1, 'USER_CREATED', 'user_accounts', 3, 'SUCCESS'),
(1, 'ORGANIZATION_CREATED', 'organization', 1, 'SUCCESS');